import 'package:petlover_marechal/core/constant/routes.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

abstract class Verificationpasswordctril extends GetxController {
  verficate();
}

class Verificationpasswordctrilimp extends Verificationpasswordctril {
  late TextEditingController verficatectrl;

  @override
  void onInit() {
    verficatectrl = TextEditingController();

    super.onInit();
  }

  @override
  void onClose() {
    verficatectrl.dispose();

    super.onClose();
  }

  @override
  verficate() {
    Get.toNamed(Routs.resetpassword);
  }
}
