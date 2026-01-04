// adoption_controller.dart

import 'package:get/get.dart';
import 'package:pet_care_final1/constants/api_constants.dart';
import 'package:pet_care_final1/models/post.dart';
import 'package:pet_care_final1/models/requests/post/filter_posts_request.dart';
import 'package:pet_care_final1/models/requests/post/search_posts_request.dart';
import 'package:pet_care_final1/services/post_service.dart';

class AdoptionController extends GetxController {
  ///
  var filteredType = ''.obs;
  var isLoading = false.obs;
  var errorMessage = ''.obs;
  var searchIsLoading = false.obs;
  var searchErrorMessage = ''.obs;

  ///
  var selectedType = ''.obs;
  var selectedAge = 0.obs;
  var selectedGender = ''.obs;
  var selectedBreed = ''.obs;
  var selectedCountry = ''.obs;

  ///
  var allPosts = <Post>[].obs;
  var filteredPosts = <Post>[].obs;

  ///
  @override
  void onInit() {
    super.onInit();
    fetchAdoptionPosts();
  }

  ///
  Future<void> fetchAdoptionPosts() async {
    try {
      //
      isLoading.value = true;
      errorMessage.value = '';
      //
      final response =
          await PostService.getAllPosts(type: ApiConstants.adoption);

          if (response.isNotEmpty) {
        print("--- DATA FROM getAllPosts (SUCCESS) ---");
        print(response.first.toJson()); // طباعة أول عنصر كـ JSON

      }
      //
      allPosts.value = response;
    } catch (e) {
      errorMessage.value =
          'Failed to load content\nError: ${e.toString()}';
    } finally {
      isLoading.value = false;
    }
  }

  ///
  Future<void> filterAdoptionPosts() async {
    //
    try {
      isLoading.value = true;
      errorMessage.value = '';
      final type = filteredType.value.isEmpty ? null : filteredType.value;
      //
      final request = FilteredPostsRequest(type: type);
      final response =
          await PostService.filterPosts(request, type: ApiConstants.adoption);
      allPosts.value = response;
    } catch (e) {
      // عدلت هون ليطبع تفاصيل الخطأ
      errorMessage.value =
          "Failed to load posts\nError: ${e.toString()}";
      print("filterAdoptionPosts error: $e");
    } finally {
      isLoading.value = false;
    }
  }

  ///
  Future<void> searchAdoptionPosts(String text) async {
    // ✅ أضفنا شرطاً لمسح النتائج إذا كان حقل البحث فارغاً
    if (text.isEmpty) {
      filteredPosts.clear();
      return;
    }
    try {
      searchIsLoading.value = true;
      // ✅ مسح رسالة الخطأ القديمة قبل كل بحث جديد
      searchErrorMessage.value = ""; 
      final request = SearchPostsRequest(text: text);
      final response =
          await PostService.searchPosts(request, type: ApiConstants.adoption);
      filteredPosts.value = response;
    } catch (e) {
      searchErrorMessage.value =
          "Failed to search for posts\nError: ${e.toString()}";
      print("searchAdoptionPosts error: $e");
    } finally {
      searchIsLoading.value = false;
    }
  }

  ///
  Future<void> applyFilters() async {
    try {
      searchIsLoading.value = true;
      // ✅ مسح رسالة الخطأ القديمة قبل كل فلترة جديدة
      searchErrorMessage.value = ""; 
      final country =
          selectedCountry.value.isNotEmpty ? selectedCountry.value : null;
      final gender =
          selectedGender.value.isNotEmpty ? selectedGender.value : null;
      final breed = selectedBreed.value.isNotEmpty ? selectedBreed.value : null;
      final type = selectedType.value.isNotEmpty ? selectedType.value : null;
      final age = selectedAge.value == 0 ? null : selectedAge.value;

      final request = FilteredPostsRequest(
          type: type, country: country, gender: gender, breed: breed, age: age);

      final response =
          await PostService.filterPosts(request, type: ApiConstants.adoption);

          if (response.isNotEmpty) {
        print("--- DATA FROM filterPosts (SUCCESS) ---");
        print(response.first.toJson()); // طباعة أول عنصر كـ JSON
      }
      
      // ✅ النتائج يتم تخزينها في filteredPosts لعرضها في شاشة البحث
      filteredPosts.value = response;

    } catch (e) {
      searchErrorMessage.value =
          "Failed to filter posts\nError: ${e.toString()}";
      print("applyFilters error: $e");
    } finally {
      searchIsLoading.value = false;
    }
  }
}

