class SHOWItem{
  final String productID;
  final String image;
  final String productname;
  final String productprice;
  final String procutcount;
  SHOWItem({required this.image,
    required this.productname,
    required this.productprice,
    required this.procutcount,
    required this.productID
  });
  factory SHOWItem.fromMap(Map<String,dynamic>data,String docid ){
    return
      SHOWItem(image: data['image']??'',
            productname: data['produto']??'',
            productprice: data['vender']??'',
            procutcount: data['quantidade']??'',
            productID:  docid,
        );




  }
}