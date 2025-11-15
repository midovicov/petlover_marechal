import 'dart:typed_data';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/get_state_manager.dart';

import '../../core/functions/uploadimages.dart';
import '../../data/model/CATEGORIESMODEL.dart';

abstract class Categoriesdashactrl extends GetxController {
  onstart();
}

class Categoriesdashimp extends Categoriesdashactrl {
  Uint8List? imageBytes;
  TextEditingController categorynamectrl = TextEditingController();
  RxList<Categoriesmodel> catgeorieslist = <Categoriesmodel>[].obs;
    var loading = false.obs;



  //onInit
  @override
  void onInit() {
    super.onInit();
    onstart();
  }

  @override
  void onstart() async {
    loading.value= true;
    final snapshot = await FirebaseFirestore.instance
        .collection('Ctegories')
        .get();
    catgeorieslist.value = snapshot.docs
        .map((doc) => Categoriesmodel.fromMap(doc.data(), doc.id))
        .toList();
    loading.value = false;
    update();
  }

  //نجيب الصورة
  Future<void> pickImage() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.image,
      withData: true,
    );
    if (result != null && result.files.single.bytes != null) {
      imageBytes = result.files.single.bytes;
      update();
    }
  }

  //
  OnAdd() async {
    final imageurl = await uploadToCloudinary(imageBytes!);
    try {
      await FirebaseFirestore.instance.collection('Ctegories').add({
        'name': categorynamectrl.text,
        'image': imageurl,
        'createdAt': FieldValue.serverTimestamp(),
      });
      categorynamectrl.text = '';
      imageBytes = null;
      onstart(); // ✅ هنا التحديث الفعلي للقائمة

      update();
      Get.snackbar('sucesso', 'o tipo novo  ja adcionado ');
    } catch (e) {
      Get.snackbar('erro', 'o tipo novo  não adcionado ');

      print(e);
    }
  }
  onDeleteCategory(String docid) async{
    await FirebaseFirestore.instance.collection('Ctegories').doc(docid).delete();
    update();
  }

}


