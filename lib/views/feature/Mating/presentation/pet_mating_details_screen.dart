import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pet_care_final1/core/constants.dart';
import 'package:pet_care_final1/models/post.dart';
import 'package:pet_care_final1/routes/app_pages.dart';
import 'package:pet_care_final1/services/chat_service.dart';
import 'package:pet_care_final1/views/feature/Reminders/app/modules/reminder/reminder_view.dart';
import 'package:pet_care_final1/views/feature/medical_section%20copy/presentation/medical_section_screen.dart';
import 'package:pet_care_final1/views/feature/Mating/presentation/controller/single_breeding_post_controller.dart';

class MatingDetailsScreen extends StatelessWidget {
  final Post post;

  const MatingDetailsScreen({Key? key, required this.post}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final SingleBreedingPostController controller = Get.put(
      SingleBreedingPostController(),
    );

    controller.post.value = post;
    controller.fetchPost();

    return Scaffold(
      body: Obx(() {
        if (controller.isLoading.isTrue) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.errorMessage.isNotEmpty) {
          return RefreshIndicator(
            onRefresh: () => controller.fetchPost(),
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              children: [
                Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 200),
                    child: Text(controller.errorMessage.value),
                  ),
                ),
              ],
            ),
          );
        }

        final currentPost = controller.post.value!;
        return Stack(
          children: [
            Container(height: 420, color: kMainColor),
            SafeArea(
              child: Column(
                children: [
                  // AppBar
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Align(
                          alignment: Alignment.centerLeft,
                          child: GestureDetector(
                            onTap: () => Get.back(),
                            child: const Icon(Icons.arrow_back, size: 24),
                          ),
                        ),
                        const Center(
                          child: Text(
                            "Mating",
                            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                          ),
                        ),
                        Align(
                          alignment: Alignment.centerRight,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const ImageIcon(
                                  AssetImage('assets/images/doctor_image.png'),
                                  size: 24,
                                ),
                                onPressed: () => Get.to(() => MedicalSectionScreen()),
                              ),
                              IconButton(
                                icon: const ImageIcon(
                                  AssetImage('assets/images/alerts_image.png'),
                                  size: 24,
                                ),
                                onPressed: () => Get.to(() => ReminderView()),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Search Field
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: GestureDetector(
                      onTap: () => Get.toNamed(Routes.MATING_SEARCH),
                      child: AbsorbPointer(
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: 'Search',
                            prefixIcon: const Icon(Icons.search),
                            contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(30),
                              borderSide: const BorderSide(color: Colors.grey),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(30),
                              borderSide: const BorderSide(color: Colors.blue),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // صورة الحيوان
                  ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: currentPost.photo != null
                        ? Image.network(
                            currentPost.photo!,
                            height: 200,
                            width: 240,
                            fit: BoxFit.cover,
                          )
                        : Container(
                            width: 240,
                            height: 200,
                            color: Colors.grey[300],
                            child: const Icon(Icons.pets, size: 40),
                          ),
                  ),

                  const SizedBox(height: 80),
                ],
              ),
            ),

            // الحاوية السفلى (معلومات المالك والوصف)
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              height: MediaQuery.of(context).size.height * 0.45,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 10,
                      offset: Offset(0, -3),
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.only(top: 40),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const SizedBox(height: 100),
                            CircleAvatar(
                              radius: 24,
                              backgroundImage:
                                  currentPost.logo != null ? NetworkImage(currentPost.logo!) : null,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    currentPost.username ?? "...",
                                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    currentPost.createdAt != null
                                        ? "${currentPost.createdAt!.day}/${currentPost.createdAt!.month}/${currentPost.createdAt!.year}"
                                        : "../../..",
                                    style: const TextStyle(color: Colors.grey, fontSize: 12),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 16),

                        // post Description
                        Text(
                          currentPost.details ?? "...",
                          maxLines: 4,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 16),
                        ),

                        const SizedBox(height: 70),

                        // زر Chat Owner
                        Center(
                          child: ElevatedButton(
                            onPressed: () async {
                              final ownerUsername = currentPost.username ?? "";
                              if (ownerUsername.isEmpty) {
                                Get.snackbar(
                                  "Error",
                                  "Owner username not available",
                                  snackPosition: SnackPosition.BOTTOM,
                                );
                                return;
                              }

                              try {
                                final result = await ChatService.createConversation(ownerUsername);

                                final conversationId = result['conversation_id'];
                                final otherUserName = result['other_user_name'] ?? ownerUsername;
                                final otherUserPhoto = result['other_user_photo'] ?? "";
                                final created = result['created'] ?? false;

                                Get.toNamed(
                                  Routes.CHAT_SCREEN,
                                  arguments: {
                                    "conversationId": conversationId,
                                    "otherUserName": otherUserName,
                                    "otherUserPhoto": otherUserPhoto,
                                  },
                                );

                                if (created) {
                                  Get.snackbar(
                                    "New Chat",
                                    "Conversation created successfully",
                                    snackPosition: SnackPosition.BOTTOM,
                                  );
                                }
                              } catch (e) {
                                Get.snackbar(
                                  "Error",
                                  "Something went wrong",
                                  snackPosition: SnackPosition.BOTTOM,
                                );
                              }
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF315C5B),
                              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: const Text(
                              "Chat Owner",
                              style: TextStyle(fontSize: 16, color: Colors.white),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            // المستطيل العائم لمعلومات الحيوان
            Positioned(
              top: 370,
              left: 64,
              right: 64,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black45,
                      blurRadius: 5,
                      spreadRadius: 1,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          currentPost.name ?? "...",
                          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          currentPost.breed ?? "...",
                          style: const TextStyle(color: Colors.black54, fontSize: 14),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          currentPost.calcAge,
                          style: const TextStyle(color: Colors.black54, fontSize: 14),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Country: ${currentPost.country}',
                          style: const TextStyle(color: Colors.black54, fontSize: 14),
                        ),
                      ],
                    ),
                    currentPost.gender != null
                        ? Icon(
                            currentPost.gender!.toLowerCase() == 'male' ? Icons.male : Icons.female,
                            color: Colors.black,
                            size: 30,
                          )
                        : const SizedBox(),
                  ],
                ),
              ),
            ),
          ],
        );
      }),
    );
  }
}





