import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/connection/dio_remote.dart';
import '../../../../core/constants/images_strings.dart';
import '../../../../core/utils/popups/full_screen_loader.dart';
import '../../../../core/utils/popups/loaders.dart';
import '../../../../data/services/auth_service.dart';
import '../../../../navigation_menu.dart';
import '../../models/token_model.dart';


class LoginController extends GetxController {
  final email = TextEditingController();
  final password = TextEditingController();
  final loginFormKey = GlobalKey<FormState>();
  final isPasswordVisible = false.obs;

  Future<void> loginUser() async {
    if (!loginFormKey.currentState!.validate()) return;

    try {

      //show loading animation
      RFullScreenLoader.openLoadingDialog(
        'Logging you in...',
        RImages.docerAnimation,
      );

      // Send login request
      final response = await DioSingleton().dioInstance.post(
        '/api/auth/login/',
        data: {
          'email': email.text.trim(),
          'password': password.text.trim(),
        },
      );

      // Parse tokens
      final token = Token.fromJson(response.data);

      // Save tokens to secure storage
      await AuthService.saveTokenData(token);
      // DEBUG: Read tokens back and print
      final access = await AuthService.getAccessToken();
      final refresh = await AuthService.getRefreshToken();
      debugPrint('Access Token: $access');
      debugPrint('Refresh Token: $refresh');

      // Extract "msg" from response
      final successMessage = response.data['msg'] ?? 'Welcome!';

      // Delay then navigate
      await RFullScreenLoader.showSuccessAndNavigate(
        successMessage,
        RImages.checkRegisterAnimation,
            () => Get.offAll(() => const NavigationMenu()),
      );
    } catch (e) {
      // Stop loading animation
      RFullScreenLoader.stopLoading();

      if (e is DioException && e.response != null) {
        final data = e.response?.data;

        final errorMsg = data['error'] ??
            data['message'] ??
            'Login failed. Please try again.';

        RLoaders.errorSnackBar(title: "Login Failed", message: errorMsg);
      } else {
        RLoaders.errorSnackBar(
            title: "Error", message: "Something went wrong. Please try again.");
      }
    }
  }
}
