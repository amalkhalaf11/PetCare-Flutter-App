///
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pet_care_final1/controllers/nav_pages/home_controller.dart';
import 'package:pet_care_final1/views/nav_bar_pages/main_navigation/main_navigation.dart';
import 'controller/new_pet_controller.dart';
import '../../../../core/widgets/custom_buttons.dart';

class PetPage3 extends StatelessWidget {
  final PetController petController = Get.find();

  PetPage3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(height: 180),
                    Text(
                      "What is your ${petController.pet.value.type} breed?",
                      style: const TextStyle(
                        fontFamily: 'Quicksand',
                        fontSize: 24,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Obx(() {
                      return DropdownButton<String>(
                        hint: const Text("Select breed"),
                        value: petController.pet.value.breed,
                        onChanged: (value) => petController.setBreed(value!),
                        items: const [
                          // Cat breeds
                          DropdownMenuItem(
                            value: "British Shorthair",
                            child: Text("British Shorthair (Cat)"),
                          ),
                          DropdownMenuItem(
                            value: "Ragdoll",
                            child: Text("Ragdoll (Cat)"),
                          ),
                          DropdownMenuItem(
                            value: "Persian",
                            child: Text("Persian (Cat)"),
                          ),
                          DropdownMenuItem(
                            value: "Birman",
                            child: Text("Birman (Cat)"),
                          ),
                          DropdownMenuItem(
                            value: "Russian Blue",
                            child: Text("Russian Blue (Cat)"),
                          ),
                          DropdownMenuItem(
                            value: "Turkish Angora",
                            child: Text("Turkish Angora (Cat)"),
                          ),

                          // Dog breeds
                          DropdownMenuItem(
                            value: "Bulldog",
                            child: Text("Bulldog (Dog)"),
                          ),
                          DropdownMenuItem(
                            value: "French Bulldog",
                            child: Text("French Bulldog (Dog)"),
                          ),
                          DropdownMenuItem(
                            value: "Golden Retriever",
                            child: Text("Golden Retriever (Dog)"),
                          ),
                          DropdownMenuItem(
                            value: "German Shepherd",
                            child: Text("German Shepherd (Dog)"),
                          ),
                          DropdownMenuItem(
                            value: "Labrador Retriever",
                            child: Text("Labrador Retriever (Dog)"),
                          ),

                          // Other
                          DropdownMenuItem(
                            value: "Other",
                            child: Text("Other"),
                          ),
                        ],
                      );
                      
                    }),
                    const SizedBox(height: 50),
                    Text(
                      "What is your ${petController.pet.value.type} birthday?",
                      style: const TextStyle(
                        fontFamily: 'Quicksand',
                        fontSize: 24,
                      ),
                    ),
                    const SizedBox(height: 30),
                    ElevatedButton(
                      onPressed: () async {
                        final date = await showDatePicker(
                          context: context,
                          initialDate: DateTime.now(),
                          firstDate: DateTime(2000),
                          lastDate: DateTime.now(),
                        );
                        if (date != null) {
                          String formattedDate =
                              date.toIso8601String().split('T').first;
                          petController.setBirthDate(formattedDate);
                        }
                      },
                      child: const Text("Select Birthday"),
                    ),
                    const SizedBox(height: 100),
                    Obx(() {
                      if (petController.submitIsLoading.isTrue) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      return CustomButton(
                        text: "Submit",
                        onPressed: () async {
                          if (petController.validatePage3()) {
                            await petController.addPet(petController.pet.value);
                            petController.clearCurrentPet();

                            final HomeController homeController = Get.find();
                            homeController.changeTab(1);

                            Get.offAll(() => MainNavigation());
                          } else {
                            Get.snackbar("Error", "Please fill all fields");
                          }
                        },
                      );
                    }),
                    const SizedBox(height: 30),
                    const Text("3/3"),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
