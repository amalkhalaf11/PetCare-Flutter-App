import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:pet_care_final1/constants/api_constants.dart';

// class ApiConstants {
//   static const String baseUrl = "https://petcareapplication.pythonanywhere.com";
//   // static const String baseUrl = 'http://192.168.50.157:8000';
// }

class AuthService {
  /// 📩 Forgot Password → يطلب إرسال OTP على الإيميل
  static Future<Map<String, dynamic>> forgotPassword({
    required String email,
  } ) async {
    final url = Uri.parse("${ApiConstants.baseUrl}/account/forgot_password");

    final request = http.MultipartRequest('POST', url )
      ..fields['email'] = email;

    final response = await request.send();
    final responseBody = await response.stream.bytesToString();

    if (response.statusCode == 200) {
      return jsonDecode(responseBody);
    } else {
      // ⬇️ *** التعديل هنا *** ⬇️
      // طباعة الخطأ الخام القادم من الخادم في الطرفية
      print("Error from forgotPassword API: $responseBody");
      // ثم رمي الاستثناء كالسابق
      throw Exception(jsonDecode(responseBody)['message'] ?? "Failed to send OTP");
    }
  }

  /// ✅ Verify OTP for forgot password
  static Future<Map<String, dynamic>> verifyOTPForgotPassword({
    required int userId,
    required String otpCode,
  }) async {
    final url = Uri.parse("${ApiConstants.baseUrl}/account/verify_otp/forgot_password");

    final request = http.MultipartRequest('POST', url )
      ..fields['user_id'] = userId.toString()
      ..fields['otp'] = otpCode;

    final response = await request.send();
    final responseBody = await response.stream.bytesToString();

    if (response.statusCode == 200) {
      return jsonDecode(responseBody);
    } else {
      // ⬇️ *** التعديل هنا *** ⬇️
      // طباعة الخطأ الخام القادم من الخادم في الطرفية
      print("Error from verifyOTPForgotPassword API: $responseBody");
      // ثم رمي الاستثناء كالسابق
      throw Exception(jsonDecode(responseBody)['message'] ?? "Invalid OTP");
    }
  }

  /// 🔒 Reset Password → بدو Token بالـ Headers
  static Future<Map<String, dynamic>> resetPassword({
    required int userId,
    required String newPassword,
    required String confirmPassword,
    required String token, // 👈 ضروري تبعت التوكن
  }) async {
    final url = Uri.parse("${ApiConstants.baseUrl}/account/reset_password/$userId");

    final request = http.MultipartRequest('POST', url )
      ..headers['Authorization'] = 'Bearer $token'
      ..fields['new_password'] = newPassword
      ..fields['confirm_password'] = confirmPassword;

    final response = await request.send();
    final responseBody = await response.stream.bytesToString();

    if (response.statusCode == 202) {
      return jsonDecode(responseBody);
    } else {
      // ⬇️ *** التعديل هنا *** ⬇️
      // طباعة الخطأ الخام القادم من الخادم في الطرفية
      
      print("Error from resetPassword API: $responseBody");
      // ثم رمي الاستثناء كالسابق
      throw Exception(jsonDecode(responseBody)['message'] ?? "Password reset failed");
    }
  }
}




// import 'dart:async';

// class AuthService {
//   // قاعدة بيانات وهمية للمستخدمين
//   static final Map<String, Map<String, dynamic>> _users = {
//     "test@example.com": {"user_id": 1, "password": "oldpassword"},
//   };

//   // تخزين OTP مؤقت لكل user_id
//   static final Map<int, String> _otpStorage = {};

//   // ===================== إرسال OTP =====================
//   static Future<Map<String, dynamic>> forgotPassword({required String email}) async {
//     await Future.delayed(Duration(seconds: 1)); // محاكاة تأخير الشبكة

//     if (!_users.containsKey(email)) {
//       throw Exception("FAILED TO REQUEST OTP CODE");
//     }

//     int userId = _users[email]!['user_id'];
//     String otpCode = "123456"; // OTP ثابت للتجربة
//     _otpStorage[userId] = otpCode;

//     return {"user_id": userId};
//   }

//   // ===================== التحقق من OTP =====================
//   static Future<Map<String, dynamic>> verifyOTPForgotPassword({
//     required int userId,
//     required String otpCode,
//   }) async {
//     await Future.delayed(Duration(seconds: 1)); // محاكاة تأخير الشبكة

//     if (!_otpStorage.containsKey(userId) || _otpStorage[userId] != otpCode) {
//       throw Exception("Invalid OTP code");
//     }

//     return {"user_id": userId};
//   }

//   // ===================== إعادة تعيين كلمة المرور =====================
//   static Future<void> resetPassword({
//     required int userId,
//     required String newPassword,
//     required String confirmPassword,
//   }) async {
//     await Future.delayed(Duration(seconds: 1)); // محاكاة تأخير الشبكة

//     if (newPassword != confirmPassword) {
//       throw Exception("Passwords do not match");
//     }

//     // البحث عن المستخدم
//     final userEntry = _users.entries.firstWhere(
//       (element) => element.value['user_id'] == userId,
//       orElse: () => throw Exception("User not found"),
//     );

//     // تحديث كلمة المرور
//     userEntry.value['password'] = newPassword;
//   }
// }



/*
//
//
//
import 'dart:convert';
import 'package:pet_care_final1/constants/api_constants.dart';
import 'package:pet_care_final1/core/utils/api_helper.dart';

class AuthService {
  ///===============================================
  ///            Reset Password Process
  ///===============================================
  ///
  static Future<Map<String, dynamic>> forgotPassword(
      {required String email}) async {
    try {
      final body = {"email": email};
      final response =
          await ApiHelper().post(ApiConstants.forgotPassword, body: body);

      if (response.statusCode >= 200 && response.statusCode < 300) {
        final data = jsonDecode(response.body);
        return {
          "message": data['message'],
          "otp": data['otp'],
          "user_id": data['user_id'],
        };
      }
      final msg =
          jsonDecode(response.body)['message'] ?? "Failed to request otp code";
      throw msg;
    } catch (e) {
      rethrow;
    }
  }

  ///
  static Future<void> resetPassword(
      {required String newPassword,
      required String confirmPassword,
      required int userId}) async {
    try {
      final body = {
        "new_password": newPassword,
        "confirm_password": confirmPassword,
      };
      final response = await ApiHelper().post(
          ApiConstants.resetPassword
              .replaceFirst("{user_id}", userId.toString()),
          body: body,
          needAuth: true);
      if (response.statusCode >= 200 && response.statusCode < 300) {
        ///TODO : You can make this a boolean function to return true in case of succession and false otherwise
        return;
      }
      final msg =
          jsonDecode(response.body)['message'] ?? "Failed to reset password";
      throw msg;
    } catch (e) {
      rethrow;
    }
  }

  ///
  static Future<Map<String, dynamic>> verifyOTPForgotPassword(
      {required int userId, required String otpCode}) async {
    try {
      final body = {
        "otp": otpCode,
        "user_id": userId,
      };
      final response = await ApiHelper()
          .post(ApiConstants.verifyOTPForgotPassword, body: body);
      if (response.statusCode >= 200 && response.statusCode < 300) {
        final data = jsonDecode(response.body);

        ///TODO : In controller, save this data in local via User Service
        return {
          "refresh": data['refresh'],
          "access": data['access'],
          "user_id": data['id'],
        };
      }
      final msg =
          jsonDecode(response.body)['message'] ?? "Failed to verify code";
      throw msg;
    } catch (e) {
      rethrow;
    }
  }
}
*/