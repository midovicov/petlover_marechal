import 'package:petlover_marechal/controller/resetpasswordctrls/resetpasswordctrl.dart';
import 'package:petlover_marechal/data/datasoucre/static/static.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

// ignore: use_key_in_widget_constructors
class resetpassword extends StatelessWidget {
  final controller = Get.lazyPut(() => resetpasswordctrilimp());

  @override
  Widget build(BuildContext context) {
    return GetBuilder<resetpasswordctrilimp>(
      builder: (controller) => Scaffold(
        // 'resetappbartitle'.tr
        body: Padding(
          padding: EdgeInsetsGeometry.all(5),
          child: ListView(
            children: [
              SizedBox(
                height: Get.height / 6,
                child: GridView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),

                  itemCount: dashboardlist.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    //   mainAxisExtent: Get.height / 8,
                    crossAxisCount: 4,
                    crossAxisSpacing: 5,
                    // mainAxisSpacing: 5,
                    childAspectRatio: 1.2,
                  ),
                  itemBuilder: (context, i) {
                    return Container(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Expanded(
                            flex: 3,
                            child: InkWell(
                              onTap: () {
                                print('hello');
                              },
                              child: SizedBox(
                                width: Get.width / 4,
                                height: Get.width / 4,

                                child: Image.asset(
                                  '${dashboardlist[i].Image}',
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Container(
                              width: Get.width / 4,
                              color: Colors.amber,
                              child: Text(
                                '${dashboardlist[i].title}',
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
              Container(
                color: Colors.amber,
                width: double.infinity,
                height: 500,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
