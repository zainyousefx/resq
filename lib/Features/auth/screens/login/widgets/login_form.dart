import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:resqtraining/Features/auth/screens/password_configuration/forget_password.dart';

import '../../../../../core/constants/sizes.dart';
import '../../../../../core/constants/text_strings.dart';
import '../../../../../navigation_menu.dart';
import '../../signup/signup.dart';

class RLoginForm extends StatelessWidget {
  const RLoginForm({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Form(
        child: Padding(
      padding: const EdgeInsets.symmetric(vertical: RSizes.spaceBtwSections),
      child: Column(
        children: [
          /// Email
          TextFormField(
            decoration: const InputDecoration(
              prefixIcon: Icon(Iconsax.direct_right),
              labelText: RTexts.email,
            ),
          ),
          const SizedBox(height: RSizes.spaceBtwInputFields),

          ///password
          TextFormField(
            decoration: const InputDecoration(
              prefixIcon: Icon(Iconsax.password_check),
              labelText: RTexts.password,
              suffixIcon: Icon(Iconsax.eye_slash),
            ),
          ),
          const SizedBox(height: RSizes.spaceBtwInputFields / 2),

          /// remember me & forget password
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              /// remember me

              Row(
                children: [
                  Checkbox(value: true, onChanged: (value) {}),
                  const Text(RTexts.rememberMe),
                ],
              ),

              /// forget password
              TextButton(
                onPressed: () => Get.to(() => const ForgetPassword()),
                child: const Text(RTexts.forgetPassword),
              )
            ],
          ),
          const SizedBox(height: RSizes.spaceBtwSections),

          /// sign in button
          SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                  onPressed: () => Get.to(() => const NavigationMenu()),
                  child: const Text(RTexts.signIn))),
          const SizedBox(height: RSizes.spaceBtwItems),

          /// create Account button
          SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                  onPressed: () => Get.to(() => const SignUpScreen()),
                  child: const Text(RTexts.createAccount))),
          //
        ],
      ),
    ));
  }
}
