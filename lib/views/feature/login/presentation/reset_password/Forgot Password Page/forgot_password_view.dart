import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'forgot_password_controller.dart';
import 'package:pet_care_final1/core/constants.dart';

class ForgotPasswordView extends StatelessWidget {
  final controller = Get.put(ForgotPasswordController());

  ForgotPasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        backgroundColor: kMainColor,
        title: const Text('Forgot Password'),
      ),
      backgroundColor: kMainColor,
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Obx(() => Column(
              children: [
                Expanded(
                  child: Center(
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          TextField(
                            keyboardType: TextInputType.emailAddress,
                            onChanged: controller.updateEmail,
                            decoration: const InputDecoration(
                              labelText: "Email",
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
                                ? controller.sendOtp
                                : null,
                            child: const Text("Send OTP"),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const Text(
                  "📧 Enter your email to receive OTP.",
                  style: TextStyle(fontSize: 12, color: Colors.black54),
                ),
              ],
            )),
      ),
    );
  }
}
