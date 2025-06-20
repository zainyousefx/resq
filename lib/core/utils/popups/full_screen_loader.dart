import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../common/widgets/loaders/animation_loader.dart';
import '../../constants/colors.dart';
import '../helpers/helper_functions.dart';


/// A utility class for managing a full-screen loading dialog.
class RFullScreenLoader {
  /// Open a full-screen loading dialog with a given text and animation.
  /// This method doesn't return anything.
  ///
  /// Parameters:
  ///   - text: The text to be displayed in the loading dialog.
  ///   - animation: The Lottie animation to be shown.
  static void openLoadingDialog(String text, String animation) {
    showDialog(
      context: Get.overlayContext!, // Use Get.overlayContext for overlay dialogs
      barrierDismissible: false, // The dialog can't be dismissed by tapping outside it
      builder: (_) => PopScope(
        canPop: false, // Disable popping with the back button
        child: Container(
          color: RHelperFunctions.isDarkMode(Get.context!) ? RColors.dark : RColors.white,
          width: double.infinity,
          height: double.infinity,
          child: Column(
            children: [
              const SizedBox(height: 250), // Adjust the spacing as needed
              RAnimationLoaderWidget(text: text, animation: animation),
            ],
          ),
        ),
      ),
    );
  }

  /// Stop the currently open loading dialog.
  /// This method doesn't return anything.
  static stopLoading() {
    Navigator.of(Get.overlayContext!).pop(); // Close the dialog using the Navigator
  }

  /// this is for showing an animation for 2 seconds for signup and login completed and going to next screen
  static Future<void> showSuccessAndNavigate(String text, String animation, VoidCallback onComplete) async {
    openLoadingDialog(text, animation);
    await Future.delayed(const Duration(seconds: 2));
    stopLoading();
    onComplete();
  }
}

