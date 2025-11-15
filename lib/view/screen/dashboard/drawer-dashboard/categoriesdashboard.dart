import 'package:petlover_marechal/controller/dashobardctrls/categoriesdashactrl.dart';
import 'package:petlover_marechal/core/constant/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Categoriesdashboard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final Categoriesdashimp controller = Get.put(Categoriesdashimp());

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Container(
              width: Get.width,
              height: 200,
              child: GetBuilder<Categoriesdashimp>(
                builder: (controller) => Card(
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
                                  controller: controller.categorynamectrl,
                                  decoration: InputDecoration(
                                    hintText: 'category name...',
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Expanded(
                              child: InkWell(
                                onTap: controller.pickImage,
                                child: Container(
                                  height: 150,
                                  child: controller.imageBytes == null
                                      ? Image.asset(
                                          'assets/images/logo.png',
                                          fit: BoxFit.contain,
                                        )
                                      : Image.memory(
                                          controller.imageBytes!,
                                          fit: BoxFit.contain,
                                        ),
                                ),
                              ),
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
            ),
            SizedBox(height: 10),

            Obx(() {
              return controller.catgeorieslist.isNotEmpty
                  ? GridView.builder(
                      padding: EdgeInsets.all(15),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                      ),
                      itemBuilder: (context, i) => InkWell(
                        onTap: ()
                        {
                          Get.snackbar('removar o pedido?', 'vc quer removar o pedido?',messageText:
                          Row(
                              children: [
                              ElevatedButton(
                              onPressed: (){
                                        final String docid = controller.catgeorieslist[i].id;
                                          controller.onDeleteCategory(docid);
                          }, child: Text('SIM')),

                          SizedBox(width: 5,),

                          ElevatedButton(onPressed: (){
                          Get.back();
                          }, child: Text('Não')
                          )
                          ]
                          )
                          );


                        },

                        child: Container(
                          height: 50,
                          width: 50,
                          child: Image.network(
                            controller.catgeorieslist[i].image,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                      shrinkWrap: true,
                      itemCount: controller.catgeorieslist.length,
                      // physics: NeverScrollableScrollPhysics(),
                    )
                  : Center(child: Text('no data'));
            }),
          ],
        ),
      ),
    );
  }
}
