import 'package:petlover_marechal/controller/dashobardctrls/SubCategoriesctrl.dart';
import 'package:petlover_marechal/core/constant/colors.dart';
import 'package:petlover_marechal/view/screen/onboarding.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_framework/responsive_framework.dart';

import '../../../../controller/dashobardctrls/categoriesdashactrl.dart';

class Subcategories extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isTablet = ResponsiveBreakpoints.of(context).isTablet;
    final isphone = ResponsiveBreakpoints.of(context).isPhone;
    final isdesktop = ResponsiveBreakpoints.of(context).isDesktop;
    final categoryController = Get.put(Categoriesdashimp());
    Get.put(SubCategoriesimp());

    return GetBuilder <SubCategoriesimp>(
      builder: (Controller)=> Scaffold(
        appBar: AppBar(title: Text("Subcategories")),
        body:
          SingleChildScrollView(
            padding: EdgeInsets.all(10),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(child: Column(
                      children: [
                        TextField(
                          controller: Controller.subcategoryctrl,
                          maxLines: 1,
                          decoration: InputDecoration(
                            hintText: 'SubCategory'.tr,
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(20),
                            borderSide: BorderSide(width: 2, color: Colors.amber)
                            )
      
                          ),
                        ),
                        SizedBox(height: 5,),
                        TextField(
                          controller: Controller.categoryctrl,
                          maxLines: 1,
                          decoration: InputDecoration(
                              hintText: 'Category'.tr,
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(20),
                                  borderSide: BorderSide(width: 2, color: Colors.amber)
                              )
      
                          ),
                        ),
                      ],
                    )),
                    SizedBox(width: 10,),
                    Expanded(child: InkWell(
                      onTap: Controller.pickImage,
                      child: Container(
                        decoration: BoxDecoration(
                          image:DecorationImage(image:Controller.imageBytes==null||Controller.imageBytes==''? AssetImage('assets/images/logo.png')
                              :MemoryImage(Controller.imageBytes!,scale:1.2),fit: BoxFit.fill),
                            color: Colors.orange,
                          shape: BoxShape.circle,

                        ),
                        width: MediaQuery.of(context).size.width/2,
                        height: MediaQuery.of(context).size.width/2,



                      ),
                    )),
                  ],
                ),
                SizedBox(height: 10,),
                SizedBox(
                  height: 90,
                  child: Obx(() => ListView.builder(
                    scrollDirection: Axis.horizontal,
                      itemCount: categoryController.catgeorieslist.length,
                      itemBuilder:(context,i)
      
                      {
                        return InkWell(
                          onTap: (){

                            Controller.ontap(categoryController.catgeorieslist[i].name);
                            Controller.update();
                          },
                          child: Container(
                            margin: EdgeInsets.all(5),
                            width: 90,
                            height: 90,
                            decoration: BoxDecoration(
                              border: BoxBorder.all(color: Controller.selectcategoryname.value==categoryController.catgeorieslist[i].name? Coloronboarding.onbordteal:Coloronboarding.onbordorangedeep,width: 2),
                              color:Controller.selectcategoryname.value==categoryController.catgeorieslist[i].name?Coloronboarding.onbordorangedeep: Coloronboarding.onbordteal,
                              borderRadius: BorderRadius.circular(100),
                              image: DecorationImage(image: NetworkImage(categoryController.catgeorieslist[i].image))
                            ),
                          ),
                        );
      
                      }
                      ),
                  ),
                ),
                SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(onPressed: (){
                    Controller.OnAdd();
                  }, child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.add_circle_rounded),
                      SizedBox(width: 5,),
                      Text('Add New SubCategory'.tr,),
                    ],
                  )
                  ),
                ),
                SizedBox(height: 10),
                SizedBox(
                  height: 90,
                  child: Obx(() => ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: Controller.subList.length,
                      itemBuilder:(context,i)

                      {
                        return InkWell(
                          onLongPress:() {
                            final String docid = Controller.subList[i].subcatid;
                            Get.snackbar('removar o pedido?', 'vc quer removar o pedido?',messageText:
                            Row(
                                children: [
                                  ElevatedButton(
                                      onPressed: (){
                                        Controller.onDelteitem(docid);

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

                            margin: EdgeInsets.all(5),
                            width: 90,
                            height: 90,
                            decoration: BoxDecoration(
                                border: BoxBorder.all(color: Coloronboarding.onbordorangedeep,width: 2),
                                color: Coloronboarding.onbordteal,
                                borderRadius: BorderRadius.circular(100),
                                image: DecorationImage(image: NetworkImage(Controller.subList[i].subcatimg))
                            ),
                          ),
                        );

                      }
                  ),
                  ),
                ),
                
              ],
            ),
          )

      ),
    );
  }
}
