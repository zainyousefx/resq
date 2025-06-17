import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/connection/dio_remote.dart';
import '../../../../core/constants/images_strings.dart';
import '../../../../core/utils/popups/full_screen_loader.dart';
import '../../../../core/utils/popups/loaders.dart';
import '../../screens/password_configuration/reset_password.dart';

class ForgotPasswordController extends GetxController {
  final emailController = TextEditingController();
  final forgotPasswordFormKey = GlobalKey<FormState>();

  Future<void> sendResetOTP() async {
    if (!forgotPasswordFormKey.currentState!.validate()) return;

    try {
      RFullScreenLoader.openLoadingDialog(
        'Sending OTP...',
        RImages.docerAnimation,
      );

      final response = await DioSingleton().dioInstance.post(
        '/api/auth/otp/generate/reset/',
        data: {
          'email': emailController.text.trim(),
        },
      );

      RFullScreenLoader.stopLoading();

      // Navigate and pass the email to reset password screen
      Get.to(() => const ResetPassword(), arguments: emailController.text.trim());
      RLoaders.successSnackBar(title: "Success", message: response.data["message"]);
    } catch (e) {
      RFullScreenLoader.stopLoading();
      RLoaders.errorSnackBar(title: "Failed", message: "Couldn't send OTP. Try again.");
    }
  }
}
