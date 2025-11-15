import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

import '../../data/model/dashboardmodels/ordermodel.dart';

abstract class NewOrdersCtrl extends GetxController{

}
class NewOrderImp extends NewOrdersCtrl{
  RxList<OrderModel> theOrders = <OrderModel>[].obs;

  @override
  onInit(){
    super.onInit();
    bringNewOrders();


  }
  bringNewOrders()async{
    final data = await FirebaseFirestore.instance.collection('orders').where('statue',isEqualTo: 'Pendente').get(const GetOptions(source: Source.server));
    theOrders.value =data.docs.map((doc)=>OrderModel.fromMap(doc.data(), doc.id)).toList();
  }
}
