import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'reset_password_controller.dart';
import 'package:pet_care_final1/core/constants.dart';

class ResetPasswordView extends StatelessWidget {
  final controller = Get.put(
    ResetPasswordController(
      userId: Get.arguments['userId'],
      token: Get.arguments['token'],
    ),
  );

  ResetPasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Reset Password"),
        backgroundColor: kMainColor,
        centerTitle: true,
      ),
      backgroundColor: kMainColor,
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Obx(() => Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        TextField(
                          obscureText: controller.isObscureNew.value,
                          onChanged: controller.updateNewPassword,
                          decoration: InputDecoration(
                            labelText: "New Password",
                            suffixIcon: IconButton(
                              icon: Icon(controller.isObscureNew.value
                                  ? Icons.visibility_off
                                  : Icons.visibility),
                              onPressed: controller.toggleObscureNew,
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: controller.passwordRequirements.entries
                              .map((entry) {
                            return Row(
                              children: [
                                Icon(
                                  entry.value
                                      ? Icons.check_circle
                                      : Icons.cancel,
                                  size: 16,
                                  color: entry.value
                                      ? Colors.green
                                      : Colors.red,
                                ),
                                const SizedBox(width: 5),
                                Text(
                                  entry.key,
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: entry.value
                                        ? Colors.green
                                        : Colors.red,
                                  ),
                                ),
                              ],
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: 20),
                        TextField(
                          obscureText: controller.isObscureConfirm.value,
                          onChanged: controller.updateConfirmPassword,
                          decoration: InputDecoration(
                            labelText: "Confirm Password",
                            suffixIcon: IconButton(
                              icon: Icon(controller.isObscureConfirm.value
                                  ? Icons.visibility_off
                                  : Icons.visibility),
                              onPressed: controller.toggleObscureConfirm,
                            ),
                          ),
                        ),
                        if (controller.errorMessage.isNotEmpty)
                          Padding(
                            padding: const EdgeInsets.only(top: 10),
                            child: Text(
                              controller.errorMessage.value,
                              style: const TextStyle(color: Colors.red),
                            ),
                          ),
                        const SizedBox(height: 30),
                        ElevatedButton(
                          onPressed: controller.isValid.value
                              ? controller.resetPassword
                              : null,
                          child: const Text("Reset Password"),
                        ),
                      ],
                    ),
                  ),
                ),
                const Text(
                  "🔒 Never share your password with anyone.\n💡 Use a mix of letters and numbers.",
                  style: TextStyle(fontSize: 12, color: Colors.black54),
                  textAlign: TextAlign.center,
                ),
              ],
            )),
      ),
    );
  }
}





// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:pet_care_final1/core/constants.dart';
// import 'reset_password_controller.dart';

// class ResetPasswordView extends StatelessWidget {
//   final controller = Get.put(ResetPasswordController());

//   ResetPasswordView({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         centerTitle: true,
//          elevation: 0,
//          surfaceTintColor: Colors.transparent,
//         title: const Text('Reset Password'),
//         backgroundColor: kMainColor,
//       ),
//        backgroundColor: kMainColor,
//       body: Padding(
//         padding: const EdgeInsets.all(20.0),
//         child: Obx(() => Column(
//               children: [
//                 Expanded(
//                   child: Center(
//                     child: SingleChildScrollView(
//                       child: Column(
//                         children: [
//                           TextField(
//                             obscureText: controller.isObscureNew.value,
//                             onChanged: controller.updateNewPassword,
//                             decoration: InputDecoration(
//                               labelText: "New Password",
//                               suffixIcon: IconButton(
//                                 icon: Icon(controller.isObscureNew.value
//                                     ? Icons.visibility_off
//                                     : Icons.visibility),
//                                 onPressed: controller.toggleObscureNew,
//                               ),
//                             ),
//                           ),
//                           const SizedBox(height: 8),
//                           Align(
//                             alignment: Alignment.centerLeft,
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: controller.passwordRequirements.entries
//                                   .map((entry) {
//                                 final met = entry.value;
//                                 return Row(
//                                   children: [
//                                     Icon(
//                                       met ? Icons.check_circle : Icons.cancel,
//                                       color: met ? Colors.green : Colors.red,
//                                       size: 16,
//                                     ),
//                                     const SizedBox(width: 4),
//                                     Text(
//                                       entry.key,
//                                       style: TextStyle(
//                                         fontSize: 12,
//                                         color: met ? Colors.green : Colors.red,
//                                       ),
//                                     ),
//                                   ],
//                                 );
//                               }).toList(),
//                             ),
//                           ),
//                           const SizedBox(height: 20),
//                           TextField(
//                             obscureText: controller.isObscureConfirm.value,
//                             onChanged: controller.updateConfirmPassword,
//                             decoration: InputDecoration(
//                               labelText: "Confirm Password",
//                               suffixIcon: IconButton(
//                                 icon: Icon(controller.isObscureConfirm.value
//                                     ? Icons.visibility_off
//                                     : Icons.visibility),
//                                 onPressed: controller.toggleObscureConfirm,
//                               ),
//                             ),
//                           ),
//                           if (controller.errorMessage.isNotEmpty)
//                             Padding(
//                               padding: const EdgeInsets.only(top: 10),
//                               child: Text(
//                                 controller.errorMessage.value,
//                                 style: const TextStyle(color: Colors.red),
//                               ),
//                             ),
//                           const SizedBox(height: 30),
//                           ElevatedButton(
//                             onPressed: controller.isValid.value
//                                 ? controller.resetPassword
//                                 : null,
//                             child: const Text("Reset Password"),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),

//                 // ملاحظات أسفل الشاشة
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       "🔒 Never share your password with anyone.",
//                       style: TextStyle(fontSize: 12, color: Colors.grey[700]),
//                     ),
//                     Text(
//                       "💡 Choose a unique password with letters and numbers.",
//                       style: TextStyle(fontSize: 12, color: Colors.grey[700]),
//                     ),
//                   ],
//                 ),
//               ],
//             )),
//       ),
//     );
//   }
// }
