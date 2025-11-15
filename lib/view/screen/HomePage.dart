import 'package:cached_network_image/cached_network_image.dart';
import 'package:petlover_marechal/controller/UIctrls/UserComparsCtrl.dart';
import 'package:petlover_marechal/controller/loginctrl.dart';
import 'package:petlover_marechal/core/localization/localeController.dart';
import 'package:petlover_marechal/core/services/AppServices.dart';
import 'package:petlover_marechal/view/screen/UIsection/USERCOMPRAS.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
// استبدل الـ imports دي بالموجودة عندك في مشروعك حسب مكان الكنترولرز والـ colors
import 'package:petlover_marechal/controller/dashobardctrls/categoriesdashactrl.dart';
import 'package:petlover_marechal/controller/dashobardctrls/typedashboardctrl.dart';
import 'package:petlover_marechal/core/constant/colors.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../controller/UIctrls/ItemsCarCTRL.dart';
import '../../core/constant/routes.dart';
import '../widget/UI widgets/crousel.dart';
import 'UIsection/ITEMCAR.dart';
import 'authscreens/login.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    final pref = Get.find<AppServices>();
    final typeController = Get.put(Typedashboardimp());
    final categoryController = Get.put(Categoriesdashimp());
    final screenWidth = MediaQuery.of(context).size.width;
    final isTablet = ResponsiveBreakpoints.of(context).isTablet;
    final isphone = ResponsiveBreakpoints.of(context).isPhone;
    final isdesktop = ResponsiveBreakpoints.of(context).isDesktop;



    return Obx(()=>Skeletonizer(
          enabled: typeController.loading == true|| categoryController.loading==true? true:false,
          enableSwitchAnimation: true,
          containersColor: AppColor.appgray,
          effect: ShimmerEffect(
          duration: Duration(milliseconds: 200),
      baseColor: AppColor.appteal,
      highlightColor: AppColor.appgray,
      begin:const AlignmentGeometry.directional(0, 0),
      end:const AlignmentGeometry.directional(10, 10),),
        child: Scaffold(
          body: SafeArea(
            child: Container(
              width: double.maxFinite,
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // SEARCH BAR + NOTIFICATION ICON
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [



                        Container(
                          decoration: BoxDecoration(
                            color: AppColor.appblue,
                              shape: BoxShape.circle
                          ),
                          child: IconButton(
                            icon: const Icon(
                              Icons.shopping_cart,
                              color: Colors.white,
                            ),
                            onPressed: () {
                               Get.to(ItemCar(),
                                binding: BindingsBuilder(() {
                                  Get.find<ItemCarImp>().bringtheitems(); // ✅ تحديث البيانات أول ما تدخل
                                }),
                              );


                            },
                          ),
                        ),
                     Image.asset('assets/images/logo.png',height: 64,width:64,),
                        Container(
                          decoration: BoxDecoration(
                            color: AppColor.appblue,
                            shape: BoxShape.circle
                          ),
                          child: IconButton(
                            icon: const Icon(
                              Icons.login_outlined,
                              color: Colors.white,


                            ),

                            onPressed: () {
                              final appservice = Get.find<AppServices>();
                              appservice.sharedPreferences.setBool('signin', false);
                         //  await   pref.sharedPreferences.remove('user_id');





                                Get.offAll(() => Login());




                            },
                          ),
                        ),

                      ],
                    ),
                    const SizedBox(height: 10),

                        Container(child: Cerouselwidget()),



                    const SizedBox(height: 5),

                    // TYPES HORIZONTAL LIST
                    SizedBox(
                      height: isTablet
                          ? 200
                          : isphone
                          ? 100
                          : 120,
                      child: Obx(() {
                        final typeList = typeController.typeList;
                        return typeList.isNotEmpty
                            ? ListView.separated(
                                scrollDirection: Axis.horizontal,
                                itemCount: typeList.length,
                                separatorBuilder: (_, __) =>
                                    const SizedBox(width: 12),
                                itemBuilder: (_, index) {
                                  final type = typeList[index];
                                  return GestureDetector(
                                    onTap: () => typeController.OnTap(type.name),
                                    child: Stack(
                                      children: [
                                        ClipRRect(
                                          borderRadius: BorderRadius.circular(12),
                                          child: CachedNetworkImage(
                                            imageUrl: type.image,
                                            placeholder: (context, url) => Skeletonizer(
                                              enabled: true,
                                              child: SizedBox(),

                                               ),


                                            errorWidget: (context, url, error) =>const Icon(Icons.error),
                                            width: isTablet
                                                ? 180
                                                : isphone
                                                ? 80
                                                : 140,
                                            height: isTablet
                                                ? 180
                                                : isphone
                                                ? 80
                                                : 140,
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                        Positioned(
                                          bottom: 0,
                                          right: 0,
                                          left: 0,
                                          child: Container(
                                            color: Colors.deepOrangeAccent,
                                            width: isTablet
                                                ? 180
                                                : isphone
                                                ? 80
                                                : 140,
                                            child: Text(
                                              type.name,
                                              textAlign: TextAlign.center,
                                              style: TextStyle(
                                                fontSize: isTablet
                                                    ? 24
                                                    : isphone
                                                    ? 12
                                                    : 18,
                                              ),
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              )
                            : const Center(child: Text('لا توجد بيانات'));
                      }),
                    ),
                    const SizedBox(height: 5),

                    // CATEGORIES GRID
                    Obx(() {
                      final catList = categoryController.catgeorieslist;
                      return catList.isNotEmpty
                          ? ResponsiveGridView.builder(
                              alignment: Alignment.center,
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: catList.length,
                              gridDelegate: ResponsiveGridDelegate(
                                /*
                                  Breakpoint(start: 451, end: 600, name: MOBILE),
                Breakpoint(start: 601, end: 800, name: TABLET),
                Breakpoint(start: 801, end: 1920, name: DESKTOP),
                Breakpoint(start: 1921, end: double.infinity, name: '4K'),
                                */
                                minCrossAxisExtent: isdesktop
                                    ? 450
                                    : isTablet
                                    ? 300
                                    : isphone
                                    ? 150
                                    : 200,
                                crossAxisSpacing: 6,
                                mainAxisSpacing: 6,
                                childAspectRatio: 1,
                              ),
                              itemBuilder: (_, index) {
                                final category = catList[index];
                                return Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(color: AppColor.appgray),
                                    boxShadow: const [
                                      BoxShadow(
                                        color: Colors.black12,
                                        blurRadius: 3,
                                        offset: Offset(1, 2),
                                      ),
                                    ],
                                  ),
                                  child: InkWell(
                                    onTap:(){Get.toNamed(Routs.categoriesUi, arguments:category.name );} ,
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(12),
                                      child: CachedNetworkImage(
                                        imageUrl:category.image ,
                                        fit: BoxFit.cover,
                                        placeholder: (context, url) =>  Skeletonizer(
                                          enabled: true,
                                          child: SizedBox(),

                                        ),
                                        errorWidget: (context, url, error) => Icon(Icons.error),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            )
                          : const Center(child: Text(' Não Tem Dados'));
                    }),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
