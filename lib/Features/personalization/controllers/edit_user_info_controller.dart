import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'settings_controller.dart';

class EditUserInfoController extends GetxController {
  // Reactive fields for form inputs
  var firstName = ''.obs;
  var lastName = ''.obs;
  var username = ''.obs;
  var email = ''.obs;
  var phoneNumber = ''.obs;

  final formKey = GlobalKey<FormState>();

  // Reference to main settings controller to update user info
  final SettingsController _settingsController = Get.find();

  @override
  void onInit() {
    super.onInit();
    // Initialize fields from current profile user info
    final user = _settingsController.userProfile.value?.user;
    if (user != null) {
      firstName.value = user.firstName;
      lastName.value = user.lastName;
      username.value = user.username;
      email.value = user.email;
      phoneNumber.value = user.phoneNumber;
    }
  }

  // Call this to submit form
  Future<bool> submit() async {
    if (!formKey.currentState!.validate()) return false;

    await _settingsController.updateUserInfo(
      firstName: firstName.value,
      lastName: lastName.value,
      username: username.value,
      email: email.value,
      phoneNumber: phoneNumber.value,
    );
    //  Delay before navigating back
    await Future.delayed(const Duration(milliseconds: 900));
    return true;
  }
}
