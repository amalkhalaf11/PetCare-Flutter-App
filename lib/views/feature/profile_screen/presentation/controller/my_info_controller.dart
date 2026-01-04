import 'dart:io';
import 'package:get/get.dart';
import 'package:pet_care_final1/models/user.dart';
import 'package:pet_care_final1/services/user_service.dart';
import 'package:pet_care_final1/views/feature/profile_screen/presentation/controller/profile_controller.dart';

class MyInfoController extends GetxController {
  var user = Rxn<User?>(null);
  var profileImagePath = ''.obs;
  var isLoading = false.obs;
  var errorMessage = ''.obs;

  /// رفع وتحديث صورة المستخدم
  Future<void> updateUserPhoto() async {
    if (profileImagePath.value.isEmpty) {
      errorMessage.value = "Please select a photo first.";
      return;
    }

    try {
      isLoading.value = true;
      errorMessage.value = '';

      final userId = await UserService.userId;

      // حاول رفع الصورة
      final updatedUser = await UserService.updateUserPhoto(
        File(profileImagePath.value),
        userId,
      );

      // تحديث الـ ProfileController مباشرة
      final profileController = Get.find<ProfileController>();
      profileController.user.value = updatedUser;

      // امسح مسار الصورة المحلي بعد الرفع
      profileImagePath.value = '';

      // ارجع للصفحة السابقة أو حدث الشاشة
      Get.back();
      profileController.update();
    } catch (e) {
      errorMessage.value = "Failed to update photo.\nError: ${e.toString()}";
    } finally {
      isLoading.value = false;
    }
  }
}










