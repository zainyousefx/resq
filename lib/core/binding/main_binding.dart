import 'package:get/get.dart';
import '../../Features/prepare/controllers/first_aid_controller.dart';
import '../../Features/prepare/controllers/safety_tips_controller.dart';
import '../../Features/prepare/controllers/safety_tips_details_controller.dart';
import '../connection/dio_remote.dart';


class MainBinding extends Bindings {
  @override
  void dependencies() async {
    // Dio singleton instance
    Get.lazyPut(() => DioSingleton().dioInstance,fenix: true);

    // Safety tips controller
    Get.lazyPut<SafetyTipsController>(() => SafetyTipsController(),fenix: true);
    Get.lazyPut<SafetyTipDetailController>(() => SafetyTipDetailController(),fenix: true);
    Get.lazyPut<FirstAidController>(() => FirstAidController(), fenix: true);

  }
}
