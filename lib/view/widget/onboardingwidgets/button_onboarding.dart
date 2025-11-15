import 'package:petlover_marechal/controller/Onboardingctrl.dart';
import 'package:petlover_marechal/core/services/AppServices.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';

class button_onboarding extends StatelessWidget {
  const button_onboarding({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<onboardingctrlimp>(
      builder: (controller) => SizedBox(
        width:controller.currentPage == 3? MediaQuery.of(context).size.width / 2:MediaQuery.of(context).size.width / 4,
        child: MaterialButton(
          onPressed: () {
            controller.next();
          },
          color: Colors.deepOrangeAccent,
          child: controller.currentPage == 3
              ? Text('Comece agora')
              : Text('Próximo'),
        ),
      ),
    );
  }
}
