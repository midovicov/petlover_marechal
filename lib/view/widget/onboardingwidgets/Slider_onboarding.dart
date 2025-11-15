import 'package:petlover_marechal/controller/Onboardingctrl.dart';
import 'package:petlover_marechal/data/datasoucre/static/static.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Slider_onboarding extends GetView<onboardingctrlimp> {
  const Slider_onboarding({super.key});

  @override
  Widget build(BuildContext context) {
    return PageView.builder(
      //physics: BouncingScrollPhysics(),
      controller: controller.pageController,
      onPageChanged: (val) {
        controller.onchanged(val);
      },

      itemBuilder: (context, i) => Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 10.0),
            child: Text(
              onboardingList[i].title!,
              style: Theme.of(context).textTheme.headlineLarge,
            ),
          ),

          Image.asset(
            onboardingList[i].image!,
            fit: BoxFit.fill,
            height: MediaQuery.sizeOf(context).height / 2,
          ),
          Text(
            onboardingList[i].body!,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
      itemCount: onboardingList.length,
    );
  }
}
