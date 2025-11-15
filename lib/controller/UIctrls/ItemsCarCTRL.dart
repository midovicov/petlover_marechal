import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:petlover_marechal/core/constant/Texts.dart';
import 'package:petlover_marechal/core/constant/colors.dart';
import 'package:petlover_marechal/core/constant/routes.dart';
import 'package:petlover_marechal/core/services/AppServices.dart';
import 'package:petlover_marechal/view/screen/UIsection/Pagamento.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import '../../data/model/CaritemModel.dart';

abstract class ItemCarCtrl extends GetxController {}

class ItemCarImp extends ItemCarCtrl {
  RxList<Caritemmodel> items =
      <Caritemmodel>[].obs; // قائمة المنتجات اللي بنجيبها
  late List<String> ids = []; // قائمة الids في الشيرد بريفرنس

  late String valorprapagamento; //  القيمة اللي هتنضاف في لينك الدفع
  late bool isloading = true;
  late List<double> itemvalor = []; // قائمة القيم اللي بنجمعها بعد كدو
  late double totalvalores = 0.0; // مجموع المبلغ
  final prefs = Get.find<AppServices>().sharedPreferences;
  //----------------------------  p o r o m o c o d e s--------------
  double coupom = 0.0;
  bool coupon = false;
  TextEditingController promocode = TextEditingController();
  String promocodevalidMessage = '';
  late double coupomvalue = 0;
  late String coupomtype = '';
  late String coupomapplies = '';
  late bool isvalid = false;
  bool applythecopoum = false;
  // Entrega Dropdownbutton//
  final List<String> areaLista = [
    'Denison',
    'Ferreira Construções',
    'C.Manguaba',
    'Sendpol',
    'Casarão',
    'Forro de Rfael',
    'CompraMais',
    'UPA',
    'Pedras',
  ];
  String areaname = 'Sendpol';
  // ---------------entrega page------------------
  TextEditingController celular = TextEditingController();
  TextEditingController name = TextEditingController();
  TextEditingController endresso = TextEditingController();
  TextEditingController information = TextEditingController();
  late String medo_de_pagamento = '';
  double entrega = 0.0;
  late double valoresdepagamento = 0.00;
  // ---------------- pagamento online----------------
  late String urlpagamento = ''; // لينك الدفع

  //---------------- functions-------------
  @override
  onReady() {
    super.onReady();

    bringtheitems();
  }

  // bring the data from database
  Future<List<Caritemmodel>> bringtheitems() async {
    isloading;
    final String currentuser = await FirebaseAuth.instance.currentUser!.uid;
    final String shareduid = prefs.getString('user_id')!;
    print('your id is $ids');

    ids = prefs.getStringList('ids_$shareduid') ?? [];
    print('your ids is $shareduid');
    items.clear();
    for (String id in ids) {
      DocumentSnapshot doc = await FirebaseFirestore.instance
          .collection('oscodes')
          .doc(id)
          .get();
      if (doc.exists) {
        items.add(
          Caritemmodel.fromMap(doc.data() as Map<String, dynamic>, doc.id),
        );
      }
    }
    itemvalor = List.generate(
      items.length,
      (index) => items[index].quantidade * items[index].price,
    );
    Ontotalvalor();

    isloading = false;
    update();

    return items;
  }

  // card items  counter    +,-, delete
  onincres(int i) {
    items[i].quantidade++;
    items[i].isone = false;
    itemvalor[i] = items[i].quantidade.toDouble() * items[i].price;
    Ontotalvalor();

    update();
  }

  ondecrese(int i) {
    if (items[i].quantidade > 1) {
      items[i].quantidade--;
    }
    items[i].isone = items[i].quantidade == 1;
    itemvalor[i] = items[i].quantidade.toDouble() * items[i].price;
    Ontotalvalor();

    update();
  }

  onremove(int i) {
    final pref = Get.find<AppServices>().sharedPreferences;
    final String? userid = pref.getString('user_id');
    ids = pref.getStringList('ids_$userid') ?? [];
    if (ids.contains(items[i].itemID)) {
      ids.remove(items[i].itemID);
      items.removeAt(i);
      pref.setStringList('ids_$userid', ids);
      itemvalor.removeAt(i);

      Ontotalvalor();

      update();
    }
  }

  // sum total valor of each item
  Ontotalvalor() {
    print('your item valor is $itemvalor');
    totalvalores = 0.0;
    for (double valor in itemvalor) {
      totalvalores += valor;
    }
    update();
  }

  //calculate the valor
  onvalor(int i, double value) {
    itemvalor[i] = value;
    Ontotalvalor();
    update();
  }

  // i changed my mind and dont wanna buy by valores  i will buy by kil
  oncancel(int i) {
    items[i].isvalor = false;
    itemvalor[i] = items[i].quantidade * items[i].price;
    Ontotalvalor();
    update();
  }

  // -------------promocode functions -------------------------
  //check promocode validation
  Future<bool> validatepromocode() async {
    final String code = promocode.text;
    final userid = prefs.getString('');
    try {
      final codedoc = await FirebaseFirestore.instance
          .collection('promocodes')
          .doc(code.trim())
          .get();
      if (!codedoc.exists) {
        promocodevalidMessage = 'ESSE CODÍGO NÃO ESXISTE';
        update();
        return false;
      }
      final data = codedoc.data()!;
      if (data['Active'] == false) {
        promocodevalidMessage = 'ESSE CODÍGO ACABOU';
        update();

        return false;
      }
      final expireday = data['expired'];
      if ((expireday as Timestamp).toDate().isBefore(DateTime.now())) {
        promocodevalidMessage = 'ESSE CODÍGO ACABOU';
        update();
        return false;
      }
      final minorder = data['minpedido'];
      if (minorder > totalvalores) {
        promocodevalidMessage = 'NÃO TEM O MÍNIMO VALOR PRA USAR ESSE CÓDIGO';
        update();
        return false;
      }
      final usageDoc = await FirebaseFirestore.instance
          .collection('promocodes')
          .doc(code.trim())
          .collection('usages')
          .doc(userid)
          .get();
      if (!usageDoc.exists) {
        promocodevalidMessage = 'PODE USAR ESSA CÓDIGO';
        coupomapplies = data['appliesto'];
        coupomtype = data['type'];
        coupomvalue = data['value'];
        applythecopoum = true;
        update();
        return true;
      }
      final usagedata = usageDoc.data()!;
      int usagecount = usagedata['count'] ?? 0;
      final Maxusage = (data['maxusage'] ?? 0).toInt();
      if (usagecount >= Maxusage) {
        promocodevalidMessage = 'NÃO PODER USAR ESSA CÓDIGO MAIS';
        update();
        return false;
      }
      promocodevalidMessage = 'PODER USAR ESSA CÓDIGO';
      coupomapplies = data['appliesto'];
      coupomtype = data['type'];
      coupomvalue = data['value'];
      applythecopoum = true;
      update();
      return true;
    } catch (e) {
      print(e);
      promocodevalidMessage = '$e';
      update();
      return false;
    }
  }

  // how to apply the  valid promocode
  onvalidcoupom() async {
    isvalid = await validatepromocode();
    if (isvalid &&
        coupomapplies == offervalues.delivery &&
        coupomtype == offervalues.percentage) {
      coupom = (entrega * coupomvalue) / 100;
    }
    if (isvalid &&
        coupomapplies == offervalues.compras &&
        coupomtype == offervalues.percentage) {
      coupom = (totalvalores * coupomvalue) / 100;
    }
    if (isvalid &&
        coupomapplies == offervalues.both &&
        coupomtype == offervalues.percentage) {
      coupom = ((totalvalores + entrega) * coupomvalue) / 100;
    }
    if (isvalid &&
        coupomapplies == offervalues.delivery &&
        coupomtype == offervalues.fixed) {
      coupom = entrega - coupomvalue;
    }
    if (isvalid &&
        coupomapplies == offervalues.compras &&
        coupomtype == offervalues.fixed) {
      coupom = totalvalores - coupomvalue;
    }
    if (isvalid &&
        coupomapplies == offervalues.both &&
        coupomtype == offervalues.fixed) {
      coupom = (totalvalores + entrega) - coupomvalue;
    }
  }

  //------------------------------------------------------
  // Entrega page
  onvaloresprapagamento() {
    valoresdepagamento = totalvalores + entrega - coupom;
    valorprapagamento = valoresdepagamento
        .toStringAsFixed(2)
        .replaceAll('.', ',');
    print('-333------$valorprapagamento------333');
    urlpagamento =
        'https://link.infinitepay.io/petlover_md/VC1D-$valorprapagamento?origin=link-na-bio';
    print(urlpagamento);
    update();
  }

  //dropdownbutton function on change entrega page
  onchagedareaentrega(val) async {
    areaname = val;
    if (val == 'Sendpol' || val == 'Casarão' || val == 'C.Manguaba') {
      entrega = 0.00;
    }
    if (val == 'Ferreira Construções' ||
        val == 'Forro de Rfael' ||
        val == 'Pedras' ||
        val == 'CompraMais') {
      entrega = 3.00;
    }
    if (val == 'Denison' || val == 'UPA') {
      entrega = 5.00;
    }
    await onvalidcoupom();
    onvaloresprapagamento();
  }

  pagacomDinhero() {
    medo_de_pagamento = 'Dinheiro';
    update();
  }

  pagacomCartao() {
    medo_de_pagamento = 'Cartão';
    update();
  }

  pagacomPIX() {
    medo_de_pagamento = 'PIX';
    update();
  }

  onsubmitCOMPRA_Agora() async {
    final List<Map<String, dynamic>> OrderItems = items.map((e) {
      return {
        'Nome': e.itemName,
        'Iscustomvalor': e.isvalor,
        'Quantidade': e.isvalor ? 0 : e.quantidade,
        'Preço': e.price,
        'valor': e.isvalor
            ? double.tryParse(e.valorctrl.text.toString())
            : e.price * e.quantidade,
        'offer': e.offer,
      };
    }).toList();

    final OrderID =
        '${celular.text.toString()}-${DateTime.now().microsecondsSinceEpoch}';
    final UserID = prefs.getString('user_id');
    final UserName = name.text;
    final Whatsapp = celular.text ?? 'NoCelular';
    final Address = endresso.text;
    final Details = information.text;
    final Entrega = entrega;
    final pagamento = medo_de_pagamento;
    final Coupon = coupon;
    final promocode_valor = coupom;
    final promocodetype = coupomtype ?? 'null';
    final promocodeApply = coupomapplies ?? 'null';
    final Promocode = promocode.text;
    final DeliverTO = areaname;
    final Statue = 'Pendente';
    final NumberofItems = items.length;
    final totalprice = valoresdepagamento;

    if (celular.text.isNotEmpty &&
        name.text.isNotEmpty &&
        endresso.text.isNotEmpty &&
        medo_de_pagamento != '') {
      try {
        if (coupon == true && coupom > 0.0) {
          try {
            await FirebaseFirestore.instance
                .collection('promocodes')
                .doc(Promocode.trim())
                .collection('usages')
                .doc(UserID)
                .set({
                  'count': FieldValue.increment(1),
                  'CreatedAt': FieldValue.serverTimestamp(),
                });
          } catch (e) {
            Get.snackbar(
              'Error ',
              'Ocorreu um erro... Por favor, verifique sua conexão com a internet e tente novamente',
            );
            return;
          }
        }
        try {
          await FirebaseFirestore.instance
              .collection('orders')
              .doc(OrderID)
              .set({
                'OrderId': OrderID,
                'UserID': UserID,
                'TotalPrice': totalprice,
                'NumberofItems': NumberofItems,
                'Deliverto': DeliverTO,
                'UserName': UserName,
                'Whatsapp': Whatsapp,
                'Address': Address,
                'Details': Details,
                'Entrega': Entrega,
                'pagamento': pagamento,
                'Order_Items': OrderItems,

                'Coupon': Coupon,
                'promocode_valor': promocode_valor,
                'promocodetype': promocodetype,
                'promocodeApply': promocodeApply,
                'statue': Statue,
                'CreatedAt': FieldValue.serverTimestamp(),
              });
        } catch (e) {
          Get.snackbar(
            'error',
            'Por favor, verifique se inseriu os dados corretamente ou se está conectado à internet.',
          );
          return;
        }
        ;
      } catch (e) {
        name.text = e.toString();
      }
    } else {
      Get.snackbar('ERROR', "Por favor, insira os dados corretamente.");
      return;
    }
    Get.snackbar(
      'sucesso',
      'parabens sua compras tá envido',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Coloronboarding.onbordorangedeep,
      colorText: AppColor.appgray,
    );
    Get.offAllNamed(Routs.homepage);
  }

  gotoentregapage() {
    valoresdepagamento = totalvalores + entrega;
    coupon = false;

    update();
  }
}
