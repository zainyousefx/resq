import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:resqtraining/Features/auth/controllers.onboarding/onboarding_contoller.dart';

import '../../../../../core/constants/colors.dart';
import '../../../../../core/constants/sizes.dart';
import '../../../../../core/utils/device/device_utility.dart';
import '../../../../../core/utils/helpers/helper_functions.dart';


class onBoardingNextButton extends StatelessWidget {
  const onBoardingNextButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final dark = RHelperFunctions.isDarkMode(context);
    return Positioned(
        right: RSizes.defaultSpace,
        bottom: RDeviceUtils.getBottomNavigationBarHeight(),
        child: ElevatedButton(
          onPressed: () => OnBoardingController.instance.nextPage(),
          style: ElevatedButton.styleFrom(
              shape: CircleBorder(),
              backgroundColor: dark ? RColors.primary : Colors.black),
          child: const Icon(Iconsax.arrow_right_3),
        ));
  }
}
