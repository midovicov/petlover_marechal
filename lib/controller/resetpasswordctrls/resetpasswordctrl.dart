import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
//صفحة عرض المنتجات -----------------
abstract class resetpasswordctril extends GetxController {
  Ontap(i);
}

class resetpasswordctrilimp extends resetpasswordctril {
  PageController mypageController = PageController();
  int current = 0;
  bool isPageAnimating = false;
  RxInt ordersCount = 0.obs;

  @override
  void onInit() {
    super.onInit();
    FirebaseFirestore.instance.collection('oscodes').snapshots().listen((
      snapshot,
    ) {
      ordersCount.value = snapshot.docs.length;
    });
  }

  @override
  Ontap(i) {
    if (current == i) return;
    isPageAnimating = true;
    current = i;
    update();
    mypageController
        .animateToPage(
          i,
          duration: Duration(milliseconds: 500),
          curve: Curves.easeInOut,
        )
        .then((_) {
          isPageAnimating = false;
        });
  }

  void onPageChanged(int i) {
    if (!isPageAnimating) {
      current = i;
      update();
    }
  }

  Stream<int> get ordersCountStream {
    return FirebaseFirestore.instance
        .collection('oscodes') // غيّر الاسم حسب الكوليكشن عندك
        .snapshots()
        .map((snapshot) => snapshot.docs.length);
  }

  @override
  void onClose() {
    mypageController.dispose(); // علشان ميعلقش لما يتغير
    super.onClose();
  }
}
