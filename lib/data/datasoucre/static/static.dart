import 'package:petlover_marechal/core/constant/images.dart';
import 'package:petlover_marechal/data/model/dashboardmodels/dashboardmodel.dart';
import 'package:petlover_marechal/data/model/home_typeSection_model.dart';
import 'package:petlover_marechal/data/model/onboardingmodel.dart';
import 'package:get/get.dart';

List<Onboardingmodel> onboardingList = [
  Onboardingmodel(
    title: 'onboardST1'.tr,

    image: AppImages.onboarding1,
    body:
    "Aproveite muitos produtos \n de diferentes categorias \n que atendem às necessidades do seu pet"

  ),

  Onboardingmodel(
    title: 'onboardST2'.tr,
    image: AppImages.onboarding2,
    body:
    "Adicione ao seu carrinho \n os produtos que precisa\n para continuar comprando\n sem esforço"

  ),

  Onboardingmodel(
    title: 'onboardST3'.tr,
    image: AppImages.onboarding3,
    body:
    "Ao concluir a compra com sucesso \n você pode acompanhar sua entrega \n até chegar à sua porta"

  ),

  Onboardingmodel(
    title: 'onboardST4'.tr,

    image: AppImages.onboarding1,
    body:
    "Após escolher o que precisa \n é hora de finalizar a compra \n com diversas formas de pagamento"

  ),
];
List<Dashboardmodel> dashboardlist = [
  Dashboardmodel(Image: 'assets/dashboard/dog.png', title: 'كلاب'),
  Dashboardmodel(Image: 'assets/dashboard/cat.png', title: 'قطط'),
  Dashboardmodel(Image: 'assets/dashboard/bird.png', title: 'طيور'),
  Dashboardmodel(Image: 'assets/dashboard/other.png', title: 'اخري'),
];
List<String> TYPESection_HOME = [
  'assets/type/FOOD.png',
  'assets/type/SNACKS.png',
  'assets/type/CAIXA.png',
  'assets/type/SHAMPOO.png',
  'assets/type/BALL.png',
  'assets/type/OUTROS.png',
];
List<String> Catrgory_Home = [
  'assets/type/FOOD.png',
  'assets/type/SNACKS.png',
  'assets/type/CAIXA.png',
  'assets/type/SHAMPOO.png',
];

List<Type_Home_Model> Home_Type_LIST = [
  Type_Home_Model(image: 'assets/type/FOOD.png', title: 'طعام'.tr),
  Type_Home_Model(image: 'assets/type/SNACKS.png', title: 'سناكس'.tr),
  Type_Home_Model(image: 'assets/type/CAIXA.png', title: 'اكسسوارات'.tr),
  Type_Home_Model(image: 'assets/type/SHAMPOO.png', title: 'نظافة'.tr),
  Type_Home_Model(image: 'assets/type/BALL.png', title: 'العاب'.tr),
  Type_Home_Model(image: 'assets/type/OUTROS.png', title: 'اخري'.tr),
];
