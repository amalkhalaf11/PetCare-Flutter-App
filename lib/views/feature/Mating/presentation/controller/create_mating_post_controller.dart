import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pet_care_final1/constants/api_constants.dart';
import 'package:pet_care_final1/models/pet.dart';
import 'package:pet_care_final1/models/requests/post/add_post_request.dart';
import 'package:pet_care_final1/services/pet_service.dart';
import 'package:pet_care_final1/services/post_service.dart';



class CreateMatingPostController extends GetxController {
  ///
  var isLoading = false.obs;
  var isSubmitLoading = false.obs;
  var errorMessage = ''.obs;
  var selectedPet = Rx<Pet?>(null);
  var userPets = <Pet>[].obs;
  var postDetails = ''.obs;

  ///
  final petError = ''.obs;
  final detailsError = ''.obs;

  ///
  @override
  void onInit() {
    getUserPets();
    super.onInit();
  }

  ///
  Future<void> getUserPets() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final response = await PetService.getUserPets();
      userPets.value = response;
    } catch (e) {
      errorMessage.value = "Failed to load user pets";
    } finally {
      isLoading.value = false;
    }
  }

  ///
  Future<void> addBreedingPost() async {
    try {
      //
      bool hasError = false;
      petError.value = '';
      detailsError.value = '';
      isSubmitLoading.value = true;
      //
      if (selectedPet.value == null) {
        petError.value = 'Please select a pet';
        hasError = true;
      }
      if (postDetails.value.trim().isEmpty) {
        detailsError.value = 'Please enter post details';
        hasError = true;
      }
      if (hasError) return;

      //
      final request = AddPostRequest(details: postDetails.value.trim());
      await PostService.addPost(
          petId: selectedPet.value!.id!,
          type: ApiConstants.breeding,
          request: request);
      Get.back();
    } catch (e) {
      //
      Get.snackbar(
        'Failed to add post',
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isSubmitLoading.value = false;
    }
  }
}
