import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pet_care_final1/custom_wedget/custom_app_bar.dart';
import 'package:pet_care_final1/services/user_service.dart';
import 'package:pet_care_final1/theme/themes.dart';
import 'package:pet_care_final1/views/product_card.dart';
import '../controllers/store/store_controller.dart';
import '../../routes/app_pages.dart';

class StoreView extends StatelessWidget {
  final StoreController controller = Get.put(StoreController());

  StoreView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar("Store"),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Search bar
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: GestureDetector(
              onTap: () => Get.toNamed(Routes.SEARCH),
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

          // Category buttons
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: ['Food', 'Toys', 'Clothes'].map((category) {
              return ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey[400],
                ),
                onPressed: () => controller.filterProducts(category: category),
                child: Text(category),
              );
            }).toList(),
          ),

          // All Product label
          const Padding(
            padding: EdgeInsets.all(12.0),
            child: Text('All Products', style: TextStyle(fontSize: 18)),
          ),

          // Product List
          Expanded(
            child: Obx(() {
              if (controller.isLoading.isTrue) {
                return const Center(child: CircularProgressIndicator());
              }
              //
              if (controller.errorMessage.isNotEmpty) {
                return RefreshIndicator(
                  onRefresh: () => controller.fetchProducts(),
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
              if (controller.allProducts.isEmpty) {
                return RefreshIndicator(
                  onRefresh: () => controller.fetchProducts(),
                  child: ListView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    children: const [
                      Center(
                        child: Padding(
                          padding: EdgeInsets.symmetric(vertical: 200),
                          child: Text("No products yet"),
                        ),
                      ),
                    ],
                  ),
                );
              }
              return RefreshIndicator(
                onRefresh: () => controller.fetchProducts(),
                child: GridView.builder(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    childAspectRatio: 0.6,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 10,
                  ),
                  itemCount: controller.allProducts.length,
                  itemBuilder: (context, index) {
                    final product = controller.allProducts[index];
                    return ProductCard(
                      product: product,
                      customCardColor: ming,
                      isCompact: false,
                    );
                  },
                ),
              );
            }),
          ),
        ],
      ),

      // Floating Add Button
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          bool hasStore = await UserService.hasStore;
          if (hasStore) {
            final result = await Get.toNamed(Routes.ADD_PRODUCT);
            if (result != null && result == true) {
              await controller.fetchProducts();
              // controller.addProduct(result);
            }
          } else {
            final result = await Get.toNamed(Routes.STORE_WELCOME);
            if (result == true) {
              await controller.refreshStoreData();
            }
          }
        },
        foregroundColor: Colors.black,
        child: const Icon(Icons.add),
      ),

      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }
}
