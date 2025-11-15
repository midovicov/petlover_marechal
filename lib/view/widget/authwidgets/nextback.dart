import 'package:petlover_marechal/controller/Signupctrl.dart';
import 'package:petlover_marechal/core/constant/colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NextBackSignUp extends StatelessWidget {
  const NextBackSignUp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<Signupctrlimp>(
      builder: (controller) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            controller.currentScreen > 0
                ? MaterialButton(
                    onPressed: () {
                      controller.onPrev();
                    },
                    child: Container(
                      alignment: Alignment.center,
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100),
                        color: Coloronboarding.onbordteal,
                        border: Border.all(width: 1, color: AppColor.appteal),
                      ),
                      child: Icon(
                        size: 50,
                        Icons.navigate_before,
                        color: Coloronboarding.onbordorange,
                      ),
                    ),
                  )
                : Container(),
            controller.currentScreen == 0
                ? MaterialButton(
                    onPressed: () {
                      controller.onNext();
                    },
                    child: Container(
                      alignment: Alignment.center,
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100),
                        color: Coloronboarding.onbordteal,
                        border: Border.all(width: 1, color: AppColor.appteal),
                      ),
                      child: Icon(
                        size: 50,
                        Icons.navigate_next,
                        color: Coloronboarding.onbordorange,
                      ),
                    ),
                  )
                : Container(),
          ],
        );
      },
    );
  }
}
