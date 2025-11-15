import 'dart:io';

import 'package:petlover_marechal/core/constant/colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

Future<bool> alertExist() {
  Get.defaultDialog(
    title: 'Sair do aplicativo',
    middleText: 'Deseja sair do aplicativo?',
    actions: [
      ElevatedButton(
        onPressed: () {
          exit(0);
        },
        style: ButtonStyle(
          backgroundColor: WidgetStatePropertyAll(AppColor.appblue),
        ),
        child: Text('Sim'),
      ),
      ElevatedButton(
        onPressed: () {
          Get.back();
        },
        style: ButtonStyle(
          backgroundColor: WidgetStatePropertyAll(Coloronboarding.onbordored),
        ),
        child: Text('Não', style: TextStyle(color: AppColor.appgray)),
      ),
    ],
  );
  return Future.value(true);
}
