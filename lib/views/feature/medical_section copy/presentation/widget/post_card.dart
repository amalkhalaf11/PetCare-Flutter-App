import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pet_care_final1/models/doctor_post.dart';
import '../controller/Post_controller.dart';

class PostCard extends StatelessWidget {
  final DoctorPost post;

  const PostCard({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    final postController = Get.find<PostController>();

    return GetBuilder<PostController>(
      builder: (_) => Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 250, 227, 156),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// عنوان البوست
            Text(
              post.title ?? "No title",
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),

            const SizedBox(height: 6),

            /// محتوى البوست
            Text(
              post.description ?? "No description",
              style: const TextStyle(
                fontSize: 14,
                color: Colors.black87,
              ),
            ),

            const SizedBox(height: 12),

            /// معلومات الدكتور + لايك/ديسلايك
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                /// زر لايك
                // IconButton(
                //   // onPressed: () => postController.toggleLike(post),
                //   icon: Icon(
                //     Icons.thumb_up_alt_outlined,
                //     color: post.isLiked ? Colors.blue : Colors.black54,
                //   ),
                // ),

                // /// زر ديسلايك
                // IconButton(
                //   // onPressed: () => postController.toggleDislike(post),
                //   icon: Icon(
                //     Icons.thumb_down_alt_outlined,
                //     color: post.isDisLiked ? Colors.red : Colors.black54,
                //   ),
                // ),

                const Spacer(),

                /// اسم الدكتور
                Text(
                  post.doctorName ?? "Doctor",
                  style: const TextStyle(fontSize: 14),
                ),
                const SizedBox(width: 8),

                /// صورة الدكتور
                CircleAvatar(
                  radius: 16,
                  backgroundImage: post.doctorImage != null
                      ? NetworkImage(post.doctorImage!)
                      : null,
                  child: post.doctorImage == null
                      ? const Icon(Icons.person, size: 18)
                      : null,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}


