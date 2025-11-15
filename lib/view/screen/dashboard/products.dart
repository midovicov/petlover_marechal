import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:petlover_marechal/controller/dashobardctrls/dashproudctsctrl.dart';
import 'package:petlover_marechal/core/constant/colors.dart';
import 'package:petlover_marechal/core/constant/routes.dart';
import 'package:petlover_marechal/view/widget/productwidget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Products extends StatelessWidget {
  final Dashproductsctrlimp controller = Get.put(Dashproductsctrlimp());

  Products({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final paddingValue = screenWidth * 0.03;

    return Scaffold(
      backgroundColor: AppColor.appgray,
      appBar: AppBar(
        backgroundColor: AppColor.appgray,
        title: LayoutBuilder(
          builder: (context, constraints) {
            return SizedBox(
              width: constraints.maxWidth * 0.75,
              child: TextField(
                style: const TextStyle(color: Colors.black),
                decoration: InputDecoration(
                  hintText: 'Buscar produto...',
                  hintStyle: const TextStyle(color: Colors.black54),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide.none,
                  ),
                  prefixIcon: const Icon(
                    Icons.search,
                    color: Colors.deepOrange,
                  ),
                ),
                onChanged: (value) {
                  controller.searchText.value = value.toLowerCase();
                },
              ),
            );
          },
        ),
        centerTitle: true,
      ),

      /// ✅ هنا بقى Obx بدل StreamBuilder
      body: Obx(() {
        final docs = controller.filteredProducts;

        if (docs.isEmpty) {
          return const Center(
            child: Text(
              "Nenhum produto encontrado.",
              style: TextStyle(color: Colors.black),
            ),
          );
        }

        return ListView.builder(
          itemCount: docs.length,
          itemBuilder: (context, i) {
            final data = docs[i].data() as Map<String, dynamic>;
            final docId = docs[i].id;

            return InkWell(
              onTap: () {
                // ممكن تروح لصفحة تعديل أو عرض تفاصيل
              },
              onLongPress: () {
                showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: const Text(
                      'DELETAR O PRODUTO',
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.deepOrange,
                      ),
                    ),
                    content: const Text(
                      'Você vai deletar esse produto, viu?',
                      style: TextStyle(color: Colors.black),
                    ),
                    actions: [
                      ElevatedButton(
                        onPressed: () async {
                          await controller.deleteProduct(docId);
                          Navigator.of(context).pop();
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.black54.withOpacity(0.8),
                        ),
                        child: const Text(
                          'Tá certo',
                          style: TextStyle(color: Colors.deepOrange),
                        ),
                      ),
                    ],
                  ),
                );
              },
              child: Cardg(
                edit: () {
                  Get.toNamed(Routs.editproductspage, arguments: docId);
                },
                num: Icons.edit,
                code: data["code"] ?? '',
                produto: data["produto"] ?? '',
                count: data["count"]?.toString() ?? '',
                price: data["preço"]?.toString() ?? '',
                vender: data["vender"] ?? '',
                lucro: data["lcuro"] ?? '',
                tipo: data["tipo"] ?? '',
                ontap: () {},
              ),
            );
          },
          padding: EdgeInsets.all(paddingValue),
          physics: const BouncingScrollPhysics(),
        );
      }),
    );
  }
}
