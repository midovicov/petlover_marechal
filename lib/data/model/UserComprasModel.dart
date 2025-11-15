import 'package:cloud_firestore/cloud_firestore.dart';

class UserComprasModel {
  final String orderId;
  final double totalPrice;
  final String orderStatue;
  final DateTime createdAt;
  final List<dynamic> orderItems;
  final List <String> itemsnomes;

  UserComprasModel({
    required this.orderId,
    required this.totalPrice,
    required this.orderStatue,
    required this.createdAt,
    required this.orderItems,
    required this .itemsnomes
  });

  /// 🟢 من Firestore إلى Model
  factory UserComprasModel.fromMap(Map<String, dynamic> data, String docId) {
    final List items = data['Order_Items'] ?? [];
    final List<String> nomes = items.map((e) => e['Nome'] as String).toList();

    return UserComprasModel(
      itemsnomes: nomes,
      orderId: data['OrderId'] ?? docId,
      totalPrice: (data['TotalPrice'] is int)
          ? (data['TotalPrice'] as int).toDouble()
          : (data['TotalPrice'] ?? 0.0),
      orderStatue: data['statue'] ?? '',
      createdAt:(data['CreatedAt'] as Timestamp).toDate(),
      orderItems: items,

    );
  }

  /// 🟢 Model إلى Map
  Map<String, dynamic> toMap() {
    return {
      'OrderId': orderId,
      'TotalPrice': totalPrice,
      'statue': orderStatue,
      'CreatedAt': createdAt.toIso8601String(),
      'Order_Items': orderItems,
    };
  }
}
