import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:pet_care_final1/models/StoreModel.dart';
import 'package:pet_care_final1/models/requests/store/create_store_request.dart';
import 'package:pet_care_final1/routes/app_pages.dart';
import 'package:pet_care_final1/services/store_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

class StoreLogoLocationController extends GetxController {

  var logo = Rx<File?>(null);
  var storeNameController = TextEditingController();
  var locationController = TextEditingController();
  var isLoading = false.obs;
  var errorMessage = ''.obs;
  late SharedPreferences prefs;

  @override
  void onInit() {
    super.onInit();
    _initPrefs();
  }

  void _initPrefs() async {
    prefs = await SharedPreferences.getInstance();
  }

  Future<void> pickImageFromGallery() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      logo.value = File(pickedFile.path);
    }
  }

  Future<void> pickImageFromCamera() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.camera);
    if (pickedFile != null) {
      logo.value = File(pickedFile.path);
    }
  }

  void saveStoreInfo() {
    final store = StoreModel(
      id: 1,
      storeName: storeNameController.text.trim(),
      location: locationController.text.trim(),
      logo: logo.value?.path ?? '',
      products: [],
      user: '',
    );

    final storeJson = jsonEncode(store.toJson());
    prefs.setString('store', storeJson);

    Get.toNamed(Routes.STORE_READY);
  }

  StoreModel? loadStore() {
    final data = prefs.getString('store');
    if (data != null) {
      return StoreModel.fromJson(jsonDecode(data));
    }
    return null;
  }

  @override
  void onClose() {
    storeNameController.dispose();
    locationController.dispose();
    super.onClose();
  }

  ///===============================================
  ///===============================================
  ///===============================================
  ///
  Future<void> createStore() async {
    try {
      //
      final storeName = storeNameController.text.trim();
      final storeLocation = locationController.text.trim();

      if (storeName.isEmpty || storeLocation.isEmpty) {
        Get.snackbar(
          'Missing Information',
          'Please complete all fields',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
        return;
      }

      isLoading.value = true;
      errorMessage.value = '';
      //
      final request = CreateStoreRequest(storeName: storeName);

      final response = await StoreService.createStore(request);
      //
      await StoreService.setHasStore(true);
      await StoreService.setStoreId(response.id!) ;
      await StoreService.saveStoreData(storeName,'');
      //
      Get.back(result: true);
    } catch (e) {
      Get.snackbar(
        'Failed',
        'Please try again.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }
    finally{
      isLoading.value = false ;
    }
  }
}
