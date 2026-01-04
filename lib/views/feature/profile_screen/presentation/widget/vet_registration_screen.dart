///
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pet_care_final1/views/feature/profile_screen/presentation/controller/vet_registration_controller.dart';

class VetRegistrationScreen extends StatelessWidget {
  final VetRegistrationController controller =
      Get.put(VetRegistrationController());

  VetRegistrationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('         Join as a vet         '),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // صورة البروفايل
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Flexible(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const SizedBox(height: 8),
                      Obx(
                        () => controller.certificateImagePath.isNotEmpty
                            ? Image.file(
                                File(controller.certificateImagePath.value),
                                height: 100,
                                width: 120, // تحديد عرض ثابت
                                fit: BoxFit.cover,
                              )
                            : Container(
                                height: 100,
                                width: 120, // تحديد عرض ثابت
                                decoration: BoxDecoration(
                                  color:
                                      const Color.fromARGB(255, 250, 227, 156),
                                  border: Border.all(
                                      color: const Color.fromARGB(
                                          255, 250, 227, 156)),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: IconButton(
                                  icon: const Icon(Icons.add_a_photo),
                                  onPressed: controller.pickCertificateImage,
                                ),
                              ),
                      ),
                    ],
                  ),
                ),
                const Text(
                  'Upload certificate image',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ],
            ),

            const SizedBox(height: 50),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // حقل التفاصيل
                const Text(
                  'Details',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                TextField(
                  // maxLines: 5,
                  maxLength: 200,
                  onChanged: (value) => controller.details.value = value,
                ),

                const SizedBox(height: 20),

                // مدة الخبرة
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Experience duration',
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      decoration: const InputDecoration(
                        hintText: 'e.g. 5 years',
                        /* border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),*/
                      ),
                      onChanged: (value) =>
                          controller.experienceDuration.value = value,
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 135),

            // زر الإرسال
            Obx(() {
              if (controller.isLoading.isTrue) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              }
              return Center(
                child: SizedBox(
                  // width: double.infinity, // جعل الزر بعرض كامل
                  width: 250, // جعل الزر بعرض كامل
                  child: ElevatedButton(
                    onPressed: controller.submitData,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 250, 227, 156),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 30, vertical: 10),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text(
                      'Done',
                      style: TextStyle(
                        fontSize: 18,
                        color: Color.fromARGB(255, 5, 5, 5),
                      ),
                    ),
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
