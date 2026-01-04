///
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:pet_care_final1/Link_files/token_manager.dart';
import 'package:pet_care_final1/constants/api_constants.dart';
import 'package:pet_care_final1/routes/app_pages.dart';
import 'package:pet_care_final1/services/user_service.dart';

class AuthController extends GetxController {
  var isLoading = false.obs;
  final String baseUrl = ApiConstants.baseUrl;

  Future<void> saveTokenAndRedirect(String access, String refresh) async {
    await TokenManager.saveToken(access);
    await TokenManager.saveRefreshToken(refresh);
    Get.offAllNamed('/home');
  }

  /// Moved to login controller
  Future<void> loginWithoutOtp(String username, String password) async {}

  Future<void> logout() async {
    debugPrint('Logout triggered');
    await TokenManager.clearAllTokens();
    await UserService.clearUserData() ;
    Get.offAllNamed(Routes.LOGINSCREEN);
  }
}
