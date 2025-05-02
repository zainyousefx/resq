import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:resqtraining/Features/auth/screens/signup/widgets/signup_form.dart';
import 'package:resqtraining/core/constants/sizes.dart';
import 'package:resqtraining/core/constants/text_strings.dart';

import '../../../../core/common/widgets/login_signup/form_divider.dart';
import '../../../../core/common/widgets/login_signup/social_buttons.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(RSizes.defaultSpace),
          child: Column(
            children: [
              /// Title
              Text(RTexts.signupTitle,
                  style: Theme.of(context).textTheme.headlineMedium),
              const SizedBox(height: RSizes.spaceBtwSections),

              /// Form
              const RSignupForm(),
              const SizedBox(height: RSizes.spaceBtwSections),

              ///Divider
              RFormDivider(dividerText: RTexts.orSignInWith.capitalize!),
              const SizedBox(height: RSizes.spaceBtwSections),

              ///socialButtons
              const RSocialButtons(),
            ],
          ),
        ),
      ),
    );
  }
}
