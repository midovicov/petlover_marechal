import 'package:petlover_marechal/core/constant/routes.dart';
import 'package:petlover_marechal/core/services/AppServices.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_sign_in/google_sign_in.dart';

abstract class Loginctrl extends GetxController {
  void forgetpasword();
  void Sign_in();
  void signup();
  void seepasword();
}

class loginctrilimp extends Loginctrl {
  late String user_id = '';
  late AppServices appServices;
  late TextEditingController emailctrl;
  late TextEditingController passwordctrl;
  bool hidepassword = true;
  var admin = false.obs;
  GlobalKey<FormState> formstate = GlobalKey<FormState>();
  final FirebaseAuth _auth = FirebaseAuth.instance;
  late  GoogleSignIn _googleSignIn;

  @override
  void onInit() {
    _googleSignIn = GoogleSignIn.instance;
    _googleSignIn.initialize(
      clientId: null, // اتركها null للاندرويد، أو حط Client ID للويب
      serverClientId:
          "16326395855-73fqaeok04gnl9jbb231ubh3jg4pmr3m.apps.googleusercontent.com",
    );

    appServices = Get.find<AppServices>();

    emailctrl = TextEditingController();
    passwordctrl = TextEditingController();

    super.onInit();
  }

  @override
  void onClose() {
    emailctrl.dispose();
    passwordctrl.dispose();
    super.onClose();
  }

  @override
  void forgetpasword() {
    Get.offNamed(Routs.forgetpassword);
  }

  @override
  Future<void> Sign_in() async {
    try {
      final usercred = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: emailctrl.text.trim(),
        password: passwordctrl.text.trim(),
      );

      if (usercred.user != null) {
        if (usercred.user!.uid == 'jTefbdCCfdTkM8aqReMLktPDbd12') {
          admin.value = true;
          appServices.sharedPreferences.setString(
            'user_id',
            'jTefbdCCfdTkM8aqReMLktPDbd12',
          );
          appServices.sharedPreferences.setBool('signin', true);
          Get.offNamed(Routs.dashboard);

          return;
        }
        if (usercred.user!.emailVerified) {
          admin.value = false;
          appServices.sharedPreferences.setString(
            'user_id',
            usercred.user!.uid,
          );
          user_id = usercred.user!.uid;
          appServices.sharedPreferences.setBool('signin', true);
          Get.offNamed(Routs.homepage);
        } else {
          Get.snackbar('erro', 'Confirme este e-mail primeiro'.tr);
        }
      }
    } on FirebaseAuthException catch (e) {
      String msg = 'Ocorreu um erro'.tr;
      if (e.code == 'user-not-found') {
        msg = 'Não existe uma conta com este e-mail'.tr;
      } else if (e.code == 'wrong-password') {
        msg = 'Senha incorreta';
      }
      Get.snackbar('Erro'.tr, msg);
    } catch (e) {
      Get.snackbar('Erro'.tr, 'Ocorreu um erro inesperado'.tr);
    }
  }

  @override
  void signup() {
    Get.offAllNamed(Routs.signup);
  }

  @override
  void seepasword() {
    hidepassword = !hidepassword;
    update();
  }

  Future<void> signInWithGoogle() async {
    try {
      final GoogleSignInAccount? googleUser = await _googleSignIn
          .authenticate();
      if (googleUser == null) return;

      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;
      final OAuthCredential credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.idToken,
        idToken: googleAuth.idToken,
      );

      UserCredential userCredential = await _auth.signInWithCredential(
        credential,
      );
      User? user = userCredential.user;

      if (user != null) {
        appServices.sharedPreferences.setString('user_id', user.uid);
        appServices.sharedPreferences.setBool('signin', true);
        if (user.email == 'mohesham93@gmail.com') {
          admin.value = true;
          Get.offNamed(Routs.dashboard);
          return;
        } else {
          Get.offNamed(Routs.homepage);
        }
        // أو Routs.dashboard لو Admin
      }
    } catch (e) {
      print("Error signing in with Google: $e");
      Get.snackbar('Erro', 'Falha ao entrar com o Google');
    }
  }

  Future<void> signOut() async {
    await GoogleSignIn.instance.disconnect();
  }
}
