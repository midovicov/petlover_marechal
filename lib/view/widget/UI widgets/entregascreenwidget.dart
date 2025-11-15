import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../core/constant/colors.dart';

class DropdownButtonEntrega extends StatelessWidget {

  final List<String> arealist;
  final void Function(String?) onchange;
  final String value;


  DropdownButtonEntrega(
      {required this.arealist, required this.onchange, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        color: AppColor.appgray,
      ),

      child: DropdownButtonFormField<String>

        (
        dropdownColor: AppColor.appteal,

        decoration: InputDecoration(

          //fillColor: AppColor.appblue,
          border: OutlineInputBorder(
            borderSide: BorderSide(color: AppColor.appteal,width: 6,strokeAlign: 2),
            borderRadius: BorderRadius.circular(25),
          ),
        ),
        hint: Text(' Escolha o ponto mais próximo de você'),
        value: value,
        onChanged: onchange,
        items: arealist.map((area) {
          return DropdownMenuItem(
              value: area,
              child: Text(area));
        }).toList(),

      ),
    );
  }
}