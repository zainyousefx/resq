import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../constants/colors.dart';
import '../../../../constants/sizes.dart';
import '../../../../utils/helpers/helper_functions.dart';
class ArrowIconButton extends StatelessWidget {
   const ArrowIconButton({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = RHelperFunctions.isDarkMode(context);
    final width = RHelperFunctions.screenWidth();
    final iconSize = width * 0.04;
    return Container(
      padding: const EdgeInsets.all(RSizes.sm),
      decoration: BoxDecoration(
        color: dark ? RColors.darkContainer : RColors.borderPrimary,
        borderRadius: BorderRadius.circular(RSizes.borderRadiusMd),
      ),
      child: Icon(
        Iconsax.arrow_right_3,
        color: RColors.primary,
        size: iconSize,
      ),
    );
  }
}
