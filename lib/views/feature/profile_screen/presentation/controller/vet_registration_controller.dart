import 'dart:io';

import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:pet_care_final1/controllers/nav_pages/home_controller.dart';
import 'package:pet_care_final1/models/requests/doctor/join_as_doctor_request.dart';
import 'package:pet_care_final1/services/doctor_service.dart';
import 'package:pet_care_final1/services/user_service.dart';
import 'package:pet_care_final1/views/nav_bar_pages/main_navigation/main_navigation.dart';

class VetRegistrationController extends GetxController {
  var certificateImagePath = ''.obs;
  var details = ''.obs;
  var experienceDuration = ''.obs;
  var profileImagePath = ''.obs;
  var isLoading = false.obs;

  Future<void> pickCertificateImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      certificateImagePath.value = pickedFile.path;
    }
  }

  Future<void> submitData() async {
    if (certificateImagePath.isEmpty ||
        details.isEmpty ||
        experienceDuration.isEmpty) {
      Get.snackbar('Error', 'Please fill all fields');
      return;
    }

    try {
      ///
      isLoading.value = true;
      final userId = await UserService.userId;
      final request = JoinAsDoctorRequest(
          details: details.value,
          experience: int.parse(experienceDuration.value));
      final joinAsDoctorResponse = await DoctorService.joinAsDoctor(request);

      ///
      if (joinAsDoctorResponse == true) {
        await DoctorService.updateCertificateImage(
            File(certificateImagePath.value), userId);

        Get.snackbar('Success', 'Registration submitted successfully');

        // ارجع لصفحة MainNavigation وبدل التاب للـ Profile
        final homeController = Get.find<HomeController>();
        homeController.changeTab(3); // 3 هو index صفحة Profile

        // عد إلى MainNavigation (إذا لم تكن موجودة حالياً في الـ stack)
        Get.offAll(() => MainNavigation());
      } else {
        throw "";
      }
    } catch (e) {
      Get.snackbar('Error', e.toString());
    }
    finally{
      isLoading.value = false ;
    }
  }


}
