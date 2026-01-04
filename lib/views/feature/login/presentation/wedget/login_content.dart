///
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pet_care_final1/core/constants.dart';
import 'package:pet_care_final1/core/widgets/custom_buttons.dart';
import 'package:pet_care_final1/routes/app_pages.dart';
import 'package:pet_care_final1/views/feature/login/presentation/controller/login_controller.dart';

class LoginContent extends StatelessWidget {
  final LoginController loginController = Get.find();

  LoginContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kMainColor,
      body: SafeArea(
        child: Container(
          width: double.infinity,
          height: double.infinity, // ✅ تغطية كامل الشاشة
          color: kMainColor,
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 50.0, vertical: 70),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Username Field
                TextField(
                  decoration: InputDecoration(
                    fillColor: const Color.fromARGB(255, 253, 243, 214),
                    filled: true,
                    labelText: 'Username',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  onChanged: (value) {
                    loginController.user.update((val) {
                      val?.username = value;
                    });
                  },
                ),
                const SizedBox(height: 30),

                // Password Field
                Obx(() => TextField(
                      obscureText: !loginController.isPasswordVisible.value,
                      decoration: InputDecoration(
                        fillColor: const Color.fromARGB(255, 253, 243, 214),
                        filled: true,
                        labelText: 'Password',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        suffixIcon: IconButton(
                          icon: Icon(
                            loginController.isPasswordVisible.value
                                ? Icons.visibility
                                : Icons.visibility_off,
                          ),
                          onPressed: loginController.togglePasswordVisibility,
                        ),
                      ),
                      onChanged: (value) {
                        loginController.user.update((val) {
                          val?.password = value;
                        });
                      },
                    )),
                const SizedBox(height: 30),

                // // Sign Up Prompt
                // Row(
                //   mainAxisAlignment: MainAxisAlignment.center,
                //   children: [
                //     const Text(
                //       "Don't have an account?",
                //       style: TextStyle(fontSize: 15),
                //     ),
                //     TextButton(
                //       onPressed: () {
                //         Get.toNamed(Routes.SIGNUPSCREEN);
                //       },
                //       child: const Text(
                //         'Sign Up',
                //         style: TextStyle(
                //           color: Colors.black,
                //           fontWeight: FontWeight.bold,
                //         ),
                //       ),
                //     ),
                //   ],
                // ),
                // Center(
                //     child: TextButton(
                //       onPressed: () {
                //         Get.toNamed('/reset-password');
                //       },
                //       child: const Text(
                //         'Forgot your password?',
                //         style: TextStyle(
                //           fontSize: 14,
                //           color: Colors.black87,
                //           decoration: TextDecoration.underline,
                //         ),
                //       ),
                //     ),
                //   ),

                const SizedBox(height: 100),

                // Login Button
                Align(
                    alignment: Alignment.center,
                    child: Obx(() {
                      if (loginController.isLoginLoading.isTrue) {
                        return const CircularProgressIndicator();
                      }
                      return CustomButton2(
                        buttonText: '        Login       ',
                        buttonColor: bottcolor,
                        onPressed: () {
                          loginController.login();
                        },
                      );
                    })),

                    Align(
                  alignment: Alignment.center,
                  child: CustomButton2(
                    buttonText: '   Go to Home Page   ',
                    buttonColor: Colors.green, 
                    onPressed: () {
                      Get.offAllNamed(
                        Routes.HOME,
                      ); 
                    },
                  ),
                ),
                const SizedBox(height: 30),

                // Sign Up Prompt
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "Don't have an account?",
                      style: TextStyle(fontSize: 15),
                    ),
                    TextButton(
                      onPressed: () {
                        Get.toNamed(Routes.SIGNUPSCREEN);
                      },
                      child: const Text(
                        'Sign Up',
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                Center(
                    child: TextButton(
                      onPressed: () {
                        Get.toNamed('/forgot_password');
                      },
                      child: const Text(
                        'Forgot your password?',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.black87,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// import 'package:flutter/material.dart';
// import 'package:flutter_application_2/core/constants.dart';
// import 'package:flutter_application_2/core/widgets/custom_buttons.dart';
// import 'package:flutter_application_2/routes/app_pages.dart';
// import 'package:flutter_application_2/views/feature/login/presentation/controller/login_controller.dart';
// import 'package:get/get.dart';

// class LoginContent extends StatelessWidget {
//   final LoginController loginController = Get.find();

//    LoginContent({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.only(left: 50.0, right: 50.0),
//       decoration: BoxDecoration(
//         color: kMainColor,
//       ),
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.start,
//         children: [
//           SizedBox(height: 70),

//           // Username/Email Field
//           TextField(
//             decoration: InputDecoration(
//               fillColor: const Color.fromARGB(255, 253, 243, 214),
//               filled: true,
//               labelText: 'Username/Email',
//               border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
//             ),
//             onChanged: (value) {
//               loginController.user.update((val) {
//                 val?.username = value;
//               });
//             },
//           ),
//           SizedBox(height: 50),

//           // Password Field
//           Obx(() => TextField(
//             obscureText: !loginController.isPasswordVisible.value,
//             decoration: InputDecoration(
//               focusColor: Color.fromARGB(255, 53, 105, 116),
//               fillColor: const Color.fromARGB(255, 253, 243, 214),
//               filled: true,
//               labelText: 'Password',
//               border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
//               suffixIcon: IconButton(
//                 icon: Icon(
//                   loginController.isPasswordVisible.value
//                       ? Icons.visibility
//                       : Icons.visibility_off,
//                 ),
//                 onPressed: () => loginController.togglePasswordVisibility(),
//               ),
//             ),
//             onChanged: (value) {
//               loginController.user.update((val) {
//                 val?.password = value;
//               });
//             },
//           )),
//           SizedBox(height: 228),

//           // Login Button
//           CustomButton2(
//             buttonText: '        Login       ',
//             buttonColor: bottcolor,
//             onPressed: () async {
//               bool success = await loginController.validateAndLogin();
//               if (success) {
//                 Get.offAllNamed(Routes.HOME);
//               }
//             },
//           ),
//         ],
//       ),
//     );
//   }
// }
