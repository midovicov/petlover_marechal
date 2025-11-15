import 'package:petlover_marechal/core/constant/colors.dart';
import 'package:petlover_marechal/core/constant/routes.dart';
import 'package:petlover_marechal/core/localization/localeController.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

class Languagescreen extends StatelessWidget {
  const Languagescreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'chooselang'.tr,
              style: TextStyle(
                color: Coloronboarding.onbordorangedeep,
                fontWeight: FontWeight.w900,
                fontSize: 18,
              ),
            ),
            SizedBox(height: 20),
            LangButton(
              thelang: 'A LÍNGUA PORTUGUESA',
              langcode: 'pt',
              flagicon: 'pt',
              flagsize: 24,
            ),
            SizedBox(height: 5),
            LangButton(
              thelang: 'اللغة العربية',
              langcode: 'ar',
              flagicon: 'eg',
              flagsize: 24,
            ),
          ],
        ),
      ),
    );
  }
}

//------------------------ LangButton widget --------------------------
class LangButton extends GetView<Localecontroller> {
  final String langcode;
  final String thelang;
  final String flagicon;
  final double flagsize;
  const LangButton({
    super.key,
    required this.thelang,
    required this.langcode,
    required this.flagicon,
    required this.flagsize,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Coloronboarding.onbordorangedeep,
      width: MediaQuery.sizeOf(context).width * 0.75,

      child: MaterialButton(
        minWidth: 100,
        onPressed: () async {
          controller.changelocal(langcode);
          await Get.toNamed(Routs.onboarding);
        },
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                thelang,
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SvgPicture.asset(
              'icons/flags/svg/$flagicon.svg',
              package: 'country_icons',
              width: flagsize,
              height: 24,
            ),
          ],
        ),
      ),
    );
  }
}
