import 'package:get/get.dart';
import 'package:pet_care_final1/models/doctor_post.dart';
import 'package:pet_care_final1/services/doctor_service.dart';
import 'package:pet_care_final1/views/feature/medical_section%20copy/presentation/model/Post_model.dart';

class MedicalController extends GetxController {
  ///

  // كل البوستات الموجودة
  final posts = <PostModel>[].obs;

  void setPosts(List<PostModel> newPosts) {
    posts.value = newPosts;
  }

  void addPost(PostModel post) {
    posts.add(post);
  }

  @override
  void onInit() {
    fetchDoctorsPosts();
    super.onInit();
  }

  ///
  var isLoading = false.obs;
  var errorMessage = ''.obs;
  var doctorsPosts = <DoctorPost>[].obs;

  ///
  Future<void> fetchDoctorsPosts() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final response = await DoctorService.getPosts();

      doctorsPosts.value = response;
    } catch (e) {
      errorMessage.value = "Failed to load posts\nError : ${e.toString()}";
    } finally {
      isLoading.value = false;
    }
  }
}
