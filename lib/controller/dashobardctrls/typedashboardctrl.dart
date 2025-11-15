import 'dart:typed_data';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:petlover_marechal/core/constant/routes.dart';
import 'package:petlover_marechal/core/functions/uploadimages.dart' show uploadToCloudinary;
import 'package:petlover_marechal/data/model/TYPEMODEL.dart' show Typemodel;

abstract class Typedashboardctrl extends GetxController {
  onstart();
  OnTap(name);
}

class Typedashboardimp extends Typedashboardctrl {
  final Map<String, String> TypeRoute = {
    'snacks': Routs.showType,
    'Medicamentos': Routs.showType,
    'outros': Routs.showType,
    'Acessórios': Routs.showType,
    'higiene': Routs.showType,
    'Brinquedos': Routs.showType,
    'ração': Routs.showType,


  };
  var  loading = false.obs;
  Uint8List? imageBytes;
  //String imageurl_firebase = 'null';
  TextEditingController typenamectrl = TextEditingController();
  RxList<Typemodel> typeList = <Typemodel>[].obs;
  //onInit
  @override
  void onInit() {
    super.onInit();
    onstart();
  }

  @override
  OnTap(name) {
    final Route = TypeRoute[name];
    if (Route != null) {
      Get.toNamed(Route , arguments: name);
    } else {
      Get.snackbar(
        'aguarda',
        'ainda não tem essa página',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  @override
  void onstart() async {
    loading.value = true;
    final snapshot = await FirebaseFirestore.instance.collection('Types').get();
    typeList.value = snapshot.docs
        .map((doc) => Typemodel.fromMap(doc.data(), doc.id))
        .toList();
    loading.value = false;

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
      await FirebaseFirestore.instance.collection('Types').add({
        'name': typenamectrl.text,
        'image': imageurl,
        'createdAt': FieldValue.serverTimestamp(),
      });
      typenamectrl.text = '';
      imageBytes = null;
      onstart(); // ✅ هنا التحديث الفعلي للقائمة

      update();
      Get.snackbar('sucesso', 'o tipo novo  ja adcionado ');
    } catch (e) {
      Get.snackbar('erro', 'o tipo novo  não adcionado ');

      print(e);
    }
  }
  onDeletetype(String docid) async{
    await FirebaseFirestore.instance.collection('Types').doc(docid).delete();
    update();
    onInit();
  }
}
