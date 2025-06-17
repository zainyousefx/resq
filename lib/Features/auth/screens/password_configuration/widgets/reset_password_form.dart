import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../../core/constants/sizes.dart';
import '../../../../../core/utils/validators/validation.dart';
import '../../../controllers/password_configuration/reset_password_controller.dart';


class RResetPasswordForm extends StatelessWidget {
  const RResetPasswordForm({super.key, required this.email});

  final String email;

  @override
  Widget build(BuildContext context) {
    final ResetPasswordController controller = Get.find();

    return Form(
      key: controller.resetFormKey,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      child: Column(
        children: [
          /// OTP Field
          TextFormField(
            controller: controller.otpController,
            keyboardType: TextInputType.number,
            validator: (value) => RValidator.validateEmptyText('OTP', value),
            decoration: const InputDecoration(
              labelText: 'OTP Code',
              prefixIcon: Icon(Iconsax.verify),
            ),
          ),
          const SizedBox(height: RSizes.spaceBtwInputFields),

          /// New Password
          Obx(() => TextFormField(
            controller: controller.newPasswordController,
            obscureText: !controller.isNewPasswordVisible.value,
            validator: (value) => RValidator.validatePassword(value),
            decoration: InputDecoration(
              labelText: 'New Password',
              prefixIcon: const Icon(Iconsax.password_check),
              suffixIcon: IconButton(
                icon: Icon(
                  controller.isNewPasswordVisible.value ? Iconsax.eye : Iconsax.eye_slash,
                ),
                onPressed: () => controller.isNewPasswordVisible.toggle(),
              ),
            ),
          )),

          const SizedBox(height: RSizes.spaceBtwInputFields),

          /// Confirm Password
          Obx(() => TextFormField(
            controller: controller.confirmPasswordController,
            obscureText: !controller.isConfirmPasswordVisible.value,
            validator: (value) => value != controller.newPasswordController.text
                ? 'Passwords do not match'
                : null,
            decoration: InputDecoration(
              labelText: 'Confirm Password',
              prefixIcon: const Icon(Iconsax.password_check),
              suffixIcon: IconButton(
                icon: Icon(
                  controller.isConfirmPasswordVisible.value ? Iconsax.eye : Iconsax.eye_slash,
                ),
                onPressed: () => controller.isConfirmPasswordVisible.toggle(),
              ),
            ),
          )),
          const SizedBox(height: RSizes.spaceBtwSections),

          /// Reset Button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => controller.resetPassword(email),
              child: const Text('Reset Password'),
            ),
          ),
        ],
      ),
    );
  }
}
