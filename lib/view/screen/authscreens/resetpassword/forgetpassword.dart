import 'package:petlover_marechal/controller/resetpasswordctrls/forgetpasswordctrl.dart';
import 'package:petlover_marechal/core/functions/ValidtionInput.dart';
import 'package:petlover_marechal/view/widget/authwidgets/COSTUMBUTTON.dart';
import 'package:petlover_marechal/view/widget/authwidgets/TextField.dart';
import 'package:petlover_marechal/view/widget/authwidgets/appbar.dart';
import 'package:petlover_marechal/view/widget/authwidgets/logo.dart';
import 'package:petlover_marechal/view/widget/authwidgets/title&bodyauth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

// ignore: use_key_in_widget_constructors
class Forgetpassword extends StatelessWidget {
  final controller = Get.put(Forgetpasswordctrilimp());

  @override
  Widget build(BuildContext context) {
    return GetBuilder<Forgetpasswordctrilimp>(
      //init: Forgetpasswordctrilimp(), // ← هنا بيتم حقن الكنترولر بشكل آمن
      builder: (controller) => Scaffold(
        appBar: Appbarauth(
          bartitle: '',
          //'forgetpasswordappbartitle'.tr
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
                  title: 'forgetpasswordtitle',
                  body: 'forgetpasswordbody',
                ),

                AuthTextField(
                  onvalid: (val) => validInput(val!, 5, 50, 'email'),
                  textControler: controller.emailctrl,
                  Labeltext: 'EMAIL',
                  labelIcon: Icon(Icons.email_outlined, color: Colors.white),
                  oboscureText: false,
                  prefixWidget: Text(''),
                  textInputType: TextInputType.emailAddress,
                ),
                SizedBox(height: 10,),
                Costombutton(
                  Textbutton: 'forgetpasswordtextbutton'.tr,
                  onpress: () {
                    print('hello for the buttom');
                    controller.sendcode();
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
