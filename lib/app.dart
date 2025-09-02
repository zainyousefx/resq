import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:resqtraining/Features/splash/splash_screen.dart';
import 'Features/auth/screens/signup/privacyPolicy_termsOfUse/privacy_policy.dart';
import 'Features/auth/screens/signup/privacyPolicy_termsOfUse/terms_of_use.dart';
import 'core/binding/main_binding.dart';
import 'core/connection/fierbase_notifications.dart';
import 'core/utils/theme/theme.dart';


/// this class to setup theme , initial binding, any animation and much more using material widget.


class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {


  Future<void> alertsNotification() async {
    await FirebaseNotificationService.subscribeToTopic('alert');
  }

  @override
  void initState() {
    alertsNotification();
    // TODO: implement initState
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      navigatorKey: Get.key,
      initialBinding: MainBinding(),
      themeMode: ThemeMode.system,
      debugShowCheckedModeBanner: false,
      theme: RAppTheme.lightTheme,
      darkTheme: RAppTheme.darkTheme,
      home:const DeciderScreen(),

      getPages: [
        GetPage(
          name: '/privacy',
          page: () => const PrivacyPolicyPage(),
        ),
        GetPage(
          name: '/terms',
          page: () => const TermsOfUsePage(),
        ),
      ],

    );
  }
}
