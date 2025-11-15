import 'package:get/get_utils/src/get_utils/get_utils.dart';

String? validInput(String val, int min, int max, String type) {
  if (type == 'username') {
    if (!GetUtils.isUsername(val)) {
      return
        ' Por favor, insira o nome de usuário corretamente'
      ;
    }
  }
  if (type == 'email') {
    if (!GetUtils.isEmail(val)) {
      return
        ' Por favor, insira o e-mail corretamente'
      ;
    }
  }
  if (val.isEmpty) {
    return 'Este campo não pode ficar vazio';
  }
  if (!GetUtils.isGreaterThan(val.length, min)) {
    return 'Este campo não pode ter menos de $min caracteres';
  }
  if (GetUtils.isGreaterThan(val.length, max)) {
    return 'Este campo não pode ter mais de $max caracteres';
  }

  return null; // valid
}
