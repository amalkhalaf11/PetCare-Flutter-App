///
import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:pet_care_final1/Link_files/auth_controller.dart';
import 'package:pet_care_final1/constants/api_constants.dart';
import 'package:pet_care_final1/services/user_service.dart';
import 'package:pet_care_final1/views/feature/signup_wedget/presentation/model/user_model.dart';

class OtpVerificationPage extends StatefulWidget {
  const OtpVerificationPage({super.key});

  @override
  State<OtpVerificationPage> createState() => _OtpVerificationPageState();
}

class _OtpVerificationPageState extends State<OtpVerificationPage> {
  final TextEditingController otpController = TextEditingController();

  late String email;
  late UserModelS user;
  late int userId;

  final String baseUrl = ApiConstants.baseUrl;
  bool isLoading = false;

  // Timer variables
  int _seconds = 60 * 5;
  Timer? _timer;
  bool _canResend = false;

  @override
  void initState() {
    super.initState();
    final args = Get.arguments;
    email = args['email'];
    userId = args['userId'];
    user = UserModelS(
      username: args['username'],
      firstName: args['first_name'],
      lastName: args['last_name'],
      email: args['email'],
      password: args['password'],
      confirmPassword: args['confirm_password'],
    );
    startResendTimer();
  }

  void startResendTimer() {
    setState(() {
      _canResend = false;
      _seconds = 60 * 5;
    });

    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_seconds == 0) {
        setState(() {
          _canResend = true;
        });
        timer.cancel();
      } else {
        setState(() {
          _seconds--;
        });
      }
    });
  }

  void verifyOtpAndLogin() async {
    final otpInput = otpController.text.trim();

    if (otpInput.isEmpty) {
      Get.snackbar("Empty Field", "Please enter the OTP code.");
      return;
    }

    if (otpInput.length != 6 || !RegExp(r'^\d+$').hasMatch(otpInput)) {
      Get.snackbar("Invalid OTP", "OTP must be 6 digits.");
      return;
    }

    setState(() {
      isLoading = true;
    });

    try {
      var request = http.MultipartRequest(
        'POST',
        Uri.parse("$baseUrl${ApiConstants.verifyOTPSignUp}"),
      );

      request.fields.addAll({
        'user_id': userId.toString(),
        'otp': otpInput,
      });

      http.StreamedResponse response = await request.send();
      final responseBody = await response.stream.bytesToString();

      if (response.statusCode == 200) {
        final data = jsonDecode(responseBody);
        final access = data['access'];
        final refresh = data['refresh'];

        final authController = Get.find<AuthController>();
        UserService.setUserId(data['id']);

        /// Save username from input: user_id from response ( id ), has_store still false because it's new account and no store_id yet
        await UserService.storeUserInfo(
            user.username ?? "", data['id'], false, null);
        await authController.saveTokenAndRedirect(access, refresh);
      } else {
        Get.snackbar("Error", "OTP verification failed.");
      }
    } catch (e) {
      Get.snackbar("Exception", "Something went wrong: $e");
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  void resendOtp() async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/account/resend_code'),
        body: {'email': email},
      );

      if (response.statusCode == 200) {
        ///TOTO : Remove in production
        Get.snackbar(
            "Success", "OTP code is : ${jsonDecode(response.body)['otp']}",duration: const Duration(seconds: 7));
        // Get.snackbar("Success", "OTP has been resent to your email.");
        startResendTimer();
      } else {
        Get.snackbar("Error", "Failed to resend OTP. Please try again.");
      }
    } catch (e) {
      if (e is SocketException) {
        Get.snackbar("Connection Error",
            "No internet connection. Please check your network.");
      } else {
        Get.snackbar("Exception", "An error occurred: $e");
      }
    }
  }

  @override
  void dispose() {
    otpController.dispose();
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Verify OTP'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            const Text("Enter the OTP sent to your email"),
            const SizedBox(height: 30),
            TextField(
              controller: otpController,
              decoration: const InputDecoration(
                labelText: "OTP Code",
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 50),
            isLoading
                ? const CircularProgressIndicator()
                : SizedBox(
                    width: 200,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: verifyOtpAndLogin,
                      child: const Text("Verify"),
                    ),
                  ),
            const SizedBox(height: 20),
            TextButton(
              onPressed: _canResend ? resendOtp : null,
              child: Text(
                _canResend ? "Resend OTP" : "Resend OTP in $_seconds seconds",
                style: TextStyle(
                  color: _canResend ? Colors.blue : Colors.grey,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

//هاد اخر واحد شغال بس انا عم ضيف شغلات
/*
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:pet_care_1/Link_files/auth_controller.dart';
import 'package:pet_care_1/core/constants.dart';
import 'package:pet_care_1/views/feature/signup_wedget/presentation/model/user_model.dart';

class OtpVerificationPage extends StatefulWidget {
  @override
  State<OtpVerificationPage> createState() => _OtpVerificationPageState();
}

class _OtpVerificationPageState extends State<OtpVerificationPage> {
  final TextEditingController otpController = TextEditingController();

  late String email;
  late UserModelS user;
  late int userId;

  final String baseUrl = ApiConstants.baseUrl;

  @override
  void initState() {
    super.initState();
    final args = Get.arguments;
    email = args['email'];
    userId = args['userId'];
    user = UserModelS(
      username: args['username'],
      firstName: args['first_name'],
      lastName: args['last_name'],
      email: args['email'],
      password: args['password'],
      confirmPassword: args['confirm_password'],
    );
  }

  void verifyOtpAndLogin() async {
    final otpInput = otpController.text.trim();

    if (otpInput.isEmpty) {
      Get.snackbar("Empty Field", "Please enter the OTP code.");
      return;
    }


  if (otpInput.length != 6 || !RegExp(r'^\d+$').hasMatch(otpInput)) {
    Get.snackbar("Invalid OTP", "OTP must be 6 digits.");
    return;
  }

    try {
      var request = http.MultipartRequest(
        'POST',
        Uri.parse('$baseUrl/account/verify_otp'),
      );

      request.fields.addAll({
        'user_id': userId.toString(),
        'otp': otpInput,
      });

      http.StreamedResponse response = await request.send();
      final responseBody = await response.stream.bytesToString();

      if (response.statusCode == 200) {
        final data = jsonDecode(responseBody);
        final access = data['access'];
        final refresh = data['refresh'];

        final authController = Get.find<AuthController>();
        await authController.saveTokenAndRedirect(access, refresh);
      } else {
        Get.snackbar("Error", "OTP verification failed.");
      }
    } catch (e) {
      Get.snackbar("Exception", "Something went wrong: $e");
    }
  }

  @override
  void dispose() {
    otpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Verify OTP'),
        backgroundColor: Colors.amber,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            const Text("Enter the OTP sent to your email"),
            const SizedBox(height: 20),
            TextField(
              controller: otpController,
              decoration: const InputDecoration(
                labelText: "OTP Code",
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: verifyOtpAndLogin,
              child: const Text("Verify"),
            ),
          ],
        ),
      ),
    );
  }
}
*/

//هاد الكود منيح بس عطا "OTP verification failed. Please try again.",
// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:http/http.dart' as http;
// import 'package:pet_care_1/Link_files/auth_controller.dart';
// import 'package:pet_care_1/views/feature/signup_wedget/presentation/model/user_model.dart';

// class OtpVerificationPage extends StatefulWidget {
//   @override
//   State<OtpVerificationPage> createState() => _OtpVerificationPageState();
// }

// class _OtpVerificationPageState extends State<OtpVerificationPage> {
//   final TextEditingController otpController = TextEditingController();

//   late String email;
//   late UserModelS user;
//   late int userId; // ✅ تعريف userId

//   @override
//   void initState() {
//     super.initState();

//     // ✅ استقبال البيانات من صفحة التسجيل
//     final args = Get.arguments;

//     email = args['email'];
//     userId = args['userId']; // ✅ استلام userId

//     user = UserModelS(
//       username: args['username'],
//       email: args['email'],
//       password: args['password'],
//       confirmPassword: args['confirm_password'],
//     );
//   }

//   // ✅ يتحقق من OTP ثم يسجل المستخدم
//   void verifyOtpAndSignup() async {
//     final otpInput = otpController.text.trim();

//     if (otpInput.isEmpty) {
//       Get.snackbar(
//         "Empty Field",
//         "Please enter the OTP code.",
//         snackPosition: SnackPosition.BOTTOM,
//         backgroundColor: Colors.orange,
//         colorText: Colors.white,
//       );
//       return;
//     }

//     try {
//       final response = await http.post(
//         Uri.parse('http://192.168.254.157:8000/account/verify_otp'),
//         headers: {'Content-Type': 'application/json'},
//         body: jsonEncode({
//           'user_id': userId, // ✅ تمرير userId
//           'otp': otpInput,
//         }),
//       );

//       if (response.statusCode == 200) {
//         Get.snackbar(
//           "Success",
//           "OTP is correct! Registering your account...",
//           snackPosition: SnackPosition.BOTTOM,
//           backgroundColor: Colors.green,
//           colorText: Colors.white,
//         );

//         // ✅ تسجيل المستخدم فعليًا بعد التحقق من OTP
//         final authController = Get.find<AuthController>();
//         await authController.signUp(
//           user.email!,
//           user.password!,
//           user.confirmPassword!,
//           user.username!,
//         );
//       } else {
//         Get.snackbar(
//           "Error",
//           "OTP verification failed. Please try again.",
//           snackPosition: SnackPosition.BOTTOM,
//           backgroundColor: Colors.red,
//           colorText: Colors.white,
//         );
//       }
//     } catch (e) {
//       Get.snackbar(
//         "Error",
//         "Something went wrong: $e",
//         snackPosition: SnackPosition.BOTTOM,
//         backgroundColor: Colors.red,
//         colorText: Colors.white,
//       );
//     }
//   }

//   @override
//   void dispose() {
//     otpController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Verify OTP'),
//         backgroundColor: Colors.amber,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(24.0),
//         child: Column(
//           children: [
//             const Text(
//               "Enter the OTP sent to your email",
//               style: TextStyle(fontSize: 16),
//             ),
//             const SizedBox(height: 20),
//             TextField(
//               controller: otpController,
//               decoration: InputDecoration(
//                 labelText: "OTP Code",
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//               ),
//               keyboardType: TextInputType.number,
//             ),
//             const SizedBox(height: 30),
//             ElevatedButton(
//               onPressed: verifyOtpAndSignup,
//               child: const Text("Verify"),
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: Colors.amber,
//                 padding:
//                     const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // ✅ OtpVerificationPage.dart
// import 'dart:convert';
// import 'package:email_otp/email_otp.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:http/http.dart' as http;
// import 'package:pet_care_1/Link_files/auth_controller.dart';
// import 'package:pet_care_1/views/feature/signup_wedget/presentation/model/user_model.dart';

// class OtpVerificationPage extends StatefulWidget {
//   @override
//   State<OtpVerificationPage> createState() => _OtpVerificationPageState();
// }

// class _OtpVerificationPageState extends State<OtpVerificationPage> {
//   final TextEditingController otpController = TextEditingController();

//   late String email;
//   late UserModelS user;
//   late int userId;

//   @override
//   void initState() {
//     super.initState();
//     final args = Get.arguments;
//     email = args['email'];
//     user = args['user'];
//     userId = args['userId'];
//   }

//   // ✅ يتحقق من OTP من السيرفر ثم يسجل المستخدم
//   void verifyOtpAndSignup() async {
//     final otpInput = otpController.text.trim();

//     if (otpInput.isEmpty) {
//       Get.snackbar(
//         "Empty Field",
//         "Please enter the OTP code.",
//         snackPosition: SnackPosition.BOTTOM,
//         backgroundColor: Colors.orange,
//         colorText: Colors.white,
//       );
//       return;
//     }

//     // 📨 تحقق من الرمز عبر API
//     final response = await http.post(
//       Uri.parse('http://192.168.254.157:8000/account/verify_otp'),
//       headers: {'Content-Type': 'application/json'},
//       body: jsonEncode({
//         'user_id': userId.toString(), // تأكد أنه String
//         'otp': otpInput, // المستخدم دخله
//       }),
//     );

//     if (response.statusCode == 200) {
//       Get.snackbar(
//         "Success",
//         "OTP is correct! Registering your account...",
//         snackPosition: SnackPosition.BOTTOM,
//         backgroundColor: Colors.green,
//         colorText: Colors.white,
//       );

//       // ✅ تسجيل المستخدم عبر AuthController بعد نجاح التحقق
//       final authController = Get.find<AuthController>();
//       await authController.signUp(
//         email,
//         user.password!,
//         user.confirmPassword!,
//         user.username!,
//       );
//     } else {
//       Get.snackbar(
//         "Error",
//         "OTP verification failed. Please try again.",
//         snackPosition: SnackPosition.BOTTOM,
//         backgroundColor: Colors.red,
//         colorText: Colors.white,
//       );
//     }
//   }

//   @override
//   void dispose() {
//     otpController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Verify OTP'),
//         backgroundColor: Colors.amber,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(24.0),
//         child: Column(
//           children: [
//             const Text(
//               "Enter the OTP sent to your email",
//               style: TextStyle(fontSize: 16),
//             ),
//             const SizedBox(height: 20),
//             TextField(
//               controller: otpController,
//               decoration: InputDecoration(
//                 labelText: "OTP Code",
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//               ),
//               keyboardType: TextInputType.number,
//             ),
//             const SizedBox(height: 30),
//             ElevatedButton(
//               onPressed: verifyOtpAndSignup,
//               child: const Text("Verify"),
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: Colors.amber,
//                 padding:
//                     const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// import 'package:email_otp/email_otp.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// class OtpVerificationPage extends StatefulWidget {
//   @override
//   State<OtpVerificationPage> createState() => _OtpVerificationPageState();
// }

// class _OtpVerificationPageState extends State<OtpVerificationPage> {
//   final TextEditingController otpController = TextEditingController();
//   late EmailOTP otpObject;
//   late String email;

//   @override
//   void initState() {
//     super.initState();
//     final args = Get.arguments;
//     otpObject = args['otpObject'];
//     email = args['email'];
//   }

//   void verifyOtpAndSignup() async {
//   final otp = otpController.text.trim();

//   if (otp.isEmpty) {
//     Get.snackbar(
//       "Empty Field",
//       "Please enter the OTP code.",
//       snackPosition: SnackPosition.BOTTOM,
//       backgroundColor: Colors.orange,
//       colorText: Colors.white,
//     );
//     return;
//   }

//   bool isVerified = await otpObject.verifyOTP(otp: otp);
//   if (isVerified) {
//     Get.snackbar(
//       "Verified",
//       "OTP is correct! Redirecting to home...",
//       snackPosition: SnackPosition.BOTTOM,
//       backgroundColor: Colors.green,
//       colorText: Colors.white,
//     );

//     // ✅ التوجيه إلى صفحة الهوم مباشرة
//     Future.delayed(const Duration(milliseconds: 500), () {
//       Get.offAllNamed('/home');
//     });
//   } else {
//     Get.snackbar(
//       "Error",
//       "Invalid OTP, please try again.",
//       snackPosition: SnackPosition.BOTTOM,
//       backgroundColor: Colors.red,
//       colorText: Colors.white,
//     );
//   }
// }

//   @override
//   void dispose() {
//     otpController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Verify OTP'),
//         backgroundColor: Colors.amber,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(24.0),
//         child: Column(
//           children: [
//             const Text(
//               "Enter the OTP sent to your email",
//               style: TextStyle(fontSize: 16),
//             ),
//             const SizedBox(height: 20),
//             TextField(
//               controller: otpController,
//               decoration: InputDecoration(
//                 labelText: "OTP Code",
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//               ),
//               keyboardType: TextInputType.number,
//             ),
//             const SizedBox(height: 30),
//             ElevatedButton(
//               onPressed: verifyOtpAndSignup,
//               child: const Text("Verify"),
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: Colors.amber,
//                 padding:
//                     const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
