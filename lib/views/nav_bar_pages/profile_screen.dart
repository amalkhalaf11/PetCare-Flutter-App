import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pet_care_final1/views/feature/medical_section%20copy/presentation/widget/post_card.dart';
import 'package:pet_care_final1/views/feature/profile_screen/presentation/controller/profile_controller.dart';
import 'package:pet_care_final1/views/feature/profile_screen/presentation/widget/vet_registration_screen.dart';

class ProfileScreen extends StatelessWidget {
  final ProfileController controller = Get.put(ProfileController());

  ProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Obx(() {
          if (controller.isLoading.isTrue) {
            return const Center(child: CircularProgressIndicator());
          }

          if (controller.errorMessage.isNotEmpty) {
            return RefreshIndicator(
              onRefresh: () => controller.getUserInfo(),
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

          final user = controller.user.value;

          return RefreshIndicator(
            onRefresh: () => controller.getUserInfo(),
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.symmetric(vertical: 20),
              children: [
                Column(
                  children: [
                    const SizedBox(height: 40),
                    CircleAvatar(
                      radius: 80,
                      backgroundImage:
                          user?.photo != null
                              ? NetworkImage(user!.photo!)
                              : null,
                      child:
                          user?.photo == null
                              ? const Icon(
                                Icons.person,
                                color: Colors.white,
                                size: 80,
                              )
                              : null,
                    ),
                    const SizedBox(height: 20),
                    _buildInfoRow(
                      Icons.email_outlined,
                      user?.email ?? "user email...",
                    ),
                    const SizedBox(height: 20),
                    if (user?.experience != null)
                      _buildInfoRow(
                        Icons.work,
                        "Experience : ${user!.experience}",
                      ),
                    const SizedBox(height: 20),
                    if (user?.details != null)
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(Icons.info, size: 30),
                            const SizedBox(width: 10),
                            Expanded(
                              child: ReadMoreTextWidget(text: user!.details!),
                            ),
                          ],
                        ),
                      ),

                    const SizedBox(height: 30),

                    /// عرض بوستات الدكتور
                    if (user?.posts != null && user!.posts!.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "Doctor Posts",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 10),
                            ...user.posts!
                                .map((post) => PostCard(post: post))
                                .toList(),
                          ],
                        ),
                      ),

                    const SizedBox(height: 40),

                    /// زر الانضمام كدكتور إذا ما عنده خبرة
                    if (user?.experience == null)
                      ElevatedButton(
                        onPressed: () async {
                          Get.to(() => VetRegistrationScreen());
                          await controller.getUserInfo();
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color.fromARGB(
                            255,
                            250,
                            227,
                            156,
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 40,
                            vertical: 10,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: const Text(
                          'Join as a Vet',
                          style: TextStyle(fontSize: 18, color: Colors.black),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          );
        }),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          Icon(icon, size: 30),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 16),
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
            ),
          ),
        ],
      ),
    );
  }
}

/// Widget للـ Read More / Read Less
class ReadMoreTextWidget extends StatefulWidget {
  final String text;
  final int trimLines;

  const ReadMoreTextWidget({Key? key, required this.text, this.trimLines = 2})
    : super(key: key);

  @override
  _ReadMoreTextWidgetState createState() => _ReadMoreTextWidgetState();
}

class _ReadMoreTextWidgetState extends State<ReadMoreTextWidget> {
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final textSpan = TextSpan(
          text: widget.text,
          style: const TextStyle(fontSize: 16),
        );
        final textPainter = TextPainter(
          text: textSpan,
          maxLines: widget.trimLines,
          textDirection: TextDirection.ltr,
        );
        textPainter.layout(maxWidth: constraints.maxWidth);
        final isOverflow = textPainter.didExceedMaxLines;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.text,
              maxLines: isExpanded ? null : widget.trimLines,
              overflow:
                  isExpanded ? TextOverflow.visible : TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 16),
            ),
            if (isOverflow)
              GestureDetector(
                onTap: () {
                  setState(() {
                    isExpanded = !isExpanded;
                  });
                },
                child: Text(
                  isExpanded ? "Read Less" : "Read More",
                  style: const TextStyle(color: Colors.blue, fontSize: 14),
                ),
              ),
          ],
        );
      },
    );
  }
}

class PrivacySettings extends StatelessWidget {
  const PrivacySettings({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('إعدادات الخصوصية')),
      body: const Center(child: Text('صفحة إعدادات الخصوصية')),
    );
  }
}

class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('المساعدة والدعم')),
      body: const Center(child: Text('صفحة المساعدة والدعم')),
    );
  }
}
