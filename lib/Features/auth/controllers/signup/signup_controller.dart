import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:async';
import '../../../../core/connection/dio_remote.dart';
import '../../../../core/constants/images_strings.dart';
import '../../../../core/utils/popups/full_screen_loader.dart';
import '../../../../core/utils/popups/loaders.dart';
import '../../../../data/services/auth_service.dart';
import '../../../../navigation_menu.dart';
import '../../models/token_model.dart';
import '../../models/user_model.dart';
import 'package:dio/dio.dart';

/// Controller for handling signup logic with OTP verification and user registration
class SignUpController extends GetxController {
  static SignUpController get instance => Get.find();

// Text controllers to capture form input
  final firstName = TextEditingController();
  final lastName = TextEditingController();
  final username = TextEditingController();
  final email = TextEditingController();
  final password = TextEditingController();
  final phoneNumber = TextEditingController();
  final otp = TextEditingController();
  final isPasswordVisible = false.obs;

  //Form key to validate user input
  final GlobalKey<FormState> signupFormKey = GlobalKey<FormState>();

  // Countdown variables
  var resendAvailable = false.obs;          // Controls button state
  var remainingTime = 420.obs;              // 7 minutes = 420 seconds
  Timer? _countdownTimer;

  /// Start countdown timer for 7 minutes (420 seconds)
  void startCountdown() {
    resendAvailable.value = false;
    remainingTime.value = 420;

    _countdownTimer?.cancel();
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (remainingTime.value > 0) {
        remainingTime.value--;
      } else {
        resendAvailable.value = true;
        _countdownTimer?.cancel();
      }
    });
  }

  /// Call this when user presses 'Resend OTP'
  Future<void> resendOTP() async {
    if (!resendAvailable.value) return;

    final sent = await generateOTP();
    if (sent) {
      startCountdown();
    }
  }

  @override
  void onClose() {
    _countdownTimer?.cancel();
    super.onClose();
  }

  /// Step 1: Generate OTP for the entered email
  Future<bool> generateOTP() async {
    try {
      //show loading
      RFullScreenLoader.openLoadingDialog(
        'Sending OTP to your email...',
        RImages.docerAnimation,
      );
      // API call to generate OTP
      final response = await DioSingleton()
          .dioInstance
          .post('/api/auth/otp/generate/signup/', data: {"email": email.text});
      //Hide loading
      RFullScreenLoader.stopLoading();

      // Check if OTP was sent successfully
      if (response.statusCode == 200) {
        // OTP sent successfully, go to OTP verification screen
        return true;
      } else {
        RLoaders.errorSnackBar(title: 'Error', message: 'Failed to send OTP');
        return false;
      }
    } catch (e) {
      RFullScreenLoader.stopLoading();
      RLoaders.errorSnackBar(title: 'Error', message: e.toString());
      return false;
    }
  }

  /// Step 2: Verify OTP and register the user
  Future<void> signup() async {
    // Check form validation
    if (!signupFormKey.currentState!.validate()) return;

    // Ensure OTP is entered
    if (otp.text.isEmpty) {
      RLoaders.warningSnackBar(title: 'Error', message: 'Please enter the OTP');
      return;
    }

    try {
      // Show loading
      RFullScreenLoader.openLoadingDialog(
        'Signing you up...',
        RImages.docerAnimation,
      );
      // Prepare signup data
      final data = {
        "first_name": firstName.text.trim(),
        "last_name": lastName.text.trim(),
        "username": username.text.trim(),
        "email": email.text.trim(),
        "password": password.text.trim(),
        "phone_number": phoneNumber.text.trim(),
        "otp": otp.text.trim(),
      };

      // API call to register user
      final response = await DioSingleton().dioInstance.post('/api/auth/signup/user/', data: data);

      // Stop loading
      RFullScreenLoader.stopLoading();

      // If signup is successful
      if (response.statusCode == 200 || response.statusCode == 201) {
        // Create user and token models
        UserModel user = UserModel(
          firstName: data["first_name"]!,
          lastName: data["last_name"]!,
          userName: data["username"]!,
          email: data["email"]!,
          password: data["password"]!,
          phoneNumber: data["phone_number"]!,
        );

        // Construct token model
        Token token = Token(
          accessToken: response.data["access"] ?? '',
          refreshToken: response.data["refresh"] ?? '',
        );

        // Save user and token data securely
        await AuthService.saveUserData(user);
        await AuthService.saveTokenData(token);

        // Show success and navigate to main app
        await RFullScreenLoader.showSuccessAndNavigate(
          'Account created!',
          RImages.checkRegisterAnimation,
              () => Get.offAll(() => const NavigationMenu()),
        );
      } else {
        // Show failure message
        RLoaders.errorSnackBar(title: 'Signup Failed', message: response.data.toString());
      }
    } catch (e) {
      RFullScreenLoader.stopLoading();

      if (e is DioException && e.response != null) {
        final data = e.response?.data;
        String errorMessage = 'Signup failed. Please try again.';

        if (data is Map<String, dynamic>) {
          final firstErrorEntry = data.entries.first;
          final value = firstErrorEntry.value;

          if (value is List && value.isNotEmpty) {
            errorMessage = value.first.toString();
          } else if (value is String) {
            errorMessage = value;
          }
        }

        RLoaders.errorSnackBar(title: 'Signup Failed', message: errorMessage);
      } else {
        RLoaders.errorSnackBar(
          title: 'Error',
          message: 'Something went wrong. Please try again.',
        );
      }
    }
  }
}
