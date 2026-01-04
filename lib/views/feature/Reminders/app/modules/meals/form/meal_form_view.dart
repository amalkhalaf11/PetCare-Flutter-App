import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'meal_form_controller.dart';

class MealFormView extends GetView<MealFormController> {
  @override
  Widget build(BuildContext context) {
    
    final Map<String, dynamic>? args = Get.arguments;

    
    final TextEditingController nameController =
        TextEditingController(text: args?['name'] ?? '');
    final TextEditingController timeController =
        TextEditingController(text: args?['time'] ?? '');
    final RxBool isActive = RxBool(args?['active'] ?? false);

    final isEditing = args != null;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        leading: IconButton(
          icon: Image.asset(
            'assets/icons/back.png', 
            width: 24,
            height: 24,
          ),
          onPressed: () => Get.back(),
        ),
        title: Text(
          isEditing ? 'Edit Alarm' : 'Add Alarm',
          style: TextStyle(color: Colors.black, fontSize: 18),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Meal Name", style: TextStyle(fontSize: 16)),
              SizedBox(height: 8),
              TextField(
                controller: nameController,
                decoration: InputDecoration(
                  hintText: "Enter meal name",
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 16),
              Text("Time", style: TextStyle(fontSize: 16)),
              SizedBox(height: 8),
              TextField(
                controller: timeController,
                decoration: InputDecoration(
                  hintText: "e.g. 08:00 AM",
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 16),
              Row(
                children: [
                  Text("Activate", style: TextStyle(fontSize: 16)),
                  Spacer(),
                  Obx(() => Switch(
                        value: isActive.value,
                        onChanged: (val) => isActive.value = val,
                      )),
                ],
              ),
              SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  
                  print("Name: ${nameController.text}");
                  print("Time: ${timeController.text}");
                  print("Active: ${isActive.value}");

                  
                  Get.back();
                },
                child: Text(isEditing ? "Save Changes" : "Add Meal"),
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(double.infinity, 50),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
