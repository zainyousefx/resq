import 'package:get/get.dart';
import '../../../core/connection/dio_remote.dart';
import '../../../core/constants/api_constants.dart';
import '../models/safety_tips_model.dart';



class SafetyTipsController extends GetxController {
  RxList<SafetyModule> safetyModules = <SafetyModule>[].obs;
  RxBool isLoading = false.obs;


  @override
  void onInit() {
    fetchSafetyTips();
    super.onInit();
  }

  Future<void> fetchSafetyTips() async {
    try {
      isLoading.value = true;
      final response = await DioSingleton()
          .dioInstance
          .get('$baseAPI/api/aware/safty/');

      // Parse list of modules from JSON
      List<SafetyModule> modules = (response.data as List)
          .map((json) => SafetyModule.fromJson(json))
          .toList();
      safetyModules.value = modules;
    } catch (e) {
      Get.snackbar("Error", "Failed to fetch safety tips: $e");
    } finally {
      isLoading.value = false;
    }
  }
}
