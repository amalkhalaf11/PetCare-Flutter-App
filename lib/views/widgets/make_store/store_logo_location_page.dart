
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pet_care_final1/controllers/store/store_logo_location_controller.dart';

class StoreLogoLocationPage extends StatelessWidget {
  final StoreLogoLocationController controller =
      Get.put(StoreLogoLocationController());

  StoreLogoLocationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Create Your Store")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            
            const SizedBox(height: 20),
            TextField(
              controller: controller.storeNameController,
              decoration: const InputDecoration(
                labelText: 'Store Name',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: controller.locationController,
              decoration: const InputDecoration(
                labelText: 'Store Location',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 30),
            Obx(() {
              if (controller.isLoading.isTrue) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              }

              if (controller.errorMessage.isNotEmpty) {
                return Column(
                  children: [
                    Text(controller.errorMessage.value),
                    const SizedBox(
                      height: 10,
                    ),
                    ElevatedButton(
                      onPressed: () {
                        controller.errorMessage.value = '';
                      },
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(double.infinity, 50),
                      ),
                      child: const Text('Try again'),
                    )
                  ],
                );
              }

              return ElevatedButton(
                onPressed: () => controller.createStore(),
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                ),
                child: const Text('Create Store'),
              );
            })
          ],
        ),
      ),
    );
  }
}
