import 'package:petlover_marechal/core/constant/routes.dart';
import 'package:get/get.dart';

abstract class VerficationSignUpctrl extends GetxController {
  onsubmit();
}

class VerficationSignUpctrlImp extends VerficationSignUpctrl {
  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
  }

  @override
  onsubmit() {
    Get.offAndToNamed(Routs.login);
  }

  @override
  void onClose() {
    // TODO: implement onClose
    super.onClose();
  }
}
