import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:pet_care_final1/core/widgets/custom_buttons.dart';
import 'controller/new_pet_controller.dart';
import 'new_pet_page2.dart';

class PetPage1 extends StatelessWidget {
  final PetController petController = Get.put(PetController());
  final ImagePicker _picker = ImagePicker();

  PetPage1({super.key});

  Future<void> _showImageSourceDialog(BuildContext context) async {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Choose Image Source"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.camera_alt),
              title: const Text("Camera"),
              onTap: () async {
                Navigator.pop(context);
                final pickedFile =
                    await _picker.pickImage(source: ImageSource.camera);
                if (pickedFile != null) {
                  petController.setPhoto(pickedFile.path);
                }
              },
            ),
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: const Text("Gallery"),
              onTap: () async {
                Navigator.pop(context);
                final pickedFile =
                    await _picker.pickImage(source: ImageSource.gallery);
                if (pickedFile != null) {
                  petController.setPhoto(pickedFile.path);
                }
              },
            ),
          ],
        ),
      ),
    );
  }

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
                    const SizedBox(height: 20),
                    Obx(() => GestureDetector(
                          onTap: () => _showImageSourceDialog(context),
                          child: CircleAvatar(
                            radius: 80,
                            backgroundImage:
                                petController.pet.value.photo != null
                                    ? FileImage(
                                        File(petController.pet.value.photo!))
                                    : null,
                            backgroundColor: Colors.grey.shade300,
                            child: petController.pet.value.photo == null
                                ? const Icon(Icons.add_a_photo, size: 30)
                                : null,
                          ),
                        )),
                    const SizedBox(height: 30),
                    const Align(
                        alignment: Alignment.center,
                        child: Center(
                          child: Text(
                            "What type of pet do you have?",
                            style: TextStyle(
                              fontFamily: 'Quicksand',
                              fontSize: 24,
                            ),
                          ),
                        )),
                    const SizedBox(height: 20),
                    Obx((){
                      return DropdownButton<String>(
                        hint: const Text("Select type"),
                        value: petController.pet.value.type,
                        onChanged: (value) {
                          if (value != null) {
                            petController.setType(value);
                          }
                        },
                        items: const [
                          DropdownMenuItem(value: "Cat", child: Text("Cat")),
                          DropdownMenuItem(value: "Dog", child: Text("Dog")),
                        ],
                      );
                    }),
                    const SizedBox(height: 80),
                    CustomButton(
                      text: "Next",
                      onPressed: () {
                        if (petController.validatePage1()) {
                          Get.to(() => PetPage2());
                        } else {
                          Get.snackbar(
                              "Error", "Please select an image and type");
                        }
                      },
                    ),
                    const SizedBox(height: 30),
                    const Text("1/3"),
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
