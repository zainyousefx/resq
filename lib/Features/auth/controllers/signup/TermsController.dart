import 'package:get/get.dart';

class TermsController extends GetxController {
  var isChecked = false.obs;

  void toggleCheck(bool? value) {
    isChecked.value = value ?? false;
  }
}
