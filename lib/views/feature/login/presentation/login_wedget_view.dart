///
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pet_care_final1/views/feature/login/presentation/controller/login_controller.dart';
import 'package:pet_care_final1/views/feature/login/presentation/wedget/login_content.dart';

class LoginScreen extends StatelessWidget {
  final LoginController loginController = Get.put(LoginController());

  LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 250, 227, 156),
        title: const Text('Login'),
      ),
      body: LoginContent(),
    );
  }
}
