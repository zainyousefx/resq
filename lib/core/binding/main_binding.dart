import 'package:get/get.dart';
import 'package:resqtraining/Features/auth/controllers/signup/signup_controller.dart';
import '../../Features/auth/controllers/login/login_controller.dart';
import '../../Features/auth/controllers/onboarding/onboarding_contoller.dart';
import '../../Features/auth/controllers/password_configuration/forgot_password_controller.dart';
import '../../Features/auth/controllers/password_configuration/reset_password_controller.dart';
import '../../Features/auth/controllers/signup/TermsController.dart';
import '../../Features/home/controllers/SOS_controller.dart';
import '../../Features/home/controllers/news_controller.dart';
import '../../Features/home/controllers/user_report_controller.dart';
import '../../Features/maps/controllers/map_controller.dart';
import '../../Features/personalization/controllers/audit_controller.dart';
import '../../Features/personalization/controllers/change_password_controller.dart';
import '../../Features/personalization/controllers/edit_personal_info_controller.dart';
import '../../Features/personalization/controllers/edit_user_info_controller.dart';
import '../../Features/personalization/controllers/settings_controller.dart';
import '../../Features/prepare/controllers/first_aid_controller.dart';
import '../../Features/prepare/controllers/safety_tips_controller.dart';
import '../../Features/prepare/controllers/safety_tips_details_controller.dart';
import '../../Features/prepare/controllers/search_controller.dart';
import '../../data/controllers/user_status_controller.dart';
import '../connection/dio_remote.dart';


class MainBinding extends Bindings {
  @override
  void dependencies() async {
    /// Dio singleton instance
    Get.lazyPut(() => DioSingleton().dioInstance,fenix: true);
    ///  new status controller
    Get.lazyPut<UserStatusController>(() => UserStatusController(), fenix: true);

    ///auth controllers
    Get.lazyPut<OnBoardingController>(() => OnBoardingController());
    Get.lazyPut<SignUpController>(() => SignUpController(), fenix: true);
    Get.lazyPut<LoginController>(() => LoginController(), fenix: true);
    Get.lazyPut<ForgotPasswordController>(() => ForgotPasswordController(), fenix: true);
    Get.lazyPut<ResetPasswordController>(() => ResetPasswordController(), fenix: true);

    ///home controller
    Get.lazyPut<NewsController>(() => NewsController(),fenix: true);
    Get.lazyPut<ReportsController>(() => ReportsController(),fenix: true);
    Get.lazyPut<SosController>(() => SosController(),fenix: true);

    /// Safety tips controller
    Get.lazyPut<SafetyTipsController>(() => SafetyTipsController(),fenix: true);
    Get.lazyPut<SafetyTipDetailController>(() => SafetyTipDetailController(),fenix: true);
    Get.lazyPut<FirstAidController>(() => FirstAidController(), fenix: true);
    Get.lazyPut<UserSearchController>(() => UserSearchController());

    /// map controller
     Get.lazyPut<MapControllerr>(() => MapControllerr(), fenix: true);

    /// settings controller
    Get.lazyPut<SettingsController>(() => SettingsController(), fenix: true);
    Get.lazyPut<EditPersonalInfoController>(() => EditPersonalInfoController(), fenix: true);
    Get.lazyPut<EditUserInfoController>(() => EditUserInfoController(), fenix: true);
    Get.lazyPut<ChangePasswordController>(() => ChangePasswordController(), fenix: true);
    Get.lazyPut<AuditController>(() => AuditController(), fenix: true);
    Get.lazyPut<TermsController>(() => TermsController(), fenix: true);




  }
}
