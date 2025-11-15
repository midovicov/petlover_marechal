import 'package:petlover_marechal/floatactionbutton-app-dashboard/appwraperctrl.dart';
import 'package:petlover_marechal/controller/loginctrl.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AppWrapper extends StatelessWidget {
  final Widget xhild;

  const AppWrapper({required this.xhild, super.key});

  @override
  Widget build(BuildContext context) {
    final wrapCtrl = Get.find<AppWraperctrlimp>();

    final loginCtrl = Get.find<loginctrilimp>();

    return Stack(
      children: [
        xhild,
        // الفلوت أكشن بوتون الثابت
        Obx(() {
          if (loginCtrl.admin.value ==true) {
            return Positioned(
              top: 20,
              right: 20,
              child: FloatingActionButton(
                backgroundColor: Colors.deepOrange,
                onPressed: () {
                  wrapCtrl.OnTap();
                },
                child: Obx(
                  () => wrapCtrl.Isdashboard.value == true
                      ? Icon(Icons.house)
                      : Icon(Icons.dashboard_customize_rounded),
                ),
              ),
            );
          } else {
            return SizedBox.shrink();
          }
        }),
      ],
    );
  }
}
