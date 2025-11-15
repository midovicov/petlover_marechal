import 'package:petlover_marechal/controller/dashobardctrls/DeliverOrderCtrl.dart';
import 'package:petlover_marechal/controller/dashobardctrls/NewOrdersCtrl.dart';
import 'package:petlover_marechal/controller/dashobardctrls/PreparandoCtrl.dart';
import 'package:petlover_marechal/controller/dashobardctrls/SendOrderCtrl.dart';
import 'package:petlover_marechal/controller/resetpasswordctrls/resetpasswordctrl.dart';
import 'package:petlover_marechal/core/constant/colors.dart';
import 'package:petlover_marechal/core/constant/routes.dart';
import 'package:petlover_marechal/view/screen/dashboard/DeliverOrder.dart';
import 'package:petlover_marechal/view/screen/dashboard/NewOrders.dart';
import 'package:petlover_marechal/view/screen/dashboard/PrepareOrders.dart';
import 'package:petlover_marechal/view/screen/dashboard/products.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'package:stylish_bottom_bar/stylish_bottom_bar.dart';

import 'SendOrder.dart';

class Dashboard extends StatelessWidget {
  final resetpasswordctrilimp controller = Get.put(resetpasswordctrilimp());
  Dashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final sendctrl = Get.put(SendOrderImp());
    final deliverctrl = Get.put(DeliverOrderImp());
    final noctrl = Get.put(NewOrderImp());
    final prepctrl = Get.put(PreparandoIMP());

    final screenWidth = MediaQuery.of(context).size.width;
    final isTablet = ResponsiveBreakpoints.of(context).isTablet;
    final isphone = ResponsiveBreakpoints.of(context).isPhone;
    final isdesktop = ResponsiveBreakpoints.of(context).isDesktop;
    return GetBuilder<resetpasswordctrilimp>(
      builder: (controller) => Scaffold(
        backgroundColor: AppColor.appgray,
        appBar: AppBar(
          backgroundColor: AppColor.appgray,
          elevation: 0,
          shadowColor: AppColor.appgray,
        ),
        drawerEnableOpenDragGesture: true,


        drawer: Drawer(


          shadowColor: Coloronboarding.onbordorange,
          shape: Border(
            left: BorderSide(
              width: 3,
              color: AppColor.appblue,
              style: BorderStyle.solid,
            ),

            right: BorderSide(
              width: isTablet?3:4,
              color: AppColor.appblue,
              style: BorderStyle.solid,
            ),
          ),
          surfaceTintColor: Coloronboarding.onbordorangedeep,
          backgroundColor: Coloronboarding.onbordorangedeep,
          width: MediaQuery.of(context).size.width ,
          clipBehavior: Clip.hardEdge,
          child: Column(
            children: [
              InkWell(
                onTap: (){
                  Get.toNamed(Routs.homepage);
                },
                child: Container(
                  height: Get.height / 2,
                  child: Image.asset(
                    'assets/images/logo.png',
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              SizedBox(height: 10),
              Container(
                alignment: Alignment.center,
                color: Coloronboarding.onbordteal,

                width: double.infinity,
                child: InkWell(
                  onTap: () {
                    Get.toNamed(Routs.typedashboard);
                  },
                  child: Text(
                    'Type'.toUpperCase(),
                    style: TextStyle(letterSpacing: 10),
                  ),
                ),
              ),
              SizedBox(height: 10),
              Container(
                color: Coloronboarding.onbordteal,
                alignment: Alignment.center,
                width: double.infinity,
                child: InkWell(
                  onTap: () {
                    Get.toNamed(Routs.categoriesdashboard);
                  },
                  child: Text(
                    'categories'.toUpperCase(),
                    style: TextStyle(letterSpacing: 10),
                  ),
                ),
              ),
              SizedBox(height: 10),
              Container(
                alignment: Alignment.center,

                width: double.infinity,
                child: InkWell(
                  child: Text(
                    'subcategories'.toUpperCase(),
                    style: TextStyle(letterSpacing: 8),
                  ),
                  onTap: () {
                    Get.toNamed(Routs.subcategoriesdash);
                  },
                ),
                color: Coloronboarding.onbordteal,
              ),
              SizedBox(height: 10),
              Container(
                alignment: Alignment.center,

                width: double.infinity,
                child: InkWell(
                  child: Text(
                    'offers'.toUpperCase(),
                    style: TextStyle(letterSpacing: 10),
                  ),
                  onTap: () {
                    Get.toNamed(Routs.offers);
                  },
                ),
                color: Coloronboarding.onbordteal,
              ),
              Spacer(),
              Container(
                alignment: Alignment.center,

                width: double.infinity,
                child: InkWell(
                  child: Text(
                    'VOLTA'.toUpperCase(),
                    style: TextStyle(letterSpacing: 8),
                  ),
                  onTap: () {
                    Get.back();
                  },
                ),
                color: Coloronboarding.onbordteal,
              ),


            ],
          ),
        ),
        body: PageView(
          controller: controller.mypageController,
          onPageChanged: (index) {
            controller.onPageChanged(index);
          },
          children: [
           NewOrders(),// Center(child: Text("طلبات".tr)),
            Prepareorders(),// Center(child: Text("تحضير".tr)),
            Sendorder(),// Center(child: Text("ارسال".tr)),
           Deliverorder(),//  Center(child: Text("انتهاء".tr)),
            Products(),
          ],
        ),
        bottomNavigationBar: StylishBottomBar(
          //  option: AnimatedBarOptions(
          //    iconStyle: IconStyle.animated,
          //    barAnimation: BarAnimation.transform3D,
          option: BubbleBarOptions(

            barStyle: BubbleBarStyle.vertical,
            borderRadius: BorderRadius.circular(20),
            iconSize: 16,
            bubbleFillStyle: BubbleFillStyle.outlined,
            inkColor: Coloronboarding.onbordorangedeep,
            inkEffect: false,

            padding: EdgeInsets.only(bottom: 6),
          ),
          borderRadius: BorderRadius.circular(20),
          backgroundColor: AppColor.appgray,
          /*        DotBarOptions(
            dotStyle: DotStyle.circle,
            gradient: const LinearGradient(
              colors: [Colors.deepPurple, Colors.pink],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
*/
          hasNotch: true,
          notchStyle: NotchStyle.circle,
         // fabLocation: StylishBarFabLocation.center,

          // fixedColor: Colors.deepOrange,
          onTap: (i) => controller.Ontap(i),
          currentIndex: controller.current,

          items: [
            BottomBarItem(
              badge: Obx(() => Text('${noctrl.theOrders.length}')),
              showBadge:noctrl.theOrders.isNotEmpty? true:false,
              badgeColor: Coloronboarding.onbordorangedeep,
              selectedColor: Colors.deepOrangeAccent,
              title: Text('طلبات'.tr),
              icon: Image.asset(
                'assets/dashboard/order.png',
                width: 26,
                height: 26,
              ),
            ),
            BottomBarItem(

              badge: Obx(() => Text('${prepctrl.theOrders.length}')),
              showBadge:prepctrl.theOrders.isNotEmpty? true:false,
              badgeColor: Coloronboarding.onbordorangedeep,
              selectedColor: Colors.deepOrangeAccent,
              title: Text('تحضير'.tr),
              icon: Image.asset(
                'assets/dashboard/prepare.png',
                width: 26,
                height: 26,
              ),
            ),
            BottomBarItem(
              badge: Obx(() => Text('${sendctrl.theOrders.length}')),
              showBadge:sendctrl.theOrders.isNotEmpty? true:false,
              badgeColor: Coloronboarding.onbordorangedeep,

              selectedColor: Colors.deepOrangeAccent,
              title: Text('ارسال'.tr),
              icon: Image.asset(
                'assets/dashboard/send.png',
                width: 26,
                height: 26,
              ),
            ),
            BottomBarItem(
              badge: Obx(() => Text('${deliverctrl.theOrders.length}')),
              showBadge: deliverctrl.theOrders.isNotEmpty? true:false,
              badgeColor: Coloronboarding.onbordorangedeep,

              selectedColor: Colors.deepOrangeAccent,
              title: Text('انتهاء'.tr),

              icon: Image.asset(
                'assets/dashboard/arrived.png',
                width: 26,
                height: 26,
              ),
            ),
            BottomBarItem(
              selectedColor: Colors.deepOrangeAccent,
              badge: Obx(() => Text('${controller.ordersCount}')),
              showBadge: true,
              badgeColor: Coloronboarding.onbordorangedeep,

             title: Text('منتجات'.tr),

              icon: Image.asset(
                'assets/dashboard/products.png',
                width: 26,
                height: 26,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
