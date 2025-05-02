import 'package:flutter/material.dart';
import 'package:resqtraining/Features/auth/controllers.onboarding/onboarding_contoller.dart';

import '../../../../../core/constants/sizes.dart';
import '../../../../../core/utils/device/device_utility.dart';


class OnBoardingSkip extends StatelessWidget {
  const OnBoardingSkip({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: RDeviceUtils.getAppBarHeight(),
      right: RSizes.defaultSpace,
      child: TextButton(
          onPressed: () => OnBoardingController.instance.skipPage(),
          child: const Text('skip', style: TextStyle( color: Color(0xffe71224))),)
    );
  }
}
