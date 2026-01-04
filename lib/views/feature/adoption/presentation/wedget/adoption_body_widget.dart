import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pet_care_final1/core/constants.dart';
import 'package:pet_care_final1/routes/app_pages.dart';
import 'package:pet_care_final1/views/feature/adoption/presentation/controller/adoption_controller.dart';
import 'package:pet_care_final1/views/feature/adoption/presentation/pet_adoption_details_screen.dart';

class AdoptionBodyWidget extends StatelessWidget {
  const AdoptionBodyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AdoptionController>();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: GestureDetector(
            onTap: () => Get.toNamed(Routes.ADOPTION_SEARCH),
            child: AbsorbPointer(
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Search...',
                  prefixIcon: const Icon(Icons.search),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: const BorderSide(color: Colors.grey),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: const BorderSide(color: Colors.blue),
                  ),
                  contentPadding:
                      const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
                ),
              ),
            ),
          ),
        ),
        Obx(() {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Row(
              children: ['cat', 'dog'].map((type) {
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 25, vertical: 10),
                    child: FilterChip(
                      label: Center(child: Text(type)),
                      selected: controller.filteredType.value == type,
                      onSelected: (value) {
                        ///
                        if (controller.filteredType.value.isEmpty ||
                            controller.filteredType.value != type) {
                          ///
                          controller.filteredType.value = type;
                          controller.filterAdoptionPosts();
                        } else {
                          ///
                          controller.filteredType.value = '';
                          controller.fetchAdoptionPosts();
                        }
                      },
                      backgroundColor: Colors.grey[300],
                      selectedColor: Colors.blueAccent,
                      labelStyle: const TextStyle(color: Colors.black),
                    ),
                  ),
                );
              }).toList(),
            ),
          );
        }),
        Expanded(
          child: Obx(() {
            //
            if (controller.isLoading.isTrue) {
              return const Center(child: CircularProgressIndicator());
            }
            //
            if (controller.errorMessage.isNotEmpty) {
              return RefreshIndicator(
                onRefresh: () => controller.filteredType.value.isEmpty
                    ? controller.fetchAdoptionPosts()
                    : controller.filterAdoptionPosts(),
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
            //
            return RefreshIndicator(
              onRefresh: () => controller.filteredType.value.isEmpty
                  ? controller.fetchAdoptionPosts()
                  : controller.filterAdoptionPosts(),
              child: ListView.builder(
                itemCount: controller.allPosts.length,
                itemBuilder: (context, index) {
                  final post = controller.allPosts[index];
                  return GestureDetector(
                    onTap: () => Get.to(() => PetDetailsScreen(post: post)),
                    child: Container(
                      margin: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 8),
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: kMainColor,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: post.photo != null
                                ? Image.network(
                                    post.photo!,
                                    width: 100,
                                    height: 100,
                                    fit: BoxFit.cover,
                                  )
                                : Container(
                                    width: 100,
                                    height: 100,
                                    color: Colors.grey[300],
                                    child: const Icon(Icons.pets, size: 40),
                                  ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  post.name ?? "...",
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  "${post.breed ?? "..."} - ${post.type ?? "..."}",
                                  style: const TextStyle(fontSize: 13),
                                ),
                                Text(
                                  post.calcAge,
                                  style: const TextStyle(fontSize: 13),
                                ),
                                const SizedBox(height: 4),
                                Row(
                                  children: [
                                    CircleAvatar(
                                      radius: 12,
                                      backgroundImage: post.logo != null
                                          ? NetworkImage(post.logo!)
                                          : null,
                                      child: post.logo == null ?  const Center(child: Icon(Icons.person)) : null,
                                    ),
                                    const SizedBox(width: 6),
                                    Expanded(
                                      child: Text(
                                        "Owned by ${post.username ?? "..."}",
                                        style: const TextStyle(fontSize: 12),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),
                          post.gender != null
                              ? Icon(
                                  post.gender!.toLowerCase() == "male"
                                      ? Icons.male
                                      : Icons.female,
                                  size: 20,
                                  color: Colors.black,
                                )
                              : const SizedBox(),
                        ],
                      ),
                    ),
                  );
                },
              ),
            );
          }),
        ),
      ],
    );
  }
}
