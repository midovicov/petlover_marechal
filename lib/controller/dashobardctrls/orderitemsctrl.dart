import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:get/get.dart';

import '../../core/constant/routes.dart';
import '../../data/model/dashboardmodels/ORDER_DetailsModel.dart';

abstract class OrderitemCtrl extends GetxController{}
class OrderitemImp extends OrderitemCtrl{
  late List<OrderDetailsmodel>orderDetails = [];
   late String  orderid ='';
   late String itemId ='';
   late String clientName ='';
   late String  whatsapp = '';
   late String adress= '';
   late String details ='';
  late double promocodeValor =0.0;
  late double entrega = 0.0;
  late String status = '';

  late String itemid = '';
 late bool loading = false;


  @override
  void onInit() {

    super.onInit();
    itemId = Get.arguments is String?Get.arguments as String:  '';
    if (itemId == "" || itemId.isEmpty|| itemId ==null) {
      Get.toNamed(Routs.dashboard);
    } else {
    
      onGetData();

    }
  }


   onGetData()async{
     loading = true;
     print('hi from onget');
      final doc = await FirebaseFirestore.instance.collection('orders').doc(itemId).get();
       if(doc.exists){


         print('hi doc is exist');
          final data = doc.data()!;
          print(doc.data());
          final   itemslist = data['Order_Items']as List ??[];
       //   orderDetails = itemslist.map((item)=>OrderDetailsmodel.fromMap(item) ).toList();
          orderDetails = itemslist
              .map((item) => OrderDetailsmodel.fromMap(item as Map<String, dynamic>))
              .toList();

          clientName = data['UserName'];
          whatsapp = data['Whatsapp'];
          adress   = data['Address'];
          details =data['Details'];
          promocodeValor= double.tryParse(data['promocode_valor'].toString())!;
          entrega = double.tryParse(data['Entrega'].toString())!;
          status = data ['statue'];
          orderid = data['OrderId'];

          loading =false;

         update();








       }else {
         print('no data here ---------------------');
       }
       update();
   }

   onUpdateStatus()async{
    await FirebaseFirestore.instance.collection('orders').doc(itemId).update(
        {'statue':status}
               );
    update();



   }

}