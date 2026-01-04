import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'reminder_controller.dart';

class ReminderView extends GetView<ReminderController> {
  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: Colors.white,
      statusBarIconBrightness: Brightness.dark,
    ));

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Get.back(),
        ),
        centerTitle: true,
        title: const Text('Reminders',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
        systemOverlayStyle: const SystemUiOverlayStyle(
          statusBarColor: Colors.white,
          statusBarIconBrightness: Brightness.dark,
        ),
      ),
      body: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
        child: ListView(
          children: [
            ListTile(
              leading: Image.asset(
                'assets/icons/meals.png',
                width: 30,
                height: 30,
              ),
              title: const Text('Meals'),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Get.toNamed('/meals');
              },
            ),
            ListTile(
              leading: Image.asset(
                'assets/icons/medicine.png',
                width: 25,
                height: 25,
              ),
              title: const Text('Medicine'),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Get.toNamed('/medicine');
              },
            ),
          ],
        ),
      ),
    );
  }
}
