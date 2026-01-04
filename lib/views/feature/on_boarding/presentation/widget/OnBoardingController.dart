///
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:pet_care_final1/routes/app_pages.dart';

class OnBoardingController extends GetxController {
  final PageController pageController = PageController();
  final RxInt currentPage = 0.obs;

  void nextPage() {
    if (currentPage.value < 2) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
      currentPage.value++;
    } else {
      Get.offAllNamed(Routes.SIGNUPSCREEN);
    }
  }

  void skipOnBoarding() {
    Get.offAllNamed(Routes.SIGNUPSCREEN);
  }
}
