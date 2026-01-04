import 'package:get/get.dart';
import 'package:pet_care_final1/services/auth_service.dart';

class ForgotPasswordController extends GetxController {
  var email = ''.obs;
  var errorMessage = ''.obs;
  var isValid = false.obs;

  void updateEmail(String value) {
    email.value = value.trim();
    isValid.value = email.value.isNotEmpty && email.value.contains('@');
    errorMessage.value = '';
  }

  void sendOtp() async {
    if (!isValid.value) return;

    try {
      final result = await AuthService.forgotPassword(email: email.value);
      final userId = result['user_id'];
      print("🔐 OTP from API------------------: ${result['otp']}");

      Get.snackbar("Success", result['message']);
      Get.toNamed('/otp_verification', arguments: {"userId": userId});
    } catch (e) {
      errorMessage.value = e.toString().replaceAll("Exception: ", "");
    }
  }
}
