//
//
//
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pet_care_final1/models/product.dart';
import 'package:pet_care_final1/models/requests/product/filter_products_request.dart';
import 'package:pet_care_final1/models/store.dart';
import 'package:pet_care_final1/services/product_service.dart';
import '../../models/product_model.dart';
import '../../services/store_service.dart';

class StoreController extends GetxController {
  ///
  var allProducts = <Product>[].obs;
  var hasStore = false.obs;
  var isLoading = false.obs;
  var errorMessage = ''.obs;

  ///
  var myStore = Rxn<Store?>(null);
  var storeIsLoading = false.obs;
  var storeErrorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchProducts();
  }

  ///
  Future<void> fetchProducts() async {
    try {
      //
      isLoading.value = true;
      errorMessage.value = '';
      //
      final response = await ProductService.getAllProducts();
      //
      allProducts.value = response;
    } catch (e) {
      errorMessage.value = "Failed to load products";
    } finally {
      isLoading.value = false;
    }
  }

  ///
  Future<void> filterProducts(
      {String? category, String? country, int? price}) async {
    try {
      //
      isLoading.value = true;
      errorMessage.value = '';

      //
      final request = FilterProductsRequest(
          category: category, country: country, price: price);
      final response = await ProductService.filterProducts(request);
      allProducts.value = response;
    } catch (e) {
      errorMessage.value = "Failed to load products";
    } finally {
      isLoading.value = false;
    }
  }

  ///====================================
  ///             Store
  ///====================================

  ///
  Future<void> fetchMyStore() async {
    try {
      storeIsLoading.value = true;
      storeErrorMessage.value = '';
      final storeId = await StoreService.storeId;
      final response = await StoreService.getStore(storeId: storeId);
      myStore.value = response;
    } catch (e) {
      storeErrorMessage.value = "Failed to load store\nRefresh the page.";
    } finally {
      storeIsLoading.value = false;
    }
  }

  ///
  Future<void> deleteMyStore() async {
    try {
      storeIsLoading.value = true;
      errorMessage.value = '';
      final storeId = await StoreService.storeId;
      await StoreService.deleteStore(storeId: storeId);
      await StoreService.clearStoreData();
      Get.back();
    } catch (e) {
      Get.snackbar(
        "Error",
        "Failed to delete your store.",
        backgroundColor: Colors.red[200],
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      storeIsLoading.value = false;
    }
  }

  ///
  Future<void> updateMyStoreLogo(String imagePath) async {
    try {
      storeIsLoading.value = true;
      storeErrorMessage.value = '';

      final response = await StoreService.updateStoreLogo(
          storeId: myStore.value!.id!, logo: File(imagePath));

      myStore.value = response;
      fetchMyStore();
    } catch (e) {
      storeErrorMessage.value = "Failed to update image\nPlease try again...";
    } finally {
      storeIsLoading.value = false;
    }
  }

  ///==================================================================
  ///==================================================================
  ///==================================================================

  // إضافة متغير للدولة المختارة في الفلاتر (من المستخدم)
  var selectedCountry = ''.obs;

  
  // تصفية المنتجات حسب الفئة والدولة المختارة
  void filterByCategory(String category) {
    
  }

  // إضافة منتج جديد
  void addProduct(ProductModel product) {
    
  }

  // تحميل حالة المتجر من التخزين المحلي
  Future<void> loadStoreStatus() async {
    hasStore.value = await StoreService.getHasStore();
  }

  // تعيين حالة وجود المتجر وتخزينها محليًا
  Future<void> setStoreStatus(bool value) async {
    await StoreService.setHasStore(value);
    hasStore.value = value;
  }

  // تحديث حالة المتجر وتحميل بياناته بعد الإنشاء (دالة جديدة)
  Future<void> refreshStoreData() async {
    await loadStoreStatus();
    if (hasStore.value) {
      fetchProducts();
    } else {
      allProducts.clear();
    }
  }
}
