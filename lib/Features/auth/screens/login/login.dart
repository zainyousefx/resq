import 'package:flutter/material.dart';
import 'package:get/get_common/get_reset.dart';
import 'package:get/get_utils/get_utils.dart';
import 'package:resqtraining/Features/auth/screens/login/widgets/login_form.dart';
import 'package:resqtraining/Features/auth/screens/login/widgets/login_header.dart';
import 'package:resqtraining/core/constants/text_strings.dart';
import 'package:resqtraining/core/utils/helpers/helper_functions.dart';
import '../../../../../core/constants/sizes.dart';
import '../../../../core/common/styles/spacing_styles.dart';
import '../../../../core/common/widgets/login_signup/form_divider.dart';
import '../../../../core/common/widgets/login_signup/social_buttons.dart';



class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = RHelperFunctions.isDarkMode(context);

    return Scaffold(
      body: SingleChildScrollView(
          child: Padding(
        padding: RSpacingStyles.paddingWithAppBarHeight,
        child: Column(
          children: [
            /// logo , Title & SubTitle
            RLoginHeader(dark: dark),

            /// Form
            const RLoginForm(),

            /// divider
            RFormDivider(dividerText: RTexts.orSignInWith.capitalize!,),
            const SizedBox(height: RSizes.spaceBtwSections),


            /// footer
            RSocialButtons()
          ],
        ),
      )),
    );
  }
}





