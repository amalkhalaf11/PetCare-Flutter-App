import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pet_care_final1/services/product_service.dart';

// import 'package:flutter/services.dart'; //  لإضافة الهزة
// import 'package:pet_care_1/models/product.dart';
// import '../../controllers/store/store_controller.dart';

class ProductCardController extends GetxController {
  // final StoreController storeController = Get.find();

  var isLoading = false.obs;

  ///
  Future<void> deleteProduct(int productId) async {
    try {
      isLoading.value = true;
      //
      await ProductService.deleteProduct(productId: productId);

      //
      Get.snackbar(
        'Success (Mock)',
        'Product deleted (mock)',
        backgroundColor: Get.theme.colorScheme.primary,
        colorText: Get.theme.colorScheme.onPrimary,
      );
    } catch (e) {
      Get.snackbar(
        "Error",
        "Failed to delete product",
        backgroundColor: Colors.red[200],
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

 
}
