import 'package:petlover_marechal/data/model/sigupmodel.dart';
import 'package:flutter/material.dart';
import 'package:get/utils.dart';

List<Signupmodel> SignupList = [
  Signupmodel(
    labeltext1: 'username'.tr,
    labelicon1: Icon(Icons.person, color: Colors.white),
    obscuretext1: false,
    prefixwidget1: Text(''),
    textInputType1: TextInputType.name,
    labeltext2: 'EMAIL'.tr,
    labelicon2: Icon(Icons.email_outlined, color: Colors.white),
    obscuretext2: false,
    prefixwidget2: Text(''),
    textInputType2: TextInputType.emailAddress,
  ),
  Signupmodel(
    labeltext1: 'PASSWORD'.tr,
    labelicon1: Icon(Icons.lock_outline, color: Colors.white),
    obscuretext1: false,
    prefixwidget1: Text(''),
    textInputType1: TextInputType.text,
    labeltext2: 'CPASSWORD'.tr,
    labelicon2: Icon(Icons.lock_outline, color: Colors.white),
    obscuretext2: false,
    prefixwidget2: Text(''),
    textInputType2: TextInputType.text,
  ),
];
