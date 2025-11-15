import 'package:petlover_marechal/core/constant/Apptheme.dart';
import 'package:petlover_marechal/core/services/AppServices.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class Localecontroller extends GetxController {
  Locale? languagelocal;
  AppServices appServices = Get.find();
  ThemeData appTheme = PortugesTheme;

  void changelocal(langCode) {
    Locale locale = Locale(langCode);
    appServices.sharedPreferences.setString('APP_LangCode', langCode);
    appTheme = langCode == 'ar' ? ArabicTheme : PortugesTheme;
    Get.changeTheme(appTheme);

    Get.updateLocale(locale);
  }

  @override
  void onInit() {
    String? langCodeofSP = appServices.sharedPreferences.getString(
      'APP_LangCode',
    );
    if (langCodeofSP == 'ar') {
      languagelocal = Locale('ar');
      appTheme = ArabicTheme;
    } else if (langCodeofSP == 'pt') {
      languagelocal = Locale('pt');
      appTheme = PortugesTheme;
    } else {
      languagelocal = languagelocal = Locale('pt');
      appTheme = PortugesTheme;
    }
    super.onInit();
  }
}
