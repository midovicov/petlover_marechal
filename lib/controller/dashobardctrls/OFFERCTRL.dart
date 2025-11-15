import 'dart:typed_data';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:path/path.dart';

import '../../core/functions/uploadimages.dart';
import '../../data/model/OFFERSmodel.dart';

abstract class OfferCtrl extends GetxController{}
class Offerimp extends OfferCtrl{

  final List<String> appliesitem = ['compras','Delivery','both'];
  String? appliesvalue;
  final List<String> typecode = ['Percentage','Fixed'];
  String? type;
   bool isactive = false;
  TextEditingController codenamectrl= TextEditingController();
  TextEditingController valuectrl= TextEditingController();
  TextEditingController minpedidoctrl= TextEditingController();
  TextEditingController maxusagectrl= TextEditingController();
  DateTime? expireddate;
  //-------------- show promocode and control it -------

//expireddate
  Future<void>onexpireddate(BuildContext context)async{
    final pickdata = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
    lastDate: DateTime(2027),
  //  locale: const Locale('pt'),

    );
    if(pickdata!=null) {
      expireddate = pickdata;
      update();
    }


  }
  addNewpromocode()async{
    try{ await FirebaseFirestore.instance.collection('promocodes').doc(codenamectrl.text).set(
        {
          'value':double.tryParse(valuectrl.text)??0,
          'type':type,
          'appliesto':appliesvalue,
          'minpedido':double.tryParse(minpedidoctrl.text)??0,
          'maxusage':double.tryParse(maxusagectrl.text)??0,
          'expired':expireddate??DateTime.now(),
          'Active': isactive??false,
          'createdAT': FieldValue.serverTimestamp(),
        }
        );
      Get.snackbar('Success', 'the new promo code has  been added',borderRadius: 20,snackPosition:SnackPosition.BOTTOM );
    }catch(e,stack){
      debugPrint('❌ Firestore error: ${e.toString()}');
      debugPrint('📍 StackTrace: $stack');
      Get.snackbar('Error', 'the process failed');

    }



  }

  // OFFERS SECTION
  Uint8List? imageBytes;
  RxList<Placasmodel>placasList = <Placasmodel>[].obs;
  TextEditingController urlctrl = TextEditingController();

  void onstart() async {
    final snapshot = await FirebaseFirestore.instance
        .collection('Placas')
        .get();
    placasList.value = snapshot.docs
        .map((doc) => Placasmodel.fromMap(doc.data(), doc.id))
        .toList();
  }
  void onADD() async {
    final imageurl = await uploadToCloudinary(imageBytes!);
    try {
      await FirebaseFirestore.instance.collection('Placas').add({
        'name': urlctrl.text??"",
        'image': imageurl,
        'createdAt': FieldValue.serverTimestamp(),
      });

      urlctrl.text = '';
      imageBytes = null;
      // onstart(); // ✅ هنا التحديث الفعلي للقائمة

      update();
      Get.snackbar('sucesso', 'o tipo novo  ja adcionado ');
    } catch (e) {
      Get.snackbar('erro', 'o tipo novo  não adcionado ');

      print(e);
    }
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
  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    onstart();
  }
  Ondeleteplaca (docid)async{
    try {
      await FirebaseFirestore.instance.collection('Placas').doc(docid).delete();
      placasList.removeWhere((placa) => placa.id == docid); // تحذفها من القائمة المحلية كمان
      update(); // تحديث الواجهة
      Get.snackbar('Sucesso', 'A placa foi deletada com sucesso');
    } catch (e) {
      Get.snackbar('Erro', 'Falha ao deletar a placa');
      print('❌ Erro ao deletar: $e');
    }
  }


//
}