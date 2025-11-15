import 'package:cached_network_image/cached_network_image.dart';
import 'package:petlover_marechal/core/constant/colors.dart';
import 'package:petlover_marechal/core/constant/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../controller/UIctrls/typectrl.dart';
import '../../widget/UI widgets/crousel.dart';

class ShowItems extends StatelessWidget {
  const ShowItems({super.key});

  @override
  Widget build(BuildContext context) {
    final isTablet = ResponsiveBreakpoints.of(context).isTablet;
    final isDesktop = ResponsiveBreakpoints.of(context).isDesktop;
      Get.put(Typesimp());
    return GetBuilder<Typesimp>(
      init: Get.find<Typesimp>(),
      builder: (controller) =>  Skeletonizer(
        enabled: controller.loading,
        enableSwitchAnimation: true,
        containersColor: AppColor.appgray,
        effect: ShimmerEffect(
          duration: Duration(milliseconds: 200),
          baseColor: AppColor.appteal,
          highlightColor: AppColor.appgray,
          begin: const AlignmentGeometry.directional(0, 0),
          end: const AlignmentGeometry.directional(10, 10),),
        child: Scaffold(
          body: SafeArea(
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
                      const  SizedBox(width: 5,),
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



                  // GridView
                  Obx(
                    () {

                      return
                      GridView.builder(

                      itemCount: controller.itemsList.length,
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
                           onTap: ()=>Get.toNamed(Routs.details_item,arguments:controller.itemsList[i].productID),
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
                                    '${controller.itemsList[i].productname}',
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
                                      child:controller.itemsList[i].image!=''||controller.itemsList[i].image.isNotEmpty?
                                      CachedNetworkImage(
                                        imageUrl:  controller.itemsList[i].image,
                                        fit: BoxFit.contain,
                                        progressIndicatorBuilder: (context, url, downloadProgress) =>
                                            Skeletonizer(
                                              enabled: true,
                                              child:const SizedBox(),

                                            ),
                                        errorWidget: (context, url, error) => const Icon(Icons.error),
                                      ):Image.asset('assets/images/logo.png')
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    'R\$ ${controller.itemsList[i].productprice}/${controller.itemsList[i].procutcount}',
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
      ),
    );
  }
}
