import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:resqtraining/Features/auth/screens/password_configuration/widgets/reset_password_form.dart';
import '../../../../core/constants/sizes.dart';
import '../../controllers/password_configuration/reset_password_controller.dart';


class ResetPassword extends StatelessWidget {
  const ResetPassword({super.key});

  @override
  Widget build(BuildContext context) {
    final ResetPasswordController controller = Get.find();
    final String email = Get.arguments;

    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(RSizes.defaultSpace),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Heading
            Text('Reset Password', style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: RSizes.spaceBtwSections),

            /// Reset Form
            RResetPasswordForm(email: email),
          ],
        ),
      ),
    );
  }
}
