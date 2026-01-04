import 'package:get/get.dart';
import 'package:pet_care_final1/constants/api_constants.dart';
import 'package:pet_care_final1/models/post.dart';
import 'package:pet_care_final1/models/requests/post/filter_posts_request.dart';
import 'package:pet_care_final1/models/requests/post/search_posts_request.dart';
import 'package:pet_care_final1/services/post_service.dart';

class MatingController extends GetxController {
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
    fetchBreedingPosts();
  }

  ///
  Future<void> fetchBreedingPosts() async {
    //
    try {
      isLoading.value = true;
      errorMessage.value = '';
      //
      final response =
          await PostService.getAllPosts(type: ApiConstants.breeding);
      allPosts.value = response;
    } catch (e) {
      errorMessage.value = "Failed to load posts\nError: ${e.toString()}";
    } finally {
      isLoading.value = false;
    }
  }

  ///
  Future<void> filterBreedingPosts() async {
    //
    try {
      isLoading.value = true;
      errorMessage.value = '';
      final type = filteredType.value.isEmpty ? null : filteredType.value;
      //
      final request = FilteredPostsRequest(type: type);
      final response =
          await PostService.filterPosts(request, type: ApiConstants.breeding);
      allPosts.value = response;
    } catch (e) {
      errorMessage.value = "Failed to load posts";
    } finally {
      isLoading.value = false;
    }
  }

  ///
  Future<void> searchBreedingPosts(String text) async {
    try {
      searchIsLoading.value = true;
      errorMessage.value = "";
      final request = SearchPostsRequest(text: text);
      final response =
          await PostService.searchPosts(request, type: ApiConstants.breeding);
      filteredPosts.value = response;
    } catch (e) {
      errorMessage.value = "Failed to search for posts";
    } finally {
      searchIsLoading.value = false;
    }
  }

  ///
  Future<void> applyFilters() async {
    try {
      searchIsLoading.value = true;
      searchErrorMessage.value = "";
      final country =
          selectedCountry.value.isNotEmpty ? selectedCountry.value : null;
      final gender =
          selectedGender.value.isNotEmpty ? selectedGender.value : null;
      final breed = selectedBreed.value.isNotEmpty ? selectedBreed.value : null;
      final type = selectedType.value.isNotEmpty ? selectedType.value : null;
      final age = selectedAge.value != 0 ? selectedAge.value : null;

      final request = FilteredPostsRequest(
          type: type, country: country, gender: gender, breed: breed, age: age);

      final response =
          await PostService.filterPosts(request, type: ApiConstants.breeding);
      filteredPosts.value = response;
    } catch (e) {
      searchErrorMessage.value = "Failed to filtered posts";
    } finally {
      searchIsLoading.value = false;
    }
  }

  
}
