import 'package:get/get.dart';

import '../../../core/connection/dio_remote.dart';
import '../../../core/utils/popups/loaders.dart';


class AuditController extends GetxController {
  var audits = [].obs;
  var isLoading = false.obs;

  Future<void> fetchAudits() async {
    try {
      isLoading.value = true;
      final response = await DioSingleton().dioInstance.get('/api/auth/audit/');
      audits.value = response.data;
    } catch (e) {
      RLoaders.errorSnackBar(
        title: 'Error',
        message: 'Failed to fetch audits. Please try again.',
      );
    } finally {
      isLoading.value = false;
    }
  }
}
