import 'package:flutter/cupertino.dart';

class DetailsItemModel {
  final String itemID;
  final String image;
  final String resume;
  final double price;
  final String quantidde;
  final String itemName;
  final int descount;
  final bool offer;

  DetailsItemModel({
    required this.image,
    required this.resume,
    required this.price,
    required this.quantidde,
    required this.itemID,
    required this.itemName,
    required this.descount,
    required this.offer,
  });

  factory DetailsItemModel.fromMap(Map<String, dynamic> data, String docid) {
    return DetailsItemModel(
      image: data['image'] ?? '',
      resume: data['resume'] ??
          ' no resume yet \n but you have to know\n that this resume is so importanta, this text come from DETAILS_ITEM_MODEL',
      price: double.tryParse((data['vender']).toString()) ?? 0,
      quantidde: data['quantidade'] ?? '',
      itemName: data['produto'] ?? '',
      descount: data['descount'] ?? 0,
      offer: data['offer'] ?? false,
      itemID: docid,
    );
  }


}
