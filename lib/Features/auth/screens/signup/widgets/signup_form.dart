import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:resqtraining/Features/auth/screens/signup/verify_email.dart';
import 'package:resqtraining/Features/auth/screens/signup/widgets/terms_consitions_checkbox.dart';
import '../../../../../core/constants/sizes.dart';
import '../../../../../core/constants/text_strings.dart';

class RSignupForm extends StatelessWidget {
  const RSignupForm({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Form(
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  expands: false,
                  decoration: const InputDecoration(
                      labelText: RTexts.firstName,
                      prefixIcon: Icon(Iconsax.user)),
                ),
              ),
              const SizedBox(
                width: RSizes.spaceBtwInputFields,
              ),
              Expanded(
                child: TextFormField(
                  expands: false,
                  decoration: const InputDecoration(
                      labelText: RTexts.lastName,
                      prefixIcon: Icon(Iconsax.user)),
                ),
              ),
            ],
          ),
          const SizedBox(height: RSizes.spaceBtwInputFields),

          ///username
          TextFormField(
            expands: false,
            decoration: const InputDecoration(
                labelText: RTexts.username,
                prefixIcon: Icon(Iconsax.user_edit)),
          ),
          const SizedBox(height: RSizes.spaceBtwInputFields),

          ///email
          TextFormField(
            decoration: const InputDecoration(
                labelText: RTexts.email, prefixIcon: Icon(Iconsax.direct)),
          ),
          const SizedBox(height: RSizes.spaceBtwInputFields),

          ///phone number
          TextFormField(
            decoration: const InputDecoration(
                labelText: RTexts.phoneNo, prefixIcon: Icon(Iconsax.call)),
          ),
          const SizedBox(height: RSizes.spaceBtwInputFields),

          ///password
          TextFormField(
            //expands: true,
            decoration: const InputDecoration(
                labelText: RTexts.password,
                prefixIcon: Icon(Iconsax.password_check),
                suffixIcon: Icon(Iconsax.eye_slash)),
          ),
          const SizedBox(height: RSizes.spaceBtwInputFields),

          /// terms and conditions
          const RTermsAndConditionCheckbox(),
          const SizedBox(height: RSizes.spaceBtwSections),

          /// signup button
          SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Get.to(() => const VerifyEmailScreen()),
                child: const Text(RTexts.createAccount),
              ))
        ],
      ),
    );
  }
}
