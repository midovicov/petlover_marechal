import 'package:petlover_marechal/core/constant/routes.dart';
import 'package:petlover_marechal/core/services/AppServices.dart';
import 'package:petlover_marechal/data/datasoucre/static/static.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

abstract class Onboardingctrl extends GetxController {
  next();
  onchanged(int index);
}

class onboardingctrlimp extends Onboardingctrl {
  AppServices appServices = Get.find();
  late PageController pageController;
  int currentPage = 0;

  @override
  next() {
    currentPage++;
    if (currentPage > onboardingList.length - 1) {
      appServices.sharedPreferences.setBool('seenonboarding', true);
      Get.offAllNamed(Routs.login);
    } else {
      pageController.animateToPage(
        currentPage,
        duration: Duration(milliseconds: 500),
        curve: Curves.linear,
      );
    }

    update();
  }

  @override
  onchanged(int index) {
    currentPage = index;
    update();
  }

  @override
  void onInit() {
    pageController = PageController();
    super.onInit();
  }
}
