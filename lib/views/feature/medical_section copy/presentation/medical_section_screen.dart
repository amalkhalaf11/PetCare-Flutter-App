import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pet_care_final1/views/feature/medical_section%20copy/presentation/controller/Post_controller.dart';
import 'package:pet_care_final1/views/feature/medical_section%20copy/presentation/controller/medical_controller.dart';
import 'package:pet_care_final1/views/feature/medical_section%20copy/presentation/veterinarians_screen.dart';
import 'package:pet_care_final1/views/feature/medical_section%20copy/presentation/widget/post_card.dart';
import 'package:pet_care_final1/views/feature/profile_screen/presentation/controller/profile_controller.dart';

import 'create_post_screen.dart';
import 'widget/ai_chat_start_screen.dart';

class MedicalSectionScreen extends StatelessWidget {
  final MedicalController medicalController = Get.put(MedicalController());
  final PostController postController = Get.put(PostController());

  MedicalSectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    medicalController.setPosts(postController.posts);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          child: ListView(
            children: [
              Stack(
                alignment: Alignment.center,
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: GestureDetector(
                      onTap: () => Get.back(),
                      child: Image.asset(
                        'assets/images/back.jpg',
                        width: 24,
                        height: 24,
                      ),
                    ),
                  ),
                  const Text(
                    'Medical',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              const Text(
                'Services',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              ListTile(
                leading: Image.asset(
                  'assets/images/ai.png',
                  width: 30,
                  height: 30,
                ),
                title: const Text('Chat with AI', style: TextStyle(fontSize: 15)),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () => Get.to(() => AIChatStartScreen()),
              ),
              const SizedBox(height: 12),
              ListTile(
                leading: Image.asset(
                  'assets/images/contact.png',
                  width: 30,
                  height: 30,
                ),
                title: const Text('Contact a Vet', style: TextStyle(fontSize: 15)),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () => Get.to(() => VeterinariansScreen()),
              ),
              const SizedBox(height: 24),
              const Text(
                'Posts',
                style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              AddPostPrompt(
                onTap: () {
                  final user = Get.find<ProfileController>().user.value;
                  if (user != null && user.experience != null) {
                    Get.to(() => CreatePostScreen());
                    medicalController.fetchDoctorsPosts();
                  } else {
                    Get.snackbar(
                        "Not allowed", "Please register as a vet first.");
                  }
                },
              ),
              const SizedBox(height: 8),
              Obx(() {
                if (medicalController.isLoading.isTrue) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }
                if (medicalController.errorMessage.isNotEmpty) {
                  return RefreshIndicator(
                    onRefresh: () => medicalController.fetchDoctorsPosts(),
                    child: SizedBox(
                      height: 300,
                      child: ListView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        children: [
                          Center(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 50),
                              child: Text(medicalController.errorMessage.value),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }
                if (medicalController.doctorsPosts.isEmpty) {
                  return RefreshIndicator(
                    onRefresh: () => medicalController.fetchDoctorsPosts(),
                    child: SizedBox(
                      height: 300,
                      child: ListView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        children: const [
                          Center(
                            child: Padding(
                              padding: EdgeInsets.symmetric(vertical: 50),
                              child: Text("No posts yet..."),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }
                return ListView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: medicalController.doctorsPosts.length,
                  itemBuilder: (_, index) =>
                      PostCard(post: medicalController.doctorsPosts[index]),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}

class AddPostPrompt extends StatelessWidget {
  final VoidCallback onTap;

  const AddPostPrompt({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    var user = Get.find<ProfileController>().user.value;
    var userPhoto = user != null && user.photo != null ? user.photo : null;
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: Colors.grey[300],
        backgroundImage: userPhoto != null ? NetworkImage(userPhoto) : null,
      ),
      title: Container(
        alignment: Alignment.centerLeft,
        height: 45,
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade400),
          borderRadius: BorderRadius.circular(30),
        ),
        child: const Text(
          'Wanna add post about pets?',
          style: TextStyle(fontSize: 13),
        ),
      ),
      onTap: onTap,
    );
  }
}
