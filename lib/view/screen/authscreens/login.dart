import 'package:petlover_marechal/controller/loginctrl.dart';
import 'package:petlover_marechal/core/constant/colors.dart';
import 'package:petlover_marechal/core/functions/ExistApp.dart';
import 'package:petlover_marechal/core/functions/ValidtionInput.dart';
import 'package:petlover_marechal/view/widget/authwidgets/COSTUMBUTTON.dart';
import 'package:petlover_marechal/view/widget/authwidgets/TextField.dart';
import 'package:petlover_marechal/view/widget/authwidgets/appbar.dart';
import 'package:petlover_marechal/view/widget/authwidgets/downpartauth.dart';
import 'package:petlover_marechal/view/widget/authwidgets/logo.dart';
import 'package:petlover_marechal/view/widget/authwidgets/title&bodyauth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:responsive_framework/responsive_framework.dart';

class Login extends StatelessWidget {
  // final controller = Get.put(loginctrilimp());

  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(loginctrilimp());
    final screenWidth = MediaQuery.of(context).size.width;
    final isTablet = ResponsiveBreakpoints.of(context).isTablet;
    final isphone = ResponsiveBreakpoints.of(context).isPhone;
    final isdesktop = ResponsiveBreakpoints.of(context).isDesktop;
    return GetBuilder<loginctrilimp>(
      builder: (controller) => Scaffold(
        appBar: Appbarauth(bartitle: 'login'),

        // ✅ WillPopScope بدل PopScope
        body: WillPopScope(
          onWillPop: alertExist,
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: isTablet
                  ? MediaQuery.sizeOf(context).width / 8
                  : isphone
                  ? MediaQuery.sizeOf(context).width / 16
                  : isdesktop
                  ? MediaQuery.sizeOf(context).width / 6
                  : MediaQuery.sizeOf(context).width / 8,
            ),
            child: Align(
              child: Form(
                key: controller.formstate,
                child: ListView(
                  children: [
                    Logo(),
                    Title_body_auth(title: 'logintitle', body: 'loginbody'),
                    SizedBox(height: 20),

                    Costombutton(
                      Textbutton: 'Entrar com Google'.tr,
                      onpress: () async {
                        await controller.signInWithGoogle();
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
