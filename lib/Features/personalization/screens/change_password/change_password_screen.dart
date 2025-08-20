import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:resqtraining/Features/personalization/screens/change_password/widgets/change_password_form.dart';

import '../../controllers/change_password_controller.dart';



class ChangePasswordScreen extends StatelessWidget {
  const ChangePasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ChangePasswordController controller = Get.put(ChangePasswordController());

    return Scaffold(
      appBar: AppBar(title: const Text('Change Password')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Change Password', style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 24),

            ChangePasswordForm(),
          ],
        ),
      ),
    );
  }
}
