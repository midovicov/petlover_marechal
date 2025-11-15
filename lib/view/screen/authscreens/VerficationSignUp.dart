import 'package:petlover_marechal/controller/Signupctrl.dart';
import 'package:petlover_marechal/view/widget/authwidgets/appbar.dart';
import 'package:petlover_marechal/view/widget/authwidgets/logo.dart';
import 'package:petlover_marechal/view/widget/authwidgets/title&bodyauth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_framework/responsive_framework.dart';

class Verficationsignup extends StatelessWidget {
  final controller = Get.put(Signupctrlimp());

  Verficationsignup({super.key});
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isTablet = ResponsiveBreakpoints.of(context).isTablet;
    final isphone = ResponsiveBreakpoints.of(context).isPhone;
    final isdesktop = ResponsiveBreakpoints.of(context).isDesktop;
    return GetBuilder<Signupctrlimp>(
      builder: (controller) => Scaffold(
        appBar: Appbarauth(
          bartitle: '',
          //'verficationcodeappbartitle'.tr
        ),

        body: Container(
          padding: EdgeInsets.symmetric(
            horizontal:isTablet? MediaQuery.sizeOf(context).width / 8:isphone?MediaQuery.sizeOf(context).width / 16:isdesktop?MediaQuery.sizeOf(context).width / 6:MediaQuery.sizeOf(context).width / 8,
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(child: Logo()),
                Title_body_auth(
                  title: 'verficationcodetitle',
                  body: 'verficationcodebody',
                ),
                SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () {
                    controller.OnVerification();
                  },
                  child: controller.loading
                      ? CircularProgressIndicator()
                      : Text('Já confirmei minha conta'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
