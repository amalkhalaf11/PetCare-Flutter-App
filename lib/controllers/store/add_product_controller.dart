import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pet_care_final1/models/requests/product/add_product_request.dart';
import 'package:pet_care_final1/services/product_service.dart';
import 'package:uuid/uuid.dart';

class AddProductController extends GetxController {
  final picker = ImagePicker();
  final uuid = Uuid();

  var name = ''.obs;
  var price = 0.obs;
  var category = ''.obs;
  var type = ''.obs;
  var details = ''.obs;
  var shipping = false.obs;
  var productPhoto = ''.obs;
  var storeName = ''.obs;
  var location = ''.obs;
  var logo = ''.obs;

  final List<String> productCategories = ['Food', 'Toys', 'Cloths'];
  final List<String> productTypes = ['Cat', 'Dog'];

  Future<void> pickImageFromCamera() async {
    final pickedFile = await picker.pickImage(source: ImageSource.camera);
    if (pickedFile != null) {
      final savedPath = await _saveImageToLocalDirectory(pickedFile);
      productPhoto.value = savedPath;
    }
  }

  Future<void> pickImageFromGallery() async {
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      final savedPath = await _saveImageToLocalDirectory(pickedFile);
      productPhoto.value = savedPath;
    }
  }

  Future<String> _saveImageToLocalDirectory(XFile pickedFile) async {
    final dir = await getApplicationDocumentsDirectory();
    final fileName = basename(pickedFile.path);
    final savedFile = await File(pickedFile.path).copy('${dir.path}/$fileName');
    return savedFile.path;
  }

  void _showError(String message) {
    Get.snackbar(
      "Error",
      message,
      backgroundColor: Colors.red[200],
      colorText: Colors.white,
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  ///===============================================
  ///===============================================
  ///===============================================
  ///
  Future<void> addProduct() async {
    ///
    if (name.value.trim().isEmpty) {
      _showError("Please enter the product name.");
      return;
    }
    if (price.value <= 0) {
      _showError("Please enter a valid price.");
      return;
    }
    if (category.value.isEmpty) {
      _showError("Please select a product category.");
      return;
    }
    if (type.value.isEmpty) {
      _showError("Please select the animal type.");
      return;
    }

    // if (productPhoto.value.isEmpty) {
    //   _showError("Please upload a product image.");
    //   return;
    // }

    try {
      final request = AddProductRequest(
          name: name.value.trim(),
          price: price.value,
          category: category.value.toLowerCase(),
          type: type.value.toLowerCase(),
          details: details.value.trim(),
          shipping: "True");

      final response = await ProductService.addProduct(request);

      Get.back(result: true);
      //
      Get.snackbar(
        "Success",
        "Product added successfully!",
        backgroundColor: Colors.green[100],
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      Get.snackbar(
        "Error",
        e.toString(),
        backgroundColor: Colors.red[100],
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }
}
