import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:resqtraining/Features/auth/screens/signup/widgets/terms_consitions_checkbox.dart';

import '../../../../../core/constants/sizes.dart';
import '../../../../../core/constants/text_strings.dart';
import '../../../../../core/utils/validators/validation.dart';
import '../../../controllers/signup/signup_controller.dart';
import '../../../controllers/signup/TermsController.dart';
import '../verify_email.dart';

class RSignupForm extends StatelessWidget {
  const RSignupForm({super.key});

  @override
  Widget build(BuildContext context) {
    final SignUpController controller = Get.find();
    final TermsController termsController = Get.find();

    return Form(
      key: controller.signupFormKey,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      child: Column(
        children: [
          Row(
            children: [
              /// first name and last name
              Expanded(
                child: TextFormField(
                  controller: controller.firstName,
                  validator: (value) =>
                      RValidator.validateEmptyText('first name', value),
                  decoration: const InputDecoration(
                    labelText: RTexts.firstName,
                    prefixIcon: Icon(Iconsax.user),
                  ),
                ),
              ),
              const SizedBox(width: RSizes.spaceBtwInputFields),
              Expanded(
                child: TextFormField(
                  controller: controller.lastName,
                  validator: (value) =>
                      RValidator.validateEmptyText('last name', value),
                  decoration: const InputDecoration(
                    labelText: RTexts.lastName,
                    prefixIcon: Icon(Iconsax.user),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: RSizes.spaceBtwInputFields),

          /// username
          TextFormField(
            controller: controller.username,
            validator: (value) =>
                RValidator.validateEmptyText('Username', value),
            decoration: const InputDecoration(
              labelText: RTexts.username,
              prefixIcon: Icon(Iconsax.user_edit),
            ),
          ),
          const SizedBox(height: RSizes.spaceBtwInputFields),

          /// email
          TextFormField(
            controller: controller.email,
            validator: (value) => RValidator.validateEmail(value),
            decoration: const InputDecoration(
              labelText: RTexts.email,
              prefixIcon: Icon(Iconsax.direct),
            ),
          ),
          const SizedBox(height: RSizes.spaceBtwInputFields),

          /// phone number
          TextFormField(
            controller: controller.phoneNumber,
            validator: (value) => RValidator.validatePhoneNumber(value),
            decoration: const InputDecoration(
              labelText: RTexts.phoneNo,
              prefixIcon: Icon(Iconsax.call),
            ),
          ),
          const SizedBox(height: RSizes.spaceBtwInputFields),

          /// password
          Obx(
                () => TextFormField(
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
            ),
          ),
          const SizedBox(height: RSizes.spaceBtwInputFields),

          /// terms and conditions
          const RTermsAndConditionCheckbox(),
          const SizedBox(height: RSizes.spaceBtwSections),

          /// signup button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () async {
                if (!termsController.isChecked.value) {
                  Get.snackbar(
                    "Warning",
                    "You must agree to the Privacy Policy and Terms of Use",
                    snackPosition: SnackPosition.BOTTOM,
                  );
                  return;
                }

                if (controller.signupFormKey.currentState!.validate()) {
                  bool otpSent = await controller.generateOTP();
                  if (otpSent) {
                    Get.to(() => const VerifyEmailScreen()); // Navigate to OTP screen
                  }
                }
              },
              child: const Text(RTexts.createAccount),
            ),
          ),
        ],
      ),
    );
  }
}
