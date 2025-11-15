import 'package:cached_network_image/cached_network_image.dart';
import 'package:petlover_marechal/core/constant/colors.dart';
import 'package:petlover_marechal/core/services/AppServices.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../controller/UIctrls/Details_ITEM_CTRL.dart';
import '../../../controller/UIctrls/ItemsCarCTRL.dart';
import '../../../core/constant/routes.dart';
import 'ITEMCAR.dart';

class Details_Item extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final isTablet = ResponsiveBreakpoints.of(context).isTablet;
    //final isphone = ResponsiveBreakpoints.of(context).isPhone;
  //  final isdesktop = ResponsiveBreakpoints.of(context).isDesktop;

    Get.put(Details_itemimp());

    return GetBuilder(

      init: Get.find<Details_itemimp>(),
        builder:(controller)=>Scaffold(
       body : controller.loading?Center(child: CircularProgressIndicator()):SafeArea(
         child: Padding(
           padding: const EdgeInsets.all(8.0),
           child: Stack(
             children: [
               Column(

                   children: [
                     Container(
                       margin:const EdgeInsets.symmetric(vertical: 5),

                       decoration: BoxDecoration(
                         borderRadius: BorderRadius.circular(15),
                         color: AppColor.appgray
                       ),

                   alignment: Alignment.center,
                       width: double.infinity,
                       child:
                       Row(
                         mainAxisAlignment: MainAxisAlignment.center,
                         children: [
                           const   SizedBox(width: 5,),
                           Container(
                             width: 32,
                             child: IconButton(onPressed: (){
                               Get.offAllNamed(Routs.homepage);
                             }, icon: Icon(Icons.arrow_back,size: 16,color: AppColor.appgray,)),
                             decoration: BoxDecoration(
                               color: AppColor.appblue,
                               shape: BoxShape.circle,

                             ),
                           ),
                           const  SizedBox(width: 5,),
                           Expanded(child: Text(controller.item.itemName,textAlign: TextAlign.center,)),
                         ],
                       ),
                     ),
                     Container(
                       color: Coloronboarding.onbordorange,
                       height:isTablet? MediaQuery.of(context).size.height/2:MediaQuery.of(context).size.height/4,
                       child: Row(
                         mainAxisAlignment: MainAxisAlignment.center,
                         children: [
                           Expanded(child: Container(
                             height:isTablet? MediaQuery.of(context).size.height/2:MediaQuery.of(context).size.height/4 ,
                             alignment: Alignment.center,

                               child:controller.item.image.isNotEmpty?
                               CachedNetworkImage(
                                 imageUrl:controller.item.image,
                                   fit: BoxFit.fill,
                                   alignment: Alignment.bottomCenter,
                                   placeholder: (context, url) =>  Skeletonizer(
                                     enabled: true,
                                     child:const SizedBox(),

                                   ),
                                   errorWidget: (context, url, error) => const Icon(Icons.error),
                               ) :
                               Image.asset('assets/images/logo.png',fit: BoxFit.fill,alignment: Alignment.bottomCenter),
                           )
                           ),
                           Expanded(
                             flex: 2,
                               child: Container(

                             child: Column(
                               mainAxisAlignment: MainAxisAlignment.center,
                               children: [
                                 Expanded(
                                   child: SingleChildScrollView(
                                       child: Container
                                         (
                                         width: MediaQuery.of(context).size.width,
                                         color: Colors.white.withOpacity(0.2),
                                           child:
                                       Text(controller.item.resume,softWrap: true,))),
                                 ),

                                 Row(
                                   mainAxisAlignment: MainAxisAlignment.center,
                                   children: [
                                   Text('R\$ ${controller.item.price}'),
                                   Text('/ ${controller.item.quantidde}'),
                                 ],
                                 )
                               ],
                             ),
                           ))
                         ],
                       ),
                     ),
                     const  SizedBox(height: 30,),
                     // اشياء قد ترغب في اكتشافها
                     isTablet ?SizedBox():
                     Container(
                       decoration: BoxDecoration(
                         color: AppColor.appgray,
                         borderRadius: BorderRadius.circular(20)

                       ),
                       alignment: Alignment.center,
                       width: double.infinity,
                       child: Text('Produtos recomendados para você '),
                     ),
                     // المنتجات
                    // SizedBox(height: 15,),
                     if (MediaQuery.of(context).orientation== Orientation.landscape) SizedBox() else
                       Container(height: MediaQuery.of(context).size.height/2.5,
                       decoration: BoxDecoration(
                         borderRadius: BorderRadius.circular(15),
                         color: Color.fromRGBO(
                             1, 103, 95, 0.3),



                       ),
                       width: MediaQuery.of(context).size.width,
                       padding: EdgeInsets.symmetric(horizontal: 20,vertical: 10),
                       alignment: Alignment.center,
                       child: Obx(
                             () {

                           return
                             GridView.builder(

                               itemCount: controller.itemsList.length,
                               shrinkWrap: true,
                              //physics: const NeverScrollableScrollPhysics(),
                               gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                 crossAxisCount:2,

                                 crossAxisSpacing: 16,
                                 mainAxisSpacing: 16,
                                 childAspectRatio: 0.8,
                               ),
                               itemBuilder: (context, i) {

                                 return InkWell(
                                     onTap: () {
                                       final ctrl = Get.find<Details_itemimp>();
                                       ctrl.updateProduct(controller.itemsList[i].productID);


                                   },
                                   child: Card(
                                     elevation: 3,
                                     shape: RoundedRectangleBorder(
                                       borderRadius: BorderRadius.circular(12),
                                     ),
                                     child: Padding(
                                       padding: const EdgeInsets.all(2),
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
                                                   color: AppColor.appteal,
                                                   borderRadius: BorderRadius.circular(8),
                                                 ),
                                                 child:controller.itemsList[i].image!=''||controller.itemsList[i].image.isNotEmpty?
                                                 CachedNetworkImage(imageUrl: controller.itemsList[i].image,
                                                   fit: BoxFit.fitWidth,
                                                   placeholder: (context, url) =>  Skeletonizer(
                                                     enabled: true,
                                                     child: SizedBox(),

                                                   ),
                                                   errorWidget: (context, url, error) => Icon(Icons.error),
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
                     ),






                   ]

                 ),
               //buttons
               Positioned(
                 right: 0,
                 left: 0,
                 bottom: 0,
                 child: Container(
                   color: Coloronboarding.onbordteal,

                   child: Column(
                     mainAxisAlignment: MainAxisAlignment.center,
                     children: [
                       Obx(()=>ElevatedButton(onPressed: (){
                           controller.additem(controller.itemID);
                           print('------------------${controller.itemID}----------------');
                         }, child: Row(
                           mainAxisAlignment: MainAxisAlignment.center,
                           children: [
                             Text(' Adicionar ao carrinho'.tr),
                             controller.caritemlist.isEmpty?
                             const  Icon(Icons.shopping_cart,size: 36,):
                                 Stack(children: [
                                   const  Icon(Icons.shopping_cart_checkout,size: 36,),
                                   Positioned(
                                     top: 0,
                                       right: 0,
                                       child: Container(
                                         padding: const EdgeInsets.all(5),
                                         decoration: BoxDecoration(
                                         shape: BoxShape.circle,
                                         color: Coloronboarding.onbordorangedeep,),
                                         child: Text(controller.caritemnumbers.value.toString(),style: TextStyle(fontSize: 10,color: AppColor.appgray),),),
                                       )]
                                 ,)

                           ],
                         )),
                       ),
                       const  SizedBox(
                         height: 5,
                       ),
                       ElevatedButton(onPressed: ()async{
                         await controller.additem(controller.itemID);
                         Get.to(ItemCar(),
                           binding: BindingsBuilder(() {
                             Get.find<ItemCarImp>().bringtheitems(); // ✅ تحديث البيانات أول ما تدخل
                           }),
                         );



                       },

                      child: Row(
                         mainAxisAlignment: MainAxisAlignment.center,
                         children: [
                           Text('Compra Agora'.tr),
                           const Icon(Icons.shopping_bag_rounded,size: 36,)

                         ],
                       )),


                     ],
                   ),
                 ),
               )
             ],
           ),
           ),
         ),
       ) ,



    );
  }

}