import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pet_care_final1/core/constants.dart';
import 'package:pet_care_final1/core/widgets/custom_buttons.dart';
import 'package:pet_care_final1/routes/app_pages.dart';
import 'package:pet_care_final1/views/feature/signup_wedget/presentation/controller/signup_controller.dart';

class SignupContent extends StatelessWidget {
  final SignupController signupController = Get.find();

  SignupContent({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 40),
              decoration: const BoxDecoration(
                color: Color.fromARGB(255, 250, 227, 156),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 30),

                  // Username
                  TextField(
                    decoration: InputDecoration(
                      labelText: 'Username',
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15)),
                      fillColor: const Color.fromARGB(255, 253, 243, 214),
                      filled: true,
                    ),
                    onChanged: (value) {
                      // الأفضل تطبيق .trim() هنا أيضاً
                      signupController.user.update((val) {
                        val?.username = value.trim();
                      });
                    },
                  ),
                  Obx(() => signupController.usernameError.value.isNotEmpty
                      ? Text(signupController.usernameError.value,
                          style:
                              const TextStyle(color: Colors.red, fontSize: 12))
                      : const SizedBox()),

                  const SizedBox(height: 30),

                  TextField(
                    decoration: InputDecoration(
                      labelText: 'First Name',
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15)),
                      fillColor: const Color.fromARGB(255, 253, 243, 214),
                      filled: true,
                    ),
                    onChanged: (value) {
                      signupController.user.update((val) {
                        val?.firstName = value;
                      });
                    },
                  ),
                  Obx(() => signupController.firstNameError.value.isNotEmpty
                      ? Text(signupController.firstNameError.value,
                          style:
                              const TextStyle(color: Colors.red, fontSize: 12))
                      : const SizedBox()),

                  const SizedBox(height: 30),

                  TextField(
                    decoration: InputDecoration(
                      labelText: 'Last Name',
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15)),
                      fillColor: const Color.fromARGB(255, 253, 243, 214),
                      filled: true,
                    ),
                    onChanged: (value) {
                      signupController.user.update((val) {
                        val?.lastName = value;
                      });
                    },
                  ),
                  Obx(() => signupController.lastNameError.value.isNotEmpty
                      ? Text(signupController.lastNameError.value,
                          style:
                              const TextStyle(color: Colors.red, fontSize: 12))
                      : const SizedBox()),

                  const SizedBox(height: 30),

                  // Email
                  TextField(
                    keyboardType: TextInputType.emailAddress, // إضافة نوع لوحة المفاتيح
                    decoration: InputDecoration(
                      labelText: 'Email',
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15)),
                      fillColor: const Color.fromARGB(255, 253, 243, 214),
                      filled: true,
                    ),
                    onChanged: (value) {
                      // ⬇️⬇️⬇️ *** هذا هو التعديل المطلوب *** ⬇️⬇️⬇️
                      signupController.user.update((val) {
                        // استخدم .trim() لإزالة المسافات الفارغة من البداية والنهاية
                        val?.email = value.trim();
                      });
                    },
                  ),
                  Obx(() => signupController.emailError.value.isNotEmpty
                      ? Text(signupController.emailError.value,
                          style:
                              const TextStyle(color: Colors.red, fontSize: 12))
                      : const SizedBox()),

                  const SizedBox(height: 30),

                  Obx(() {
                    const countries = StaticLists.countries;
                    return Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        color: const Color.fromARGB(255, 253, 243, 214),
                        border: Border.all(color: Colors.grey),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          isExpanded: true,
                          value: signupController.user.value?.country,
                          hint: const Text('Select Country'),
                          items: countries
                              .map((country) => DropdownMenuItem<String>(
                                    value: country,
                                    child: Text(country),
                                  ))
                              .toList(),
                          onChanged: (value) {
                            signupController.user.update((val) {
                              val?.country = value;
                            });
                          },
                        ),
                      ),
                    );
                  }),
                  Obx(() => signupController.countryError.value.isNotEmpty
                      ? Padding(
                          padding: const EdgeInsets.only(top: 6, left: 8),
                          child: Text(
                            signupController.countryError.value,
                            style: const TextStyle(
                                color: Colors.red, fontSize: 12),
                          ),
                        )
                      : const SizedBox()),

                  const SizedBox(height: 30),

                  // Password
                  Obx(() => TextField(
                        obscureText: !signupController.isPasswordVisible.value,
                        decoration: InputDecoration(
                          labelText: 'Password',
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15)),
                          fillColor: const Color.fromARGB(255, 253, 243, 214),
                          filled: true,
                          suffixIcon: IconButton(
                            icon: Icon(signupController.isPasswordVisible.value
                                ? Icons.visibility
                                : Icons.visibility_off),
                            onPressed:
                                signupController.togglePasswordVisibility,
                          ),
                        ),
                        onChanged: (value) {
                          // الأفضل تطبيق .trim() هنا أيضاً
                          signupController.user.update((val) {
                            val?.password = value.trim();
                          });
                        },
                      )),
                  Obx(() => signupController.passwordError.value.isNotEmpty
                      ? Text(signupController.passwordError.value,
                          style:
                              const TextStyle(color: Colors.red, fontSize: 12))
                      : const SizedBox()),

                  const SizedBox(height: 30),

                  // Confirm Password
                  Obx(() => TextField(
                        obscureText:
                            !signupController.isConfirmPasswordVisible.value,
                        decoration: InputDecoration(
                          labelText: 'Confirm Password',
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15)),
                          fillColor: const Color.fromARGB(255, 253, 243, 214),
                          filled: true,
                          suffixIcon: IconButton(
                            icon: Icon(
                                signupController.isConfirmPasswordVisible.value
                                    ? Icons.visibility
                                    : Icons.visibility_off),
                            onPressed: signupController
                                .toggleConfirmPasswordVisibility,
                          ),
                        ),
                        onChanged: (value) {
                          // الأفضل تطبيق .trim() هنا أيضاً
                          signupController.user.update((val) {
                            val?.confirmPassword = value.trim();
                          });
                        },
                      )),
                  Obx(() => signupController
                          .confirmPasswordError.value.isNotEmpty
                      ? Text(signupController.confirmPasswordError.value,
                          style:
                              const TextStyle(color: Colors.red, fontSize: 12))
                      : const SizedBox()),

                  const SizedBox(height: 60),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        "have an account?",
                        style: TextStyle(fontSize: 15),
                      ),
                      TextButton(
                        onPressed: () {
                          Get.toNamed(Routes.LOGINSCREEN);
                        },
                        child: const Text(
                          'Login',
                          style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),
                  // Sign Up Button
                  Align(
                    alignment: Alignment.center,
                    child: Obx(() {
                      if (signupController.isSignupLoading.isTrue) {
                        return const CircularProgressIndicator();
                      }
                      return CustomButton2(
                        buttonText: '        Sign up        ',
                        buttonColor: bottcolor,
                        onPressed: () async {
                          await signupController.submitSignup();
                        },
                      );
                    }),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}















// ///
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:pet_care_final1/core/constants.dart';
// import 'package:pet_care_final1/core/widgets/custom_buttons.dart';
// import 'package:pet_care_final1/routes/app_pages.dart';
// import 'package:pet_care_final1/views/feature/signup_wedget/presentation/controller/signup_controller.dart';

// class SignupContent extends StatelessWidget {
//   final SignupController signupController = Get.find();

//   SignupContent({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return LayoutBuilder(
//       builder: (context, constraints) {
//         return SingleChildScrollView(
//           child: ConstrainedBox(
//             constraints: BoxConstraints(minHeight: constraints.maxHeight),
//             child: Container(
//               padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 40),
//               decoration: const BoxDecoration(
//                 color: Color.fromARGB(255, 250, 227, 156),
//               ),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const SizedBox(height: 30),

//                   // Username
//                   TextField(
//                     decoration: InputDecoration(
//                       labelText: 'Username',
//                       border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(15)),
//                       fillColor: const Color.fromARGB(255, 253, 243, 214),
//                       filled: true,
//                     ),
//                     onChanged: (value) {
//                       signupController.user.update((val) {
//                         val?.username = value;
//                       });
//                     },
//                   ),
//                   Obx(() => signupController.usernameError.value.isNotEmpty
//                       ? Text(signupController.usernameError.value,
//                           style:
//                               const TextStyle(color: Colors.red, fontSize: 12))
//                       : const SizedBox()),

//                   const SizedBox(height: 30),

//                   TextField(
//                     decoration: InputDecoration(
//                       labelText: 'First Name',
//                       border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(15)),
//                       fillColor: const Color.fromARGB(255, 253, 243, 214),
//                       filled: true,
//                     ),
//                     onChanged: (value) {
//                       signupController.user.update((val) {
//                         val?.firstName = value;
//                       });
//                     },
//                   ),
//                   Obx(() => signupController.firstNameError.value.isNotEmpty
//                       ? Text(signupController.firstNameError.value,
//                           style:
//                               const TextStyle(color: Colors.red, fontSize: 12))
//                       : const SizedBox()),

//                   const SizedBox(height: 30),

//                   TextField(
//                     decoration: InputDecoration(
//                       labelText: 'Last Name',
//                       border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(15)),
//                       fillColor: const Color.fromARGB(255, 253, 243, 214),
//                       filled: true,
//                     ),
//                     onChanged: (value) {
//                       signupController.user.update((val) {
//                         val?.lastName = value;
//                       });
//                     },
//                   ),
//                   Obx(() => signupController.lastNameError.value.isNotEmpty
//                       ? Text(signupController.lastNameError.value,
//                           style:
//                               const TextStyle(color: Colors.red, fontSize: 12))
//                       : const SizedBox()),

//                   const SizedBox(height: 30),

//                   // Email
//                   TextField(
//                     decoration: InputDecoration(
//                       labelText: 'Email',
//                       border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(15)),
//                       fillColor: const Color.fromARGB(255, 253, 243, 214),
//                       filled: true,
//                     ),
//                     onChanged: (value) {
//                       signupController.user.update((val) {
//                         val?.email = value.trim();
//                       });
//                     },
//                   ),
//                   Obx(() => signupController.emailError.value.isNotEmpty
//                       ? Text(signupController.emailError.value,
//                           style:
//                               const TextStyle(color: Colors.red, fontSize: 12))
//                       : const SizedBox()),

//                   const SizedBox(height: 30),

//                   Obx(() {
//                     const countries = StaticLists.countries;
//                     return Container(
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(15),
//                         color: const Color.fromARGB(255, 253, 243, 214),
//                         border: Border.all(color: Colors.grey),
//                       ),
//                       padding: const EdgeInsets.symmetric(horizontal: 12),
//                       child: DropdownButtonHideUnderline(
//                         child: DropdownButton<String>(
//                           isExpanded: true,
//                           value: signupController.user.value?.country,
//                           hint: const Text('Select Country'),
//                           items: countries
//                               .map((country) => DropdownMenuItem<String>(
//                                     value: country,
//                                     child: Text(country),
//                                   ))
//                               .toList(),
//                           onChanged: (value) {
//                             signupController.user.update((val) {
//                               val?.country = value;
//                             });
//                           },
//                         ),
//                       ),
//                     );
//                   }),
//                   Obx(() => signupController.countryError.value.isNotEmpty
//                       ? Padding(
//                           padding: const EdgeInsets.only(top: 6, left: 8),
//                           child: Text(
//                             signupController.countryError.value,
//                             style: const TextStyle(
//                                 color: Colors.red, fontSize: 12),
//                           ),
//                         )
//                       : const SizedBox()),

//                   const SizedBox(height: 30),

//                   // Password
//                   Obx(() => TextField(
//                         obscureText: !signupController.isPasswordVisible.value,
//                         decoration: InputDecoration(
//                           labelText: 'Password',
//                           border: OutlineInputBorder(
//                               borderRadius: BorderRadius.circular(15)),
//                           fillColor: const Color.fromARGB(255, 253, 243, 214),
//                           filled: true,
//                           suffixIcon: IconButton(
//                             icon: Icon(signupController.isPasswordVisible.value
//                                 ? Icons.visibility
//                                 : Icons.visibility_off),
//                             onPressed:
//                                 signupController.togglePasswordVisibility,
//                           ),
//                         ),
//                         onChanged: (value) {
//                           signupController.user.update((val) {
//                             val?.password = value;
//                           });
//                         },
//                       )),
//                   Obx(() => signupController.passwordError.value.isNotEmpty
//                       ? Text(signupController.passwordError.value,
//                           style:
//                               const TextStyle(color: Colors.red, fontSize: 12))
//                       : const SizedBox()),

//                   const SizedBox(height: 30),

//                   // Confirm Password
//                   Obx(() => TextField(
//                         obscureText:
//                             !signupController.isConfirmPasswordVisible.value,
//                         decoration: InputDecoration(
//                           labelText: 'Confirm Password',
//                           border: OutlineInputBorder(
//                               borderRadius: BorderRadius.circular(15)),
//                           fillColor: const Color.fromARGB(255, 253, 243, 214),
//                           filled: true,
//                           suffixIcon: IconButton(
//                             icon: Icon(
//                                 signupController.isConfirmPasswordVisible.value
//                                     ? Icons.visibility
//                                     : Icons.visibility_off),
//                             onPressed: signupController
//                                 .toggleConfirmPasswordVisibility,
//                           ),
//                         ),
//                         onChanged: (value) {
//                           signupController.user.update((val) {
//                             val?.confirmPassword = value;
//                           });
//                         },
//                       )),
//                   Obx(() => signupController
//                           .confirmPasswordError.value.isNotEmpty
//                       ? Text(signupController.confirmPasswordError.value,
//                           style:
//                               const TextStyle(color: Colors.red, fontSize: 12))
//                       : const SizedBox()),

//                   const SizedBox(height: 60),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       const Text(
//                         "have an account?",
//                         style: TextStyle(fontSize: 15),
//                       ),
//                       TextButton(
//                         onPressed: () {
//                           Get.toNamed(Routes.LOGINSCREEN);
//                         },
//                         child: const Text(
//                           'Login',
//                           style: TextStyle(
//                             color: Colors.black,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 30),
//                   // Sign Up Button
//                   Align(
//                     alignment: Alignment.center,
//                     child: Obx(() {
//                       if (signupController.isSignupLoading.isTrue) {
//                         return const CircularProgressIndicator();
//                       }
//                       return CustomButton2(
//                         buttonText: '        Sign up        ',
//                         buttonColor: bottcolor,
//                         onPressed: () async {
//                           await signupController.submitSignup();
//                         },
//                       );
//                     }),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         );
//       },
//     );
//   }
// }

///TODO : Clean this
/*
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pet_care_1/core/constants.dart';
import 'package:pet_care_1/core/widgets/custom_buttons.dart';
import 'package:pet_care_1/views/feature/signup_wedget/presentation/controller/signup_controller.dart';

class SignupContent extends StatelessWidget {
  final SignupController signupController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 50),
      decoration: const BoxDecoration(
        color: Color.fromARGB(255, 250, 227, 156),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          const SizedBox(height: 70),

          // Username
          TextField(
            decoration: InputDecoration(
              labelText: 'Username',
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
              fillColor: const Color.fromARGB(255, 253, 243, 214),
              filled: true,
            ),
            onChanged: (value) {
              signupController.user.update((val) {
                val?.username = value;
              });
            },
          ),
          Obx(() => signupController.usernameError.value.isNotEmpty
              ? Text(signupController.usernameError.value,
                  style: const TextStyle(color: Colors.red, fontSize: 12))
              : const SizedBox()),

          const SizedBox(height: 30),

          // Email
          TextField(
            decoration: InputDecoration(
              labelText: 'Email',
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
              fillColor: const Color.fromARGB(255, 253, 243, 214),
              filled: true,
            ),
            onChanged: (value) {
              signupController.user.update((val) {
                val?.email = value;
              });
            },
          ),
          Obx(() => signupController.emailError.value.isNotEmpty
              ? Text(signupController.emailError.value,
                  style: const TextStyle(color: Colors.red, fontSize: 12))
              : const SizedBox()),

          const SizedBox(height: 30),

          // Password
          Obx(() => TextField(
                obscureText: !signupController.isPasswordVisible.value,
                decoration: InputDecoration(
                  labelText: 'Password',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
                  fillColor: const Color.fromARGB(255, 253, 243, 214),
                  filled: true,
                  suffixIcon: IconButton(
                    icon: Icon(signupController.isPasswordVisible.value
                        ? Icons.visibility
                        : Icons.visibility_off),
                    onPressed: signupController.togglePasswordVisibility,
                  ),
                ),
                onChanged: (value) {
                  signupController.user.update((val) {
                    val?.password = value;
                  });
                },
              )),
          Obx(() => signupController.passwordError.value.isNotEmpty
              ? Text(signupController.passwordError.value,
                  style: const TextStyle(color: Colors.red, fontSize: 12))
              : const SizedBox()),

          const SizedBox(height: 30),

          // Confirm Password
          Obx(() => TextField(
                obscureText: !signupController.isConfirmPasswordVisible.value,
                decoration: InputDecoration(
                  labelText: 'Confirm Password',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
                  fillColor: const Color.fromARGB(255, 253, 243, 214),
                  filled: true,
                  suffixIcon: IconButton(
                    icon: Icon(signupController.isConfirmPasswordVisible.value
                        ? Icons.visibility
                        : Icons.visibility_off),
                    onPressed: signupController.toggleConfirmPasswordVisibility,
                  ),
                ),
                onChanged: (value) {
                  signupController.user.update((val) {
                    val?.confirmPassword = value;
                  });
                },
              )),
          Obx(() => signupController.confirmPasswordError.value.isNotEmpty
              ? Text(signupController.confirmPasswordError.value,
                  style: const TextStyle(color: Colors.red, fontSize: 12))
              : const SizedBox()),

          const SizedBox(height: 50),

          // Sign Up Button
          CustomButton2(
            buttonText: 'Sign up',
            buttonColor: bottcolor,
            onPressed: () {
              signupController.submitSignup(); // ⬅️ ترسل الطلب للسيرفر وترجع otp
            },
          ),
        ],
      ),
    );
  }
}
*/

// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:pet_care_1/core/constants.dart';
// import 'package:pet_care_1/core/widgets/custom_buttons.dart';
// import 'package:pet_care_1/views/feature/signup_wedget/presentation/controller/signup_controller.dart';

// class SignupContent extends StatelessWidget {
//   final SignupController signupController = Get.find();

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 50),
//       decoration: const BoxDecoration(
//         color: Color.fromARGB(255, 250, 227, 156),
//       ),
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.start,
//         children: [
//           const SizedBox(height: 70),

//           // Username/Email Field
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               TextField(
//                 decoration: InputDecoration(
//                   labelText: 'Username',
//                   border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(15)),
//                   fillColor: const Color.fromARGB(255, 253, 243, 214),
//                   filled: true,
//                 ),
//                 onChanged: (value) {
//                   signupController.user.update((val) {
//                     val?.username = value;
//                   });
//                 },
//               ),
//               Obx(() => signupController.usernameError.value.isNotEmpty
//                   ? Padding(
//                       padding: const EdgeInsets.only(top: 5),
//                       child: Text(
//                         signupController.usernameError.value,
//                         style: const TextStyle(color: Colors.red, fontSize: 12),
//                       ),
//                     )
//                   : const SizedBox()),
//             ],
//           ),
//           const SizedBox(height: 60),

//           TextField(
//             decoration: InputDecoration(
//               labelText: 'Email',
//               border:
//                   OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
//               fillColor: const Color.fromARGB(255, 253, 243, 214),
//               filled: true,
//             ),
//             onChanged: (value) {
//               signupController.user.update((val) {
//                 val?.email = value;
//               });
//             },
//           ),
//           Obx(() => signupController.emailError.value.isNotEmpty
//               ? Padding(
//                   padding: const EdgeInsets.only(top: 5),
//                   child: Text(
//                     signupController.emailError.value,
//                     style: const TextStyle(color: Colors.red, fontSize: 12),
//                   ),
//                 )
//               : const SizedBox()),

//           const SizedBox(height: 60),

//           // Password Field
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Obx(() => TextField(
//                     obscureText: !signupController.isPasswordVisible.value,
//                     decoration: InputDecoration(
//                       labelText: 'Password',
//                       border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(15)),
//                       fillColor: const Color.fromARGB(255, 253, 243, 214),
//                       filled: true,
//                       suffixIcon: IconButton(
//                         icon: Icon(
//                           signupController.isPasswordVisible.value
//                               ? Icons.visibility
//                               : Icons.visibility_off,
//                         ),
//                         onPressed: () =>
//                             signupController.togglePasswordVisibility(),
//                       ),
//                     ),
//                     onChanged: (value) {
//                       signupController.user.update((val) {
//                         val?.password = value;
//                       });
//                     },
//                   )),
//               Obx(() => signupController.passwordError.value.isNotEmpty
//                   ? Padding(
//                       padding: const EdgeInsets.only(top: 5),
//                       child: Text(
//                         signupController.passwordError.value,
//                         style: const TextStyle(color: Colors.red, fontSize: 12),
//                       ),
//                     )
//                   : const SizedBox()),
//             ],
//           ),

//           const SizedBox(height: 60),

//           // Confirm Password Field
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Obx(() => TextField(
//                     obscureText:
//                         !signupController.isConfirmPasswordVisible.value,
//                     decoration: InputDecoration(
//                       labelText: 'Confirm Password',
//                       border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(15)),
//                       fillColor: const Color.fromARGB(255, 253, 243, 214),
//                       filled: true,
//                       suffixIcon: IconButton(
//                         icon: Icon(
//                           signupController.isConfirmPasswordVisible.value
//                               ? Icons.visibility
//                               : Icons.visibility_off,
//                         ),
//                         onPressed: () =>
//                             signupController.toggleConfirmPasswordVisibility(),
//                       ),
//                     ),
//                     onChanged: (value) {
//                       signupController.user.update((val) {
//                         val?.confirmPassword = value;
//                       });
//                     },
//                   )),
//               Obx(() => signupController.confirmPasswordError.value.isNotEmpty
//                   ? Padding(
//                       padding: const EdgeInsets.only(top: 5),
//                       child: Text(
//                         signupController.confirmPasswordError.value,
//                         style: const TextStyle(color: Colors.red, fontSize: 12),
//                       ),
//                     )
//                   : const SizedBox()),
//             ],
//           ),

//           const SizedBox(height: 100),

//           // Sign Up Button
//           CustomButton2(
//             buttonText: '       Sign up      ',
//             buttonColor: bottcolor,
//             onPressed: () {
//               signupController.submitSignup();
//             },
//           ),

//           const SizedBox(height: 20),

//           const Text(
//             'Already have account?',
//             style: TextStyle(fontSize: 15),
//           ),

//           const SizedBox(height: 10),

//           TextButton(
//             onPressed: () {
//               Get.toNamed('/login');
//             },
//             child: const Text(
//               'Login',
//               style: TextStyle(color: Colors.black),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:flutter_application_2/core/constants.dart';
// import 'package:flutter_application_2/core/widgets/custom_buttons.dart';
// import 'package:flutter_application_2/routes/app_pages.dart';
// import 'package:flutter_application_2/views/feature/signup_wedget/presentation/controller/signup_controller.dart';
// import 'package:get/get.dart';

// class SignupContent extends StatelessWidget {
//   final SignupController signupController = Get.find();

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 50),
//       decoration: const BoxDecoration(
//         color: Color.fromARGB(255, 250, 227, 156),
//       ),
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.start,
//         children: [
//           const SizedBox(height: 70),

//           // Username/Email Field
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               TextField(
//                 decoration: InputDecoration(
//                   labelText: 'Username/Email',
//                   border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(15)),
//                   fillColor: const Color.fromARGB(255, 253, 243, 214),
//                   filled: true,
//                 ),
//                 onChanged: (value) {
//                   signupController.user.update((val) {
//                     val?.username = value;
//                   });
//                 },
//               ),
//               Obx(() => signupController.usernameError.value.isNotEmpty
//                   ? Padding(
//                       padding: const EdgeInsets.only(top: 5),
//                       child: Text(
//                         signupController.usernameError.value,
//                         style: const TextStyle(color: Colors.red, fontSize: 12),
//                       ),
//                     )
//                   : const SizedBox()),
//             ],
//           ),

//           const SizedBox(height: 60),

//           // Password Field
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Obx(() => TextField(
//                     obscureText: !signupController.isPasswordVisible.value,
//                     decoration: InputDecoration(
//                       labelText: 'Password',
//                       border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(15)),
//                       fillColor: const Color.fromARGB(255, 253, 243, 214),
//                       filled: true,
//                       suffixIcon: IconButton(
//                         icon: Icon(
//                           signupController.isPasswordVisible.value
//                               ? Icons.visibility
//                               : Icons.visibility_off,
//                         ),
//                         onPressed: () =>
//                             signupController.togglePasswordVisibility(),
//                       ),
//                     ),
//                     onChanged: (value) {
//                       signupController.user.update((val) {
//                         val?.password = value;
//                       });
//                     },
//                   )),
//               Obx(() => signupController.passwordError.value.isNotEmpty
//                   ? Padding(
//                       padding: const EdgeInsets.only(top: 5),
//                       child: Text(
//                         signupController.passwordError.value,
//                         style: const TextStyle(color: Colors.red, fontSize: 12),
//                       ),
//                     )
//                   : const SizedBox()),
//             ],
//           ),

//           const SizedBox(height: 60),

//           // Confirm Password Field
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Obx(() => TextField(
//                     obscureText:
//                         !signupController.isConfirmPasswordVisible.value,
//                     decoration: InputDecoration(
//                       labelText: 'Confirm Password',
//                       border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(15)),
//                       fillColor: const Color.fromARGB(255, 253, 243, 214),
//                       filled: true,
//                       suffixIcon: IconButton(
//                         icon: Icon(
//                           signupController.isConfirmPasswordVisible.value
//                               ? Icons.visibility
//                               : Icons.visibility_off,
//                         ),
//                         onPressed: () => signupController
//                             .toggleConfirmPasswordVisibility(),
//                       ),
//                     ),
//                     onChanged: (value) {
//                       signupController.user.update((val) {
//                         val?.confirmPassword = value;
//                       });
//                     },
//                   )),
//               Obx(() => signupController.confirmPasswordError.value.isNotEmpty
//                   ? Padding(
//                       padding: const EdgeInsets.only(top: 5),
//                       child: Text(
//                         signupController.confirmPasswordError.value,
//                         style: const TextStyle(color: Colors.red, fontSize: 12),
//                       ),
//                     )
//                   : const SizedBox()),
//             ],
//           ),

//           const SizedBox(height: 100),

//           // Sign Up Button
//           CustomButton2(
//             buttonText: '       Sign up      ',
//             buttonColor: bottcolor,
//             onPressed: () {
//               if (signupController.validateFields()) {
//                 Get.toNamed(Routes.HOME);
//               }
//             },
//           ),

//           const SizedBox(height: 20),

//           const Text(
//             'Already have account?',
//             style: TextStyle(fontSize: 15),
//           ),

//           const SizedBox(height: 10),

//           TextButton(
//             onPressed: () {
//               Get.toNamed(Routes.LOGINSCREEN);
//             },
//             child: const Text(
//               'Login',
//               style: TextStyle(color: Colors.black),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
