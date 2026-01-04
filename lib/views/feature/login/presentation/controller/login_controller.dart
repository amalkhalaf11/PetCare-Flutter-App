///
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:pet_care_final1/Link_files/token_manager.dart';
import 'package:pet_care_final1/constants/api_constants.dart';
import 'package:pet_care_final1/services/user_service.dart';
import 'package:pet_care_final1/views/feature/login/presentation/model/user_model.dart';

class LoginController extends GetxController {
  var user = UserModel().obs;
  var isPasswordVisible = false.obs;

  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  ///
  var isLoginLoading = false.obs;


  Future<void> login() async {
  try {
    isLoginLoading.value = true;
    final username = user.value.username;
    final password = user.value.password;

    if (username == null || username.isEmpty) {
      _showError('Username is required');
      return;
    }

    if (password == null || password.isEmpty) {
      _showError('Password is required');
      return;
    }

    ///
    final response = await http.post(
      Uri.parse('${ApiConstants.baseUrl}/account/sign_in'),
      body: {
        'username': username,
        'password': password,
      },
    );

    // 🔹 Debug prints
    debugPrint("Status: ${response.statusCode}");
    debugPrint("Body: ${response.body}");

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final access = data['access'];
      final refresh = data['refresh'];

      if (access != null && refresh != null) {
        await TokenManager.saveToken(access);
        await TokenManager.saveRefreshToken(refresh);
        await UserService.storeUserInfo(
          data['username'],
          data['id'],
          data['store_id'] != null,
          data['store_id'],
        );
        Get.offAllNamed('/home');
      } else {
        _showError('Invalid token data from server');
      }
    } else if (response.statusCode == 400 || response.statusCode == 401) {
      _showError('Invalid username or password');
    } else {
      _showError('Server error: ${response.statusCode}');
    }
  } catch (e) {
    debugPrint("Exception : ${e.toString()}");
    _showError(e.toString());
  } finally {
    isLoginLoading.value = false;
  }
}


  // Future<void> login() async {
  //   try {
  //     isLoginLoading.value = true;
  //     final username = user.value.username;
  //     final password = user.value.password;

  //     if (username == null || username.isEmpty) {
  //       _showError('Username is required');
  //       return;
  //     }

  //     if (password == null || password.isEmpty) {
  //       _showError('Password is required');
  //       return;
  //     }

  //     ///
  //     final response = await http.post(
  //       Uri.parse('${ApiConstants.baseUrl}/account/sign_in'),
  //       headers: {
  //         'Content-Type': 'application/json',
  //       },
  //       body: jsonEncode({
  //         'username': username,
  //         'password': password,
  //       }),
  //     );

  //     if (response.statusCode == 200) {
  //       final data = jsonDecode(response.body);
  //       final access = data['access'];
  //       final refresh = data['refresh'];

  //       if (access != null && refresh != null) {
  //         await TokenManager.saveToken(access);
  //         await TokenManager.saveRefreshToken(refresh);
  //         await UserService.storeUserInfo(data['username'], data['id'],
  //             data['store_id'] != null, data['store_id']);
  //         Get.offAllNamed('/home');
  //       } else {
  //         Get.snackbar('Login Error', 'Invalid token data');
  //       }
  //     } else {
  //       Get.snackbar('Login Failed', 'Invalid credentials or server error');
  //     }
  //   } catch (e) {
  //     debugPrint("Exception : ${e.toString()}");
  //     _showError(e.toString());
  //   } finally {
  //     isLoginLoading.value = false;
  //   }
  // }

  void _showError(String message) {
    Get.snackbar(
      'Error',
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.red,
      colorText: Colors.white,
    );
  }
}

// import 'package:flutter/material.dart';
// import 'package:flutter_application_2/routes/app_pages.dart';
// import 'package:flutter_application_2/views/feature/login/presentation/model/user_model.dart';
// import 'package:get/get.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// class LoginController extends GetxController {
//   var user = UserModel().obs;
//   var isPasswordVisible = false.obs;

//   void togglePasswordVisibility() {
//     isPasswordVisible.value = !isPasswordVisible.value;
//   }

//   Future<bool> validateAndLogin() async {
//     final username = user.value.username;
//     final password = user.value.password;

//     if (username == null || username.isEmpty) {
//       _showError('Username/Email is required');
//       return false;
//     }

//     if (password == null || password.isEmpty) {
//       _showError('Password is required');
//       return false;
//     }

//     final prefs = await SharedPreferences.getInstance();
//     await prefs.setBool('isLoggedIn', true);

//     return true;
//   }

//   void _showError(String message) {
//     Get.snackbar(
//       'Error',
//       message,
//       snackPosition: SnackPosition.BOTTOM,
//       backgroundColor: Colors.red,
//       colorText: Colors.white,
//     );
//   }

//   Future<void> logout() async {
//     final prefs = await SharedPreferences.getInstance();
//     await prefs.remove('isLoggedIn');
//     Get.offAllNamed(Routes.LOGINSCREEN);
//   }
// }
