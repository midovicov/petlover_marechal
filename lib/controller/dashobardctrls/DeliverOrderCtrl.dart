import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

import '../../core/constant/Texts.dart';
import '../../data/model/dashboardmodels/ordermodel.dart';

abstract class DeliverOrderCtrl extends GetxController{

}
class DeliverOrderImp extends DeliverOrderCtrl{
  RxList<OrderModel> theOrders = <OrderModel>[].obs;

  @override
  onInit(){
    super.onInit();
    bringNewOrders();


  }
  bringNewOrders()async{
    final data = await FirebaseFirestore.instance.collection('orders').where('statue',isEqualTo: OrderStatusText.Entregou).get(const GetOptions(source: Source.server));
    theOrders.value =data.docs.map((doc)=>OrderModel.fromMap(doc.data(), doc.id)).toList();
  }
  onDeletepedido(String orderid)async{
    await FirebaseFirestore.instance.collection('orders').doc(orderid).delete();
    onInit();
    update();
  }
}
