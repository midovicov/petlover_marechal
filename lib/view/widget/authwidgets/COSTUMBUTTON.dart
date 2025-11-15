import 'package:petlover_marechal/core/constant/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class Costombutton extends StatelessWidget {
  final String Textbutton;
  final VoidCallback onpress;
  const Costombutton({
    super.key,
    required this.Textbutton,
    required this.onpress(),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(20)),
      child: MaterialButton(
        elevation: 3.0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(20),
        ),

        onPressed: onpress,

        color: AppColor.appgray,
        child: Text(
          Textbutton, //متغير
          style: TextStyle(
            color: Coloronboarding.onbordorangedeep,
            fontSize: 18,
            fontWeight: FontWeight.w900,
          ),
        ),
      ),
    );
  }
}
