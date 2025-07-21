import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/constants/sizes.dart';
import '../../../core/utils/validators/validation.dart';
import '../controllers/edit_user_info_controller.dart';

class EditUserInfoScreen extends StatelessWidget {
  EditUserInfoScreen({Key? key}) : super(key: key);

  final EditUserInfoController controller = Get.put(EditUserInfoController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Edit User Info")),
      body: Padding(
        padding: const EdgeInsets.all(RSizes.defaultSpace),
        child: Form(
          key: controller.formKey,
          child: ListView(
            children: [
              Obx(() => TextFormField(
                initialValue: controller.firstName.value,
                decoration: const InputDecoration(labelText: 'First Name'),
                onChanged: (val) => controller.firstName.value = val,
                validator: (val) => RValidator.validateEmptyText('First name', val),
              )),
              const SizedBox(height: RSizes.spaceBtwItems),
              Obx(() => TextFormField(
                initialValue: controller.lastName.value,
                decoration: const InputDecoration(labelText: 'Last Name'),
                onChanged: (val) => controller.lastName.value = val,
                validator: (val) => RValidator.validateEmptyText('Last name', val),
              )),
              const SizedBox(height: RSizes.spaceBtwItems),
              Obx(() => TextFormField(
                initialValue: controller.username.value,
                decoration: const InputDecoration(labelText: 'Username'),
                onChanged: (val) => controller.username.value = val,
                validator: (val) => RValidator.validateEmptyText('Username', val),
              )),
              const SizedBox(height: RSizes.spaceBtwItems),
              Obx(() => TextFormField(
                initialValue: controller.email.value,
                decoration: const InputDecoration(labelText: 'Email'),
                onChanged: (val) => controller.email.value = val,
                validator: RValidator.validateEmail,
              )),
              const SizedBox(height: RSizes.spaceBtwItems),
              Obx(() => TextFormField(
                initialValue: controller.phoneNumber.value,
                decoration: const InputDecoration(labelText: 'Phone Number'),
                keyboardType: TextInputType.phone,
                onChanged: (val) => controller.phoneNumber.value = val,
                validator: RValidator.validatePhoneNumber,
              )),
              const SizedBox(height: RSizes.spaceBtwSections),
              ElevatedButton(
                onPressed: () async {
                  final success = await controller.submit();
                  if (success) {
                    Get.back(); // close screen on success
                  }
                },
                child: const Text("Save Changes"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
