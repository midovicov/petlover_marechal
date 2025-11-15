import 'package:get/get.dart';
import '../core/constant/routes.dart';

abstract class AppWraperctrl extends GetxController {
  void OnTap();
}

class AppWraperctrlimp extends AppWraperctrl {
  var Isdashboard = true.obs;

  @override
  void OnTap() {
    Isdashboard.value = !Isdashboard.value;
    update(); // لتحديث GetBuilder

    if (Isdashboard.value) {
      Get.offAllNamed(Routs.dashboard);
    } else {
      Get.offAllNamed(Routs.homepage);
    }
  }
}
