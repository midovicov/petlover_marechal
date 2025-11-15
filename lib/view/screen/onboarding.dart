import 'package:petlover_marechal/controller/Onboardingctrl.dart';
import 'package:petlover_marechal/view/widget/onboardingwidgets/DotControler_onboarding.dart';
import 'package:petlover_marechal/view/widget/onboardingwidgets/Slider_onboarding.dart';
import 'package:petlover_marechal/view/widget/onboardingwidgets/button_onboarding.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Onboarding extends StatelessWidget {
  const Onboarding({super.key});

  @override
  Widget build(BuildContext context) {
    double appheight = MediaQuery.sizeOf(context).height;
    Get.put(onboardingctrlimp());
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(flex: 4, child: Slider_onboarding()),
            Expanded(
              flex: 1,
              child: Column(
                children: [
                  const DotControler_onboarding(),
                  Spacer(flex: 1),
                  button_onboarding(),
                  Padding(
                    padding: EdgeInsetsGeometry.only(
                      bottom: appheight / 100 * 3,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
