import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pet_care_final1/models/pet.dart';
import 'package:pet_care_final1/views/feature/Mating/presentation/controller/create_mating_post_controller.dart';

class CreateMatingPostScreen extends StatelessWidget {
  final CreateMatingPostController controller =
      Get.put(CreateMatingPostController());

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(title: const Text("Create Mating post")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Select a pet",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            Obx(() {
              if (controller.isLoading.isTrue) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              }
              if (controller.errorMessage.isNotEmpty) {
                return Center(
                  child: Column(
                    children: [
                      Text(controller.errorMessage.value),
                      const SizedBox(
                        height: 10,
                      ),
                      IconButton(
                          onPressed: () {
                            controller.getUserPets();
                          },
                          icon: const Icon(Icons.refresh))
                    ],
                  ),
                );
              }
              if (controller.userPets.isEmpty) {
                return const Center(
                  child: Text(
                      "You don't have any pets.\nAdd new pet the try again."),
                );
              }
              return Center(
                child: Container(
                  width: 250,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: DropdownButton<Pet>(
                    isExpanded: true,
                    underline: const SizedBox(),
                    hint: const Text("Select your pet"),
                    value: controller.selectedPet.value,
                    onChanged: (value) {
                      controller.selectedPet.value = value;
                      controller.petError.value = '';
                    },
                    items: controller.userPets.map((pet) {
                      return DropdownMenuItem<Pet>(
                        value: pet,
                        child: Text(pet.name!),
                      );
                    }).toList(),
                  ),
                ),
              );
            }),
            Obx(() => controller.selectedPet.value == null
                ? Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(controller.petError.value,
                        style: const TextStyle(color: Colors.red)),
                  )
                : const SizedBox()),
            const SizedBox(height: 40),
            const Text("Post details",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            TextField(
              maxLength: 200,
              onChanged: (val) {
                controller.postDetails.value = val;
                controller.detailsError.value = '';
              },
              decoration: const InputDecoration(
                hintText: "Important details about the pet...",
              ),
            ),
            Obx(() => controller.detailsError.isNotEmpty
                ? Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(controller.detailsError.value,
                        style: const TextStyle(color: Colors.red)),
                  )
                : const SizedBox()),
            SizedBox(height: height * 0.05),
            Obx(() {
              if (controller.isSubmitLoading.isTrue) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              }
              return Center(
                child: SizedBox(
                  width: 180,
                  child: ElevatedButton(
                    onPressed: controller.addBreedingPost,
                    child: const Text("Post"),
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
