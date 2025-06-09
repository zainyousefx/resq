import 'package:get/get.dart';
import 'package:flutter/cupertino.dart';

import '../../screens/login/login.dart';

class OnBoardingController extends GetxController {
  static OnBoardingController get instance => Get.find();

  /// variables
 final pageController = PageController();
 Rx<int> currentPageIndex = 0.obs;

/// update current index when page scroll
void updatePageIndicator(index) => currentPageIndex.value = index;

/// jump to the specific dot selected page
void dotNavigationClick(index){
  currentPageIndex.value = index;
  pageController.jumpTo(index);
}

/// update current index & jump to next page
void nextPage(){
  if(currentPageIndex.value ==  2){
    Get.offAll(const LoginScreen());
  } else {
    int page = currentPageIndex.value + 1 ;
     pageController.animateToPage(page, duration: const Duration(milliseconds: 300), curve: Curves.easeInOut,
    );
  }

}

/// update current index & jump to last page
  void skipPage() {
    currentPageIndex.value = 2;
    pageController.jumpToPage(2);
  }
}