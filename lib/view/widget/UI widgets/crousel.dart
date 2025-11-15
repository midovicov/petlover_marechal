import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:petlover_marechal/controller/dashobardctrls/OFFERCTRL.dart';
import 'package:petlover_marechal/core/constant/colors.dart';
import 'package:petlover_marechal/data/model/OFFERSmodel.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

class Cerouselwidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    final ctrl = Get.find<Offerimp>();
    return
      Obx(()=>CarouselSlider(

        options: CarouselOptions

          (height: MediaQuery.sizeOf(context).height/4.0,
          autoPlayCurve:Curves.easeInBack,
          autoPlayAnimationDuration: Duration(seconds: 1),
          autoPlayInterval: Duration(seconds: 5),
          animateToClosest: true,
          viewportFraction: 1,
          autoPlay: true,


        ),
        items: ctrl.placasList.map((placa){

          return Builder(

            builder: (BuildContext context) {
              return InkWell(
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
                       CachedNetworkImageProvider(placa.image)

                      ,fit:BoxFit.fill, ),

                ),
              );
            },

          );}).toList(),
      ),
    );
  }

}