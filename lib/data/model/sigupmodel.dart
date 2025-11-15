import 'package:flutter/widgets.dart';

class Signupmodel {
  final String labeltext1;
  final Icon labelicon1;
  final bool obscuretext1;
  final Widget prefixwidget1;
  final TextInputType textInputType1;

  final String labeltext2;
  final Icon labelicon2;
  final bool obscuretext2;
  final Widget prefixwidget2;
  final TextInputType textInputType2;
  Signupmodel({
    required this.labeltext1,
    required this.labelicon1,
    required this.obscuretext1,
    required this.prefixwidget1,
    required this.textInputType1,
    required this.labeltext2,
    required this.labelicon2,
    required this.obscuretext2,
    required this.prefixwidget2,
    required this.textInputType2,
  });
}
