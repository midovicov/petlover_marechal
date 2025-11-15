import 'package:petlover_marechal/core/constant/images.dart';
import 'package:flutter/widgets.dart';

class Logo extends StatelessWidget {
  const Logo({super.key});

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      AppImages.logo,
      fit: BoxFit.contain,
      height: // 200,
          MediaQuery.sizeOf(context).width / 3.5,
      width: //200,
          MediaQuery.sizeOf(context).width / 3.5,
    );
  }
}
