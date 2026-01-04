///
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pet_care_final1/views/feature/signup_wedget/presentation/controller/signup_controller.dart';
import 'package:pet_care_final1/views/feature/signup_wedget/presentation/widget/signup_content.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(SignupController());

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Sign Up'),
        backgroundColor: const Color.fromARGB(255, 250, 227, 156),
      ),
      body: SignupContent(),
    );
  }
}
