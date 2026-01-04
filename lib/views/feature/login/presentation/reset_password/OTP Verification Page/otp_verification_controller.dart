import 'package:get/get.dart';
import 'package:pet_care_final1/services/auth_service.dart';

class OtpVerificationController extends GetxController {
  final int userId;
  OtpVerificationController({required this.userId});

  var otp = ''.obs;
  var errorMessage = ''.obs;
  var isValid = false.obs;

  void updateOtp(String value) {
    otp.value = value.trim();
    isValid.value = otp.value.length == 6;
    errorMessage.value = '';
  }

  void verifyOtp() async {
    if (!isValid.value) return;

    try {
      final result = await AuthService.verifyOTPForgotPassword(
        userId: userId,
        otpCode: otp.value,
      );

      final verifiedUserId = result['id']; // ✅ السيرفر بيرجع id
      final accessToken = result['access'];

      Get.snackbar("Success", "OTP Verified Successfully");
      Get.toNamed('/reset_password',
          arguments: {"userId": verifiedUserId, "token": accessToken});
    } catch (e) {
      errorMessage.value = e.toString().replaceAll("Exception: ", "");
    }
  }
}
