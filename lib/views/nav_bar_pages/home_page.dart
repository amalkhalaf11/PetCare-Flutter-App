import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pet_care_final1/routes/app_pages.dart';
import 'package:pet_care_final1/views/feature/Mating/presentation/MatingScreen.dart';
import 'package:pet_care_final1/views/feature/adoption/presentation/AdoptionScreen.dart';
import 'package:pet_care_final1/views/nav_bar_pages/controllers/home_page_content_controller.dart';
import 'package:pet_care_final1/views/store_view.dart';

class HomePage extends StatelessWidget {
  HomePage({Key? key}) : super(key: key);

  ///
  final HomePageContentController homePageContentController =
      Get.put(HomePageContentController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() {
        //
        if (homePageContentController.isLoading.isTrue) {
          return const Center(child: CircularProgressIndicator());
        }
        //
        if (homePageContentController.errorMessage.isNotEmpty) {
          return RefreshIndicator(
            onRefresh: () => homePageContentController.fetchHomePageContent(),
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              children: [
                Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 200),
                    child: Text(homePageContentController.errorMessage.value),
                  ),
                ),
              ],
            ),
          );
        }
        //
        final content = homePageContentController.content.value;
        return RefreshIndicator(
          onRefresh: () => homePageContentController.fetchHomePageContent(),
          child: ListView(
            padding: const EdgeInsets.only(bottom: 20),
            children: [
              _buildSectionTitle("Pet Adoption",
                  onViewAll: () => Get.to(() => AdoptionScreen())),
              _buildSlider(
                items: content != null ? content.adoptionPosts : [],
                onTap: (pet) =>
                    Get.toNamed(Routes.ADOPTION_DETAILS, arguments: pet),
                getImagePath: (item) => item.photo ?? '',
                getTitle: (item) => item.name ?? 'Unknown',
                getSubtitle: (item) => item.gender ?? '',
              ),
              _buildSectionTitle("Breeding",
                  onViewAll: () => Get.to(() => PetMatingScreen())),
              _buildSlider(
                items: content != null ? content.breedingPosts : [],
                onTap: (pet) =>
                    Get.toNamed(Routes.MATING_DETAILS, arguments: pet),
                getImagePath: (item) => item.photo ?? '',
                getTitle: (item) => item.name ?? 'Unknown',
                getSubtitle: (item) => item.gender ?? '',
              ),
              _buildSectionTitle("Store Products",
                  onViewAll: () => Get.to(() => StoreView())),
              _buildSlider(
                items: content != null ? content.store : [],
                onTap: (product) =>
                    Get.toNamed(Routes.PRODUCT_DETAILS, arguments: product),
                getImagePath: (item) => item.photo ?? '',
                getTitle: (item) => item.name ?? 'No name',
                getSubtitle: (item) =>
                    item.price != null ? "${item.price} \$" : '',
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildSectionTitle(String title, {required VoidCallback onViewAll}) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title,
              style:
                  const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          TextButton(onPressed: onViewAll, child: const Text("View all"))
        ],
      ),
    );
  }

  Widget _buildSlider({
    required List items,
    required void Function(dynamic) onTap,
    required String Function(dynamic) getImagePath,
    required String Function(dynamic) getTitle,
    String Function(dynamic)? getSubtitle,
  }) {
    return SizedBox(
      height: 220,
      child: items.isEmpty
          ? const Center(child: Text("No items available"))
          : ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: items.length,
              separatorBuilder: (_, __) => const SizedBox(width: 16),
              itemBuilder: (context, index) {
                final item = items[index];
                return GestureDetector(
                  onTap: () => onTap(item),
                  child: SliderCard(
                    imagePath: getImagePath(item),
                    title: getTitle(item),
                    subtitle: getSubtitle != null ? getSubtitle(item) : '',
                  ),
                );
              },
            ),
    );
  }
}

class SliderCard extends StatelessWidget {
  final String? imagePath;
  final String? title;
  final String? subtitle;

  const SliderCard({
    Key? key,
    this.imagePath,
    this.title,
    this.subtitle,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 160,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: (imagePath != null && imagePath!.isNotEmpty)
                ? (imagePath!.startsWith('http')
                    ? Image.network(
                        imagePath!,
                        width: 130,
                        height: 130,
                        fit: BoxFit.cover,
                      )
                    : Image.file(
                        File(imagePath!),
                        width: 130,
                        height: 130,
                        fit: BoxFit.cover,
                      ))
                : Container(
                    width: 130,
                    height: 130,
                    color: Colors.grey[300],
                    child: const Icon(Icons.pets, size: 40),
                  ),
          ),
          const SizedBox(height: 8),
          Text(
            title ?? '',
            style: const TextStyle(fontWeight: FontWeight.bold),
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
          ),
          Text(
            subtitle ?? '',
            style: TextStyle(color: Colors.grey[600], fontSize: 12),
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}



