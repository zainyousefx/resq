import 'package:get/get.dart';

import '../../../core/connection/dio_remote.dart';
import '../../../core/utils/popups/loaders.dart';
import '../models/user_profile_model.dart';


class SettingsController extends GetxController {
  final Rxn<UserProfile> userProfile = Rxn<UserProfile>();
  final isDiseasesExpanded = false.obs;
  final isMedsExpanded = false.obs;

  void toggleDiseasesExpanded() => isDiseasesExpanded.toggle();
  void toggleMedsExpanded() => isMedsExpanded.toggle();


  @override
  void onInit() {
    super.onInit();
    fetchUserProfile();
  }

  Future<void> fetchUserProfile() async {
    try {
      final dio = DioSingleton().dioInstance;
      final response = await dio.get('/api/profiles/');
      if (response.statusCode == 200) {
        userProfile.value = UserProfile.fromJson(response.data);
      }
    } catch (e) {
      RLoaders.errorSnackBar(title: "Failed to load profile", message: e);
    }
  }
  Future<void> updatePersonalInfo({
    required String bloodType,
    required List<ChronicDisease> chronicDiseases,
    required List<ChronicMedication> chronicMedications,
  }) async {
    try {
      final response = await DioSingleton().dioInstance.put(
        '/api/profiles/update/personal/info/',
        data: {
          'blood_type': bloodType,
          'chronic_diseases': chronicDiseases
              .map((d) => {'name': d.name, 'diagnosed_year': d.diagnosedYear})
              .toList(),
          'chronic_medications': chronicMedications
              .map((m) => {
            'name': m.name,
            'dosage': m.dosage,
            'frequency': m.frequency,
          })
              .toList(),
        },
      );

      userProfile.value = UserProfile.fromJson(response.data);
      Get.snackbar('Success', 'Personal info updated');
    } catch (e) {
      Get.snackbar('Error', 'Could not update personal info');
    }
  }


}
