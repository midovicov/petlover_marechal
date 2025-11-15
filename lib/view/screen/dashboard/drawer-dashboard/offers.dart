import 'package:carousel_slider/carousel_slider.dart';
import 'package:petlover_marechal/controller/dashobardctrls/OFFERCTRL.dart';
import 'package:petlover_marechal/core/constant/colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/class/datetimeformat.dart';
import '../../../widget/UI widgets/crousel.dart';

class Offers extends StatelessWidget{

  @override
  Widget build(BuildContext context) {

    Get.put(Offerimp());
    // TODO: implement build
    final screenheight = MediaQuery.of(context).size.height;
    final screenwidth = MediaQuery.of(context).size.width;


    return GetBuilder<Offerimp>(
      builder:(controller)=> Scaffold(
        body: SafeArea(child: Padding(padding: EdgeInsets.all(10),
            child: SingleChildScrollView(
              child: SizedBox(
              width: screenwidth,
                      height: screenheight,
                      child: Column(
              children: [
                Expanded(
                  flex: 2,

                    child: Column(
                      children: [
                        Container(
                                          child: InkWell(
                        onTap:(){ controller.pickImage();},

                        child: Image(image:controller.imageBytes == null?
                        AssetImage('assets/images/logo.png'):MemoryImage(controller.imageBytes!),height:screenheight/4 ,width: screenwidth
                          ,fit: BoxFit.fill,filterQuality: FilterQuality.high,),
                                          ),

                                        ),
                        TextField(
                          controller: controller.urlctrl,
                          decoration: InputDecoration(
                              labelText:'Url' ,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15),
                                borderSide: BorderSide(color: AppColor.appgray,width: 7,strokeAlign: 2),

                              )
                          ),
                        ),
                        ElevatedButton(onPressed: (){
                          controller.onADD();
                          controller.onStart();
                          controller.update();
                        }, child: Text('ADD')),
                      ],
                    )),



                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child:   Obx(()=>CarouselSlider(

                      options: CarouselOptions

                        (height: MediaQuery.sizeOf(context).height/4.0,
                        autoPlayCurve:Curves.easeInBack,
                        autoPlayAnimationDuration: Duration(seconds: 1),
                        autoPlayInterval: Duration(seconds: 5),
                        animateToClosest: true,
                        viewportFraction: 1,
                        autoPlay: true,


                      ),
                      items: controller.placasList.map((placa){

                        return Builder(

                          builder: (BuildContext context) {
                            return InkWell(
                              onLongPress: (){
                              controller.Ondeleteplaca(placa.id);
                               controller.onStart();
                               controller.update();

                              },
                              onTap: ()async{
                                if (placa.url.isNotEmpty && Uri.tryParse(placa.url)?.hasAbsolutePath == true) {
                                  final url = Uri.parse(placa.url);
                                  await launchUrl(url, mode: LaunchMode.externalApplication);
                                } else {
                                  print("الرابط غير صالح");
                                }
                              },
                              child: Container(
                                width: MediaQuery.of(context).size.width,
                                //  margin: EdgeInsets.symmetric(horizontal: 5.0),
                                decoration: BoxDecoration(
                                  //   image: DecorationImage(image: AssetImage('assets/images/pc.png'),opacity: 1,fit: BoxFit.fitHeight,filterQuality: FilterQuality.high),

                                    color: Coloronboarding.onbordorangedeep
                                ),
                                child:
                                Image(image:
                                placa.image.isEmpty?
                                AssetImage('assets/images/pc.png'):
                                NetworkImage(placa.image)
                                  ,fit:BoxFit.fill, ),

                              ),
                            );
                          },

                        );}).toList(),
                    ),
                  ),
                                    ),

                ),
                Expanded(
                  flex: 2,
                    child: SingleChildScrollView(
                  child: Container(
                    child: Column(
                      children: [
                        //name ande value
                        Row(
                          children: [
                            Expanded(
                              child
                                  : TextField(
                               controller: controller.codenamectrl,
                                decoration: InputDecoration(
                                  labelText:'code name' ,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(15),
                                    borderSide: BorderSide(color: AppColor.appgray,width: 7,strokeAlign: 2),

                                  )
                                ),
                              ),
                            ),
                            SizedBox(width: 5,),
                            Expanded(
                              child: TextField(
                                controller: controller.valuectrl,
                                decoration: InputDecoration(
                                    labelText:'code value' ,
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(15),
                                      borderSide: BorderSide(color: AppColor.appgray,width: 7,strokeAlign: 2),

                                    )
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 5,),
                        //type(fixed or %) and applies to(delivery,total)
                        Row(
                          children: [
                            Expanded(
                              child:
                              DropdownButtonFormField<String>(
                                decoration: InputDecoration(
                                    border: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        width: 4,
                                        strokeAlign: 6,
                                        color: AppColor.appgray,
                                      ),
                                      borderRadius: BorderRadius.circular(20),
                                    )
                                ),
                                value:controller.type ,
                                items: controller.typecode.map((type){
                                  return DropdownMenuItem(
                                    value: type,
                                    child: Text(type =='Percentage'?'Percentage':'Fixed'),

                                  );
                                }).toList(),

                                onChanged: (value){
                                  controller.type=value;

                                },

                              ),
                            ),
                            SizedBox(width: 5,),
                            Expanded(

                              child:
                              DropdownButtonFormField<String>(
                                decoration: InputDecoration(
                                  border: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      width: 4,
                                      strokeAlign: 6,
                                      color: AppColor.appgray,
                                    ),
                                    borderRadius: BorderRadius.circular(20),
                                  )
                                ),
                                value:controller.appliesvalue ,
                                items: controller.appliesitem.map((type){
                                  return DropdownMenuItem(
                                    value: type,
                                    child: Text(type =='compras'?'Compras':type=='Delivery'?'Delivery':'Both'),

                                  );
                                }).toList(),

                                onChanged: (value){
                                  controller.appliesvalue=value;

                                },

                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 5,),
                        //mincompras and maxUsagePerUser
                        Row(
                          children: [
                            //minpedidio
                            Expanded(
                              child: TextField(
                                controller: controller.minpedidoctrl,
                                decoration: InputDecoration(
                                    labelText:'mínimo de pedido' ,
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(15),
                                      borderSide: BorderSide(color: AppColor.appgray,width: 7,strokeAlign: 2),

                                    )
                                ),
                              ),
                            ),
                            SizedBox(width: 5,),
                            //maxusage
                            Expanded(
                              child: TextField(
                                controller: controller.maxusagectrl,
                                decoration: InputDecoration(
                                    labelText:'maxUsagePerUser' ,
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(15),
                                      borderSide: BorderSide(color: AppColor.appgray,width: 7,strokeAlign: 2),

                                    )
                                ),
                              ),
                            ),
                          ],
                        ),
                        Container(
                          width: screenwidth/2,
                          child: ElevatedButton(onPressed: (){
                            controller.onexpireddate(context);
                          }


                          , child:controller.expireddate==null?
                          Text('EXpireDate'):
                          Text('${formatDate(controller.expireddate!)}'),style: ButtonStyle(

                            backgroundColor:controller.expireddate==null? WidgetStatePropertyAll(Coloronboarding.onbordorangedeep):
                            WidgetStatePropertyAll(AppColor.appgray),
                          ),

                          ),
                        ),
                        Container(
                          width: screenwidth/2,
                            child: ElevatedButton(onPressed: (){
                              controller.isactive =!controller.isactive;
                              controller.update();
                            }, child:controller.isactive?
                            Text('Inactive NOW'):
                            Text('Active NOW'),style: ButtonStyle(

                              backgroundColor:controller.isactive==true? WidgetStatePropertyAll(Coloronboarding.onbordorangedeep):
                              WidgetStatePropertyAll(AppColor.appgray),
                            ),

                            ),
                        ),

                        // add new promocode
                        Container(
                          padding: EdgeInsets.all(5),

                          width: screenwidth,
                          child: ElevatedButton(onPressed: (){
                            controller.addNewpromocode();

                          }, child:
                          Container(
                            alignment: Alignment.center,
                            width: screenwidth,
                              decoration: BoxDecoration(
                                border: BoxBorder.all(width: 3,color: AppColor.appgray,
                              ),borderRadius: BorderRadius.circular(25),

                              ),
                              child: Text('ADD NEW PROMO CODE',style:TextStyle(color: AppColor.appgray),),


                           
                          ),
                            style: ButtonStyle(
                              elevation: WidgetStatePropertyAll(10),
                              backgroundColor: WidgetStatePropertyAll(Coloronboarding.onbordteal),

                          ),
                        ),
                        ),
                      ],
                    ),
                  ),
                )),
              ],
                      ),

                    ),
            ),
        )
        ),

      ),
    );
  }

}