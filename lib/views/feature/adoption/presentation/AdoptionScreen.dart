import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pet_care_final1/views/feature/Reminders/app/modules/reminder/reminder_view.dart';
import 'package:pet_care_final1/views/feature/adoption/presentation/controller/adoption_controller.dart';
import 'package:pet_care_final1/views/feature/adoption/presentation/wedget/adoption_body_widget.dart';
import 'package:pet_care_final1/views/feature/medical_section%20copy/presentation/medical_section_screen.dart';
import 'create_adoption_post_screen.dart';

class AdoptionScreen extends StatelessWidget {
  AdoptionScreen({Key? key}) : super(key: key);

  final AdoptionController adoptionController = Get.put(AdoptionController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text("Adoption"),
        actions: [
          IconButton(
            icon: ImageIcon(
              const AssetImage('assets/images/doctor_image.png'),
              size: 24,
              color: Theme.of(Get.context!).iconTheme.color,
            ),
            onPressed: () => Get.to(() => MedicalSectionScreen()),
          ),
          IconButton(
            icon: ImageIcon(
              const AssetImage('assets/images/alerts_image.png'),
              size: 24,
              color: Theme.of(Get.context!).iconTheme.color,
            ),
            onPressed: () => Get.to(() => ReminderView()),
          ),
        ],
      ),
      body: const AdoptionBodyWidget(),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Get.to(() => CreatePostScreen());
          adoptionController.fetchAdoptionPosts();
        },
        foregroundColor: Colors.black,
        child: const Icon(Icons.add),
      ),
    );
  }
}
