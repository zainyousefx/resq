import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:resqtraining/Features/personalization/screens/settings/settings.dart';
import 'package:resqtraining/core/constants/colors.dart';
import 'package:resqtraining/core/utils/helpers/helper_functions.dart';

import 'Features/home/screens/home.dart';
import 'Features/maps/screens/map_screen.dart';
import 'Features/prepare/screens/prepare_screen.dart';

class NavigationMenu extends StatelessWidget {
  const NavigationMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(NavigationController());
    final darkMode = RHelperFunctions.isDarkMode(context);

    return Scaffold(
        bottomNavigationBar: Obx(
          () => NavigationBar(
            height: 80,
            elevation: 0,
            selectedIndex: controller.selectedIndex.value,
            onDestinationSelected: (index) =>
                controller.selectedIndex.value = index,
            backgroundColor: darkMode ? RColors.black : Colors.white,
            indicatorColor: darkMode
                ? RColors.white.withOpacity(0.1)
                : RColors.black.withOpacity(0.1),
            destinations: const [
              NavigationDestination(icon: Icon(Iconsax.home), label: 'Home'),
              NavigationDestination(
                  icon: Icon(Iconsax.check), label: 'prepare'),
              NavigationDestination(
                  icon: Icon(Iconsax.location), label: 'Maps'),
              NavigationDestination(icon: Icon(Iconsax.user), label: 'profile'),
            ],
          ),
        ),
        body: Obx(() => controller.screens[controller.selectedIndex.value]));
  }
}

class NavigationController extends GetxController {
  final Rx<int> selectedIndex = 0.obs;

  final screens = [
    const HomeScreen(),
    const PrepareScreen(),
    const MapScreen(),
    const SettingsScreen()
  ];
}
