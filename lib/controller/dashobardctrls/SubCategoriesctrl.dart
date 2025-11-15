import 'dart:typed_data';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../core/functions/uploadimages.dart';
import '../../data/model/SUBCATEGORYMODEL.dart';

abstract class SubCategoriesCtrl extends GetxController{

}
class SubCategoriesimp extends SubCategoriesCtrl{
  TextEditingController subcategoryctrl= TextEditingController();
  TextEditingController categoryctrl= TextEditingController();
  bool chooseCategory = false;
  RxList<SubCategoryModel>subList=<SubCategoryModel>[].obs;
  RxString selectcategoryname= ''.obs;
  Uint8List? imageBytes;
  @override
  onInit(){
    super.onInit();
    oNStart();


  }


  oNStart()async{
    final subdata = await FirebaseFirestore.instance.collection('subactegories').get();
    subList.value=subdata.docs.map((doc)=>SubCategoryModel.fromMap(doc.data(),doc.id)).toList();

  }


  OnAdd() async {
    final imageurl = await uploadToCloudinary(imageBytes!);
    try {
      await FirebaseFirestore.instance.collection('subactegories').add({
        'categoryname': categoryctrl.text,
        'subcategoryname': subcategoryctrl.text,
        'image': imageurl,
        'createdAt': FieldValue.serverTimestamp(),
      });
      categoryctrl.text = '';
      subcategoryctrl.text='';
      imageBytes = null;
      oNStart(); // ✅ هنا التحديث الفعلي للقائمة

      update();
      Get.snackbar('sucesso', 'o tipo novo  ja adcionado ');
    } catch (e) {
      Get.snackbar('erro', 'o tipo novo  não adcionado ');

      print(e);
    }
  }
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
  ontap(String categoryname){
    chooseCategory=!chooseCategory;

    categoryctrl.text = categoryname;
    selectcategoryname.value =categoryname;

    update();

  }
  onDelteitem(String docid){
     FirebaseFirestore.instance.collection('subactegories').doc(docid).delete();
     onInit();
    update();
  }


}
