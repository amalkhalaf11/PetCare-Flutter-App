///
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pet_care_final1/views/feature/on_boarding/presentation/widget/OnBoardingController.dart';
import 'package:pet_care_final1/views/feature/on_boarding/presentation/widget/on_boarding_page.dart';

import '../../../../core/constants.dart';

class OnBoardingView extends StatelessWidget {
  final OnBoardingController controller = Get.put(OnBoardingController());

  OnBoardingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kMainColor,
      body: Stack(
        children: [
          PageView(
            controller: controller.pageController,
            onPageChanged: (index) {
              controller.currentPage.value = index;
            },
            children: const [
              OnBoardingPage(
                image: 'assets/images/pet1.jpg',
                title: 'Welcome to Pet Care',
                description: 'Find the best care for your pets.',
              ),
              OnBoardingPage(
                image: 'assets/images/pet2.jpg',
                title: 'Book Appointments',
                description: 'Easily book appointments with veterinarians.',
              ),
              OnBoardingPage(
                image: 'assets/images/pet3.jpg',
                title: 'Track Your Pet\'s Health',
                description: 'Keep track of your pet\'s health records.',
              ),
            ],
          ),
          Obx(() => Visibility(
                visible: controller.currentPage.value != 2,
                child: Positioned(
                  top: 40,
                  right: 20,
                  child: TextButton(
                    onPressed: controller.skipOnBoarding,
                    child: const Text(
                      'Skip',
                      style: TextStyle(
                        fontSize: 16,
                        color: bottcolor,
                      ),
                    ),
                  ),
                ),
              )),
          Positioned(
            bottom: 60,
            left: 20,
            right: 20,
            child: Column(
              children: [
                // Indicator
                Obx(() => Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                        3,
                        (index) => Container(
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: controller.currentPage.value == index
                                ? bottcolor
                                : Colors.grey,
                          ),
                        ),
                      ),
                    )),
                const SizedBox(height: 30),
                // Next Button
                Obx(() => ElevatedButton(
                      onPressed: controller.nextPage,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: bottcolor,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 40, vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      child: Text(
                        controller.currentPage.value == 2
                            ? 'Get Started'
                            : 'Next',
                        style: const TextStyle(fontSize: 16),
                      ),
                    )),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
