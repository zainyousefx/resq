
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/connection/dio_remote.dart';
import '../../../../core/constants/images_strings.dart';
import '../../../../core/utils/popups/full_screen_loader.dart';
import '../../../../core/utils/popups/loaders.dart';
import '../../screens/login/login.dart';

class ResetPasswordController extends GetxController {
  final otpController = TextEditingController();
  final newPasswordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final isNewPasswordVisible = false.obs;
  final isConfirmPasswordVisible = false.obs;

  final resetFormKey = GlobalKey<FormState>();

  Future<void> resetPassword(String email) async {
    if (!resetFormKey.currentState!.validate()) return;

    try {
      RFullScreenLoader.openLoadingDialog("Resetting Password...", RImages.docerAnimation);

      final response = await DioSingleton().dioInstance.post(
        '/api/auth/password/reset/',
        data: {
          "email": email,
          "otp": otpController.text.trim(),
          "new_password": newPasswordController.text.trim(),
          "confirm_password": confirmPasswordController.text.trim(),
        },
      );

      RFullScreenLoader.stopLoading();

      // Navigate back to login or home
      await RFullScreenLoader.showSuccessAndNavigate(
        "Password Reset!",
        RImages.checkRegisterAnimation,
            () => Get.offAll(() => const LoginScreen()),
      );
    } catch (e) {
      RFullScreenLoader.stopLoading();
      RLoaders.errorSnackBar(title: "Error", message: "Failed to reset password. Try again.");
    }
  }
}
