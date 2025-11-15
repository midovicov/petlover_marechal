import 'dart:typed_data';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:petlover_marechal/core/constant/routes.dart';
import 'package:petlover_marechal/data/model/typenamemodel.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../data/model/SUBCATEGORYMODEL.dart';

abstract class Categories_UI_ctrl extends GetxController{

}
class Categories_UI_imp extends Categories_UI_ctrl{
  bool clikcedSubcat = false;
  late String categoryName ;
  RxList<SHOWItem> item = <SHOWItem>[].obs;
  RxList<SHOWItem> orginalitem = <SHOWItem>[].obs;
    late bool loading= true;
  RxList<SubCategoryModel>subList=<SubCategoryModel>[].obs;
  RxString subcategorychose = ''.obs;



  @override
  void onInit(){
  super.onInit();

  loading =true;
  update();
  final args = Get.arguments;

     Future.delayed(Duration(seconds: 1)).then((_){
     if(args== null ||  args.isEmpty){
       WidgetsBinding.instance.addPostFrameCallback((_) {
         Get.offAllNamed(Routs.homepage);
       });
       return;
     }
     else{


       categoryName = Get.arguments as String ??'';
       getthedata(thecategoryname:categoryName );
       getsubcategorylist(categoryforsub:categoryName );

       print(' the loading is ------------- $loading');
       loading =false;
       update();



     }

   });





}
getthedata({required String thecategoryname})async{
  final itemdata=  await FirebaseFirestore.instance.collection('oscodes').where('categories', arrayContains:thecategoryname).where('avaliable',isEqualTo: true).get();
  orginalitem.value = itemdata.docs.map((doc)=>SHOWItem.fromMap(doc.data(),doc.id)).toList();
  item.value = List.from(orginalitem);

}


  getsubcategorylist({required String categoryforsub})async{
    final subitemdata = await FirebaseFirestore.instance.collection("subactegories").where('categoryname', isEqualTo:categoryforsub).get();
    subList.value = subitemdata.docs.map((doc)=>SubCategoryModel.fromMap(doc.data(),doc.id)).toList();

  }
  //when click on the subcategroy icon on the ui screen
  filtercategories(String subcategoryname)async{
    clikcedSubcat = true;
    final filterdatat= await FirebaseFirestore.instance.collection('oscodes').where('subcategories', arrayContains:subcategoryname).where('avaliable',isEqualTo: true).get();
    item.value = filterdatat.docs.map((doc)=>SHOWItem.fromMap(doc.data(),doc.id)).toList();
    subcategorychose.value = subcategoryname;
    update();
  }
  void onSearch( String search){
    if(search.isNotEmpty){
      final Filterlist = orginalitem.where((e)=>e.productname.toLowerCase().contains(search.toLowerCase())).toList();
      item.value = Filterlist;
      update();
      return  ;


    }if (clikcedSubcat ==false){
      getthedata(thecategoryname: categoryName);
    }else{
    filtercategories(subcategorychose.value);
    }



  }
  
  }

  

  