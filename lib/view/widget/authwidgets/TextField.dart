import 'dart:ui';

import 'package:petlover_marechal/core/constant/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AuthTextField extends StatelessWidget {
  final bool oboscureText;
  final Icon labelIcon;
  final String Labeltext;
  final Widget prefixWidget;
  final TextInputType textInputType;
  final TextEditingController? textControler;
  final String? Function(String?) onvalid;
  @override
  //final Widget prefixWidget;
  // final TextInputType;
  const AuthTextField({
    super.key,
    required this.onvalid,
    required this.oboscureText,
    required this.labelIcon,
    required this.Labeltext,
    required this.prefixWidget,
    required this.textInputType,
    required this.textControler,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: onvalid,
      controller: textControler,
      obscureText: oboscureText, //متغير
      decoration: InputDecoration(
        floatingLabelAlignment: FloatingLabelAlignment.center,
        label: Container(
          margin: EdgeInsets.symmetric(horizontal: 7),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              labelIcon,
              const SizedBox(width: 5),
              Text(Labeltext.tr), // متغير
            ],
          ),
        ),
        labelStyle: const TextStyle(color: Colors.white),
        floatingLabelBehavior: FloatingLabelBehavior.always,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(
            color: Coloronboarding.onbordorange,
            width: 1.5,
            strokeAlign: 10,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(
            color: Coloronboarding.onbordorangedeep,
            width: 3,
            strokeAlign: 10,
          ),
        ),
        prefix: prefixWidget,
        isDense: true,
      ),

      keyboardType: textInputType, // متغير
      textDirection: TextDirection.ltr,
      maxLines: 1,
    );
  }


}
