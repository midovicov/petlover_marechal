import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:petlover_marechal/core/services/AppServices.dart';
import 'package:petlover_marechal/data/model/UserComprasModel.dart';
import 'package:get/get.dart';
import '../../core/constant/Texts.dart';

class UsercomprasCtrl extends GetxController {}

class UsercomprasIMP extends UsercomprasCtrl {
  RxList<UserComprasModel> userCompraslist = <UserComprasModel>[].obs;
  RxList<UserComprasModel> entregoulist = <UserComprasModel>[].obs;

  final AppServices appServices = Get.find<AppServices>();
  late String user_ID = "";

  @override
  void onReady() {
    super.onReady();
    onGetdata();
    update();
  }

  onGetdata() async {
    user_ID = await appServices.sharedPreferences.getString('user_id') ?? '';
    print('hello');
    print(user_ID);

    final data = await FirebaseFirestore.instance
        .collection('orders')
        .where('UserID', isEqualTo: user_ID)
        .get();

    userCompraslist.value =
        data.docs.map((doc) => UserComprasModel.fromMap(doc.data(), doc.id)).where((e)=>e.orderStatue==OrderStatusText.Pendente||e.orderStatue==OrderStatusText.preparando||e.orderStatue==OrderStatusText.delivery).toList();
    userCompraslist.sort((a,b)=>b.createdAt.compareTo(a.createdAt));
    entregoulist.value=  data.docs.map((doc) => UserComprasModel.fromMap(doc.data(), doc.id)).where((e)=>e.orderStatue==OrderStatusText.Entregou).toList();
    entregoulist.sort((a,b)=>b.createdAt.compareTo(a.createdAt));

  }




}
