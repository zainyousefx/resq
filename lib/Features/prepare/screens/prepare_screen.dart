import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:resqtraining/Features/prepare/screens/safety_tips_screen/safety_tips_Screen.dart';
import 'package:resqtraining/Features/prepare/screens/tool_kit/tool_kit_screen.dart';
import '../../../core/common/widgets/custom_shapes/Containers/primary_header_container.dart';
import '../../../core/constants/colors.dart';
import '../../../core/constants/sizes.dart';
import '../../../core/constants/text_strings.dart';
import '../../home/screens/widgets/home_appbar.dart';
import 'package:get/get.dart';
import '../../personalization/screens/widgets/outlined_button.dart';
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

                  RSettingButton(
                    onPressed: () { Get.to(() => SafetyTipsView());
                    },
                    icon: Icons.shield,
                    title: 'SAFETY Guidelines',
                    subtitle: "Essential safety protocols and emergency procedures ",
                    color: Colors.blue,
                    trailing: Icon(Icons.arrow_forward_ios ),
                  ),
                  const SizedBox(height: RSizes.spaceBtwItems),
                  RSettingButton(
                    onPressed: () { Get.to(() => FirstAidListView());
                    },
                    icon: Iconsax.heart,
                    title: 'FIRST AID Center',
                    subtitle: "Medical emergency protocols and life-saving techniques ",
                    color: RColors.primary,
                    trailing: Icon(Icons.arrow_forward_ios ),
                  ), const SizedBox(height: RSizes.spaceBtwItems),
                  RSettingButton(
                    onPressed: () {Get.to(() => ToolkitPage());},
                    icon: Icons.build,
                    title: 'Emergency Kit',
                    subtitle: "Essential tools and supplies for emergency situations ",
                    color: Colors.deepOrange,
                    trailing: Icon(Icons.arrow_forward_ios ),
                  ), const SizedBox(height: RSizes.spaceBtwItems),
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
