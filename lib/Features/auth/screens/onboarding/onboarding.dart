import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:resqtraining/Features/auth/controllers.onboarding/onboarding_contoller.dart';
import 'package:resqtraining/Features/auth/screens/onboarding/widgets/onboarding_navigation.dart';
import 'package:resqtraining/Features/auth/screens/onboarding/widgets/onboarding_nextbutton.dart';
import 'package:resqtraining/Features/auth/screens/onboarding/widgets/onboarding_page.dart';
import 'package:resqtraining/Features/auth/screens/onboarding/widgets/onboarding_skip.dart';

import 'package:resqtraining/core/constants/images_strings.dart';
import 'package:resqtraining/core/constants/text_strings.dart';

class OnBoardingScreen extends StatelessWidget {
  const OnBoardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(OnBoardingController());

    return Scaffold(
      body: Stack(
        children: [
          /// Horizontal Scrollable Pages
          PageView(
            controller: controller.pageController,
            onPageChanged: controller.updatePageIndicator,
            children: const [
              OnBoardingPage(
                image: RImages.onBoardingImage1,
                title: RTexts.onBoardingTitle1,
                subTitle: RTexts.onBoardingSubTitle1,
              ),
              OnBoardingPage(
                image: RImages.onBoardingImage2,
                title: RTexts.onBoardingTitle2,
                subTitle: RTexts.onBoardingSubTitle2,
              ),
              OnBoardingPage(
                image: RImages.onBoardingImage3,
                title: RTexts.onBoardingTitle3,
                subTitle: RTexts.onBoardingSubTitle3,
              )
            ],
          ),

          /// skip Button
          const OnBoardingSkip(),

          /// Dot Navigation SmoothPageIndicator
          const onBoardingNavigation(),

          /// Circular Button
          const onBoardingNextButton()
        ],
      ),
    );
  }
}
