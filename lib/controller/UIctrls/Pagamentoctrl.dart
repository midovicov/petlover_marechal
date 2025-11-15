import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:petlover_marechal/controller/UIctrls/ItemsCarCTRL.dart';
import 'package:petlover_marechal/core/services/AppServices.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/date_time_patterns.dart';
import 'package:webview_flutter/webview_flutter.dart';

abstract class Pagamentoctrl extends GetxController {}

class Pagamentoimp extends Pagamentoctrl {
 late String url ;
  WebViewController webcontroller = WebViewController();
  AppServices myservice = AppServices();
  late String userid;
 bool sucessadd = false;


 @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    ongetpage();
  }

  ongetpage()async {
    url= await Get.arguments as String??'';
    print(url);
    webcontroller
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..loadRequest(Uri.parse(url));
  }

  onreload() {
    webcontroller.reload();
  }

  onback() {
    webcontroller.goBack();
  }
  Future<void> onsucesspagamento()async{
    myservice =Get.find<AppServices>();
    final String userid = myservice.sharedPreferences.getString('user_id')!;
    final itemcartctrl = Get.find<ItemCarImp>();
    final itemsoftheorder = itemcartctrl.items;
    final String date = DateTime.now().microsecondsSinceEpoch.toString();
    final String productid ='$userid-$date';
    final valoroftheorder = itemcartctrl.totalvalores;
   try {
     await FirebaseFirestore.instance.collection('usersorders').add({
       'user_id': userid,
       'itemsoftheorder': itemsoftheorder.map((e) => e.toMap()).toList(),
       'productid': productid,
       'payby': 'cartão',
       'valoroftheorder': valoroftheorder,
       //'clientname': itemcartctrl.name.text,
     //  'clientphonenumber':itemcartctrl.celular.text,
       'createdAt': FieldValue.serverTimestamp(),


     });
     sucessadd= true;
     if(sucessadd==true){
       itemcartctrl.items.clear();
       itemcartctrl.itemvalor.clear();
       itemcartctrl.ids.clear();
       myservice.sharedPreferences.setStringList('ids',[]);
     }
   }catch(e){
     print(e);
   }
return;
  }
}
