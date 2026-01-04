//
//
//

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pet_care_final1/controllers/store/store_controller.dart';
import 'package:pet_care_final1/services/product_service.dart';

class AddProductPhotoController extends GetxController {
  ///
  var isLoading = false.obs;
  var photoPath = ''.obs;

  ///
  Future<void> updateProductPhoto(int productId) async {
    try {
      if (photoPath.isEmpty) {
        Get.snackbar("Failed", "Please add image first");
        return;
      }
      isLoading.value = true;
      await ProductService.updateProductPhoto(
          productId: productId, productPhoto: File(photoPath.value));
      Get.back();
      Get.find<StoreController>().fetchMyStore();
    } catch (e) {
      Get.snackbar("Error", e.toString(), backgroundColor: Colors.red[100]);
    } finally {
      isLoading.value = false;
    }
  }
}
