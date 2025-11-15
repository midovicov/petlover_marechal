import 'package:cached_network_image/cached_network_image.dart';
import 'package:petlover_marechal/core/constant/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_framework/responsive_framework.dart';

import '../../../controller/UIctrls/ItemsCarCTRL.dart';
import '../../../controller/UIctrls/UserComparsCtrl.dart';
import '../../../core/constant/colors.dart';
import 'USERCOMPRAS.dart';

class ItemCar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final isTablet = ResponsiveBreakpoints.of(context).isTablet;
    final isDesktop = ResponsiveBreakpoints.of(context).isDesktop;
    Get.put(ItemCarImp());
    return GetBuilder<ItemCarImp>(
      builder: (Controller) {
        return Scaffold(
          appBar: AppBar(
            actions: [
              Container(
                decoration: BoxDecoration(
                  color: Coloronboarding.onbordteal,
                  shape: BoxShape.circle,
                ),
                child: IconButton(
                  icon: const Icon(
                    Icons.shopping_bag_rounded,
                    color: Colors.white,
                  ),
                  onPressed: () {
                    Get.to(
                      UserCompras(),
                      binding: BindingsBuilder(() {
                        Get.find<UsercomprasIMP>()
                            .onGetdata(); // ✅ تحديث البيانات أول ما تدخل
                      }),
                    );
                  },
                ),
              ),
              SizedBox(width: 10),
            ],
            leading: InkWell(
              onTap: () {
                Get.offAllNamed(
                  Routs.homepage,
                  arguments: Controller.urlpagamento,
                );
              },
              child: Image.asset('assets/images/logo.png'),
            ),
          ),
          body: SafeArea(
            child: Controller.isloading
                ? CircularProgressIndicator()
                : Container(
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                    child: Column(
                      children: [
                        //------ products----
                        Expanded(
                          flex: 2,
                          child: ListView.builder(
                            itemCount: Controller.items.length,
                            scrollDirection: Axis.vertical,

                            itemBuilder: (context, i) {
                              return Card(
                                child: Column(
                                  children: [
                                    //اسم المنتج
                                    Container(
                                      margin: EdgeInsets.symmetric(vertical: 2),

                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(15),
                                        color: AppColor.appgray,
                                      ),

                                      alignment: Alignment.center,
                                      width: double.infinity,
                                      child: Text(Controller.items[i].itemName),
                                    ),

                                    // االمنتجات
                                    Row(
                                      children: [
                                        // picture
                                        Expanded(
                                          child: Padding(
                                            padding: EdgeInsets.only(left: 8),
                                            child: Container(
                                              height:
                                                  MediaQuery.sizeOf(
                                                    context,
                                                  ).height /
                                                  6,
                                              decoration: BoxDecoration(
                                                color:
                                                    Coloronboarding.onbordteal,

                                                image: DecorationImage(
                                                  image:
                                                      Controller
                                                          .items[i]
                                                          .image
                                                          .isNotEmpty
                                                      ? CachedNetworkImageProvider(
                                                          Controller
                                                              .items[i]
                                                              .image,
                                                          scale: 1,
                                                        )
                                                      : AssetImage(
                                                          'assets/images/logo.png',
                                                        ),
                                                  fit: BoxFit.fill,
                                                ),
                                              ),
                                              alignment: Alignment.bottomCenter,
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          flex: 2,
                                          child: Column(
                                            children: [
                                              Container(
                                                height: isTablet
                                                    ? MediaQuery.of(
                                                            context,
                                                          ).size.height /
                                                          6
                                                    : MediaQuery.of(
                                                            context,
                                                          ).size.height /
                                                          8,
                                                child: Column(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  children: [
                                                    //--------counter----------
                                                    Controller.items[i].isvalor
                                                        ? SizedBox(
                                                            width: 150,
                                                            child: TextField(
                                                              decoration: InputDecoration(
                                                                prefixIcon: IconButton(
                                                                  onPressed: () {
                                                                    Controller.oncancel(
                                                                      i,
                                                                    );
                                                                    Controller
                                                                            .items[i]
                                                                            .valorctrl
                                                                            .text =
                                                                        '';
                                                                  },
                                                                  icon: Icon(
                                                                    Icons
                                                                        .cancel_rounded,
                                                                  ),
                                                                ),
                                                              ),
                                                              controller:
                                                                  Controller
                                                                      .items[i]
                                                                      .valorctrl,
                                                              onChanged: (value) {
                                                                double? valor =
                                                                    double.tryParse(
                                                                      value
                                                                          .replaceAll(
                                                                            ",",
                                                                            '.',
                                                                          ),
                                                                    );
                                                                if (valor !=
                                                                    null) {
                                                                  Controller.onvalor(
                                                                    i,
                                                                    valor,
                                                                  );
                                                                }
                                                              },
                                                            ),
                                                          )
                                                        : Row(
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .center,
                                                            children: [
                                                              Container(
                                                                child:
                                                                    Controller
                                                                        .items[i]
                                                                        .isone
                                                                    ? IconButton(
                                                                        onPressed: () {
                                                                          Controller.onremove(
                                                                            i,
                                                                          );
                                                                        },
                                                                        icon: Icon(
                                                                          Icons
                                                                              .delete,
                                                                          size:
                                                                              18,
                                                                          color:
                                                                              Coloronboarding.onbordored,
                                                                        ),
                                                                        color: Coloronboarding
                                                                            .onbordteal,
                                                                      )
                                                                    : IconButton(
                                                                        onPressed: () {
                                                                          Controller.ondecrese(
                                                                            i,
                                                                          );
                                                                        },
                                                                        icon: Icon(
                                                                          Icons
                                                                              .remove,
                                                                          size:
                                                                              18,
                                                                          color:
                                                                              AppColor.appgray,
                                                                        ),
                                                                        color: Coloronboarding
                                                                            .onbordteal,
                                                                      ),
                                                                decoration: BoxDecoration(
                                                                  shape: BoxShape
                                                                      .circle,
                                                                  color: Coloronboarding
                                                                      .onbordteal,
                                                                ),
                                                              ),
                                                              SizedBox(
                                                                width: 3,
                                                              ),
                                                              Text(
                                                                Controller
                                                                    .items[i]
                                                                    .quantidade
                                                                    .toString(),
                                                                style:
                                                                    TextStyle(
                                                                      fontSize:
                                                                          18,
                                                                    ),
                                                              ),
                                                              SizedBox(
                                                                width: 3,
                                                              ),
                                                              Container(
                                                                child: IconButton(
                                                                  onPressed: () {
                                                                    Controller.onincres(
                                                                      i,
                                                                    );
                                                                  },
                                                                  icon: Icon(
                                                                    Icons.add,
                                                                    size: 18,
                                                                    color: AppColor
                                                                        .appgray,
                                                                  ),
                                                                  color: Coloronboarding
                                                                      .onbordteal,
                                                                ),
                                                                decoration: BoxDecoration(
                                                                  shape: BoxShape
                                                                      .circle,
                                                                  color: Coloronboarding
                                                                      .onbordteal,
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                    //--------- qunatidade/ price------
                                                    Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .center,
                                                      children: [
                                                        Text(
                                                          'R\$ ${Controller.items[i].price}',
                                                        ),
                                                        Text(
                                                          '/ ${Controller.items[i].quantidde}',
                                                        ),
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              SizedBox(height: 10),
                                              //----------totalvalor
                                              Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,

                                                children: [
                                                  Controller
                                                              .items[i]
                                                              .quantidde ==
                                                          'kilo'
                                                      ? Row(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .center,

                                                          children: [
                                                            SizedBox(
                                                              height: 10,
                                                            ),

                                                            InkWell(
                                                              onTap: () {
                                                                Controller
                                                                        .items[i]
                                                                        .isvalor =
                                                                    true;
                                                                Controller.update();
                                                              },
                                                              child: Text(
                                                                'compra com valor?',
                                                                style:
                                                                    TextStyle(
                                                                      fontSize:
                                                                          9,
                                                                    ),
                                                              ),
                                                            ),
                                                          ],
                                                        )
                                                      : SizedBox(),
                                                  Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                    children: [
                                                      Text('total valor   '),
                                                      Text(
                                                        Controller.itemvalor[i]
                                                            .toString(),
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),

                                        //details
                                      ],
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ),
                        SizedBox(height: 3),

                        Container(
                          width: MediaQuery.of(context).size.width,
                          height: MediaQuery.of(context).size.height / 3,
                          color: AppColor.appblue,

                          child: Column(
                            children: [
                              // title
                              Container(
                                width: MediaQuery.of(context).size.width,
                                color: Coloronboarding.onbordorangedeep,

                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      'Você tem um cupom de desconto? Clique aqui'
                                          .tr,
                                      style: TextStyle(
                                        fontSize: 15,
                                        color: AppColor.appgray,
                                      ),
                                    ),
                                    IconButton(
                                      icon: Icon(Icons.arrow_drop_down_circle),
                                      color: AppColor.appgray,
                                      onPressed: () {
                                        Controller.coupon = true;
                                        Controller.update();
                                      },
                                    ),
                                  ],
                                ),
                              ),

                              //---------------------------------------------------
                              //coupon
                              Expanded(
                                child: InkWell(
                                  onTap: () {
                                    Controller.coupon = true;
                                    Controller.update();
                                  },
                                  child: Container(
                                    width: MediaQuery.of(context).size.width,
                                    decoration: BoxDecoration(
                                      image: DecorationImage(
                                        image: AssetImage(
                                          'assets/images/logo.png',
                                        ),
                                      ),
                                      color: AppColor.appblue,
                                    ),

                                    child: Controller.coupon
                                        ? Column(
                                            children: [
                                              Row(
                                                children: [
                                                  Expanded(
                                                    child: Container(
                                                      padding: EdgeInsets.all(
                                                        8,
                                                      ),
                                                      child: TextField(
                                                        controller: Controller
                                                            .promocode,
                                                        decoration: InputDecoration(
                                                          prefixIcon: IconButton(
                                                            onPressed: () {
                                                              Controller
                                                                      .coupon =
                                                                  false;
                                                              Controller
                                                                      .promocodevalidMessage =
                                                                  '';
                                                              Controller
                                                                  .promocode
                                                                  .clear();
                                                              Controller.update();
                                                            },
                                                            icon: Icon(
                                                              Icons.cancel,
                                                            ),
                                                          ),

                                                          border: OutlineInputBorder(
                                                            borderSide: BorderSide(
                                                              width: 5,
                                                              color: Coloronboarding
                                                                  .onbordorangedeep,
                                                            ),
                                                            borderRadius:
                                                                BorderRadius.circular(
                                                                  15,
                                                                ),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    flex: 3,
                                                  ),
                                                  SizedBox(width: 5),
                                                  Container(
                                                    child: ElevatedButton(
                                                      onPressed: () {
                                                        Controller.validatepromocode();
                                                      },
                                                      child: Text('confirm '),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              Spacer(),
                                              Container(
                                                width: MediaQuery.of(
                                                  context,
                                                ).size.width,
                                                color: Colors.white.withOpacity(
                                                  0.5,
                                                ),
                                                child: Text(
                                                  Controller
                                                      .promocodevalidMessage,
                                                ),
                                              ),
                                            ],
                                          )
                                        : SizedBox(),
                                  ),
                                ),
                              ),

                              //the valor+ button to entrega page
                              Container(
                                decoration: BoxDecoration(
                                  color: Coloronboarding.onbordorangedeep,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceAround,
                                  children: [
                                    Text(
                                      'o valor de sua compras é  ',
                                      style: TextStyle(
                                        color: AppColor.appgray,
                                        fontSize: 18,
                                      ),
                                    ),
                                    Text(
                                      Controller.totalvalores.toStringAsFixed(
                                        2,
                                      ),
                                      style: TextStyle(
                                        color: AppColor.appgray,
                                        fontSize: 24,
                                      ),
                                    ),
                                    IconButton(
                                      onPressed: () async {
                                        if (Controller.totalvalores < 25.00) {
                                          Get.snackbar(
                                            'Desculpa',
                                            'o mínimo valor pra o pedido é R\$ 25.00',
                                            snackPosition: SnackPosition.BOTTOM,
                                            backgroundColor:
                                                Coloronboarding.onbordored,
                                            colorText: AppColor.appgray,
                                          );
                                        } else {
                                          await Controller.gotoentregapage();
                                          Get.toNamed(Routs.entrega);
                                        }
                                      },
                                      icon: Icon(
                                        Icons.arrow_circle_right_rounded,
                                        color: AppColor.appgray,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
          ),
        );
      },
    );
  }
}
