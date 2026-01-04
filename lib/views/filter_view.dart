import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pet_care_final1/controllers/store/search_controller.dart';
import 'package:pet_care_final1/controllers/store/store_controller.dart';
import 'package:pet_care_final1/core/constants.dart';
import 'package:pet_care_final1/core/widgets/custom_buttons.dart';

class FilterView extends StatelessWidget {
  final ProductSearchController controller =
      Get.find<ProductSearchController>();

  final RxString selectedCategory = ''.obs;
  final RxString selectedType = ''.obs;
  final RxString selectedCountry = ''.obs;
  final RxBool sortPrice = false.obs;

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: AppBar(title: const Text('Filters'), centerTitle: true),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 50, 16, 16),
          child: ConstrainedBox(
            constraints: BoxConstraints(maxHeight: height * 0.9),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Category
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Product Category',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(height: 20),
                Center(
                  child: buildDropdown(
                    items: StaticLists.categories,
                    value: selectedCategory,
                    hint: 'Select category',
                  ),
                ),
                const SizedBox(height: 30),

                // // Animal Type
                // const Align(
                //   alignment: Alignment.centerLeft,
                //   child: Text(
                //     'Animal Type',
                //     style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                //   ),
                // ),
                // const SizedBox(height: 20),
                // Center(
                //   child: buildDropdown(
                //     items: StaticLists.types,
                //     value: selectedType,
                //     hint: 'Select animal',
                //   ),
                // ),
                // const SizedBox(height: 30),

                // Country
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Country',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(height: 20),
                Center(
                  child: buildDropdown(
                    items: StaticLists.countries,
                    value: selectedCountry,
                    hint: 'Select country',
                  ),
                ),
                const SizedBox(height: 30),

                // Sort by price switch
                Obx(
                  () => SwitchListTile(
                    title: const Text(
                      'Sort by price',
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    value: sortPrice.value,
                    onChanged: (val) => sortPrice.value = val,
                  ),
                ),
                SizedBox(height: height * 0.05),

                // Apply button
                CustomButton(
                  text: 'Apply Filters',
                  onPressed: () {
                    controller.applyFilters(
                      category: selectedCategory.value,
                      filterCountry: selectedCountry.value,
                      sortPrice: sortPrice.value,
                    );
                    Get.find<StoreController>().selectedCountry.value =
                        selectedCountry.value;
                    Get.back();
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildDropdown({
    required List<String> items,
    required RxString value,
    required String hint,
  }) {
    return Container(
      width: 250,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Obx(
        () => DropdownButton<String>(
          isExpanded: true,
          underline: const SizedBox(),
          value: value.value.isEmpty ? null : value.value,
          hint: Text(hint),
          items: items
              .map(
                (item) => DropdownMenuItem(
                  value: item,
                  child: Text(item),
                ),
              )
              .toList(),
          onChanged: (val) => value.value = val ?? '',
        ),
      ),
    );
  }
}
