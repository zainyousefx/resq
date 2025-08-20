import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/connection/dio_remote.dart';
import '../../../../core/constants/images_strings.dart';
import '../../../../core/utils/popups/full_screen_loader.dart';
import '../../../../core/utils/popups/loaders.dart';

class ChangePasswordController extends GetxController {
  final oldPasswordController = TextEditingController();
  final newPasswordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  final isOldPasswordVisible = false.obs;
  final isNewPasswordVisible = false.obs;
  final isConfirmPasswordVisible = false.obs;

  final changeFormKey = GlobalKey<FormState>();

  Future<void> changePassword() async {
    if (!changeFormKey.currentState!.validate()) return;

    try {
      RFullScreenLoader.openLoadingDialog("Changing Password...", RImages.docerAnimation);

       await DioSingleton().dioInstance.post(
        '/api/auth/password/change/',
        data: {
          "new_password": newPasswordController.text.trim(),
          "current_password": oldPasswordController.text.trim()

        },
      );

      RFullScreenLoader.stopLoading();

      await RFullScreenLoader.showSuccessAndNavigate(
        "Password Changed!",
        RImages.checkRegisterAnimation,
            () => Get.back(),
      );
    } catch (e) {
      // Stop loading animation
      RFullScreenLoader.stopLoading();

      if (e is DioException && e.response != null) {
        final data = e.response?.data;

        final errorMsg = data['error'] ??
            data['message'] ??
            'change password failed. Please try again.';

        RLoaders.errorSnackBar(title: "change password Failed", message: errorMsg);
      } else {
        RLoaders.errorSnackBar(
            title: "Error", message: "Something went wrong. Please try again.");
      }
    }
  }

  @override
  void onClose() {
    oldPasswordController.dispose();
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}
