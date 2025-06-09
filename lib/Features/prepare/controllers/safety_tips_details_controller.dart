import 'package:get/get.dart';

class SafetyTipDetailController extends GetxController {
  RxMap<String, dynamic> detail = <String, dynamic>{}.obs;

  void setDetail(Map<String, dynamic> tipData) {
    detail.value = tipData;
  }
}
