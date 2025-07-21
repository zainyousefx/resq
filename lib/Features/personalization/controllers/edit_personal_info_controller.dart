import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/user_profile_model.dart';
import 'settings_controller.dart';

class EditPersonalInfoController extends GetxController {
  final formKey = GlobalKey<FormState>();

  final bloodTypes = ['A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-'];
  final selectedBloodType = ''.obs;
  final chronicDiseases = <ChronicDisease>[].obs;
  final chronicMedications = <ChronicMedication>[].obs;

  final settingsController = Get.find<SettingsController>();

  @override
  void onInit() {
    super.onInit();
    final profile = settingsController.userProfile.value!;
    selectedBloodType.value = bloodTypes.contains(profile.bloodType)
        ? profile.bloodType
        : '';

    chronicDiseases.assignAll(profile.chronicDiseases);
    chronicMedications.assignAll(profile.chronicMedications);
  }

  void addDisease() {
    chronicDiseases.add(ChronicDisease(name: '', diagnosedYear: ''));
  }

  void removeDisease(int index) {
    chronicDiseases.removeAt(index);
  }

  void addMedication() {
    chronicMedications.add(ChronicMedication(name: '', dosage: '', frequency: ''));
  }

  void removeMedication(int index) {
    chronicMedications.removeAt(index);
  }

  Future<void> saveChanges() async {
    if (!formKey.currentState!.validate()) return;

    await settingsController.updatePersonalInfo(
      bloodType: selectedBloodType.value,
      chronicDiseases: chronicDiseases,
      chronicMedications: chronicMedications,
    );

    //  Delay so snack-bar can be shown before navigating back
    await Future.delayed(const Duration(milliseconds: 900));
    Get.back(); // Close loader
  }
}
