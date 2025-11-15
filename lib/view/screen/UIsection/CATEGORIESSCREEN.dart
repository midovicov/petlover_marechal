import 'package:cached_network_image/cached_network_image.dart';
import 'package:petlover_marechal/core/constant/colors.dart';
import 'package:petlover_marechal/core/constant/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../controller/UIctrls/categoriesctrl.dart';
import '../../../controller/UIctrls/typectrl.dart';
import '../../widget/UI widgets/crousel.dart';

class Categoriesscreen extends StatelessWidget {
  const Categoriesscreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isTablet = ResponsiveBreakpoints.of(context).isTablet;
    final isDesktop = ResponsiveBreakpoints.of(context).isDesktop;
    Get.put(Categories_UI_imp());
    return GetBuilder<Categories_UI_imp>(
      init: Get.find<Categories_UI_imp>(),
      builder: (controller) =>  Scaffold(
        body: Skeletonizer(
          enabled: controller.loading,
          enableSwitchAnimation: true,
          containersColor: AppColor.appgray,
          effect: ShimmerEffect(
            duration:const Duration(milliseconds: 200),
            baseColor: AppColor.appteal,
            highlightColor: AppColor.appgray,
            begin:const AlignmentGeometry.directional(0, 0),
            end: const AlignmentGeometry.directional(10, 10),),


          child: SafeArea(
            child: SingleChildScrollView(

                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                     Row(
                       children: [
                         Container(
                           child: IconButton(onPressed: (){
                             Get.offAllNamed(Routs.homepage);
                           }, icon: Icon(Icons.arrow_back)),
                           decoration: BoxDecoration(
                             color: AppColor.appblue,
                             shape: BoxShape.circle,
                             
                           ),
                         ),
                         const    SizedBox( width: 5,),
                         Expanded(
                              child: ConstrainedBox(
                                constraints: const BoxConstraints(maxWidth: 500),
                                child: TextField(
                                  onChanged:(value){
                                    controller.onSearch(value);
                                  } ,
                                  decoration: InputDecoration(

                                    contentPadding: const EdgeInsets.symmetric(
                                      horizontal: 16,
                                      vertical: 12,
                                    ),
                                    suffixIcon:const Icon(
                                      Icons.search,
                                      color: AppColor.appblue,
                                    ),
                                    hintText: 'o que seu pet precisa ?',
                                    filled: true,
                                    fillColor: Coloronboarding.onbordorangedeep,
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                      borderSide: BorderSide.none,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                       ],
                     ),

                    // Banner
                    const SizedBox(height: 10),
                    Container(
                        decoration: BoxDecoration(
                          color: AppColor.appgray,

                          borderRadius: BorderRadius.circular(25),
                        ),
                        width:MediaQuery.sizeOf(context).width ,
                        height: MediaQuery.sizeOf(context).height/4,
                        child: Cerouselwidget()),

                    const SizedBox(height: 20),



                    Align(
                      alignment: Alignment.center,
                      child: SizedBox(

                        height: 90,
                        child: Obx(() => ListView.builder(

                            scrollDirection: Axis.horizontal,
                            itemCount: controller.subList.length,
                            itemBuilder:(context,i)

                            {
                              return InkWell(
                                onTap:() {
                                  return


                                      controller.filtercategories(controller.subList[i].subcatname);

                                                            },


                                child: Container(

                                  margin: const EdgeInsets.all(5),
                                  width: 90,
                                  height: 90,
                                  decoration: BoxDecoration(
                                      border: BoxBorder.all(color:controller.subcategorychose==controller.subList[i].subcatname?Coloronboarding.onbordteal :Coloronboarding.onbordorangedeep,width: 2),
                                      color:controller.subcategorychose==controller.subList[i].subcatname?Coloronboarding.onbordorangedeep: Coloronboarding.onbordteal,
                                      borderRadius: BorderRadius.circular(100),
                                      image: DecorationImage(image:CachedNetworkImageProvider(
                                     controller.subList[i].subcatimg
                                      )
                                      )
                                  ),
                                ),
                              );

                            }
                        ),
                        ),
                      ),
                    ),

                    // GridView
                    const  SizedBox(height: 10,),
                    Obx(
                          () {

                        return
                          GridView.builder(

                            itemCount: controller.item.length,
                            shrinkWrap: true,
                            physics:  NeverScrollableScrollPhysics(),
                            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: isDesktop
                                  ? 4
                                  : isTablet
                                  ? 3
                                  : 2,
                              crossAxisSpacing: 16,
                              mainAxisSpacing: 16,
                              childAspectRatio: 0.6,
                            ),
                            itemBuilder: (context, i) {

                              return InkWell(
                                onTap: ()=>Get.toNamed(Routs.details_item,arguments:controller.item[i].productID),
                                child: Card(
                                  elevation: 3,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(8),
                                    child: Column(
                                      children: [
                                        Text(
                                          '${controller.item[i].productname}',
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          textAlign: TextAlign.center,
                                        ),
                                        const SizedBox(height: 8),
                                        Expanded(
                                          child: Container(
                                              decoration: BoxDecoration(
                                                color: AppColor.appteal.withOpacity(0.1),
                                                borderRadius: BorderRadius.circular(8),
                                              ),
                                              child:controller.item[i].image!=''||controller.item[i].image.isNotEmpty?
                                              CachedNetworkImage(
                                                imageUrl: controller.item[i].image,
                                                placeholder: (context, url) => Skeletonizer(
                                                  enabled: true,
                                                  child: SizedBox(),

                                                ),
                                                errorWidget: (context, url, error) => Icon(Icons.error),
                                                fit: BoxFit.contain,

                                              ):Image.asset('assets/images/logo.png')
                                          ),
                                        ),
                                        const SizedBox(height: 8),
                                        Text(
                                          'R\$ ${controller.item[i].productprice}/${controller.item[i].procutcount}',
                                          style: const TextStyle(fontSize: 10),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            },
                          );
                      },
                    ),
                  ],
                ),
              ),
          ),
        ),
        )
      );

  }
}
