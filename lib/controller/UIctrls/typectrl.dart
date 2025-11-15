import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

import '../../core/constant/routes.dart';
import '../../data/model/typenamemodel.dart';

abstract class TypeCtrl extends GetxController{
  

}
class Typesimp extends TypeCtrl{
  RxList<SHOWItem> itemsList =<SHOWItem>[].obs;
  RxList<SHOWItem> orginalitem = <SHOWItem>[].obs;
 late  String typename ;
 bool loading= true;

@override
 void onInit(){
    super.onInit();
    loading = true;
    update();
    Future.delayed(Duration(seconds: 1)).then((_){
      typename = Get.arguments as String? ?? "";
      if (typename.isEmpty) {
        Future.microtask(() {
          // هنا نفذ التنقل أو التغيير
          Get.offAllNamed(Routs.homepage);
        });
        return;
      }

      Future.microtask(() {
        oNStart();
      });
      loading= false;
      update();



    });




}
 
   
  oNStart()async{

  final adata =await FirebaseFirestore.instance.collection('oscodes').
  where('type', isEqualTo: typename).
  where('avaliable',isEqualTo: true).get();
  orginalitem.value = adata.docs.map((doc)=> SHOWItem.fromMap(doc.data(),doc.id)).toList();
  itemsList.value = List.from(orginalitem);
 }
  onSearch (String search){
  if(search.isNotEmpty){
    final searchList = orginalitem.where((e)=>e.productname.toLowerCase().contains(search.toLowerCase())).toList();
    itemsList.value = searchList;
    update();
  }else{
itemsList.value = orginalitem;
    update();
  }

  }
  }
