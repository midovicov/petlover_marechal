import 'package:flutter/cupertino.dart';

class Caritemmodel {
  final String itemID;
  final String image;
  final String resume;
  final double price;
  final String quantidde;
  final String itemName;
  final int descount;
  final bool offer ;
  bool isone= true;
  int quantidade = 1;
  bool isvalor = false;
  TextEditingController valorctrl =TextEditingController();
  bool iskilo =false;



  Caritemmodel(

      {
        required this.image,
        required this.resume,
        required this.price,
        required this.quantidde,
        required this.itemID,
        required this.itemName,
        required this.descount,
        required this.offer,


      }

      );
  factory Caritemmodel.fromMap(Map<String,dynamic>data,String docid){
    return
      Caritemmodel(
          image: data['image']??'',
          resume: data['resume']??' no resume yet \n but you have to know\n that this resume is so importanta, this text come from DETAILS_ITEM_MODEL',
          price: double.parse((data['vender']).toString())?? 0,
          quantidde:data['quantidade']??'',
          itemName: data['produto']??'',
          descount: data['descount']??0,
          offer: data['offer']?? false,
          itemID: docid);
  }
//علشان نضيف القائمة اللي هناخدها من الموديل للفايربيز واحنا بنضيف الاوردر هناك
  Map<String, dynamic> toMap() {
    return {
      'itemID': itemID,
      'image': image,
      'resume': resume,
      'price': price,
      'quantidade': quantidade,
      'produto': itemName,
      'descount': descount,
      'offer': offer,
      'isvalor': isvalor,
      'valor_custom': double.tryParse(valorctrl.text)??0.0,

    };
  }



}