///
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pet_care_final1/views/feature/new_pet/presentation/controller/PetService.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../model/new_pet_model.dart';

class PetController extends GetxController {
  var pets = <Pet>[].obs;
  var pet = Pet().obs;
  var submitIsLoading = false.obs;
  RxBool isLoading = false.obs;
  RxString errorMessage = ''.obs;

  static const String storageKey = 'pets_list';
  final PetService service = PetService();

  @override
  void onInit() {
    super.onInit();
    fetchPets();
  }

  Future<void> fetchPets() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      final fetchedPets = await service.fetchUserPets();
      pets.assignAll(fetchedPets);
    } catch (e) {
      errorMessage.value = "Failed to load pets. Please try again.";
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> addPet(Pet newPet) async {
    try {
      submitIsLoading.value = true;
      final addedPet = await service.addPet(newPet);
      pets.add(addedPet);
      await savePetsToStorage();

      if (newPet.photo != null && newPet.photo!.isNotEmpty) {
        await service.updatePetPhoto(addedPet.id!, newPet.photo!);
      }
    } catch (e) {
      Get.snackbar("Error", "Failed to add pet");
    } finally {
      submitIsLoading.value = false;
    }
  }

  Future<void> removePet(int index) async {
    if (index < 0 || index >= pets.length) return;
    pets.removeAt(index);
    await savePetsToStorage();
  }

  Future<void> loadPetsFromStorage() async {
    final prefs = await SharedPreferences.getInstance();
    final petsJson = prefs.getString(storageKey);
    if (petsJson != null) {
      final List decoded = jsonDecode(petsJson);
      pets.value = decoded.map((e) => Pet.fromJson(e)).toList();
    }
  }

  Future<void> deletePet(Pet petToDelete) async {
    try {
      await service.deletePet(petToDelete.id!); // احذف من السيرفر
      pets.remove(petToDelete); // احذف من القائمة
      await savePetsToStorage(); // حدّث التخزين المحلي
      Get.snackbar("تم الحذف", "تم حذف الحيوان الأليف بنجاح",
          backgroundColor: const Color(0xFF4CAF50), colorText: Colors.white);
    } catch (e) {
      Get.snackbar("خطأ", "فشل في حذف الحيوان: $e",
          backgroundColor: const Color(0xFFF44336), colorText: Colors.white);
    }
  }

  Future<void> savePetsToStorage() async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(pets.map((p) => p.toJson()).toList());
    await prefs.setString(storageKey, encoded);
  }

  void setPhoto(String path) => pet.update((val) => val?.photo = path);

  void setType(String type) => pet.update((val) => val?.type = type);

  void setName(String name) => pet.update((val) => val?.name = name);

  void setGender(String gender) => pet.update((val) => val?.gender = gender);

  void setBreed(String breed) => pet.update((val) => val?.breed = breed);

  void setBirthDate(String date) => pet.update((val) => val?.birthDate = date);

  bool validatePage1() => pet.value.photo != null && pet.value.type != null;

  bool validatePage2() => pet.value.name != null && pet.value.gender != null;

  bool validatePage3() =>
      pet.value.breed != null && pet.value.birthDate != null;

  void clearCurrentPet() => pet.value = Pet();
}
