import 'package:petlover_marechal/controller/dashobardctrls/edit%20productctrl.dart';
import 'package:petlover_marechal/core/constant/colors.dart';
import 'package:petlover_marechal/view/widget/dashboardwidget/EditproudctTitle.dart';
import 'package:petlover_marechal/view/widget/dashboardwidget/buttonsOFedit.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'package:skeletonizer/skeletonizer.dart';

class EditProducts extends StatelessWidget {
  const EditProducts({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isTablet = ResponsiveBreakpoints.of(context).isTablet;
    final isphone = ResponsiveBreakpoints.of(context).isPhone;
    final isdesktop = ResponsiveBreakpoints.of(context).isDesktop;
    Get.put(Editproductctrlimp());

    return GetBuilder<Editproductctrlimp>(
      init: Get.find<Editproductctrlimp>(),

      builder: (controller) => Skeletonizer(
        enabled: controller.loading,
        enableSwitchAnimation: true,
        containersColor: AppColor.appgray,
        effect: ShimmerEffect(
          duration: Duration(milliseconds: 200),
          baseColor: AppColor.appteal,
          highlightColor: AppColor.appgray,
          begin: AlignmentGeometry.directional(0, 0),
          end: AlignmentGeometry.directional(10, 10),
        ),
        child: Scaffold(
          backgroundColor: AppColor.appgray,
          appBar: AppBar(
            actionsPadding: EdgeInsets.symmetric(horizontal: 10),
            actions: [
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: controller.isavaliable
                      ? Colors.deepOrangeAccent
                      : AppColor.appgray,
                ),
                onPressed: () {
                  controller.isavaliable = !controller.isavaliable;
                  controller.update();
                },
                child: Text('Avaliable'),
              ),
            ],
            title: controller.isloading
                ? CircularProgressIndicator(
                    color: Coloronboarding.onbordorangedeep,
                    strokeAlign: 2,
                    strokeWidth: 2,
                  )
                :  Text("Atualização dos dados do produto".tr),
          ),
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // الحقول
                      Expanded(
                        flex: 2,
                        child: Column(
                          children: [
                            TextField(
                              controller: controller.name,
                              decoration: InputDecoration(labelText: 'o nome'.tr),
                            ),
                            const SizedBox(height: 10),
                            TextField(
                              controller: controller.price,
                              decoration: InputDecoration(labelText: 'o preço'.tr),
                            ),
                            const SizedBox(height: 10),
                          ],
                        ),
                      ),
                      const SizedBox(width: 16),
                      // الصورة
                      controller.imageurl_firebase == "null" ||
                              controller.imageurl_firebase == null ||
                              controller.imageurl_firebase == ''
                          ? Expanded(
                              flex: 1,
                              child: InkWell(
                                onTap: controller.pickImage,

                                child: controller.imageBytes != null
                                    ? Image.memory(
                                        controller.imageBytes!,
                                        height: 150,
                                      )
                                    : Image.asset(
                                        'assets/dashboard/arrived.png',
                                        height: 150,
                                        fit: BoxFit.cover,
                                      ),
                              ),
                            )
                          : Expanded(
                              flex: 1,
                              child: Column(
                                children: [
                                  InkWell(
                                    onTap: controller.pickImage,

                                    child: controller.imageBytes != null
                                        ? Image.memory(
                                            controller.imageBytes!,
                                            height: 150,
                                          )
                                        : Image.network(
                                            controller.imageurl_firebase,
                                            height: 150,
                                            fit: BoxFit.cover,
                                          ),
                                  ),
                                ],
                              ),
                            ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: controller.isSaco
                              ? Colors.deepOrangeAccent
                              : AppColor.appgray,
                        ),
                        onPressed: () {
                          controller.onSaco();
                        },
                        child: Text('saco'),
                      ),

                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: controller.isKilo
                              ? Colors.deepOrangeAccent
                              : AppColor.appgray,
                        ),
                        onPressed: () {
                          controller.onkilo();
                        },
                        child: Text('kilo'),
                      ),

                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: controller.isUnidade
                              ? Colors.deepOrangeAccent
                              : AppColor.appgray,
                        ),
                        onPressed: () {
                          controller.onUnidade();
                        },
                        child: Text('unidade'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  SectionsTitles(title: 'الاقسام'.tr),
                  Row(
                    children: [
                      Expanded(
                        child: ButtonOfEdit(

                          ontap: controller.OncategoryDog,
                          buttonlabel: 'كلاب'.trim().tr,
                          isbool: controller.isCtegordog,
                        ),
                      ),
                      SizedBox(width: 5),
                      Expanded(
                        child: ButtonOfEdit(
                          ontap: controller.Oncategorycat,
                          buttonlabel: 'قطط'.trim().tr,
                          isbool: controller.isCtegorcat,
                        ),
                      ),
                      SizedBox(width: 5),
                      Expanded(
                        child: ButtonOfEdit(
                          ontap: controller.Oncategorybirds,
                          buttonlabel: 'طيور'.trim().tr,
                          isbool: controller.isCtegorbird,
                        ),
                      ),
                      SizedBox(width: 5),
                      Expanded(
                        child: ButtonOfEdit(
                          ontap: controller.Oncategoryother,
                          buttonlabel: 'اخري'.trim().tr,
                          isbool: controller.isCtegorother,
                        ),
                      ),
                    ],
                  ),
                  SectionsTitles(title: 'الاقسام الفرعية'.tr),

                  const SizedBox(height: 10),
                  Container(
                    color: Colors.white,
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: ButtonOfEdit(
                                ontap: controller.OnsubcategoryDogA,
                                buttonlabel: 'كلاب بالغة'.trim().tr,
                                isbool: controller.isSubDogA,
                              ),
                            ),
                            SizedBox(width: 5),
                            Expanded(
                              child: ButtonOfEdit(
                                ontap: controller.OnsubcategoryDogF,
                                buttonlabel: 'جرو'.trim().tr,
                                isbool: controller.isSubDogF,
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Expanded(
                              child: ButtonOfEdit(
                                ontap: controller.OnsubcategoryCat,
                                buttonlabel: 'قطط'.trim().tr,
                                isbool: controller.isSubCat,
                              ),
                            ),
                            SizedBox(width: 5),
                            Expanded(
                              child: ButtonOfEdit(
                                ontap: controller.OnsubcategoryCatCas,
                                buttonlabel: 'قطط مخصية'.trim().tr,
                                isbool: controller.isSubCatCas,
                              ),
                            ),
                            SizedBox(width: 5),
                            Expanded(
                              child: ButtonOfEdit(
                                ontap: controller.OnsubcategoryCatF,
                                buttonlabel: 'قطط صغيرة'.trim().tr,
                                isbool: controller.isSubCatF,
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Expanded(
                              child: ButtonOfEdit(
                                ontap: controller.OnsubcategorybirdsZ,
                                buttonlabel: 'طيور زينة'.trim().tr,
                                isbool: controller.isSubBirdZ,
                              ),
                            ),
                            SizedBox(width: 5),
                            Expanded(
                              child: ButtonOfEdit(
                                ontap: controller.OnsubcategorybirdsG,
                                buttonlabel: 'طيور منزلية'.trim().tr,
                                isbool: controller.isSubBirdG,
                              ),
                            ),
                            SizedBox(width: 5),
                            Expanded(
                              child: ButtonOfEdit(
                                ontap: controller.OnsubcategoryOthers,
                                buttonlabel: 'اخري'.trim().tr,
                                isbool: controller.isSubOther,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 12),
                  SectionsTitles(title: 'نوع المنتج'.tr),

                  Row(
                    children: [
                      Expanded(
                        child: ButtonOfEdit(
                          ontap: controller.Onfood,
                          buttonlabel: 'طعام'.trim().tr,
                          isbool: controller.isfood,
                        ),
                      ),
                      SizedBox(width: 5),
                      Expanded(
                        child: ButtonOfEdit(
                          ontap: controller.Onsnacks,
                          buttonlabel: 'سناكس'.trim().tr,
                          isbool: controller.issnacks,
                        ),
                      ),
                      SizedBox(width: 5),
                      Expanded(
                        child: ButtonOfEdit(
                          ontap: controller.OnAcessorios,
                          buttonlabel: 'اكسسوارات'.trim().tr,
                          isbool: controller.isacess,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: ButtonOfEdit(
                          ontap: controller.Onhigiene,
                          buttonlabel: 'نظافة'.trim().tr,
                          isbool: controller.isheig,
                        ),
                      ),
                      SizedBox(width: 5),
                      Expanded(
                        child: ButtonOfEdit(
                          ontap: controller.OnMedicamentos,
                          buttonlabel: 'ادوية'.trim().tr,
                          isbool: controller.ismed,
                        ),
                      ),
                      SizedBox(width: 5),
                      Expanded(
                        child: ButtonOfEdit(
                          ontap: controller.OnBrinquedos,
                          buttonlabel: 'العاب'.trim().tr,
                          isbool: controller.isbrinc,
                        ),
                      ),
                      SizedBox(width: 5),
                      Expanded(
                        child: ButtonOfEdit(
                          ontap: controller.OnOtherType,
                          buttonlabel: 'اخري'.trim().tr,
                          isbool: controller.istypeother,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10,),
                  SectionsTitles(title: 'Resumo'.tr),

                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    width: MediaQuery.sizeOf(context).width,
                    height: 200,
                    child: TextField(
                      controller: controller.resume,
                      expands: true,
                      maxLines: null,
                      minLines: null,
                      textAlignVertical: TextAlignVertical.top,
                      decoration: InputDecoration(
                        hintText: ' o resumo',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                        )

                      ),

                    ),
                  ),

                  // زرار االتحديث
                  const SizedBox(height: 20),
                  Center(
                    child: SizedBox(
                      width: Get.width / 2,
                      child: ElevatedButton(
                        onPressed: () {
                          controller.OnEdit();
                        },

                        child: Text("تحدبث".tr),
                      ),
                    ),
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
