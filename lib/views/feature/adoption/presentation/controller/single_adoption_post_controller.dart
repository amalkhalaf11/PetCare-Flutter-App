//
//
//
import 'package:get/get.dart';
import 'package:pet_care_final1/constants/api_constants.dart';
import 'package:pet_care_final1/models/post.dart';
import 'package:pet_care_final1/services/post_service.dart';

class SingleAdoptionPostController extends GetxController {
  ///
  var isLoading = false.obs;
  var errorMessage = ''.obs;
  var post = Rxn<Post>();

  @override
  void onInit() {
    fetchPost();
    super.onInit();
  }

  ///
  Future<void> fetchPost() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final response = await PostService.getPost(
          postId: post.value!.id!, type: ApiConstants.adoption);
      post.value = response;
    } catch (e) {
      errorMessage.value = "Failed to load post.\nError : ${e.toString()}";
    } finally {
      isLoading.value = false;
    }
  }
}
