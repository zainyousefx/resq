import 'package:get/get.dart';
import '../../../core/connection/dio_remote.dart';
import '../../../core/constants/api_constants.dart';
import '../models/first_aid_model.dart';

class FirstAidController extends GetxController {
  var isLoading = true.obs;
  var firstAidList = <AidResponse>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchFirstAidData();
  }

  Future<void> fetchFirstAidData() async {
    try {
      isLoading.value = true;
      final response = await DioSingleton().dioInstance.get('$baseAPI/api/aware/aid/');
      if (response.statusCode == 200 && response.data is List) {
        final List<dynamic> data = response.data;
        firstAidList.value = data.map((json) => AidResponse.fromJson(json)).toList();
      }
    } catch (e) {
      Get.snackbar("Error", "Failed to fetch first aid data: $e");
    } finally {
      isLoading.value = false;
    }
  }
}
