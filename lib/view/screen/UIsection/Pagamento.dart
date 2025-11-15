import 'package:petlover_marechal/controller/UIctrls/Pagamentoctrl.dart';
import 'package:petlover_marechal/core/constant/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:responsive_framework/responsive_framework.dart';


class Pagamento extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final controller = Get.put(Pagamentoimp());
    return Scaffold(
      body: Container(
        child: Column(
          children: [
            Expanded(
              flex: 2,
              child: WebViewWidget(controller: controller.webcontroller),
            ),
            Expanded(child: Container(color: AppColor.appgray)),
          ],
        ),
      ),
    );
  }
}
