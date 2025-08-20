import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../../core/constants/sizes.dart';
import '../../../../../core/utils/validators/validation.dart';
import '../../../controllers/change_password_controller.dart';

class ChangePasswordForm extends StatelessWidget {
  ChangePasswordForm({super.key});

  final ChangePasswordController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Form(
      key: controller.changeFormKey,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      child: Column(
        children: [
          /// Old Password
          Obx(() => TextFormField(
            controller: controller.oldPasswordController,
            obscureText: !controller.isOldPasswordVisible.value,
            validator: (value) => RValidator.validatePassword(value),
            decoration: InputDecoration(
              labelText: 'Old Password',
              prefixIcon: const Icon(Iconsax.lock),
              suffixIcon: IconButton(
                icon: Icon(
                  controller.isOldPasswordVisible.value ? Iconsax.eye : Iconsax.eye_slash,
                ),
                onPressed: () => controller.isOldPasswordVisible.toggle(),
              ),
            ),
          )),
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

          /// Confirm New Password
          Obx(() => TextFormField(
            controller: controller.confirmPasswordController,
            obscureText: !controller.isConfirmPasswordVisible.value,
            validator: (value) => value != controller.newPasswordController.text
                ? 'Passwords does not match'
                : null,
            decoration: InputDecoration(
              labelText: 'Confirm New Password',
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

          /// Submit Button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: controller.changePassword,
              child: const Text('Change Password'),
            ),
          ),
        ],
      ),
    );
  }
}
