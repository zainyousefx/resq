import 'package:get/get.dart';
import '../../../core/connection/dio_remote.dart';
import '../../../core/utils/popups/loaders.dart';
import '../models/MarkedUserModel.dart';
import '../models/user_search_model.dart';

class UserSearchController extends GetxController {
  var isLoading = false.obs;
  var isLoadingButton = false.obs;
  var searchResults = <UserSearchModel>[].obs;
  final RxSet<int> trustedIds = <int>{}.obs;
  var trustedContacts = <MarkedUserModel>[].obs;
  final RxSet<int> loadingUserIds = <int>{}.obs;
  // NEW: track user status + location
  var userStatus = ''.obs;
  var lastLocation = Rxn<Map<String, dynamic>>();
  @override
  void onClose() {
    searchResults.clear();
    super.onClose();
  }

  /// Fetch user status and last location
  Future<void> fetchUserStatus() async {
    try {
      final response = await DioSingleton().dioInstance.get(
        '/api/profiles/user/status/',
      );

      final data = response.data;
      userStatus.value = data['status'] ?? '';
      lastLocation.value = data['last_location'];
    } catch (e) {
      RLoaders.errorSnackBar(title: 'Error', message: 'Failed to fetch user status.');
    }
  }
  /// Toggle between Safe/Unsafe
  Future<void> toggleSafeStatus() async {
    isLoadingButton.value = true;

    // Decide new status based on current
    final newStatus = (userStatus.value == 'Unsafe') ? 'Safe' : 'Unsafe';

    try {
      await DioSingleton().dioInstance.put(
        '/api/profiles/mark/status/',
        data: {
          "status": newStatus,
        },
      );

      userStatus.value = newStatus; // update locally
      RLoaders.successSnackBar(title: 'Success', message: 'You are now marked $newStatus.');
    } catch (e) {
      RLoaders.errorSnackBar(title: 'Error', message: 'Failed to update status.');
    } finally {
      isLoadingButton.value = false;
    }
  }
  Future<void> markSafe() async {
    isLoadingButton.value = true;

    try {
      await DioSingleton().dioInstance.put(
        '/api/profiles/mark/status/',
        data: {
          "status" : "Safe"
        },
      );

      RLoaders.successSnackBar(title: 'Success', message: 'You have been marked safe.');
    } catch (e) {
      RLoaders.errorSnackBar(title: 'Error', message: 'Failed to mark as safe.');
    } finally {
      isLoadingButton.value = false;
    }
  }

  Future<void> searchUsers(String query) async {
    if (query.isEmpty) {
      searchResults.clear();
      return;
    }

    isLoading.value = true;

    try {
      final response = await DioSingleton().dioInstance.get(
        '/api/profiles/search/',
        queryParameters: {'q': query},
      );

      final List data = response.data;
      searchResults.value =
          data.map((item) => UserSearchModel.fromJson(item)).toList();
    } catch (e) {
      searchResults.clear();
      RLoaders.errorSnackBar(title: 'Error', message: 'Failed to search users');
    } finally {
      isLoading.value = false;
    }
  }
 // add user to trusted contacts
  Future<void> addToTrustedContacts(int userId) async {
    loadingUserIds.add(userId);

    if (trustedIds.contains(userId)) {
      RLoaders.errorSnackBar(title: 'Duplicate', message: 'This user is already added.');
      loadingUserIds.remove(userId);
      return;
    }
    try {
      await DioSingleton().dioInstance.put(
        '/api/profiles/safty/add/',
          data: {
            "my_safty": [userId],
          },
      );

      RLoaders.successSnackBar(title: 'Success', message: 'User added to trusted contacts.');
    } catch (e) {
      RLoaders.errorSnackBar(title: 'Error', message: 'Failed to add user.');
    } finally{
      loadingUserIds.remove(userId);
    }
  }
  Future<void> fetchTrustedContacts() async {
    trustedContacts.clear();
    isLoading.value = true;

    try {
      final response = await DioSingleton().dioInstance.get('/api/profiles/safty/');
      final List data = response.data;

      trustedContacts.value = data
          .map((item) => MarkedUserModel.fromJson(item))
          .toList();
    } catch (e) {
      RLoaders.errorSnackBar(title: 'Error', message: 'Failed to load trusted contacts.');
    } finally {
      isLoading.value = false;
    }
  }
  Future<void> removeFromTrustedContacts(int userId) async {
    loadingUserIds.add(userId);
    try {
      await DioSingleton().dioInstance.delete(
        '/api/profiles/safty/remove/',
        data: {
          "my_safty": [userId],
        },
      );

      trustedContacts.removeWhere((element) => element.user.id == userId);
      trustedIds.remove(userId);

      RLoaders.successSnackBar(title: 'Removed', message: 'User removed from trusted contacts.');
    } catch (e) {
      RLoaders.errorSnackBar(title: 'Error', message: 'Failed to remove contact.');
    }
    finally{
      loadingUserIds.remove(userId);
    }
  }

}