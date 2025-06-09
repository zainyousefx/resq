import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:resqtraining/Features/auth/controllers/signup/signup_controller.dart';
import 'package:resqtraining/Features/auth/screens/signup/verify_email.dart';
import 'package:resqtraining/Features/auth/screens/signup/widgets/terms_consitions_checkbox.dart';
import 'package:resqtraining/core/utils/validators/validation.dart';
import '../../../../../core/constants/sizes.dart';
import '../../../../../core/constants/text_strings.dart';

class RSignupForm extends StatelessWidget {
  const RSignupForm({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SignUpController());
    return Form(
      key: controller.signupFormKey,
      child: Column(
        children: [
          Row(
            children: [
              ///first name and last name
              Expanded(
                child: TextFormField(
                  controller: controller.firstName,
                  validator: (value) => RValidator.validateEmptyText('first name', value),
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
                  controller: controller.lastName,
                  validator: (value) => RValidator.validateEmptyText('last name', value),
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
            controller: controller.username,
            validator: (value) => RValidator.validateEmptyText('Username', value),
            expands: false,
            decoration: const InputDecoration(
                labelText: RTexts.username,
                prefixIcon: Icon(Iconsax.user_edit)),
          ),
          const SizedBox(height: RSizes.spaceBtwInputFields),

          ///email
          TextFormField(
            controller: controller.email,
            validator: (value) => RValidator.validateEmail(value),
            decoration: const InputDecoration(
                labelText: RTexts.email, prefixIcon: Icon(Iconsax.direct)),
          ),
          const SizedBox(height: RSizes.spaceBtwInputFields),

          ///phone number
          TextFormField(
            controller: controller.phoneNumber,
            validator: (value) => RValidator.validatePhoneNumber(value),
            decoration: const InputDecoration(
                labelText: RTexts.phoneNo, prefixIcon: Icon(Iconsax.call)),
          ),
          const SizedBox(height: RSizes.spaceBtwInputFields),

          ///password
          TextFormField(
            controller: controller.password,
            validator: (value) => RValidator.validatePassword(value),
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
                onPressed: () => controller.signup(),
                child: const Text(RTexts.createAccount),
              ))
        ],
      ),
    );
  }
}
