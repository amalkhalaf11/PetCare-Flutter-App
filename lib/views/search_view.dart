import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pet_care_final1/controllers/store/search_controller.dart';
import '../../routes/app_pages.dart';

class SearchView extends StatelessWidget {
  final ProductSearchController controller = Get.put(ProductSearchController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Search')),
      body: Column(
        children: [
          TextField(
            onSubmitted: controller.search,
            decoration: InputDecoration(
              hintText: 'Search...',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: IconButton(
                icon: const Icon(Icons.filter_list),
                onPressed: () => Get.toNamed(Routes.FILTER),
              ),
            ),
          ),
          Expanded(
            child: Obx(() {
              if (controller.isLoading.isTrue) {
                return const Center(child: CircularProgressIndicator());
              }
              if (controller.errorMessage.value.isNotEmpty) {
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 200),
                    child: Text(controller.errorMessage.value),
                  ),
                );
              }

              return ListView.builder(
                itemCount: controller.filteredResults.length,
                itemBuilder: (context, index) {
                  final p = controller.filteredResults[index];
                  return ListTile(
                    title: Text(p.name!),
                    subtitle: Text('${p.price} SYP'),
                    onTap: () =>
                        Get.toNamed(Routes.PRODUCT_DETAILS, arguments: p),
                  );
                },
              );
            }),
          )
        ],
      ),
    );
  }
}
