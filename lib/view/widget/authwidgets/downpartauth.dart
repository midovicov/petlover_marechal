import 'package:petlover_marechal/controller/Signupctrl.dart';
import 'package:petlover_marechal/core/constant/colors.dart';
import 'package:petlover_marechal/core/localization/localeController.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Downpartauth extends GetView<Localecontroller> {
  final Signupctrlimp mycontroller = Get.put(Signupctrlimp());
  final String haveornotacount;
  final String signin_up;
  final String now_space;
  final VoidCallback onpress;
  Downpartauth({
    super.key,
    required this.haveornotacount,
    required this.signin_up,
    required this.now_space,
    required this.onpress,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(height: 10),
        controller.appServices.sharedPreferences.getString('APP_LangCode') ==
                'pt'
            //----------------------portugese---------------------------
            ? Column(
                mainAxisAlignment: MainAxisAlignment.center,

                children: [
                  Text(haveornotacount, style: TextStyle(fontSize: 16)), //متغير
                  SizedBox(width: 5),
                  InkWell(
                    onTap: onpress,
                    hoverColor: Coloronboarding.onbordorange,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          signin_up, //متغير
                          style: TextStyle(
                            fontSize: 18,
                            color: AppColor.appgray,
                          ),
                        ),
                        SizedBox(width: 2),
                        Text(
                          now_space, //متغير
                          style: TextStyle(
                            fontSize: 16,
                            color: AppColor.appgray,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              )
            //----------------------arabic---------------------------
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,

                children: [
                  Text(haveornotacount, style: TextStyle(fontSize: 16)), //متغير
                  SizedBox(width: 5),
                  InkWell(
                    onTap: onpress,
                    hoverColor: Coloronboarding.onbordorange,
                    child: Row(
                      children: [
                        Text(
                          signin_up, //متغير
                          style: TextStyle(
                            fontSize: 18,
                            color: AppColor.appgray,
                          ),
                        ),
                        SizedBox(width: 2),
                        Text(
                          now_space, //متغير
                          style: TextStyle(
                            fontSize: 16,
                            color: AppColor.appgray,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
      ],
    );
  }
}
