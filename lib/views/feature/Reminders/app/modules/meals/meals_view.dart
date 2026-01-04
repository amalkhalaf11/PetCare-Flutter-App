import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pet_care_final1/routes/app_pages.dart';
import 'meals_controller.dart';

class MealsView extends GetView<MealsController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () => Get.back(),
                    child: Image.asset(
                      'assets/icons/back.jpg',
                      width: 24,
                      height: 24,
                    ),
                  ),
                  const Text(
                    'Meals',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                  ),
                  IconButton(
                    icon: const Icon(Icons.add, color: Colors.black, size: 27),
                    onPressed: () async {
                      final result = await Get.toNamed(
                        Routes.REMINDER_FORM,
                        arguments: {'mode': 'add'},
                      );

                      if (result != null) {
                        controller.addOrUpdateMeal(result);
                      }
                    },
                  ),
                ],
              ),
              const SizedBox(height: 20),

              Expanded(
                child: Obx(
                  () => ListView.builder(
                    itemCount: controller.mealList.length,
                    itemBuilder: (context, index) {
                      final item = controller.mealList[index];

                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item['name'],
                                  style: const TextStyle(fontSize: 16),
                                ),
                                Text(
                                  item['time'],
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                Obx(
                                  () => Switch(
                                    value: item['active'].value,
                                    onChanged:
                                        (val) => item['active'].value = val,
                                    activeColor: const Color.fromARGB(
                                      255,
                                      250,
                                      227,
                                      156,
                                    ),
                                    inactiveThumbColor: const Color.fromARGB(
                                      255,
                                      53,
                                      105,
                                      116,
                                    ),
                                    inactiveTrackColor: Colors.grey[300],
                                  ),
                                ),
                                const SizedBox(width: 8),
                                IconButton(
                                  icon: const Icon(Icons.edit, size: 20),
                                  onPressed: () async {
                                    final result = await Get.toNamed(
                                      Routes.REMINDER_FORM,
                                      arguments: {
                                        'mode': 'edit',
                                        'label': item['name'],
                                        'time': item['time'],
                                        'index': index,
                                        'days': item['days'],
                                        'petIds': item['petIds'],
                                      },
                                    );

                                    if (result != null) {
                                      controller.addOrUpdateMeal(result);
                                    }
                                  },
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
