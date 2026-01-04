import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'otp_verification_controller.dart';
import 'package:pet_care_final1/core/constants.dart';

class OtpVerificationView extends StatelessWidget {
  final controller = Get.put(
    OtpVerificationController(userId: Get.arguments['userId']),
  );

  OtpVerificationView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Verify OTP"),
        backgroundColor: kMainColor,
        centerTitle: true,
      ),
      backgroundColor: kMainColor,
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Obx(() => Column(
              children: [
                const Text(
                  "Enter the 6-digit OTP sent to your email",
                  style: TextStyle(fontSize: 14, color: Colors.black87),
                ),
                const SizedBox(height: 20),
                TextField(
                  keyboardType: TextInputType.number,
                  maxLength: 6,
                  onChanged: controller.updateOtp,
                  decoration: const InputDecoration(
                    labelText: "OTP Code",
                  ),
                ),
                if (controller.errorMessage.isNotEmpty)
                  Text(
                    controller.errorMessage.value,
                    style: const TextStyle(color: Colors.red),
                  ),
                const SizedBox(height: 30),
                ElevatedButton(
                  onPressed:
                      controller.isValid.value ? controller.verifyOtp : null,
                  child: const Text("Verify"),
                ),
              ],
            )),
      ),
    );
  }
}
