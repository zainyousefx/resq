import 'package:get/get.dart';
import '../../../core/connection/dio_remote.dart';
import '../../../core/utils/popups/loaders.dart';
import '../models/user_report_model.dart';

class ReportsController extends GetxController {
  final RxList<UserReport> reports = <UserReport>[].obs;
  final RxBool isLoading = true.obs;

  @override
  void onInit() {
    fetchReports();
    super.onInit();
  }

  void fetchReports() async {
    try {
      isLoading.value = true;
      final response = await DioSingleton().dioInstance.get("/api/alerts/users/reports/");
      final List data = response.data;
      reports.value = data.map((e) => UserReport.fromJson(e)).toList().reversed.toList();
    } catch (e) {
      RLoaders.errorSnackBar(title: "Error", message: "Failed to load reports");
    } finally {
      isLoading.value = false;
    }
  }
}
