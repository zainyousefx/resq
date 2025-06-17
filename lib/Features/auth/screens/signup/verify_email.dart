import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:get/get.dart';
import 'package:resqtraining/core/constants/colors.dart';
import '../../../../core/common/widgets/appbar/appbar.dart';
import '../../../../core/constants/sizes.dart';
import '../../../../core/utils/helpers/helper_functions.dart';
import '../../controllers/signup/signup_controller.dart';

class VerifyEmailScreen extends StatelessWidget {
  const VerifyEmailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = SignUpController.instance;

    // Start the countdown when the screen first loads
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.startCountdown();
    });

    return Scaffold(
      appBar: const RAppBar(
        title: Text('Verify Email'),
        showBackArrow: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(RSizes.md),
        child: Column(
          children: [
            const Text(
              "Enter the OTP sent to your email",
              style: TextStyle(fontSize: RSizes.fontSizeMd),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: RSizes.spaceBtwItems),

            /// OTP Input
            OtpTextField(
              numberOfFields: 6,
              focusedBorderColor: RColors.primary,
              borderColor: RColors.white,
              showFieldAsBox: true,
              onCodeChanged: (String code) {
                controller.otp.text = code;
              },
              onSubmit: (String verificationCode) {
                controller.otp.text = verificationCode;
              },
            ),

            const SizedBox(height: RSizes.defaultSpace),

            /// Countdown Timer
            Obx(() {
              final minutes = (controller.remainingTime.value ~/ 60)
                  .toString()
                  .padLeft(2, '0');
              final seconds = (controller.remainingTime.value % 60)
                  .toString()
                  .padLeft(2, '0');
              return Text(
                "Resend available in $minutes:$seconds",
                style: const TextStyle(
                  fontSize: RSizes.fontSizeSm,
                  color: Colors.grey,
                ),
              );
            }),

            const SizedBox(height: RSizes.spaceBtwItems),

            /// Resend OTP Button
            Obx(() => SizedBox(
              width:  RHelperFunctions.screenWidth() * 0.5,
              child: ElevatedButton.icon(
                onPressed: controller.resendAvailable.value
                    ? () => controller.resendOTP()
                    : null, // Disabled until countdown ends
                icon: const Icon(Icons.refresh),
                label: const Text("Resend OTP"),
              ),
            )),

            const SizedBox(height: RSizes.defaultSpace),

            /// Submit/Verify Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => controller.signup(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: RColors.primary,
                ),
                child: const Text('Verify & Signup'),
              ),
            )
          ],
        ),
      ),
    );
  }
}
