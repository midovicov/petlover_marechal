import 'package:get/get.dart';

class GlobalUIController extends GetxController {
  var showFAB = true.obs;

  void toggleFAB(bool value) {
    showFAB.value = value;
  }
}
