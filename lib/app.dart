import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'Features/auth/screens/onboarding/onboarding.dart';

import 'core/binding/main_binding.dart';
import 'core/utils/theme/theme.dart';


/// this class to setup theme , initial binding, any animation and much more using material widget.


class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      initialBinding: MainBinding(),
      themeMode: ThemeMode.system,
      theme: RAppTheme.lightTheme,
      darkTheme: RAppTheme.darkTheme,
      home:const OnBoardingScreen(),

    );
  }
}
