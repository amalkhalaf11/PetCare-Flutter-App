import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:pet_care_final1/constants/api_constants.dart';
import 'package:pet_care_final1/routes/app_pages.dart';
import 'package:pet_care_final1/views/feature/signup_wedget/presentation/model/signup_otp_model.dart';
import 'package:pet_care_final1/views/feature/signup_wedget/presentation/model/user_model.dart';

class SignupController extends GetxController {
  var user = Rxn<UserModelS>( );
  var usernameError = ''.obs;
  var emailError = ''.obs;
  var firstNameError = ''.obs;
  var lastNameError = ''.obs;
  var passwordError = ''.obs;
  var confirmPasswordError = ''.obs;
  var countryError = ''.obs;

  var isPasswordVisible = false.obs;
  var isConfirmPasswordVisible = false.obs;

  final String baseUrl = ApiConstants.baseUrl;

  @override
  void onInit() {
    user.value = UserModelS();
    super.onInit();
  }

  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  void toggleConfirmPasswordVisibility() {
    isConfirmPasswordVisible.value = !isConfirmPasswordVisible.value;
  }

  var isSignupLoading = false.obs;

  Future<void> submitSignup() async {
    // قبل إرسال الطلب، قم بإزالة أي رسائل خطأ سابقة
    usernameError.value = '';
    emailError.value = '';

    try {
      if (!validateFields()) {
        debugPrint("❌ Validation failed, check error messages.");
        return;
      }

      final username = user.value!.username!;
      final email = user.value!.email!;
      final firstName = user.value!.firstName!;
      final lastName = user.value!.lastName!;
      final password = user.value!.password!;
      final confirmPassword = user.value!.confirmPassword!;
      final country = user.value!.country;

      isSignupLoading.value = true;

      debugPrint("📤 Sending signup request...");

      final request = http.MultipartRequest(
        'POST',
        Uri.parse('$baseUrl/account/sign_up' ),
      )..fields.addAll({
          'username': username.trim(),
          'first_name': firstName.trim(),
          'last_name': lastName.trim(),
          'email': email.trim(),
          'password': password,
          'confirm_password': confirmPassword,
          'country': country ?? '',
        });

      final streamed = await request.send();
      final responseBody = await streamed.stream.bytesToString();

      debugPrint("📥 Signup response status: ${streamed.statusCode}");
      debugPrint("📥 Signup response body: $responseBody");

      if (streamed.statusCode == 200) {
        final data = jsonDecode(responseBody);
        final result = SignUpOtp.fromJson(data);

        Get.snackbar(
          "Success",
          "An OTP has been sent to your email. Please check.",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: const Color.fromARGB(255, 219, 255, 220),
        );

        Get.toNamed(
          Routes.OTP_VERIFAICTION,
          arguments: {
            'otp': result.otp,
            'userId': result.userId,
            'username': username,
            'first_name': firstName,
            'last_name': lastName,
            'email': email,
            'password': password,
            'confirm_password': confirmPassword,
            'country': country,
          },
        );
      } else {
        // ⬇️⬇️⬇️ *** هنا تم التعديل الرئيسي *** ⬇️⬇️⬇️
        // تحليل رسالة الخطأ القادمة من الخادم
        final errorData = jsonDecode(responseBody);
        final errorMessage = errorData['message'] as String? ?? "An unknown error occurred.";

        // التحقق من رمز الحالة ونوع الخطأ
        if (streamed.statusCode == 409) { // 409 Conflict
          if (errorMessage.toLowerCase().contains('email')) {
            emailError.value = 'This email is already registered.';
            Get.snackbar("Signup Failed", "This email is already in use. Please log in or use a different email.");
          } else if (errorMessage.toLowerCase().contains('username')) {
            usernameError.value = 'This username is already taken.';
            Get.snackbar("Signup Failed", "This username is not available. Please choose another one.");
          } else {
            Get.snackbar("Signup Failed", errorMessage);
          }
        } else {
          // لأي أخطاء أخرى من الخادم (مثل 400 Bad Request)
          Get.snackbar("Signup Failed", errorMessage);
        }
      }
    } catch (e) {
      Get.snackbar("Error", "An unexpected error occurred. Please check your connection and try again.");
      debugPrint("❌ Exception during signup: $e");
    } finally {
      isSignupLoading.value = false;
    }
  }

  bool validateFields() {
    usernameError.value = '';
    emailError.value = '';
    firstNameError.value = '';
    lastNameError.value = '';
    passwordError.value = '';
    confirmPasswordError.value = '';
    countryError.value = '';

    final u = user.value;

    if (u == null) return false;

    if (u.username == null || u.username!.trim().isEmpty) {
      usernameError.value = 'Username is required';
    }

    if (u.firstName == null || u.firstName!.trim().isEmpty) {
      firstNameError.value = 'First name is required';
    }

    if (u.lastName == null || u.lastName!.trim().isEmpty) {
      lastNameError.value = 'Last name is required';
    }

    if (u.email == null || u.email!.trim().isEmpty) {
      emailError.value = 'Email is required';
    } else if (!GetUtils.isEmail(u.email!.trim())) {
      emailError.value = 'Invalid email format';
    }

    if (u.password == null || u.password!.isEmpty) {
      passwordError.value = 'Password is required';
    } else if (u.password!.length < 8) {
      passwordError.value = 'Password must be at least 8 characters';
    }

    if (u.confirmPassword != u.password) {
      confirmPasswordError.value = 'Passwords do not match';
    }

    if (u.country == null || u.country!.isEmpty) {
      countryError.value = 'Country is required';
    }

    return usernameError.value.isEmpty &&
        emailError.value.isEmpty &&
        firstNameError.value.isEmpty &&
        lastNameError.value.isEmpty &&
        passwordError.value.isEmpty &&
        confirmPasswordError.value.isEmpty &&
        countryError.value.isEmpty;
  }
}

class SignUpOtp {
  String? message;
  String? otp;
  int? userId;

  SignUpOtp({this.message, this.otp, this.userId});

  SignUpOtp.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    otp = json['otp'];
    userId = json['user_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['message'] = message;
    data['otp'] = otp;
    data['user_id'] = userId;
    return data;
  }
}




// import 'dart:convert';
// import 'package:flutter/cupertino.dart';
// import 'package:get/get.dart';
// import 'package:http/http.dart' as http;
// import 'package:pet_care_final1/constants/api_constants.dart';
// import 'package:pet_care_final1/routes/app_pages.dart';
// import 'package:pet_care_final1/views/feature/signup_wedget/presentation/model/signup_otp_model.dart';
// import 'package:pet_care_final1/views/feature/signup_wedget/presentation/model/user_model.dart';

// class SignupController extends GetxController {
//   var user = Rxn<UserModelS>();
//   var usernameError = ''.obs;
//   var emailError = ''.obs;
//   var firstNameError = ''.obs;
//   var lastNameError = ''.obs;
//   var passwordError = ''.obs;
//   var confirmPasswordError = ''.obs;
//   var countryError = ''.obs;

//   var isPasswordVisible = false.obs;
//   var isConfirmPasswordVisible = false.obs;

//   final String baseUrl = ApiConstants.baseUrl;

//   @override
//   void onInit() {
//     user.value = UserModelS();
//     super.onInit();
//   }

//   void togglePasswordVisibility() {
//     isPasswordVisible.value = !isPasswordVisible.value;
//   }

//   void toggleConfirmPasswordVisibility() {
//     isConfirmPasswordVisible.value = !isConfirmPasswordVisible.value;
//   }

//   ///
//   var isSignupLoading = false.obs;

//   Future<void> submitSignup() async {
//     try {
//       // ✅ أول شيء تحقق من الحقول
//       if (!validateFields()) {
//         debugPrint("❌ Validation failed, check error messages.");
//         return;
//       }

//       final username = user.value!.username!;
//       final email = user.value!.email!;
//       final firstName = user.value!.firstName!;
//       final lastName = user.value!.lastName!;
//       final password = user.value!.password!;
//       final confirmPassword = user.value!.confirmPassword!;
//       final country = user.value!.country;

//       isSignupLoading.value = true;

//       // ✅ اطبع البيانات قبل ما تبعثها
//       debugPrint("📤 Sending signup request with data:");
//       debugPrint("username: $username");
//       debugPrint("first_name: $firstName");
//       debugPrint("last_name: $lastName");
//       debugPrint("email: $email");
//       debugPrint("password: $password");
//       debugPrint("confirm_password: $confirmPassword");
//       debugPrint("country: $country");

//       final request = http.MultipartRequest(
//           'POST',
//           Uri.parse('$baseUrl/account/sign_up'),
//         )
//         ..fields.addAll({
//           'username': username,
//           'first_name': firstName,
//           'last_name': lastName,
//           'email': email,
//           'password': password,
//           'confirm_password': confirmPassword,
//           'country': country ?? '',
//         });

//       final streamed = await request.send();
//       final responseBody = await streamed.stream.bytesToString();

//       // ✅ اطبع الرد كامل من السيرفر
//       debugPrint("📥 Signup response status: ${streamed.statusCode}");
//       debugPrint("📥 Signup response body: $responseBody");
//       debugPrint("📥 Response headers: ${streamed.headers}");

//       if (streamed.statusCode == 200) {
//         final data = jsonDecode(responseBody);
//         final result = SignUpOtp.fromJson(data);

//         Get.snackbar(
//           "OTP Code",
//           "${result.otp}",
//           duration: const Duration(seconds: 7),
//         );

//         Get.toNamed(
//           Routes.OTP_VERIFAICTION,
//           arguments: {
//             'otp': result.otp,
//             'userId': result.userId,
//             'username': username,
//             'first_name': firstName,
//             'last_name': lastName,
//             'email': email,
//             'password': password,
//             'confirm_password': confirmPassword,
//             'country': country,
//           },
//         );
//       } else {
//         // ✅ إذا السيرفر رجع خطأ، اطبع كل التفاصيل
//         Get.snackbar(
//           "Signup Failed",
//           "Status: ${streamed.statusCode}\nBody: $responseBody",
//         );
//       }
//     } catch (e) {
//       Get.snackbar("Signup Exception", e.toString());
//       debugPrint("❌ Exception during signup: $e");
//     } finally {
//       isSignupLoading.value = false;
//     }
//   }

//   bool validateFields() {
//     usernameError.value = '';
//     emailError.value = '';
//     firstNameError.value = '';
//     lastNameError.value = '';
//     passwordError.value = '';
//     confirmPasswordError.value = '';
//     countryError.value = '';

//     final u = user.value;

//     if (u == null) return false;

//     if (u.username == null || u.username!.isEmpty) {
//       usernameError.value = 'Username is required';
//     }

//     if (u.firstName == null || u.firstName!.isEmpty) {
//       firstNameError.value = 'First name is required';
//     }

//     if (u.lastName == null || u.lastName!.isEmpty) {
//       lastNameError.value = 'Last name is required';
//     }

//     // if (u.email == null || u.email!.isEmpty) {
//     //   emailError.value = 'Email is required';
//     // } else if (!GetUtils.isEmail(u.email!.trim())) {
//     //   emailError.value = 'Invalid email format';
//     // }
//     if (u.email == null || u.email!.isEmpty) {
//       emailError.value = 'Email is required';
//     } else {
//       // ⬇️ *** أضف هذا السطر للتشخيص *** ⬇️
//       final emailToValidate = u.email!.trim();
//       debugPrint("--- Validating Email ---");
//       debugPrint("Original value: '${u.email!}'");
//       debugPrint("Trimmed value to be validated: '$emailToValidate'");
//       debugPrint("Is it a valid email? ${GetUtils.isEmail(emailToValidate)}");
//       debugPrint("------------------------");

//       if (!GetUtils.isEmail(emailToValidate)) {
//         emailError.value = 'Invalid email format';
//       }
//     }

//     if (u.password == null || u.password!.isEmpty) {
//       passwordError.value = 'Password is required';
//     }

//     if (u.confirmPassword != u.password) {
//       confirmPasswordError.value = 'Passwords do not match';
//     }

//     if (u.country == null || u.country!.isEmpty) {
//       countryError.value = 'Country is required';
//     }

//     return usernameError.value.isEmpty &&
//         emailError.value.isEmpty &&
//         firstNameError.value.isEmpty &&
//         lastNameError.value.isEmpty &&
//         passwordError.value.isEmpty &&
//         confirmPasswordError.value.isEmpty &&
//         countryError.value.isEmpty;
//   }
// }

// class SignUpOtp {
//   String? message;
//   String? otp;
//   int? userId;

//   SignUpOtp({this.message, this.otp, this.userId});

//   SignUpOtp.fromJson(Map<String, dynamic> json) {
//     message = json['message'];
//     otp = json['otp'];
//     userId = json['user_id'];
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = {};
//     data['message'] = message;
//     data['otp'] = otp;
//     data['user_id'] = userId;
//     return data;
//   }
// }



























// ///
// import 'dart:convert';
// import 'package:flutter/cupertino.dart';
// import 'package:get/get.dart';
// import 'package:http/http.dart' as http;
// import 'package:pet_care_final1/constants/api_constants.dart';
// import 'package:pet_care_final1/routes/app_pages.dart';
// import 'package:pet_care_final1/views/feature/signup_wedget/presentation/model/signup_otp_model.dart';
// import 'package:pet_care_final1/views/feature/signup_wedget/presentation/model/user_model.dart';

// class SignupController extends GetxController {
//   var user = Rxn<UserModelS>();
//   var usernameError = ''.obs;
//   var emailError = ''.obs;
//   var firstNameError = ''.obs;
//   var lastNameError = ''.obs;
//   var passwordError = ''.obs;
//   var confirmPasswordError = ''.obs;
//   var countryError = ''.obs;

//   var isPasswordVisible = false.obs;
//   var isConfirmPasswordVisible = false.obs;

//   final String baseUrl = ApiConstants.baseUrl;

//   @override
//   void onInit() {
//     user.value = UserModelS();
//     super.onInit();
//   }

//   void togglePasswordVisibility() {
//     isPasswordVisible.value = !isPasswordVisible.value;
//   }

//   void toggleConfirmPasswordVisibility() {
//     isConfirmPasswordVisible.value = !isConfirmPasswordVisible.value;
//   }

//   ///
//   var isSignupLoading = false.obs;
//   Future<void> submitSignup() async {
//     try {
//       ///
//       if (!validateFields()) return;

//       final username = user.value!.username!;
//       final email = user.value!.email!;
//       final firstName = user.value!.firstName!;
//       final lastName = user.value!.lastName!;
//       final password = user.value!.password!;
//       final confirmPassword = user.value!.confirmPassword!;
//       final country = user.value!.country;
//       isSignupLoading.value = true ;
//       final request = http.MultipartRequest(
//         'POST',
//         Uri.parse('$baseUrl/account/sign_up'),
//       )..fields.addAll({
//           'username': username,
//           'first_name': firstName,
//           'last_name': lastName,
//           'email': email,
//           'password': password,
//           'confirm_password': confirmPassword,
//           'country': country ?? '',
//         });

//       final streamed = await request.send();
//       final responseBody = await streamed.stream.bytesToString();

//       debugPrint('Signup response (${streamed.statusCode}): $responseBody');

//       if (streamed.statusCode == 200) {
//         final data = jsonDecode(responseBody);
//         final result = SignUpOtp.fromJson(data);

//         /// TODO : Remove this line in production (When implement a way to get the code)
//         Get.snackbar("OTP Code", "${result.otp}",
//             duration: const Duration(seconds: 7) );
//         Get.toNamed(Routes.OTP_VERIFAICTION, arguments: {
//           'otp': result.otp,
//           'userId': result.userId,
//           'username': username,
//           'first_name': firstName,
//           'last_name': lastName,
//           'email': email,
//           'password': password,
//           'confirm_password': confirmPassword,
//           'country': country,
//         });
//       } else {
//         throw Exception("Something went wrong!! Please try again.");
//       }
//     } catch (e) {
//       Get.snackbar("Signup Failed", e.toString());
//     }
//     finally{
//       isSignupLoading.value = false;
//     }
//   }

//   bool validateFields() {
//     usernameError.value = '';
//     emailError.value = '';
//     firstNameError.value = '';
//     lastNameError.value = '';
//     passwordError.value = '';
//     confirmPasswordError.value = '';
//     countryError.value = '';

//     final u = user.value;

//     if (u == null) return false;

//     if (u.username == null || u.username!.isEmpty) {
//       usernameError.value = 'Username is required';
//     }

//     if (u.firstName == null || u.firstName!.isEmpty) {
//       firstNameError.value = 'First name is required';
//     }

//     if (u.lastName == null || u.lastName!.isEmpty) {
//       lastNameError.value = 'Last name is required';
//     }

//     if (u.email == null || u.email!.isEmpty) {
//       emailError.value = 'Email is required';
//     } else if (!GetUtils.isEmail(u.email!.trim())) {
//       emailError.value = 'Invalid email format';
//     }

//     if (u.password == null || u.password!.isEmpty) {
//       passwordError.value = 'Password is required';
//     }

//     if (u.confirmPassword != u.password) {
//       confirmPasswordError.value = 'Passwords do not match';
//     }

//     if (u.country == null || u.country!.isEmpty) {
//       countryError.value = 'Country is required';
//     }

//     return usernameError.value.isEmpty &&
//         emailError.value.isEmpty &&
//         firstNameError.value.isEmpty &&
//         lastNameError.value.isEmpty &&
//         passwordError.value.isEmpty &&
//         confirmPasswordError.value.isEmpty &&
//         countryError.value.isEmpty;
//   }
// }
