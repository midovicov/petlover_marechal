import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:petlover_marechal/core/constant/colors.dart';
import 'package:petlover_marechal/core/constant/routes.dart';
import 'package:petlover_marechal/core/services/AppServices.dart';
import 'package:petlover_marechal/data/datasoucre/sigupdata.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';

class Signupctrlimp extends GetxController {
  late PageController screenController;
  int currentScreen = 0;

  // TextEditingControllers لكل حقل
  late TextEditingController usernameController;
  late TextEditingController emailController;
  late TextEditingController passwordController;
  late TextEditingController confirmPasswordController;
  GlobalKey<FormState> sformstate = GlobalKey<FormState>();
  final FirebaseAuth fireauth = FirebaseAuth.instance;
  final FirebaseFirestore fireinst = FirebaseFirestore.instance;
  late bool loading = false;
  late String user_email;
  late String user_password;
  late String user_username;
  late AppServices appservice;


  @override
  void onInit() {
    super.onInit();
    screenController = PageController();

    usernameController = TextEditingController();
    emailController = TextEditingController();
    passwordController = TextEditingController();
    confirmPasswordController = TextEditingController();
    appservice = Get.find<AppServices>();
  }

  void onNext() {
    if (currentScreen < SignupList.length - 1) {
      currentScreen++;
      screenController.animateToPage(
        currentScreen,
        duration: Duration(milliseconds: 700),
        curve: Curves.easeInOut,
      );
      update();
    }
  }

  void onPrev() {
    if (currentScreen > 0) {
      currentScreen--;
      screenController.animateToPage(
        currentScreen,
        duration: Duration(milliseconds: 700),
        curve: Curves.easeInOut,
      );
      update();
    }
  }

  void onChanged(int index) {
    currentScreen = index;
    update();
  }

  // دالة تساعدك تجيب الكنترولر حسب صفحة الـ PageView
  TextEditingController getControllerForField(int pageIndex, int fieldNumber) {
    if (pageIndex == 0) {
      if (fieldNumber == 1) return usernameController;
      if (fieldNumber == 2) return emailController;
    } else if (pageIndex == 1) {
      if (fieldNumber == 1) return passwordController;
      if (fieldNumber == 2) return confirmPasswordController;
    }
    throw Exception('Invalid index');
  }

  Future<void> onSignupButton() async {
    var formdata = sformstate.currentState;
    if (formdata!.validate()) {
      loading = true;
      print('-----------------------------loading is $loading');

      update();

      user_email = emailController.text.trim();
      user_password = passwordController.text.trim();
      user_username = usernameController.text.trim();


      try {
        //بنسجل الحساب  هنا
        final userCred = await fireauth.createUserWithEmailAndPassword(
          email: user_email,
          password: user_password,
        );
        // ---- Send verification link--------
        await userCred.user!.sendEmailVerification();
        //----- keep the values

        appservice.sharedPreferences.setString('username', user_username);

        appservice.sharedPreferences.setString('email', user_email);

        appservice.sharedPreferences.setBool('verfied', true);
        print('verified is ${appservice.sharedPreferences.getBool('verfied')}');

        Get.offNamed(Routs.verficationignup);

        //------ catch errors section--------
      } on FirebaseAuthException catch (e) {
        loading = false;
        update();

        String message = ' Ocorreu um erro';
        if (e.code == 'weak-password') {
          message = ' A senha é fraca';
          Get.snackbar('erro', message);
        } else if (e.code == 'email-already-in-use') {
          message = 'O e-mail já está em uso ';
          Get.snackbar(
            'erro',
            message,
            borderWidth: double.infinity,
            backgroundColor: Coloronboarding.onbordorangedeep,
            colorText: Colors.black45,
          );
        }
      } catch (e) {
        loading = false;
        update();

        Get.snackbar('erro', 'Ocorreu um erro inesperado');
      }

      //-----------not valid case ---------
    } else {
      loading = false;
      update();

      Get.snackbar('erro', 'Verifique se os campos estão corretos');
      return;
    }

    //--- End of onSignupButton function ----
  }

  Future<void> OnVerification() async {
    final Verificated = FirebaseAuth.instance.currentUser;
    final String useruid = FirebaseAuth.instance.currentUser!.uid;

    Verificated!.reload();
    print(
      'sent the link ? ${Verificated.emailVerified}and his uid is $useruid ',
    );
    if (Verificated.emailVerified == true) {
      loading = true;

      print('loading is = $loading');
      update();
      try {
        await fireinst.collection('app_users').doc(Verificated.uid).set({
          'username': appservice.sharedPreferences.getString('username'),
          'email': appservice.sharedPreferences.getString('email'),
          'createdAt': FieldValue.serverTimestamp(),
        });
        appservice.sharedPreferences.setBool('verfied', false);
        Get.offNamed(Routs.login);
      } catch (e) {
        loading = false;
        print('the error is $e');
      }
    } else {
      loading = false;
      update();
      Get.snackbar(
        colorText: Colors.black54,
        backgroundColor: AppColor.appteal,
        'erro',
        "A conta ainda não foi ativada.\nPor favor, verifique seu e-mail e ative-a",
      );
    }
  }
}
