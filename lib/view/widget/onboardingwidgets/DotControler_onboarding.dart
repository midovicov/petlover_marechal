import 'package:petlover_marechal/controller/Onboardingctrl.dart';
import 'package:petlover_marechal/data/datasoucre/static/static.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';

class DotControler_onboarding extends StatelessWidget {
  const DotControler_onboarding({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<onboardingctrlimp>(
      builder: (controller) => Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ...List.generate(
            onboardingList.length,
            (index) => AnimatedContainer(
              curve: Curves.easeIn,
              margin: EdgeInsets.only(right: 5),
              duration: Duration(milliseconds: 500),
              color: controller.currentPage == index
                  ? Colors.deepOrange
                  : const Color.fromARGB(104, 255, 86, 34),
              width: controller.currentPage == index ? 20 : 5,
              height: controller.currentPage == index ? 10 : 5,
            ),
          ),
        ],
      ),
    );
  }
}
