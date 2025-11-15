
class OrderModel {

  final double totalprice;
  final String deliverTo;
  final String orderID;
  final int numberOfitems ;
  OrderModel(
  {
    required this.orderID,
    required this.totalprice,
    required this.deliverTo ,
    required this.numberOfitems}
      );
  factory OrderModel.fromMap(Map<String,dynamic>data,docid){
    return OrderModel(
      orderID:data['OrderId'] ??'' ,
      deliverTo: data['Deliverto'] ??'',
      totalprice: data['TotalPrice']??0.0,
      numberOfitems: data['NumberofItems']??0,
    );
}



}
