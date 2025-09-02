import 'package:get/get.dart';
import '../../../core/connection/dio_remote.dart';
import '../../../core/utils/popups/loaders.dart';

class UserStatusController extends GetxController {
  var userStatus = ''.obs;
  var isLoading = false.obs;

  /// Fetch current user status
  Future<void> fetchUserStatus() async {
    try {
      final response = await DioSingleton().dioInstance.get(
        '/api/profiles/user/status/',
      );

      final data = response.data;
      userStatus.value = data['status'] ?? '';
    } catch (e) {
      RLoaders.errorSnackBar(title: 'Error', message: 'Failed to fetch user status.');
    }
  }

  /// Mark explicitly Safe
  Future<void> markSafe() async {
    isLoading.value = true;
    try {
      await DioSingleton().dioInstance.put(
        '/api/profiles/mark/status/',
        data: {"status": "Safe"},
      );
      userStatus.value = "Safe";
      RLoaders.successSnackBar(title: 'Success', message: 'You have been marked Safe.');
    } catch (e) {
      RLoaders.errorSnackBar(title: 'Error', message: 'Failed to mark as Safe.');
    } finally {
      isLoading.value = false;
    }
  }

  /// Mark explicitly Unsafe
  Future<void> markUnsafe() async {
    isLoading.value = true;
    try {
      await DioSingleton().dioInstance.put(
        '/api/profiles/mark/status/',
        data: {"status": "Unsafe"},
      );
      userStatus.value = "Unsafe";
      RLoaders.successSnackBar(title: 'Success', message: 'You have been marked Unsafe.');
    } catch (e) {
      RLoaders.errorSnackBar(title: 'Error', message: 'Failed to mark as Unsafe.');
    } finally {
      isLoading.value = false;
    }
  }
}
