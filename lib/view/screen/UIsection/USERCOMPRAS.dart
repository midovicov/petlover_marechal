import 'package:petlover_marechal/controller/UIctrls/UserComparsCtrl.dart';
import 'package:petlover_marechal/core/constant/colors.dart';
import 'package:petlover_marechal/core/services/AppServices.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:responsive_framework/responsive_framework.dart';


class UserCompras extends StatelessWidget {
  final ctrl = Get.put(UsercomprasIMP());


  @override
  Widget build(BuildContext context) {
    final width = MediaQuery
        .sizeOf(context)
        .width;
    final height = MediaQuery
        .sizeOf(context)
        .height;
    // TODO: implement build
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: Text('Os Pedidos'),
          bottom: TabBar(tabs:[
          Tab(

            text: 'Seus pedidos atuais',

          ),
          Tab(
            text: 'Seus pedidos finalizados',

          ),



        ]


        ),
        ),
        body: TabBarView(children: [
          UserCompraslistainda() ,
          UserCompraslistentregou() ,

        ])
      ),
    );
  }

}
class UserCompraslistainda extends StatelessWidget {
  final ctrl = Get.put(UsercomprasIMP());


  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final height = MediaQuery.sizeOf(context).height;
    // TODO: implement build
    return
      Padding(padding: EdgeInsets.all(10),
        child: Container(

          child:Obx(() => ListView.builder(
              itemCount: ctrl.userCompraslist.length,
              itemBuilder: (context,i){
                final DateTime datetime =ctrl.userCompraslist[i].createdAt;
                final String CreatedAt = DateFormat('dd/MM/yyyy HH:mm').format(datetime);
                final List<String>itemsname = ctrl.userCompraslist[i].itemsnomes;

                return Card(

                  child:
                  Column(
                    children: [
                      Container(width:width ,
                          color: Coloronboarding.onbordorangedeep,
                          child: Text('O PEDIDO N°: ${ctrl.userCompraslist[i].orderId}',textAlign: TextAlign.start,style: TextStyle(color: AppColor.appgray, fontSize: 14),)),
                      SizedBox(height: 5,),
                      Row(
                        children: [
                          Icon(CupertinoIcons.calendar,color: Coloronboarding.onbordorangedeep,),

                          Text('DATA DO PEDIDO :$CreatedAt'),
                        ],
                      ),
                      SizedBox(height: 5,),
                      Row(
                        children: [
                          Icon(CupertinoIcons.money_dollar_circle,color: Coloronboarding.onbordorangedeep),
                          Text('O TOTAL VALOR DO PEDIDO : R\$ ${ctrl.userCompraslist[i].totalPrice.toString()}'),
                        ],
                      ),
                      SizedBox(height: 5,),
                      Container(
                        color: Coloronboarding.onbordorangedeep,
                        width: width,
                        child: Row(
                          children: [
                            Icon(CupertinoIcons.cart_fill,color: AppColor.appgray),
                            Text('Itens do pedido',style: TextStyle(color: AppColor.appgray),),
                            Spacer(),
                            Text('a situação atual:  ',style: TextStyle(color: AppColor.appgray,fontSize: 12),),
                            Text(ctrl.userCompraslist[i].orderStatue,style: TextStyle(color: AppColor.appgray,fontSize: 12),),
                            SizedBox(width: 2,)

                          ],
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: 20,horizontal: 5),
                        //-----------------------قائمة المنتجات -------------------------------
                        child: Container(
                          height: 150,
                          child: ListView.builder(
                              shrinkWrap: true,

                              itemCount: itemsname.length,
                              itemBuilder: (_context,_index){
                                return
                                  Container(
                                      width: width,
                                      decoration: BoxDecoration(
                                        color: Colors.deepOrange.withOpacity(0.05),
                                      ),
                                      child:
                                      Row(
                                        children: [
                                          Icon(Icons.circle_rounded,size: 7,),
                                          Expanded(child: Text(itemsname[_index],style: TextStyle(overflow:  TextOverflow.ellipsis,),)),
                                        ],
                                      ));

                              }

                          ),
                        ),

                      ),

                    ],
                  ),
                );


              })

          ),
        ),
      );

  }
}
class UserCompraslistentregou extends StatelessWidget {
  final ctrl = Get.put(UsercomprasIMP());


  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final height = MediaQuery.sizeOf(context).height;
    // TODO: implement build
    return
     Padding(padding: EdgeInsets.all(10),
        child: Container(

          child:Obx(() => ListView.builder(
              itemCount: ctrl.entregoulist.length,
              itemBuilder: (context,i){
                final DateTime datetime =ctrl.entregoulist[i].createdAt;
                final String CreatedAt = DateFormat('dd/MM/yyyy HH:mm').format(datetime);
                final List<String>itemsname = ctrl.entregoulist[i].itemsnomes;

                return Card(

                  child:
                  Column(
                    children: [
                      Container(width:width ,
                          color: Coloronboarding.onbordorangedeep,
                          child: Text('O PEDIDO N°: ${ctrl.entregoulist[i].orderId}',textAlign: TextAlign.start,style: TextStyle(color: AppColor.appgray, fontSize: 14),)),
                      SizedBox(height: 5,),
                      Row(
                        children: [
                          Icon(CupertinoIcons.calendar,color: Coloronboarding.onbordorangedeep,),

                          Text('DATA DO PEDIDO :$CreatedAt'),
                        ],
                      ),
                      SizedBox(height: 5,),
                      Row(
                        children: [
                          Icon(CupertinoIcons.money_dollar_circle,color: Coloronboarding.onbordorangedeep),
                          Text('O TOTAL VALOR DO PEDIDO : R\$ ${ctrl.entregoulist[i].totalPrice.toString()}'),
                        ],
                      ),
                      SizedBox(height: 5,),
                      Container(
                        color: Coloronboarding.onbordorangedeep,
                        width: width,
                        child: Row(
                          children: [
                            Icon(CupertinoIcons.cart_fill,color: AppColor.appgray),
                            Text('Itens do pedido',style: TextStyle(color: AppColor.appgray),),
                            Spacer(),
                            Text('a situação atual:  ',style: TextStyle(color: AppColor.appgray,fontSize: 12),),
                            Text(ctrl.entregoulist[i].orderStatue,style: TextStyle(color: AppColor.appgray,fontSize: 12),),
                            SizedBox(width: 2,)

                          ],
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: 20,horizontal: 5),
                        //-----------------------قائمة المنتجات -------------------------------
                        child: Container(
                          height: 150,
                          child: ListView.builder(
                              shrinkWrap: true,

                              itemCount: itemsname.length,
                              itemBuilder: (_context,_index){
                                return
                                  Container(
                                      width: width,
                                      decoration: BoxDecoration(
                                        color: Colors.deepOrange.withOpacity(0.05),
                                      ),
                                      child:
                                      Row(
                                        children: [
                                          Icon(Icons.circle_rounded,size: 7,),
                                          Expanded(child: Text(itemsname[_index],style: TextStyle(overflow:  TextOverflow.ellipsis,),)),
                                        ],
                                      ));

                              }

                          ),
                        ),

                      ),

                    ],
                  ),
                );


              })

          ),
        ),
      );

  }
}