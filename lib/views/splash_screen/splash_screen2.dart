///
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pet_care_final1/controllers/splash_controller/splash_controller.dart';
import 'package:pet_care_final1/core/constants.dart';
import 'package:pet_care_final1/views/feature/on_boarding/presentation/on_boarding_view.dart';
import 'package:pet_care_final1/views/nav_bar_pages/home_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashScreen2 extends StatelessWidget {
  final SplashController splashController = Get.find();

  SplashScreen2({super.key});

  @override
  Widget build(BuildContext context) {
    _checkLoginStatus(); // التحقق بمجرد فتح الصفحة
    return Scaffold(
      backgroundColor: kMainColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/images/pet-removebg-preview.png',
              width: 150,
              height: 150,
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AnimatedBuilder(
                  animation: splashController.petAnimation,
                  builder: (context, child) {
                    return Transform.translate(
                      offset: Offset(splashController.petAnimation.value, 0),
                      child: const Text(
                        'Pet',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(width: 5),
                AnimatedBuilder(
                  animation: splashController.careAnimation,
                  builder: (context, child) {
                    return Transform.translate(
                      offset: Offset(splashController.careAnimation.value, 0),
                      child: const Text(
                        'Care',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _checkLoginStatus() async {
    await Future.delayed(const Duration(seconds: 2)); // انتظار الانيميشن

    SharedPreferences prefs = await SharedPreferences.getInstance();
    bool isLoggedIn = prefs.getBool('isLoggedIn') ?? false;

    if (isLoggedIn) {
      Get.offAll(() => HomePage());
    } else {
      Get.offAll(() => OnBoardingView());
    }
  }
}
