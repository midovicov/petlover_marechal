import 'package:petlover_marechal/controller/resetpasswordctrls/verficationpasswordctrl.dart';
import 'package:petlover_marechal/core/constant/colors.dart';
import 'package:petlover_marechal/view/widget/authwidgets/appbar.dart';
import 'package:petlover_marechal/view/widget/authwidgets/logo.dart';
import 'package:petlover_marechal/view/widget/authwidgets/title&bodyauth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:get/get.dart';

// ignore: use_key_in_widget_constructors
class Verificationpassword extends StatelessWidget {
  final controller = Get.put(Verificationpasswordctrilimp());

  @override
  Widget build(BuildContext context) {
    return GetBuilder<Verificationpasswordctrilimp>(
      builder: (controller) => Scaffold(
        appBar: Appbarauth(
          bartitle: '',

          //'verficationcodeappbartitle'.tr
        ),

        body: Container(
          padding: EdgeInsets.symmetric(
            horizontal: MediaQuery.sizeOf(context).width / 8,
          ),
          child: Align(
            child: ListView(
              children: [
                Container(child: Logo()),
                Title_body_auth(
                  title: 'verficationcodetitle',
                  body: 'verficationcodebody',
                ),

                OtpTextField(
                  autoFocus: true,
                  focusedBorderColor: Colors.deepOrangeAccent,
                  cursorColor: Coloronboarding.onbordorangedeep,
                  enabledBorderColor: Coloronboarding.onbordorange,
                  borderRadius: BorderRadius.circular(15),
                  keyboardType: TextInputType.number,
                  numberOfFields: 5,
                  borderColor: Coloronboarding.onbordorange,
                  //set to true to show as box or false to show as dash
                  showFieldAsBox: true,
                  //runs when a code is typed in
                  onCodeChanged: (String code) {
                    //handle validation or checks here
                  },
                  //runs when every textfield is filled
                  onSubmit: (String verificationCode) {
                    controller.verficate();
                  }, // end onSubmit
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
