import 'package:petlover_marechal/core/constant/colors.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class SectionsTitles extends StatelessWidget {
  final String title;
  const SectionsTitles({super.key, required this.title});
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Container(
      alignment: Alignment.center,

      width: Get.width,
      margin: EdgeInsets.all(15),
      color: Coloronboarding.onbordorangedeep,
      child: Text(title, style: TextStyle(color: AppColor.appgray)),
    );
  }
}
