import 'package:petlover_marechal/core/constant/colors.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class Title_body_auth extends StatelessWidget {
  final String title;
  final String body;
  const Title_body_auth({required this.title, required this.body, super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          title.tr, //متغير
          style: TextStyle(fontSize: 54, color: AppColor.appgray),
          textAlign: TextAlign.center,
        ),
        SizedBox(height: 25),
        Text(
          body.tr,
          textAlign: TextAlign.center,
          style: TextStyle(color: AppColor.appgray),
        ), // متغير
        SizedBox(height: 30),
      ],
    );
  }
}
