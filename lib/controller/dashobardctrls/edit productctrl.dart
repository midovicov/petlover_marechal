import 'dart:typed_data';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/constant/colors.dart';
import '../../core/constant/routes.dart';
import '../../core/functions/uploadimages.dart';

abstract class Editproductctrl extends GetxController {
  OnStart();
  OnEdit();
  OncategoryDog();
}

class Editproductctrlimp extends Editproductctrl {
  Uint8List? imageBytes;

  var offer = ''.obs;
  List<String> category = [];
  List<String> subcategory = [];
  var type = ''.obs;
  var quantidade = ''.obs;
  bool isCtegordog = false;
  bool isCtegorcat = false;
  bool isCtegorbird = false;
  bool isCtegorother = false;
  bool isSubDogA = false;
  bool isSubDogF = false;
  bool isSubCat = false;
  bool isSubCatCas = false;
  bool isSubCatF = false;
  bool isSubBirdZ = false;
  bool isSubBirdG = false;
  bool isSubOther = false;
  bool isfood = false;
  bool issnacks = false;
  bool isacess = false;
  bool isheig = false;
  bool isbrinc = false;
  bool ismed = false;
  bool istypeother = false;
  bool isloading = false;
  bool loading = true;
  late String id;
  bool isavaliable = true;
  bool isSaco = false;
  bool isKilo = false;
  bool isUnidade = false;

  final TextEditingController name = TextEditingController();
  final TextEditingController price = TextEditingController();
  final TextEditingController resume = TextEditingController();

  String imageurl_firebase = 'null';

  @override
  void onInit() {
    super.onInit();

    id = Get.arguments as String? ?? "";
    if (id.isEmpty) {
      Future.microtask(() {
        // هنا نفذ التنقل أو التغيير
        Get.offAllNamed(Routs.productspage);
      });
      return;
    }

    loading = true;
    Future.microtask(() {
      OnStart();
    });

    print('categoryis ${category.toString()}');
    print('id is -------$id -------');
    print(' the type is ------$type');
  }

  @override
  OnEdit() async {
    isloading = true;

    update();
    Map<String, dynamic> updatedData = {
      'produto': name.text,
      'vender': price.text,
      'categories': category,
      'subcategories': subcategory,
      'type': type.value,
      'quantidade': quantidade.value,
      'avaliable': isavaliable,
      'resume': resume.text,
    };

    // بس لو المستخدم اختار صورة جديدة
    if (imageBytes != null) {
      final imageUrl = await uploadToCloudinary(imageBytes!);
      updatedData['image'] = imageUrl;
    }

    try {
      await FirebaseFirestore.instance
          .collection('oscodes')
          .doc(id)
          .update(updatedData);
      isloading = false;
      update();

      Get.snackbar(
        'تعديل ناجح',
        'تم تعديل بيانات المنتج بنجاح',
        backgroundColor: AppColor.appgray,
        borderRadius: 20,
        borderWidth: 3,
        borderColor: AppColor.appblue,
        animationDuration: Duration(seconds: 1),
        colorText: Coloronboarding.onbordorangedeep,
        maxWidth: double.infinity / 2,
      );
      Get.offAllNamed(Routs.productspage);
    } catch (e) {
      Get.snackbar(
        'خطأ',
        'لم يتم تعديل البيانات تحقق من صحة المدخلات \nاو الاتصال بالانترنت',
        borderRadius: 20,
        borderColor: AppColor.appblue,
        backgroundColor: AppColor.appgray,
        colorText: Coloronboarding.onbordored,
        animationDuration: Duration(seconds: 1),
        maxWidth: double.infinity,
      );
    }
  }

  @override
  OnStart() async {
    final doc = await FirebaseFirestore.instance
        .collection('oscodes')
        .doc(id)
        .get();
    final data = doc.data();

    if (data != null) {
      name.text = data['produto'] ?? 'null';
      price.text = data['vender']?.toString() ?? 'null';
      resume.text = data['resume']?.toString() ?? 'não tem resumo ainda' ;
      category = List<String>.from(data['categories'] ?? []);
      subcategory = List<String>.from(data['subcategories'] ?? []);
      imageurl_firebase = data['image'] ?? 'null';

      type.value = (data['type'] ?? 'null').toString();
      quantidade.value = (data['quantidade'] ?? 'null').toString();
      isavaliable = (data['avaliable'] ?? true);

      update();
      isfood = type.value == 'ração';
      issnacks = type.value == 'snacks';
      isacess = type.value == 'Acessórios';
      isheig = type.value == 'higiene';
      ismed = type.value == 'Medicamentos';
      isbrinc = type.value == 'Brinquedos';
      istypeother = type.value == 'outros';
      isSaco = quantidade.value == 'saco';
      isKilo = quantidade.value == 'kilo';
      isUnidade = quantidade.value == 'unidade';

      update();
      if (category.contains('cachorros'.trim())) {
        isCtegordog = true;
        update();
      }
      if (category.contains('gatos'.trim())) {
        isCtegorcat = true;
        update();
      }
      if (category.contains('Pássaros'.trim())) {
        isCtegorbird = true;
        update();
      }
      if (category.contains('outros'.trim())) {
        isCtegorother = true;
        update();
      }
      //subcategory
      if (subcategory.contains('cachorros Adultos'.trim())) {
        isSubDogA = true;
        update();
      }
      if (subcategory.contains('cachorros Filhotes'.trim())) {
        isSubDogF = true;
        update();
      }
      if (subcategory.contains('gatos Adultos'.trim())) {
        isSubCat = true;
        update();
      }
      if (subcategory.contains('gatos Castrados'.trim())) {
        isSubCatCas = true;
        update();
      }
      if (subcategory.contains('gatos Filhotes'.trim())) {
        isSubCatF = true;
        update();
      }
      if (subcategory.contains('Aves domésticas'.trim())) {
        isSubBirdG = true;
        update();
      }
      if (subcategory.contains('Aves ornamentais'.trim())) {
        isSubBirdZ = true;
        update();
      }
      if (subcategory.contains('outros'.trim())) {
        isSubOther = true;
        update();
      }
      if (type.value == 'ração') {
        isfood = true;
        update();
      }
      print(' the type is ------$type'); // ← هنا المشكلة
    }
    loading = false;
    update();
  }

  @override
  OncategoryDog() {
    if (category.contains('cachorros')) {
      category.removeWhere((item) => item == ('cachorros'));
      update();
    } else {
      category.add('cachorros');
    }
    isCtegordog = category.contains('cachorros');
    update();
  }

  void Oncategorycat() {
    if (category.contains('gatos')) {
      category.removeWhere((item) => item == ('gatos'));
      update();
    } else {
      category.add('gatos');
    }
    isCtegorcat = category.contains('gatos');
    update();
  }

  void Oncategorybirds() {
    if (category.contains('Pássaros'.trim())) {
      category.removeWhere((item) => item == ('Pássaros'.trim()));
      update();
    } else {
      category.add('Pássaros'.trim());
    }
    isCtegorbird = category.contains('Pássaros'.trim());
    update();
  }

  void Oncategoryother() {
    if (category.contains('outros'.trim())) {
      category.removeWhere((item) => item == ('outros'.trim()));
      update();
    } else {
      category.add('outros'.trim());
    }
    isCtegorother = category.contains('outros'.trim());
    update();
  }

  void OnsubcategoryDogA() {
    if (subcategory.contains('cachorros Adultos'.trim())) {
      subcategory.removeWhere((item) => item == ('cachorros Adultos'.trim()));
      update();
    } else {
      subcategory.add('cachorros Adultos'.trim());
    }
    isSubDogA = subcategory.contains('cachorros Adultos'.trim());
    update();
  }

  void OnsubcategoryDogF() {
    if (subcategory.contains('cachorros Filhotes'.trim())) {
      subcategory.removeWhere((item) => item == ('cachorros Filhotes').trim());
      update();
    } else {
      subcategory.add('cachorros Filhotes'.trim());
    }
    isSubDogF = subcategory.contains('cachorros Filhotes'.trim());
    update();
  }

  void OnsubcategoryCat() {
    if (subcategory.contains('gatos Adultos'.trim())) {
      subcategory.removeWhere((item) => item == ('gatos Adultos').trim());
      update();
    } else {
      subcategory.add('gatos Adultos'.trim());
    }
    isSubCat = subcategory.contains('gatos Adultos'.trim());
    update();
  }

  void OnsubcategoryCatF() {
    if (subcategory.contains('gatos Filhotes'.trim())) {
      subcategory.removeWhere((item) => item == ('gatos Filhotes').trim());
      update();
    } else {
      subcategory.add('gatos Filhotes'.trim());
    }
    isSubCatF = subcategory.contains('gatos Filhotes'.trim());
    update();
  }

  void OnsubcategoryCatCas() {
    if (subcategory.contains('gatos Castrados'.trim())) {
      subcategory.removeWhere((item) => item == ('gatos Castrados').trim());
      update();
    } else {
      subcategory.add('gatos Castrados'.trim());
    }
    isSubCatCas = subcategory.contains('gatos Castrados'.trim());
    update();
  }

  void OnsubcategorybirdsZ() {
    if (subcategory.contains('Aves ornamentais'.trim())) {
      subcategory.removeWhere((item) => item == ('Aves ornamentais').trim());
      update();
    } else {
      subcategory.add('Aves ornamentais'.trim());
    }
    isSubBirdZ = subcategory.contains('Aves ornamentais'.trim());
    update();
  }

  void OnsubcategorybirdsG() {
    if (subcategory.contains('Aves domésticas'.trim())) {
      subcategory.removeWhere((item) => item == ('Aves domésticas ').trim());
      update();
    } else {
      subcategory.add('Aves domésticas'.trim());
    }
    isSubBirdG = subcategory.contains('Aves domésticas'.trim());
    update();
  }

  void OnsubcategoryOthers() {
    if (subcategory.contains('outros'.trim())) {
      subcategory.removeWhere((item) => item == ('outros').trim());
      update();
    } else {
      subcategory.add('outros'.trim());
    }
    isSubOther = subcategory.contains('outros'.trim());
    update();
  }

  void Onfood() {
    if (type.value == 'ração'.trim()) {
      type.value = '';
      update();
    } else {
      type.value = 'ração'.trim();
      update();
    }
    RestTtpebuttons();
    isfood = type.value == 'ração';
    update();
  }

  void Onsnacks() {
    if (type.value == 'snacks'.trim()) {
      type.value = '';
      update();
    } else {
      type.value = 'snacks'.trim();
      update();
    }
    RestTtpebuttons();
    issnacks = type.value == 'snacks';

    update();
    print(type.value);
  }

  void OnAcessorios() {
    if (type.value == 'Acessórios'.trim()) {
      type.value = '';
      update();
    } else {
      type.value = 'Acessórios'.trim();
      update();
    }
    RestTtpebuttons();
    isacess = type.value == 'Acessórios';
    update();
  }

  void Onhigiene() {
    if (type.value == 'higiene'.trim()) {
      type.value = '';
      update();
    } else {
      type.value = 'higiene'.trim();
      update();
    }
    RestTtpebuttons();
    isheig = type.value == 'higiene';
    update();
  }

  void OnMedicamentos() {
    if (type.value == 'Medicamentos'.trim()) {
      type.value = '';
      update();
    } else {
      type.value = 'Medicamentos'.trim();
      update();
    }
    RestTtpebuttons();
    ismed = type.value == 'Medicamentos';
    update();
  }

  void OnBrinquedos() {
    if (type.value == 'Brinquedos'.trim()) {
      type.value = '';
      update();
    } else {
      type.value = 'Brinquedos'.trim();
      update();
    }
    RestTtpebuttons();
    isbrinc = type.value == 'Brinquedos';
    update();
  }

  void OnOtherType() {
    if (type.value == 'outros'.trim()) {
      type.value = '';
      update();
    } else {
      type.value = 'outros'.trim();
      update();
    }
    RestTtpebuttons();
    istypeother = type.value == 'outros';
    update();
  }

  void onSaco() {
    if (quantidade.value == 'saco'.trim()) {
      quantidade.value = '';
      update();
    } else {
      quantidade.value = 'saco'.trim();
      update();
    }
    restquantidade();
    isSaco = quantidade.value == 'saco';
    update();
  }

  void onkilo() {
    if (quantidade.value == 'kilo'.trim()) {
      quantidade.value = '';
      update();
    } else {
      quantidade.value = 'kilo'.trim();
      update();
    }
    restquantidade();
    isKilo = quantidade.value == 'kilo';
    update();
  }

  void onUnidade() {
    if (quantidade.value == 'unidade'.trim()) {
      quantidade.value = '';
      update();
    } else {
      quantidade.value = 'unidade'.trim();
      update();
    }
    restquantidade();
    isUnidade = quantidade.value == 'unidade';
    update();
    print(quantidade.value);
  }

  void restquantidade() {
    isKilo = false;
    isSaco = false;
    isUnidade = false;
  }

  void RestTtpebuttons() {
    isfood = false;
    issnacks = false;
    isacess = false;
    isheig = false;
    isbrinc = false;
    ismed = false;
    istypeother = false;
  }

  Future<void> pickImage() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.image,
      withData: true,
    );
    if (result != null && result.files.single.bytes != null) {
      imageBytes = result.files.single.bytes;
      update();
    }
  }
}
