import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:resqtraining/Features/prepare/screens/safety_tips_screen/safety_tips_Screen.dart';
import '../../../core/common/widgets/custom_shapes/Containers/primary_header_container.dart';
import '../../../core/common/widgets/custom_shapes/buttons/card_button.dart';
import '../../../core/constants/sizes.dart';
import '../../../core/constants/text_strings.dart';
import '../../home/screens/widgets/home_appbar.dart';
import 'package:get/get.dart';
import 'first_aid_screen/first_aid_screen.dart';
import 'my_safety/user_search_screen.dart';

class PrepareScreen extends StatelessWidget {
  const PrepareScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            const RPrimaryHeaderContainer(
              child: Column(
                children: [
                  RHomeAppbar(
                    title: RTexts.prepareAppbarTitle,
                    subtitle: RTexts.prepareAppbarSubTitle,
                    icon: Iconsax.clipboard,
                  ),
                  SizedBox(height: RSizes.spaceBtwSections),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(RSizes.defaultSpace),
              child: Column(
                children: [
                  // Buttons
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: RCardButton(
                          title: "SAFETY TIPS",
                          onTap: () => Get.to(() => SafetyTipsView()),
                        ),
                      ),
                      const SizedBox(width: RSizes.spaceBtwItems),
                      Expanded(
                        child: RCardButton(
                          title: "FIRST AID",
                          onTap: () => Get.to(() => FirstAidListView()),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: RSizes.spaceBtwItems),
                  RCardButton(title: "TOOL KIT", onTap: () {}),
                  const SizedBox(height: RSizes.spaceBtwItems),
                  const SizedBox(height: RSizes.spaceBtwItems),
                  const SizedBox(height: RSizes.spaceBtwItems),
                  SearchUserScreen(),

                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
