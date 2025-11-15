import 'package:petlover_marechal/controller/dashobardctrls/DeliverOrderCtrl.dart';
import 'package:petlover_marechal/controller/dashobardctrls/NewOrdersCtrl.dart';
import 'package:petlover_marechal/core/constant/colors.dart';
import 'package:petlover_marechal/core/constant/routes.dart';
import 'package:petlover_marechal/view/screen/dashboard/ShowOrderITEMS_DETAILS.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../controller/dashobardctrls/PreparandoCtrl.dart';

class Deliverorder extends GetView<DeliverOrderImp>{
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final height= MediaQuery.sizeOf(context).height;
    final controller=  Get.put(DeliverOrderImp());
    // TODO: implement build
    return Scaffold(
      backgroundColor: AppColor.appgray,
      body: Stack(
        children: [
          Center(

              child: Opacity(opacity: 0.5,
                child: Image(image: AssetImage('assets/images/deliver.png'),height: height/4,width: width/2,fit: BoxFit.fill,),)),
          Column(
            children: [
              Container(
                width: width,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,

                  children:
                  [

                    Expanded(child: Container(
                      child: Text('DeliverTO',style: TextStyle(fontSize: 14)),
                      decoration: BoxDecoration(
                          color: Coloronboarding.onbordteal,
                          border: Border.all(width: 1.5,color: AppColor.appgray)

                      ),
                    )),
                    Expanded(child: Container(
                      child: Text('TotalPrice',style: TextStyle(fontSize: 14)),
                      decoration: BoxDecoration(
                          color: Coloronboarding.onbordteal,
                          border: Border.all(width: 1.5,color: AppColor.appgray)

                      ),
                    )),
                    Expanded(child: Container(
                      child: Text('Number Of Items',style: TextStyle(fontSize: 14),),
                      decoration: BoxDecoration(
                          color: Coloronboarding.onbordteal,
                          border: Border.all(width: 1.5,color: AppColor.appgray)

                      ),
                    )),

                  ],
                ),
              ),
              Obx(

                    () => Container(width: width,
                  height: height-300,
                  child: ListView.builder(itemCount:controller.theOrders.length ,
                      scrollDirection: Axis.vertical,
                      itemBuilder: (context,i){
                        return
                          InkWell(
                            onLongPress: (){
                              final String orderid= controller.theOrders[i].orderID;
                              Get.snackbar('removar o pedido?', 'vc quer removar o pedido?',messageText: Row(
                                children: [
                                  ElevatedButton(onPressed: (){
                                    controller.onDeletepedido(orderid);

                                  }, child: Text('SIM')),
                                  SizedBox(width: 5,),
                                  ElevatedButton(onPressed: (){
                                   Get.back();
                                  }, child: Text('Não')),

                                ],
                              ));

                            },
                            onTap: (){
                              Get.to(() => SOID(),arguments:controller.theOrders[i].orderID);

                            },
                            child: Container(
                              child: Column(
                                children: [

                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,

                                    children:
                                    [

                                      Expanded(child: Container(
                                        child: Text(controller.theOrders[i].deliverTo),
                                        decoration: BoxDecoration(
                                            color: Coloronboarding.onbordteal,
                                            border: Border.all(width: 1.5,color: AppColor.appgray)

                                        ),
                                      )),
                                      Expanded(child: Container(
                                        child: Text(controller.theOrders[i].totalprice.toString()),
                                        decoration: BoxDecoration(
                                            color: Coloronboarding.onbordteal,
                                            border: Border.all(width: 1.5,color: AppColor.appgray)

                                        ),
                                      )),
                                      Expanded(child: Container(
                                        child: Text(controller.theOrders[i].numberOfitems.toString()),
                                        decoration: BoxDecoration(
                                            color: Coloronboarding.onbordteal,
                                            border: Border.all(width: 1.5,color: AppColor.appgray)

                                        ),
                                      )),

                                    ],
                                  ),
                                  Container(



                                    child: Text(controller.theOrders[i].orderID),
                                    alignment: Alignment.center,
                                    width: width,
                                    decoration: BoxDecoration(
                                        color: AppColor.appgray,
                                        border: Border.all(width: 1.5,color: Coloronboarding.onbordteal)

                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                      }
                  ),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

}