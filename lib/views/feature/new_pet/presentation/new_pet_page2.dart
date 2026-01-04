///
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'controller/new_pet_controller.dart';
import '../../../../core/widgets/custom_buttons.dart';
import 'new_pet_page3.dart';

class PetPage2 extends StatelessWidget {
  final PetController petController = Get.find();

  PetPage2({super.key});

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
                    const SizedBox(
                      height: 180,
                    ),
                    Text(
                      "What is your ${petController.pet.value.type} name?",
                      style: const TextStyle(
                          fontFamily: 'Quicksand', fontSize: 24),
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      width: 200,
                      child: TextField(
                        textAlign: TextAlign.center,
                        onChanged: (value) => petController.setName(value),
                        decoration: const InputDecoration(hintText: " name"),
                      ),
                    ),
                    const SizedBox(height: 50),
                    Text(
                      "What is your ${petController.pet.value.type} gender?",
                      style: const TextStyle(fontFamily: 'Quicksand', fontSize: 24),
                    ),
                    const SizedBox(height: 20),
                    Obx((){
                      return DropdownButton<String>(
                        hint: const Text("Select gender"),
                        value: petController.pet.value.gender,
                        onChanged: (value) => petController.setGender(value!),
                        items: const [
                          DropdownMenuItem(value: "Male", child: Text("Male")),
                          DropdownMenuItem(
                              value: "Female", child: Text("Female")),
                        ],
                      );
                    }),
                    const SizedBox(height: 100),
                    SizedBox(
                      width: 150,
                      height: 42,
                      child: CustomButton(
                        text: "Next",
                        onPressed: () {
                          if (petController.validatePage2()) {
                            Get.to(() => PetPage3());
                          } else {
                            Get.snackbar("Error", "Please fill all fields");
                          }
                        },
                      ),
                    ),
                    const SizedBox(height: 30),
                    const Text("2/3"),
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
