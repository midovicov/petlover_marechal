import 'package:petlover_marechal/core/constant/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Appbarauth extends StatelessWidget implements PreferredSizeWidget {
  final String bartitle;
  const Appbarauth({required this.bartitle, super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Coloronboarding.onbordteal,
      elevation: 0,
      centerTitle: true,
      title: Text(bartitle.tr),
      titleTextStyle: Theme.of(context).textTheme.headlineMedium,
    );
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}
