// search_adoption_screen.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pet_care_final1/views/feature/adoption/presentation/pet_adoption_details_screen.dart';
import '../../../../routes/app_pages.dart';
import 'controller/adoption_controller.dart';

class SearchAdoptionScreen extends StatelessWidget {
  final AdoptionController controller = Get.find<AdoptionController>();

  SearchAdoptionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    controller.filteredPosts.clear();
    controller.searchErrorMessage.value = '';

    return Scaffold(
      appBar: AppBar(title: const Text('Search & Filter')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              autofocus: true,
              onSubmitted: (value) => controller.searchAdoptionPosts(value),
              decoration: InputDecoration(
                hintText: 'Search by name, breed...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.filter_list),
                  onPressed: () {
                    Get.toNamed(Routes.ADOPTION_FILTER);
                  },
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.0),
                ),
              ),
            ),
          ),
          Expanded(
            child: Obx(() {
              if (controller.searchIsLoading.isTrue) {
                return const Center(child: CircularProgressIndicator());
              }
              if (controller.searchErrorMessage.value.isNotEmpty) {
                return Center(
                  child: Text(controller.searchErrorMessage.value),
                );
              }
              if (controller.filteredPosts.isEmpty) {
                return const Center(
                  child: Text('No results found. Try a different search or filter.'),
                );
              }
              return ListView.builder(
                itemCount: controller.filteredPosts.length,
                itemBuilder: (context, index) {
                  final post = controller.filteredPosts[index];
                  return ListTile(
                    leading: CircleAvatar(
                      backgroundImage: post.photo != null ? NetworkImage(post.photo!) : null,
                      child: post.photo == null ? const Icon(Icons.pets) : null,
                    ),
                    title: Text(post.name ?? "..."),
                    subtitle: Text(
                        '${post.breed ?? "..."} - ${post.gender ?? "..."} - ${post.calcAge}'),
                    onTap: () =>
                        Get.to(() => PetDetailsScreen(post: post))
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}

