import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pet_care_final1/views/feature/Mating/presentation/controller/maying_controler.dart';
import 'package:pet_care_final1/views/feature/Mating/presentation/create_mating_post_screen.dart';
import 'package:pet_care_final1/views/feature/Mating/presentation/widget/mating_body_widget.dart';
import 'package:pet_care_final1/views/feature/Reminders/app/modules/reminder/reminder_view.dart';
import 'package:pet_care_final1/views/feature/medical_section%20copy/presentation/medical_section_screen.dart';

class PetMatingScreen extends StatelessWidget {
  final MatingController controller = Get.put(MatingController());

  PetMatingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text("Breeding"),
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
      body: const MatingBodyWidget(),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Get.to(() => CreateMatingPostScreen());
          controller.fetchBreedingPosts();
        },
        foregroundColor: Colors.black,
        child: const Icon(Icons.add),
      ),
    );
  }
}
