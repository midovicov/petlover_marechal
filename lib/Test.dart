import 'package:petlover_marechal/AppRouts.dart';
import 'package:petlover_marechal/floatactionbutton-app-dashboard/appwraperctrl.dart';
import 'package:petlover_marechal/controller/loginctrl.dart';
import 'package:petlover_marechal/core/constant/colors.dart';
import 'package:petlover_marechal/core/localization/AppTranslation.dart';
import 'package:petlover_marechal/core/localization/localeController.dart';
import 'package:petlover_marechal/core/services/AppServices.dart';
import 'package:petlover_marechal/firebase_options.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:device_preview/device_preview.dart';
import 'package:petlover_marechal/view/screen/authscreens/VerficationSignUp.dart';
import 'package:petlover_marechal/view/screen/languagescreen.dart';
import 'package:responsive_framework/responsive_framework.dart';

import 'controller/dashobardctrls/OFFERCTRL.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  await initialservices();
  Get.put(AppWraperctrlimp());
  Get.put(Offerimp(), permanent: true);

  final appServices = Get.find<AppServices>();
  final isVerified = appServices.sharedPreferences.getBool('verfied') ?? false;

  runApp(
    DevicePreview(
      enabled: true, // فعل Device Preview أثناء التطوير، غيّر لـ false للإغلاق
      builder: (context) => MyApp(isVerified: isVerified),
    ),
  );
}

class MyApp extends StatelessWidget {
  final bool isVerified;
  final loginctrilimp loginCtrl = Get.put(loginctrilimp());

  MyApp({super.key, required this.isVerified});

  @override
  Widget build(BuildContext context) {
    Localecontroller controller = Get.put(Localecontroller());

    return GetMaterialApp(
      useInheritedMediaQuery: true, // ضروري لـ DevicePreview
      locale: DevicePreview.locale(context), // ياخد locale من DevicePreview
      builder: (context, child) => DevicePreview.appBuilder(
        context,
        ResponsiveBreakpoints.builder(
          child: child!,
          breakpoints: const [
            Breakpoint(start: 0, end: 450, name: PHONE),

            Breakpoint(start: 451, end: 600, name: MOBILE),
            Breakpoint(start: 601, end: 800, name: TABLET),
            Breakpoint(start: 801, end: 1920, name: DESKTOP),
            Breakpoint(start: 1921, end: double.infinity, name: '4K'),
          ],
        ),
      ),
      color: Coloronboarding.onbordorange,
      fallbackLocale: const Locale('pt'),
      debugShowCheckedModeBanner: false,
      // locale: controller.languagelocal,
      translations: Aparranslations(),
      title: 'PetLover',
      theme: controller.appTheme,
      home: isVerified ? Verficationsignup() : const Languagescreen(),
      getPages: appRouts,
    );
  }
}
