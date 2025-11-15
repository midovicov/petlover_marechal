import 'package:petlover_marechal/controller/dashobardctrls/typedashboardctrl.dart';
import 'package:petlover_marechal/core/constant/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Typedashboard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final Typedashboardimp controller = Get.put(Typedashboardimp());

    return Scaffold(
      body: SafeArea(
        child: Container(
          height: MediaQuery.of(context).size.height,
          child: Column(
            children: [
              // كونتينز اضافة العناصر
              Container(
                width: Get.width,
                height: 200,
                child: Card(
                  elevation: 5,
                  color: Coloronboarding.onbordorangedeep,
                  child: Column(
                    children: [
                      Expanded(
                        flex: 3,
                        child: Row(
                          children: [
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: TextField(
                                  controller: controller.typenamectrl,
                                  decoration: InputDecoration(
                                    hintText: 'type name...',
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            GetBuilder<Typedashboardimp>(
                              builder: (mycontroller) {
                                return Expanded(
                                  child: InkWell(
                                    onTap: mycontroller.pickImage,
                                    child: Container(
                                      height: 150,
                                      child: mycontroller.imageBytes == null
                                          ? Image.asset(
                                              'assets/images/logo.png',
                                              fit: BoxFit.contain,
                                            )
                                          : Image.memory(
                                              mycontroller.imageBytes!,
                                              fit: BoxFit.contain,
                                            ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        flex: 1,
                        child: Container(
                          width: Get.width,
                          child: ElevatedButton(
                            onPressed: () {
                              controller.OnAdd();
                            },
                            child: Text('done'),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 10),
              Column(
                children: [
                  SizedBox(
                    height: Get.width / 4,
                    child:
                    Obx(() {
                      return controller.typeList.isNotEmpty
                          ? ListView.builder(
                        itemCount: controller.typeList.length,
                        scrollDirection: Axis.horizontal,
                        shrinkWrap: true,
                        itemBuilder: (context, i) {
                          return InkWell(
                            onTap: (){
                              Get.snackbar('removar o pedido?', 'vc quer removar o pedido?',messageText: Row(
                                children: [
                                  ElevatedButton(onPressed: (){
                                    final String docid = controller.typeList[i].id;
                                    controller.onDeletetype(docid);

                                  }, child: Text('SIM')),
                                  SizedBox(width: 5,),
                                  ElevatedButton(onPressed: (){
                                    Get.back();
                                  }, child: Text('Não')),

                                ],
                              ));


                            },
                            child: Container(
                              width: 100,

                              padding: const EdgeInsets.all(5.0),
                              child: Column(
                                children: [
                                  Expanded(

                                    child: Container(


                                      child: Image.network(
                                        controller.typeList[i].image,
                                        fit: BoxFit.fill,
                                        errorBuilder: (context, error, stackTrace) {
                                          return Icon(
                                            Icons.broken_image,
                                            size: 40,
                                            color: Colors.grey,
                                          );
                                        },
                                      ),
                                      width: 200,
                                    ),
                                    flex: 3,
                                  ),
                                  Expanded(
                                    flex:1,
                                    child: Container(
                                      alignment: Alignment.bottomCenter,
                                      color: Coloronboarding.onbordorangedeep,
                                      child: Text(controller.typeList[i].name),
                                    ),
                                  ),

                                ],
                              ),
                            ),
                          );
                        },
                      )
                          : Center(child: Text('no data'));
                    }),
                  ),
                  Container(
                    child: Container(
                      width: MediaQuery.of(context).size.width / 2,
                      child: ElevatedButton(
                        onPressed: () {
                          Get.back();
                        },
                        child: Text('back'),
                      ),
                    ),
                  ),
                ]



              ),

            ],
          ),
        ),
      ),
    );
  }
}
