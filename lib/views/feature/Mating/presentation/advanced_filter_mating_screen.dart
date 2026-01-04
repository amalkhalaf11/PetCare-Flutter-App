import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pet_care_final1/core/constants.dart';
import 'package:pet_care_final1/core/widgets/custom_buttons.dart';
import 'package:pet_care_final1/views/feature/Mating/presentation/controller/maying_controler.dart';

class AdvancedFilterMatingScreen extends StatelessWidget {
  final MatingController controller = Get.find<MatingController>();
  //
  // final List<String> petTypes = ['Dog', 'Cat', 'Bird', 'Other'];
  // final List<String> genders = ['Male', 'Female'];
  // final List<String> breeds = [
  //   'Beagle',
  //   'Persian',
  //   'Siamese',
  //   'Labrador',
  //   'Bulldog'
  // ];

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(title: const Text("Filter")),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 30, 16, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Animal Type
              const Text(
                "Select animal type",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              Center(
                child: Container(
                  width: 250,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Obx(
                    () => DropdownButton<String>(
                      isExpanded: true,
                      underline: const SizedBox(),
                      value:
                          controller.selectedType.value.isEmpty
                              ? null
                              : controller.selectedType.value,
                      hint: const Text("Cat or Dog"),
                      onChanged:
                          (value) =>
                              controller.selectedType.value = value ?? '',
                      items: const [
                        DropdownMenuItem(value: 'Cat', child: Text("Cat")),
                        DropdownMenuItem(value: 'Dog', child: Text("Dog")),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 30),

              // Age
              const Text(
                "Select age",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              Center(
                child: Container(
                  width: 250,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Obx(
                    () => DropdownButton<int>(
                      isExpanded: true,
                      underline: const SizedBox(),
                      value:
                          controller.selectedAge.value == 0
                              ? null
                              : controller.selectedAge.value,
                      hint: const Text("Select age in years"),
                      items:
                          List.generate(20, (index) => index + 1)
                              .map(
                                (age) => DropdownMenuItem(
                                  value: age,
                                  child: Text("$age years"),
                                ),
                              )
                              .toList(),
                      onChanged:
                          (value) => controller.selectedAge.value = value ?? 0,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 30),

              // Gender
              const Text(
                "Select gender",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              Center(
                child: Container(
                  width: 250,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Obx(
                    () => DropdownButton<String>(
                      isExpanded: true,
                      underline: const SizedBox(),
                      value:
                          controller.selectedGender.value.isEmpty
                              ? null
                              : controller.selectedGender.value,
                      hint: const Text("Male or Female"),
                      onChanged:
                          (value) =>
                              controller.selectedGender.value = value ?? '',
                      items: const [
                        DropdownMenuItem(value: 'Male', child: Text("Male")),
                        DropdownMenuItem(
                          value: 'Female',
                          child: Text("Female"),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 30),

              // Breed
              const Text(
                "Select breed",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              Center(
                child: Container(
                  width: 250,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Obx(
                    () => DropdownButton<String>(
                      isExpanded: true,
                      underline: const SizedBox(),
                      value:
                          controller.selectedBreed.value.isEmpty
                              ? null
                              : controller.selectedBreed.value,
                      hint: const Text("Choose breed"),
                      onChanged:
                          (value) =>
                              controller.selectedBreed.value = value ?? '',
                      items: const [
                        // Cat breeds
                        DropdownMenuItem(
                          value: 'British Shorthair',
                          child: Text("British Shorthair (Cat)"),
                        ),
                        DropdownMenuItem(
                          value: 'Ragdoll',
                          child: Text("Ragdoll (Cat)"),
                        ),
                        DropdownMenuItem(
                          value: 'Persian',
                          child: Text("Persian (Cat)"),
                        ),
                        DropdownMenuItem(
                          value: 'Birman',
                          child: Text("Birman (Cat)"),
                        ),
                        DropdownMenuItem(
                          value: 'Russian Blue',
                          child: Text("Russian Blue (Cat)"),
                        ),
                        DropdownMenuItem(
                          value: 'Turkish Angora',
                          child: Text("Turkish Angora (Cat)"),
                        ),

                        // Dog breeds
                        DropdownMenuItem(
                          value: 'Bulldog',
                          child: Text("Bulldog (Dog)"),
                        ),
                        DropdownMenuItem(
                          value: 'French Bulldog',
                          child: Text("French Bulldog (Dog)"),
                        ),
                        DropdownMenuItem(
                          value: 'Golden Retriever',
                          child: Text("Golden Retriever (Dog)"),
                        ),
                        DropdownMenuItem(
                          value: 'German Shepherd',
                          child: Text("German Shepherd (Dog)"),
                        ),
                        DropdownMenuItem(
                          value: 'Labrador Retriever',
                          child: Text("Labrador Retriever (Dog)"),
                        ),

                        // Other
                        DropdownMenuItem(value: 'Other', child: Text("Other")),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              //country
              const Text(
                "Select country",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              Center(
                child: Container(
                  width: 250,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Obx(
                    () => DropdownButton<String>(
                      isExpanded: true,
                      underline: const SizedBox(),
                      value:
                          controller.selectedCountry.value.isEmpty
                              ? null
                              : controller.selectedCountry.value,
                      hint: const Text("Choose country"),
                      onChanged:
                          (value) =>
                              controller.selectedCountry.value = value ?? '',
                      items:
                          StaticLists.countries
                              .map(
                                (country) => DropdownMenuItem(
                                  value: country,
                                  child: Text(country),
                                ),
                              )
                              .toList(),
                    ),
                  ),
                ),
              ),
              SizedBox(height: height * 0.05),

              // Search Button
              Center(
                child: CustomButton(
                  text: "Search",
                  onPressed: () {
                    controller.applyFilters();
                    Get.back();
                  },
                ),
              ),
              const SizedBox(height: 16),

              Center(
                child: TextButton(
                  onPressed: () {
                    controller.selectedType.value = '';
                    controller.selectedAge.value = 0;
                    controller.selectedGender.value = '';
                    controller.selectedBreed.value = '';
                    controller.selectedCountry.value = '';
                  },
                  child: const Text("Clear Filters"),
                ),
              ),
            ],
          ),
        ),
      ),
    );

    
  }
}
