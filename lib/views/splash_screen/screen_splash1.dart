///
///
///
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pet_care_final1/controllers/splash_controller/splash_controller.dart';
import 'package:pet_care_final1/core/constants.dart';
import 'package:pet_care_final1/views/splash_screen/splash_screen2.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashScreen1 extends StatelessWidget {

  final SplashController splashController = Get.put(SplashController());

  SplashScreen1({super.key});

  @override
  Widget build(BuildContext context) {
    Future.delayed(const Duration(seconds: 2), () async {
      ///
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('isFirstTime', false);

      Get.off(() => SplashScreen2());
    });

    return Scaffold(
      backgroundColor: kMainColor,
      body: Center(
        child: Column(
          children: [
            Container(
              width: 370,
              height: 500,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image:
                      AssetImage('assets/images/photo_2025-03-08_03-46-48.jpg'),
                  fit: BoxFit.fitWidth,
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text('WELCOME',
                style: TextStyle(
                    fontSize: 48,
                    fontFamily: 'Quicksand',
                    color: Colors.black)),
            const Text('Pet Care',
                style: TextStyle(
                    fontSize: 32,
                    fontFamily: 'Quicksand',
                    color: Colors.black)),
            const Text('Place for animals',
                style: TextStyle(
                    fontSize: 32,
                    fontFamily: 'Quicksand',
                    color: Colors.black)),
            const Text('owners and lovers',
                style: TextStyle(
                    fontSize: 32,
                    fontFamily: 'Quicksand',
                    color: Colors.black)),
          ],
        ),
      ),
    );
  }
}
