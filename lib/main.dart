
import 'package:petlover_marechal/AppRouts.dart';
import 'package:petlover_marechal/controller/UIctrls/ItemsCarCTRL.dart';
import 'package:petlover_marechal/controller/UIctrls/UserComparsCtrl.dart';
import 'package:petlover_marechal/floatactionbutton-app-dashboard/appwarper.dart';
import 'package:petlover_marechal/floatactionbutton-app-dashboard/appwraperctrl.dart';
import 'package:petlover_marechal/controller/loginctrl.dart';
import 'package:petlover_marechal/core/constant/colors.dart';
import 'package:petlover_marechal/core/localization/AppTranslation.dart';
import 'package:petlover_marechal/core/localization/localeController.dart';
import 'package:petlover_marechal/core/services/AppServices.dart';
import 'package:petlover_marechal/firebase_options.dart';
import 'package:petlover_marechal/view/screen/HomePage.dart';
import 'package:petlover_marechal/view/screen/UIsection/Entrega.dart';
import 'package:petlover_marechal/view/screen/authscreens/VerficationSignUp.dart';
import 'package:petlover_marechal/view/screen/authscreens/login.dart';
import 'package:petlover_marechal/view/screen/dashboard/dashboard.dart';
import 'package:petlover_marechal/view/screen/languagescreen.dart';
import 'package:petlover_marechal/view/screen/onboarding.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:firebase_core/firebase_core.dart';

// استورد المكتبة الجديدة
import 'package:responsive_framework/responsive_framework.dart';

import 'controller/dashobardctrls/OFFERCTRL.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  await initialservices();
  final appServices = Get.find<AppServices>();
  final isVerified = appServices.sharedPreferences.getBool('verfied') ?? false;
  final bool signin = appServices.sharedPreferences.getBool('signin') ?? false;

  Get.put(AppWraperctrlimp());
  Get.put(ItemCarImp());
  Get.put(Offerimp(), permanent: true);
  //Get.put(UsercomprasIMP());
  final loginCtrl = Get.put(loginctrilimp());

  runApp(MyApp(isVerified: isVerified, signin: signin));
}

class MyApp extends StatelessWidget {
  final bool isVerified;
  final bool signin;

  MyApp({super.key, required this.isVerified, required this.signin});

  @override
  Widget build(BuildContext context) {
    Localecontroller controller = Get.put(Localecontroller());
    final appservice = Get.find<AppServices>();
    bool onboarder =
        appservice.sharedPreferences.getBool('seenonboarding') ?? false;

    return GetMaterialApp(
      color: Coloronboarding.onbordorange,
      fallbackLocale: const Locale('pt'),
      debugShowCheckedModeBanner: false,
      locale: controller.languagelocal,

      translations: Aparranslations(),
      title: 'PetLover',
      theme: controller.appTheme,
      home: onboarder == false
          ? Onboarding()
          : isVerified == true
          ? Verficationsignup()
          : signin == true
          ? Homepage()
          : Login(),
      getPages: appRouts,

      // التعديل هنا حسب التحديث الجديد:
      builder: (context, child) {
        return ResponsiveBreakpoints.builder(
          child: AppWrapper(xhild: child ?? const SizedBox()),
          breakpoints: const [
            Breakpoint(start: 0, end: 450, name: PHONE),

            Breakpoint(start: 451, end: 600, name: MOBILE),
            Breakpoint(start: 601, end: 800, name: TABLET),
            Breakpoint(start: 801, end: 1920, name: DESKTOP),
            Breakpoint(start: 1921, end: double.infinity, name: '4K'),
          ],
        );
      },
    );
  }
}
