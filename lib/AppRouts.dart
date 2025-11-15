import 'package:petlover_marechal/core/class/onboardingmiddleware.dart';
import 'package:petlover_marechal/core/constant/routes.dart';
import 'package:petlover_marechal/view/screen/HomePage.dart';
import 'package:petlover_marechal/view/screen/UIsection/CATEGORIESSCREEN.dart';
import 'package:petlover_marechal/view/screen/UIsection/DETAILS_ITEM.dart';
import 'package:petlover_marechal/view/screen/UIsection/Entrega.dart';
import 'package:petlover_marechal/view/screen/UIsection/ITEMCAR.dart';
import 'package:petlover_marechal/view/screen/UIsection/Pagamento.dart';
import 'package:petlover_marechal/view/screen/UIsection/SHOWITEMS.dart';
import 'package:petlover_marechal/view/screen/authscreens/VerficationSignUp.dart';
import 'package:petlover_marechal/view/screen/authscreens/resetpassword/forgetpassword.dart';
import 'package:petlover_marechal/view/screen/dashboard/ShowOrderITEMS_DETAILS.dart';
import 'package:petlover_marechal/view/screen/dashboard/drawer-dashboard/SubCategories.dart';
import 'package:petlover_marechal/view/screen/dashboard/drawer-dashboard/categoriesdashboard.dart';
import 'package:petlover_marechal/view/screen/dashboard/dashboard.dart';
import 'package:petlover_marechal/view/screen/dashboard/drawer-dashboard/offers.dart';
import 'package:petlover_marechal/view/screen/dashboard/editproducts.dart';
import 'package:petlover_marechal/view/screen/dashboard/products.dart';
import 'package:petlover_marechal/view/screen/dashboard/resetpassword.dart';
import 'package:petlover_marechal/view/screen/authscreens/resetpassword/verificationpassword.dart';
import 'package:petlover_marechal/view/screen/authscreens/signup.dart';
import 'package:petlover_marechal/view/screen/dashboard/drawer-dashboard/typedashboard.dart';
import 'package:petlover_marechal/view/screen/languagescreen.dart';
import 'package:petlover_marechal/view/screen/authscreens/login.dart';
import 'package:petlover_marechal/view/screen/onboarding.dart';
import 'package:get/get_navigation/get_navigation.dart';

List<GetPage<dynamic>> appRouts = [
  GetPage(name: Routs.login, page: () => Login()),
  GetPage(name: Routs.LangSC, page: () => Languagescreen()),
  GetPage(
    name: Routs.onboarding,
    page: () => Onboarding(),
    middlewares: [Onboardingmiddleware()],
  ),
  GetPage(name: Routs.signup, page: () => Signup()),
  GetPage(name: Routs.forgetpassword, page: () => Forgetpassword()),
  GetPage(name: Routs.verificationpassword, page: () => Verificationpassword()),
  GetPage(name: Routs.resetpassword, page: () => resetpassword()),
  GetPage(name: Routs.verficationignup, page: () => Verficationsignup()),
  GetPage(name: Routs.homepage, page: () => Homepage()),
  GetPage(name: Routs.dashboard, page: () => Dashboard()),
  GetPage(name: Routs.productspage, page: () => Products()),
  GetPage(name: Routs.editproductspage, page: () => EditProducts()),
  GetPage(name: Routs.typedashboard, page: () => Typedashboard()),
  GetPage(name: Routs.categoriesdashboard, page: () => Categoriesdashboard()),
  GetPage(name: Routs.showType, page: () => ShowItems()),
  GetPage(name: Routs.details_item, page: () => Details_Item()),
  GetPage(name: Routs.categoriesUi, page: () => Categoriesscreen()),
  GetPage(name: Routs.subcategoriesdash, page: () => Subcategories()),
  GetPage(name: Routs.cartitems, page: () => ItemCar()),
  GetPage(name: Routs.pagamento, page: () => Pagamento()),
  GetPage(name: Routs.entrega, page: () => Entrega()),
  GetPage(name: Routs.offers, page: () => Offers()),
  GetPage(name: Routs.soid, page: () => SOID()),



];
