import 'package:petlover_marechal/core/constant/colors.dart';
import 'package:petlover_marechal/core/constant/routes.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

abstract class Forgetpasswordctril extends GetxController {
  void sendcode();
}

class Forgetpasswordctrilimp extends Forgetpasswordctril {
  late TextEditingController emailctrl;

  @override
  void onInit() {
    emailctrl = TextEditingController();

    super.onInit();
  }

  @override
  Future<void> sendcode() async {
    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(
        email: emailctrl.text.trim(),
      );
      Get.snackbar(
        'تم',
        'تم إرسال رابط إعادة التعيين إلى بريدك.',
        duration: Duration(seconds: 5),
        backgroundColor: AppColor.appblue,
        maxWidth: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: double.infinity / 4),
      );
      Get.offNamed(Routs.login);
    } on FirebaseAuthException catch (e) {
      String msg = 'حدث خطأ';
      if (e.code == 'user-not-found') {
        msg = 'لا يوجد حساب مسجّل بهذا البريد.';
      } else if (e.code == 'invalid-email') {
        msg = 'صيغة البريد الإلكتروني غير صحيحة.';
      }
      Get.snackbar('خطأ', msg);
    } catch (e) {
      Get.snackbar('خطأ', ' لم نتمكن من إرسال الرابط، حاول مرة أخرى.');
      print('resetPassword error → $e');
    }
  }

  @override
  void onClose() {
    emailctrl.dispose();
    super.onClose();
  }
}
