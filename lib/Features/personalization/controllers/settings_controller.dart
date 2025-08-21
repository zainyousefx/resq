import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/connection/dio_remote.dart';
import '../../../core/constants/images_strings.dart';
import '../../../core/utils/popups/full_screen_loader.dart';
import '../../../core/utils/popups/loaders.dart';
import '../../../data/services/auth_service.dart';
import '../../auth/screens/login/login.dart';
import '../models/user_profile_model.dart';
import 'package:path/path.dart';
import 'package:dio/dio.dart' as dio;


class SettingsController extends GetxController {
  final Rxn<UserProfile> userProfile = Rxn<UserProfile>();
  final isDiseasesExpanded = false.obs;
  final isMedsExpanded = false.obs;
  final isUploadingPicture = false.obs;
  var isTrackingLocation = false.obs;
  var lastKnownPosition = Rxn<Position>();


  void toggleDiseasesExpanded() => isDiseasesExpanded.toggle();
  void toggleMedsExpanded() => isMedsExpanded.toggle();


  @override
  void onInit() {
    super.onInit();
    // Wait until the first frame is rendered before showing the loader
    WidgetsBinding.instance.addPostFrameCallback((_) {
      fetchUserProfile();
    });
  }

  Future<void> fetchUserProfile() async {
    try {
      RFullScreenLoader.openLoadingDialog(
        'fetching profile',
        RImages.loadingAnimation,
      );
      final response = await DioSingleton().dioInstance.get('/api/profiles/');
      userProfile.value = UserProfile.fromJson(response.data);
    } catch (e) {
      RLoaders.errorSnackBar(title: "Error", message: e.toString());
    }finally {
          RFullScreenLoader.stopLoading();
      }
    }

  Future<void> sendLocationToServer(double lat, double lon) async {
    try {
      await DioSingleton().dioInstance.post(
        '/api/maps/location/track/',
        data: {
          "lat": lat.toStringAsFixed(4),
          "lon": lon.toStringAsFixed(4),
        },
      );
      print("Location sent: $lat, $lon");
    } catch (e) {
      print("Failed to send location: $e");
    }
  }


  // function for profile picture update
  Future<void> updateProfilePicture() async {
    try {

      final picker = ImagePicker();
      final pickedFile = await picker.pickImage(source: ImageSource.gallery);
      if (pickedFile == null) return;
      isUploadingPicture.value = true;

      final file = File(pickedFile.path);
      final fileName = basename(file.path);

      final multipartFile = await dio.MultipartFile.fromFile(
        file.path,
        filename: fileName,
      );

      final formData = dio.FormData.fromMap({
        'photo': multipartFile,
      });

      final dioClient = DioSingleton().dioInstance;
      final response = await dioClient.post(
        '/api/profiles/update/photo/',
        data: formData,
      );

      if (response.statusCode == 200) {
        await fetchUserProfile();
        RLoaders.successSnackBar(title: "Success", message: "Profile picture updated");
      } else {
        RLoaders.errorSnackBar(title: "Error", message: "Failed to update profile picture");
      }
    } catch (e) {
      RLoaders.errorSnackBar(title: "Exception", message: e.toString());
    } finally {
      isUploadingPicture.value = false;
    }
  }


  Future<void> deleteProfilePicture() async {
    try {
      isUploadingPicture.value = true;
      RFullScreenLoader.openLoadingDialog("Deleting profile picture...", RImages.loadingAnimation);

      final response = await DioSingleton().dioInstance.delete('/api/profiles/delete/photo/');

      RFullScreenLoader.stopLoading();

      if (response.statusCode == 204 || response.statusCode == 200) {
        // Refresh profile to update UI
        await fetchUserProfile();
        RLoaders.successSnackBar(title: "Deleted", message: "Profile picture deleted successfully.");
      } else {
        RLoaders.errorSnackBar(title: "Error", message: "Failed to delete profile picture.");
      }
    } catch (e) {
      RFullScreenLoader.stopLoading();
      RLoaders.errorSnackBar(title: "Error", message: e.toString());
    } finally {
      isUploadingPicture.value = false;
    }
  }

  Future<void> updatePersonalInfo({
    required String bloodType,
    required List<ChronicDisease> chronicDiseases,
    required List<ChronicMedication> chronicMedications,
  }) async {
    try {
      RFullScreenLoader.openLoadingDialog("Saving changes...", RImages.loadingAnimation);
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
    } catch (e) {
      RFullScreenLoader.stopLoading();
      RLoaders.errorSnackBar(title: "Error", message: "Could not update personal info");
    }finally {
      RFullScreenLoader.stopLoading();

      ///  Only show snackbar *after* loader is dismissed
      RLoaders.successSnackBar(title: "Updated", message: "Personal info saved");
    }
  }
  Future<void> updateUserInfo({
    required String firstName,
    required String lastName,
    required String username,
    required String email,
    required String phoneNumber,
  }) async {
    try {
      RFullScreenLoader.openLoadingDialog("Saving changes...", RImages.loadingAnimation);

      final response = await DioSingleton().dioInstance.put(
        '/api/profiles/update/user/info/',
        data: {
          'first_name': firstName,
          'last_name': lastName,
          'username': username,
          'email': email,
          'phone_number': phoneNumber,
        },
      );

      // Update only the nested user model
      final updatedUser = UserModelLite.fromJson(response.data);
      userProfile.value = userProfile.value!.copyWith(user: updatedUser);


      RFullScreenLoader.stopLoading();
      RLoaders.successSnackBar(title: "Success", message: "User info updated");

    } catch (e) {
      RFullScreenLoader.stopLoading();
      RLoaders.errorSnackBar(title: "Error", message: "Could not update user info");
    }
  }

  Future<void> logout() async {
    try {
      RFullScreenLoader.openLoadingDialog("Logging out...", RImages.loadingAnimation);

      final refreshToken = await AuthService.getRefreshToken();
      if (refreshToken == null) {
        throw Exception('No refresh token found');
      }

      final dio = DioSingleton().dioInstance;

      final response = await dio.post(
        '/api/auth/logout/',
        data: {
          'refresh': refreshToken,
        },
      );

      if (response.statusCode == 204 || response.statusCode == 200) {
        // Logout success: clear all stored data
        await AuthService.clearAllData();
        RFullScreenLoader.stopLoading();

        // Navigate to login or welcome screen
        Get.offAll(LoginScreen());
        RLoaders.successSnackBar(
          title: 'Logged Out',
          message: 'You have been successfully logged out.',
        );
      } else {
        RFullScreenLoader.stopLoading();
        RLoaders.errorSnackBar(
          title: 'Logout Failed',
          message: 'Unexpected server response',
        );
      }
    } catch (e) {
      RFullScreenLoader.stopLoading();
      RLoaders.errorSnackBar(
        title: 'Logout Error',
        message: e.toString(),
      );
    }
  }
  Future<void> deactivateAccount() async {
    try {
      RFullScreenLoader.openLoadingDialog("Deactivating account...", RImages.loadingAnimation);

      final response = await DioSingleton().dioInstance.put(
        '/api/profiles/deactivate/',
      );

      RFullScreenLoader.stopLoading();

      if (response.statusCode == 200) {
        RLoaders.successSnackBar(title: "Account Deactivated", message: "Your account has been deactivated.");

        // Optionally clear user data and redirect to login
        await AuthService.clearAllData();
        Get.offAll(LoginScreen());
      } else {
        RLoaders.errorSnackBar(
          title: "Failed",
          message: "Could not deactivate account. Please try again.",
        );
      }
    } catch (e) {
      RFullScreenLoader.stopLoading();
      RLoaders.errorSnackBar(title: "Error", message: e.toString());
    }
  }
  Future<void> deleteAccount() async {
    try {
      RFullScreenLoader.openLoadingDialog("Deleting account...",  RImages.loadingAnimation);

      await DioSingleton().dioInstance.delete('/api/profiles/delete/');

      RFullScreenLoader.stopLoading();

      // Clear secure storage, logout, or redirect to login screen
      await AuthService.clearAllData();
      Get.offAllNamed('/login');

      RLoaders.successSnackBar(
        title: 'Deleted',
        message: 'Your account has been deleted.',
      );
    } catch (e) {
      RFullScreenLoader.stopLoading();
      RLoaders.errorSnackBar(
        title: 'Error',
        message: 'Failed to delete account.',
      );
    }
  }


}

