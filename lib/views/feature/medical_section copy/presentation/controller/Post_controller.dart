import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pet_care_final1/models/requests/doctor/add_doctor_post_request.dart';
import 'package:pet_care_final1/services/doctor_service.dart';
import 'package:pet_care_final1/views/feature/medical_section%20copy/presentation/model/Post_model.dart';

class PostController extends GetxController {
  // قائمة البوستات
  final posts = <PostModel>[].obs;

  // إضافة بوست جديد
  void addPost(PostModel post) {
    posts.add(post);
  }

  // جلب البوستات الخاصة بدكتور معين
  List<PostModel> getPostsByDoctor(String doctorName) {
    return posts.where((post) => post.doctorName == doctorName).toList();
  }

  void toggleLike(PostModel post) {
    final index = posts.indexOf(post);
    if (index != -1) {
      post.isLiked = !post.isLiked;
      if (post.isLiked) post.isDisliked = false;
      posts[index] = post;
      update(); // تحديث الـ UI
    }
  }

  void toggleDislike(PostModel post) {
    final index = posts.indexOf(post);
    if (index != -1) {
      post.isDisliked = !post.isDisliked;
      if (post.isDisliked) post.isLiked = false;
      posts[index] = post;
      update();
    }
  }

  ///
  ///
  var isLoading = false.obs;

  var errorMessage = ''.obs;

  ///
  Future<void> addDoctorPost(String title, String description) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      final request =
          AddDoctorPostRequest(title: title, description: description);
      final response = await DoctorService.addPost(request);

    } catch (e) {
      errorMessage.value = e.toString();
      Get.snackbar(
        'Failed',
        'Something went wrong, please try again',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      Get.back() ;
    } finally {
      isLoading.value = false;
    }
  }
}
