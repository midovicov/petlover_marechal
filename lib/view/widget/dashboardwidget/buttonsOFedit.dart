import 'package:petlover_marechal/core/constant/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

import '../../../core/constant/Apptheme.dart';

class ButtonOfEdit extends StatelessWidget {
  final Function? ontap;
  final bool isbool;
  final String buttonlabel;
  const ButtonOfEdit({
    super.key,
    required this.ontap,
    required this.buttonlabel,
    required this.isbool,
  });
  @override
  Widget build(BuildContext context) {
    return Container(
      child: ElevatedButton(

        style: ButtonStyle(
          textStyle:WidgetStateProperty.all(
            responsivetheme.textTheme.labelSmall,
          ),

          backgroundColor: WidgetStateProperty.all<Color>(
            isbool ? Colors.deepOrangeAccent : AppColor.appgray,
          ),
        ),
        onPressed: () {
          ontap!();
        },
        child: Text(buttonlabel),
      ),
    );
  }
}
