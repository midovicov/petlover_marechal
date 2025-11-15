import 'package:petlover_marechal/controller/Signupctrl.dart';
import 'package:petlover_marechal/core/constant/routes.dart';
import 'package:petlover_marechal/view/widget/authwidgets/COSTUMBUTTON.dart';
import 'package:petlover_marechal/view/widget/authwidgets/appbar.dart';
import 'package:petlover_marechal/view/widget/authwidgets/downpartauth.dart';
import 'package:petlover_marechal/view/widget/authwidgets/logo.dart';
import 'package:petlover_marechal/view/widget/authwidgets/nextback.dart';
import 'package:petlover_marechal/view/widget/authwidgets/signupslider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_framework/responsive_framework.dart';

class Signup extends StatelessWidget {
  final Signupctrlimp controller = Get.put(Signupctrlimp());

  Signup({super.key});
  @override
  Widget build(BuildContext context) {
    final isTablet = ResponsiveBreakpoints.of(context).isTablet;
    final isphone = ResponsiveBreakpoints.of(context).isPhone;
    final isdesktop = ResponsiveBreakpoints.of(context).isDesktop;
    return GetBuilder<Signupctrlimp>(
      builder: (controller) => Scaffold(
        appBar: Appbarauth(bartitle: 'signup'.tr),
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isTablet
                  ? MediaQuery.sizeOf(context).width / 8
                  : isphone
                  ? MediaQuery.sizeOf(context).width / 16
                  : isdesktop
                  ? MediaQuery.sizeOf(context).width / 6
                  : MediaQuery.sizeOf(context).width / 8,
            ),
            child: ListView(
              children: [
                SizedBox(
                  height: Get.height / 3,
                  width: MediaQuery.sizeOf(context).width / 2,
                  child: Logo(),
                ),
                SizedBox(height: 10),
                SizedBox(height: Get.height / 3.5), //SignupSlider()),
                SizedBox(height: 10),
                Container(child: NextBackSignUp()),
                SizedBox(height: 10),
                SizedBox(
                  width: MediaQuery.sizeOf(context).width / 0.5,
                  child: Costombutton(
                    Textbutton: controller.loading == true
                        ? 'Por favor, aguarde'
                        : 'sigup',
                    onpress: controller.loading == true
                        ? () {}
                        : () {
                            controller.onSignupButton();
                          },
                  ),
                ),

                Downpartauth(
                  haveornotacount: 'haveaccount'.tr,
                  now_space: 'now'.tr,
                  signin_up: 'sign'.tr,
                  onpress: () {
                    controller.currentScreen = 0;
                    Get.offAndToNamed(Routs.login);
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
