import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:petlover_marechal/core/constant/routes.dart';
import 'package:petlover_marechal/core/services/AppServices.dart';
import 'package:petlover_marechal/data/model/Details_ITEM_MODEL.dart';
import 'package:get/get.dart';

import '../../data/model/typenamemodel.dart';

abstract class Details_itemCtrl extends GetxController{

}
class Details_itemimp extends Details_itemCtrl{
  RxList<SHOWItem> itemsList =<SHOWItem>[].obs;
 late List<String>carids = [];
 late  DetailsItemModel item = DetailsItemModel(image: "", resume: "resume", price: 0, quantidde:"", itemID: itemID, itemName: "temName", descount: 0, offer: false) ;
 late bool loading = true;
 late String itemID='';
 AppServices myservices = Get.find<AppServices>();
 RxInt caritemnumbers = 0.obs;
 RxList<String>caritemlist=<String>[].obs;

@override
  void onInit()async{

    super.onInit();
    loading = true;
    itemID = Get.arguments as String??'';
   //update();
    if(itemID==null||itemID.isEmpty||itemID==""){

     Get.offAllNamed(Routs.homepage);


   }else{


  final userID = myservices.sharedPreferences.getString('user_id')??'';
  caritemlist.value = myservices.sharedPreferences.getStringList("ids_$userID")??[];
  caritemnumbers.value= caritemlist.length;
   loadData();
   await oNStart() ;
  loading =false;
  update();
   }






  }

  Future< DetailsItemModel?> getitemdata(String itemID)async{
try{
  final itemdata= await FirebaseFirestore.instance.collection('oscodes').doc(itemID!).get();
if(itemdata.exists){
  return
      DetailsItemModel.fromMap(itemdata.data()!, itemdata.id);

}else{
  return null;
}

}catch(e){
  print(e);
  return null;

}

  }
  void loadData() async {
    item = (await getitemdata(itemID))!;



  }

  oNStart() async {
    try {
      final adata = await FirebaseFirestore.instance
          .collection('oscodes')
          .where('avaliable', isEqualTo: true)
          .get();

      final shufflelist =
      adata.docs.map((doc) => SHOWItem.fromMap(doc.data(), doc.id)).toList();

      print('✅ Items found: ${shufflelist.length}');

      shufflelist.shuffle();

      itemsList.value = shufflelist.take(8).toList();

      print('🎲 Final list: ${itemsList.map((e) => e.productname).toList()}');
    } catch (e) {
      print('❌ Error in oNStart: $e');
    }
  }

  void updateProduct(String newID) async {
    loading = true;
    update();

    itemID = newID;
    print('🔁 Updating product to ID: $itemID');

    item = (await getitemdata(itemID))!;
    oNStart();

    loading = false;
    update();
  }


Future<void> additem(String itemid)async{

  final pref = Get.find<AppServices>().sharedPreferences;
  String? userID= pref.getString('user_id');
  print("-------- userid = $userID");
    carids = pref.getStringList('ids_$userID')??[];
   if(!carids.contains(itemid)){
     carids.add(itemid);
     await pref.setStringList('ids_$userID', carids);
     caritemlist.value= carids;
     caritemnumbers.value= caritemlist.length;


   }

}


}