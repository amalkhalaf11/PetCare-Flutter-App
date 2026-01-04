import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pet_care_final1/routes/app_pages.dart';
import 'package:pet_care_final1/views/feature/Mating/presentation/controller/maying_controler.dart';

class SearchMatingScreen extends StatelessWidget {
  final MatingController controller = Get.put(MatingController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mating Search')),
      body: Column(
        children: [
          TextField(
            onChanged: controller.searchBreedingPosts,
            decoration: InputDecoration(
              hintText: 'Search pets for mating...',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: IconButton(
                icon: const Icon(Icons.filter_list),
                onPressed: () => Get.toNamed(Routes.MATING_FILTER),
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
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 200),
                    child: Text(controller.errorMessage.value),
                  ),
                );
              }
              return ListView.builder(
                itemCount: controller.filteredPosts.length,
                itemBuilder: (context, index) {
                  final pet = controller.filteredPosts[index];
                  return ListTile(
                    title: Text(pet.name ?? "..."),
                    subtitle: Text(
                        '${pet.breed ?? "..."} - ${pet.gender ?? "..."} - Age: ${pet.calcAge}'),
                    onTap: () =>
                        Get.toNamed(Routes.MATING_DETAILS, arguments: pet),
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
