import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pet_care_final1/routes/app_pages.dart';
import 'package:pet_care_final1/services/store_service.dart';

class StoreWelcomePage extends StatelessWidget {
  const StoreWelcomePage({Key? key}) : super(key: key);

  void _handleStoreCreated(BuildContext context) async {
    await StoreService.setHasStore(true);
    Get.snackbar(
      'Success',
      'Store created successfully!',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.green,
      colorText: Colors.white,
      duration: const Duration(seconds: 3),
    );
    Get.offAllNamed(Routes.STORE);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Welcome")),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.store_mall_directory,
                  size: 80, color: Colors.blueAccent),
              const SizedBox(height: 20),
              const Text(
                "You don't have a store yet.\nLet's create your store page together!",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18),
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: () async {
                  // ينتقل للخطوة التالية، وبعد إكمالها يعود بـ result = true
                  final result = await Get.toNamed(Routes.STORE_LOGO_LOCATION);
                  if (result == true) {
                    _handleStoreCreated(context);
                  }
                },
                child: const Text('Continue'),
              )
            ],
          ),
        ),
      ),
    );
  }
}
