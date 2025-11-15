import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

abstract class Dashproudctsctrl extends GetxController {
  void onSearch();
  void edit();
  void add();
  void delete();
}

class Dashproductsctrlimp extends Dashproudctsctrl {
  var searchText = ''.obs;
  var allproductos= <QueryDocumentSnapshot>[].obs;
  @override
  onInit(){
    super.onInit();
    FirebaseFirestore.instance.collection('oscodes').snapshots().listen((onData){
      allproductos.value= onData.docs;
    });

  }

  Stream<List<QueryDocumentSnapshot>> get filteredProductsStream {

    return FirebaseFirestore.instance.collection('oscodes').snapshots().map((
      snapshot,
    ) {
      try {
        return snapshot.docs.where((doc) {
          final data = doc.data();
          final produto = (data['produto'] ?? '').toString().toLowerCase();
          return produto.contains(searchText.value);
        }).toList();
      } catch (e, stack) {
        print('🔥 Erro ao filtrar produtos: $e\n$stack');
        return [];
      }
    });
  }
  List<QueryDocumentSnapshot> get filteredProducts{
    if(searchText.value.isEmpty){
      return
          allproductos;
    }else{
      return allproductos.where((doc) {
        final data = doc.data() as Map<String, dynamic>;
        final produto = (data['produto'] ?? '').toString().toLowerCase();
        return produto.contains(searchText.value);
      }).toList();

    }

}

  Future<void> deleteProduct(String id) async {
    await FirebaseFirestore.instance.collection('oscodes').doc(id).delete();
  }

  @override
  void add() {
    // TODO: implement add
  }

  @override
  void delete() {
    // TODO: implement delete
  }

  @override
  void edit() {
    // TODO: implement edit
  }

  @override
  void onSearch() {
    // TODO: implement onSearch
  }
}
