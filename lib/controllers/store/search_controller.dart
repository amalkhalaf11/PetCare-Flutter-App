import 'package:get/get.dart';
import 'package:pet_care_final1/models/product.dart';
import 'package:pet_care_final1/models/requests/product/filter_products_request.dart';
import 'package:pet_care_final1/models/requests/product/search_products_request.dart';
import 'package:pet_care_final1/services/product_service.dart';

class ProductSearchController extends GetxController {
  ///
  var filteredResults = <Product>[].obs;

  ///
  var isLoading = false.obs;
  var errorMessage = ''.obs;

  ///
  Future<void> search(String text) async {

    try {
      isLoading.value = true;
      errorMessage.value = '';
      final request = SearchProductsRequest(text: text);
      final response = await ProductService.searchProducts(request);
      filteredResults.assignAll(response);
    } catch (e) {
      errorMessage.value = "Failed to load products";
    } finally {
      isLoading.value = false;
    }
  }

  ///
  void applyFilters({
    String? category,
    String? type,
    bool sortPrice = false,
    required String filterCountry,
  }) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      final request =
          FilterProductsRequest(country: filterCountry, category: category);
      final response = await ProductService.filterProducts(request);
      filteredResults.value = response;
    } catch (e) {
      errorMessage.value = 'Failed to load products';
    } finally {
      isLoading.value = false;
    }
  }

  // var searchText = ''.obs;
}
