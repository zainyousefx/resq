import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:resqtraining/Features/auth/controllers/login/login_controller.dart';
import 'package:resqtraining/Features/auth/screens/password_configuration/forget_password.dart';

import '../../../../../core/constants/sizes.dart';
import '../../../../../core/constants/text_strings.dart';
import '../../../../../core/utils/validators/validation.dart';
import '../../signup/signup.dart';

class RLoginForm extends StatelessWidget {
  const RLoginForm({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final LoginController controller = Get.find();
    return Form(
        key: controller.loginFormKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        child: Padding(
          padding:
              const EdgeInsets.symmetric(vertical: RSizes.spaceBtwSections),
          child: Column(
            children: [
              /// Email
              TextFormField(
                controller: controller.email,
                validator: (value) => RValidator.validateEmail(value),
                decoration: const InputDecoration(
                  prefixIcon: Icon(Iconsax.direct_right),
                  labelText: RTexts.email,
                ),
              ),
              const SizedBox(height: RSizes.spaceBtwInputFields),

              ///password
              Obx(() => TextFormField(
                controller: controller.password,
                validator: (value) => RValidator.validatePassword(value),
                obscureText: !controller.isPasswordVisible.value,
                decoration: InputDecoration(
                  prefixIcon: const Icon(Iconsax.password_check),
                  labelText: RTexts.password,
                  suffixIcon: IconButton(
                    icon: Icon(
                      controller.isPasswordVisible.value
                          ? Iconsax.eye
                          : Iconsax.eye_slash,
                    ),
                    onPressed: () => controller.isPasswordVisible.toggle(),
                  ),
                ),
              )),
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
                      onPressed:  controller.loginUser,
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
