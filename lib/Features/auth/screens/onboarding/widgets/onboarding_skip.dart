import 'package:flutter/material.dart';
import '../../../../../core/constants/sizes.dart';
import '../../../../../core/utils/device/device_utility.dart';
import '../../../controllers/onboarding/onboarding_contoller.dart';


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
