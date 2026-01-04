import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MealFormController extends GetxController {
  var isEdit = false.obs;
  var hour = 8.obs;
  var minute = 0.obs;
  var period = 'AM'.obs;

  TextEditingController labelController = TextEditingController();

  List<String> weekDays = ['S', 'M', 'T', 'W', 'T', 'F', 'S'];
  var selectedDays = <String>[].obs;

  var pets = [
    {'name': 'Dodi', 'image': 'assets/images/caaaaat.jpg', 'selected': false.obs},
    {'name': 'Camila', 'image': 'assets/images/caaat2.jpg', 'selected': false.obs},
  ];

  void toggleDay(String day) {
    if (selectedDays.contains(day)) {
      selectedDays.remove(day);
    } else {
      selectedDays.add(day);
    }
  }

  void saveMeal() {
    
    print('Saving meal: ${labelController.text}');
    Get.back(); 
  }

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    isEdit.value = args?['isEdit'] ?? false;

    if (isEdit.value && args?['meal'] != null) {
      final meal = args['meal'];
      labelController.text = meal['name'] ?? '';
      
    }
  }
}
