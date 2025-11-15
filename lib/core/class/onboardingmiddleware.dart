import 'package:petlover_marechal/core/constant/routes.dart';
import 'package:petlover_marechal/core/services/AppServices.dart';
import 'package:flutter/material.dart';
import 'package:get/instance_manager.dart';
import 'package:get/route_manager.dart';

class Onboardingmiddleware extends GetMiddleware {
  @override
  int? get priority => 1;
  AppServices appServices = Get.find();

  @override
  RouteSettings? redirect(String? route) {
    final pref = appServices.sharedPreferences.getBool('seenonboarding');
    if (pref == true) {
      return const RouteSettings(name: Routs.login);
    }
    return null;
  }

  /* Future<GetNavConfig?>  redirectDelegate(GetNavConfig route) async {
    final pref = await SharedPreferences.getInstance();
    bool seen = pref.getBool('seenonboarding') ?? false;
    if (seen) {
      return GetNavConfig.fromRoute(Routs.login);
    }
    return null;
    //( Routs.login)
  }
  */
}
