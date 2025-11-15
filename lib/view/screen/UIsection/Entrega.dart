import 'package:petlover_marechal/controller/UIctrls/ItemsCarCTRL.dart';
import 'package:petlover_marechal/core/constant/Texts.dart';
import 'package:petlover_marechal/core/constant/routes.dart';
import 'package:petlover_marechal/view/widget/UI%20widgets/entregascreenwidget.dart';
import 'package:flutter/material.dart';
import 'package:petlover_marechal/core/constant/colors.dart';
import 'package:get/get.dart';
import 'package:responsive_framework/responsive_framework.dart';

class Entrega extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    Get.put(ItemCarImp());
    return GetBuilder<ItemCarImp>(
      builder: (controller) => Scaffold(
        body: SafeArea(
          child: Stack(
            children: [
              Positioned(
                right: -20,
                bottom: -75,
                child: Opacity(
                  opacity: 0.3,
                  child: Image(
                    image: AssetImage('assets/images/pagamento.png'),
                    fit: BoxFit.contain,
                    width: 300,
                    height: 400,
                  ),
                ),
              ),
              SingleChildScrollView(
                child: Container(
                  padding: EdgeInsets.all(8),
                  width: MediaQuery.of(context).size.width,
                  height: MediaQuery.of(context).size.height,
                  child: Column(
                    children: [
                      // intro
                      Container(
                        width: MediaQuery.of(context).size.width,
                        padding: EdgeInsets.symmetric(
                          vertical: 5,
                          horizontal: 10,
                        ),
                        child: Text(
                          EntregaText.EntregaIntro,
                          style: TextStyle(
                            fontSize: 13,
                            color: AppColor.appgray,
                          ),
                        ),
                      ),
                      // areas
                      DropdownButtonEntrega(
                        value: controller.areaname,
                        arealist: controller.areaLista,
                        onchange: controller.onchagedareaentrega,
                      ),

                      //calculater
                      Container(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Text(
                              'valor de sua compras: ${controller.totalvalores.toString()}',
                            ),

                            Text('valor de Entrega :  ${controller.entrega}'),
                            controller.applythecopoum
                                ? Column(
                                    children: [
                                      InkWell(
                                        child: Text(
                                          'Quero Applicar o copoum',
                                          style: TextStyle(
                                            color: AppColor.appgray,
                                            fontSize: 14,
                                          ),
                                        ),
                                        onTap: () async {
                                          await controller.onvalidcoupom();
                                          controller.onvaloresprapagamento();
                                        },
                                      ),

                                      Text(
                                        ' Total de desconto: -${controller.coupom.toString()}',
                                      ),
                                    ],
                                  )
                                : Text(
                                    'Total de desconto:  -${controller.coupom.toString()}',
                                  ),
                            Text(
                              'ــــــــــــــــــــــــــــــــــــــــــــــــ',
                            ),

                            Text(
                              'Total  de Compra:  ${controller.valoresdepagamento.toStringAsFixed(2)}',
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 5),
                      Column(
                        children: [
                          //nome
                          TextField(
                            controller: controller.name,
                            decoration: InputDecoration(
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(20),
                                borderSide: BorderSide(
                                  width: 6,
                                  color: AppColor.appgray,
                                ),
                              ),
                              labelText: 'O Nome',
                            ),
                          ),
                          SizedBox(height: 5),
                          //celular
                          TextField(
                            controller: controller.celular,
                            keyboardType: TextInputType.phone,
                            decoration: InputDecoration(
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(20),
                                borderSide: BorderSide(
                                  width: 6,
                                  color: AppColor.appgray,
                                ),
                              ),
                              labelText: 'Whatsapp',
                            ),
                          ),
                          SizedBox(height: 5),
                          //celular
                          TextField(
                            controller: controller.endresso,

                            keyboardAppearance: Brightness.light,
                            maxLines: 5,
                            minLines: 1,
                            decoration: InputDecoration(
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(20),
                                borderSide: BorderSide(
                                  width: 6,
                                  color: AppColor.appgray,
                                ),
                              ),
                              labelText: 'Endereço',
                            ),
                          ),
                          SizedBox(height: 5),
                          TextField(
                            controller: controller.information,

                            keyboardAppearance: Brightness.light,
                            maxLines: 5,
                            minLines: 1,
                            decoration: InputDecoration(
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(20),
                                borderSide: BorderSide(
                                  width: 6,
                                  color: AppColor.appgray,
                                ),
                              ),
                              labelText: 'Informações',
                            ),
                          ),
                          SizedBox(height: 2),
                          Container(
                            width: double.infinity,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: AppColor.appgray,
                            ),
                            child: Text('Qual é o forma de pagamento ?'),
                          ),

                          //pagamento
                          Container(
                            padding: EdgeInsets.all(10),

                            child: Row(
                              children: [
                                Expanded(
                                  child: InkWell(
                                    child: Container(
                                      height: 50,
                                      margin: EdgeInsets.symmetric(
                                        horizontal: 3,
                                      ),
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        image: DecorationImage(
                                          image: AssetImage(
                                            'assets/images/real.png',
                                          ),
                                        ),

                                        color: const Color.fromARGB(
                                          255,
                                          255,
                                          255,
                                          255,
                                        ),
                                        border: Border.all(
                                          color:
                                              controller.medo_de_pagamento ==
                                                  'Dinheiro'
                                              ? const Color.fromARGB(
                                                  255,
                                                  251,
                                                  255,
                                                  31,
                                                )
                                              : const Color.fromARGB(
                                                  255,
                                                  245,
                                                  245,
                                                  245,
                                                ),
                                          width: 3,
                                        ),
                                      ),
                                    ),
                                    onTap: () {
                                      controller.pagacomDinhero();
                                    },
                                  ),
                                ),
                                //-----------------cartão
                                Expanded(
                                  child: InkWell(
                                    child: Container(
                                      height: 50,
                                      margin: EdgeInsets.symmetric(
                                        horizontal: 3,
                                      ),
                                      decoration: BoxDecoration(
                                        image: DecorationImage(
                                          image: AssetImage(
                                            'assets/images/maq.png',
                                          ),
                                          fit: BoxFit.contain,
                                        ),

                                        shape: BoxShape.circle,
                                        color: Coloronboarding.onbordteal,
                                        border: Border.all(
                                          color:
                                              controller.medo_de_pagamento ==
                                                  'Cartão'
                                              ? const Color.fromARGB(
                                                  255,
                                                  251,
                                                  255,
                                                  31,
                                                )
                                              : const Color.fromARGB(
                                                  255,
                                                  245,
                                                  245,
                                                  245,
                                                ),
                                          width: 3,
                                        ),
                                      ),
                                      //   child: Image.asset('assets/images/maq.png',fit: BoxFit.contain,height: 75),
                                    ),
                                    onTap: () {
                                      controller.pagacomCartao();
                                    },
                                  ),
                                ),
                                //---------------pix
                                Expanded(
                                  child: InkWell(
                                    child: Container(
                                      height: 50,
                                      margin: EdgeInsets.symmetric(
                                        horizontal: 3,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Coloronboarding.onbordteal,
                                        shape: BoxShape.circle,
                                        image: DecorationImage(
                                          image: AssetImage(
                                            'assets/images/pix.png',
                                          ),
                                          fit: BoxFit.contain,
                                        ),

                                        border: Border.all(
                                          color:
                                              controller.medo_de_pagamento ==
                                                  'PIX'
                                              ? const Color.fromARGB(
                                                  255,
                                                  251,
                                                  255,
                                                  31,
                                                )
                                              : const Color.fromARGB(
                                                  255,
                                                  245,
                                                  245,
                                                  245,
                                                ),
                                          width: 3,
                                        ),
                                      ),
                                      //  child: Image.asset('assets/images/pix.png',fit: BoxFit.contain,height: 75),
                                    ),
                                    onTap: () {
                                      controller.pagacomPIX();
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                bottom: 0,
                left: MediaQuery.of(context).size.width / 4,
                child: Container(
                  width: MediaQuery.of(context).size.width / 2,
                  child: ElevatedButton(
                    onPressed: () async {
                      await controller.onsubmitCOMPRA_Agora();
                    },
                    child: Text('Compre Agora'),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
