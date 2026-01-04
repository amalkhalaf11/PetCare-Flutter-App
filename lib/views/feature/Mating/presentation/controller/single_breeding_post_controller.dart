import 'package:get/get.dart';
import 'package:pet_care_final1/constants/api_constants.dart';
import 'package:pet_care_final1/models/post.dart';
import 'package:pet_care_final1/services/post_service.dart';

class SingleBreedingPostController extends GetxController {
  var isLoading = false.obs;
  var errorMessage = ''.obs;
  var post = Rxn<Post>();

  @override
  void onInit() {
    super.onInit();
  }

  Future<void> fetchPost() async {
    if (post.value == null || post.value!.id == null) return;

    try {
      isLoading.value = true;
      errorMessage.value = '';

      final response = await PostService.getPost(
        postId: post.value!.id!,
        type: ApiConstants.breeding,
      );
      post.value = response;
    } catch (e) {
      errorMessage.value = "Failed to load post.\nPlease refresh the page";
    } finally {
      isLoading.value = false;
    }
  }
}




