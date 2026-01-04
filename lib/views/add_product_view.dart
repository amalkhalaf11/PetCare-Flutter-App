import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/store/add_product_controller.dart';

class AddProductView extends StatefulWidget {
  const AddProductView({super.key});

  @override
  State<AddProductView> createState() => _AddProductViewState();
}

class _AddProductViewState extends State<AddProductView> {
  ///
  final AddProductController controller = Get.put(AddProductController());

  @override
  void initState() {
    super.initState();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Add your product'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
             
              const SizedBox(height: 16),

              // اسم المنتج
              TextField(
                onChanged: (val) => controller.name.value = val,
                decoration: const InputDecoration(
                  labelText: 'Product Name',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),

              // تصنيف المنتج
              const Text('Product Category'),
              const SizedBox(height: 4),
              Obx(() {
                return DropdownButtonFormField<String>(
                  value: controller.category.value.isEmpty
                      ? null
                      : controller.category.value,
                  items: controller.productCategories
                      .map((cat) => DropdownMenuItem(
                            value: cat,
                            child: Text(cat),
                          ))
                      .toList(),
                  onChanged: (val) {
                    if (val != null) controller.category.value = val;
                  },
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'Select Category',
                  ),
                );
              }),
              const SizedBox(height: 16),

              // نوع الحيوان
              const Text('Animal Type'),
              const SizedBox(height: 4),
              Obx(() {
                return DropdownButtonFormField<String>(
                  value: controller.type.value.isEmpty
                      ? null
                      : controller.type.value,
                  items: controller.productTypes
                      .map((type) => DropdownMenuItem(
                            value: type,
                            child: Text(type),
                          ))
                      .toList(),
                  onChanged: (val) {
                    if (val != null) controller.type.value = val;
                  },
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'Select Type',
                  ),
                );
              }),
              const SizedBox(height: 16),

              // السعر
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      onChanged: (val) =>
                          controller.price.value = int.tryParse(val) ?? 0,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Price (SYP)',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // تفاصيل المنتج
              TextField(
                onChanged: (val) {
                  if (val.length <= 100) controller.details.value = val;
                },
                maxLength: 100,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Details',
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 32),

              // زر إضافة المنتج
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    controller.addProduct();
                  },
                  child: const Text('Add Product'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showImageSourceDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Select Image Source"),
          actions: [
            TextButton(
              onPressed: () {
                controller.pickImageFromCamera();
                Navigator.pop(context);
              },
              child: const Text("Camera"),
            ),
            TextButton(
              onPressed: () {
                controller.pickImageFromGallery();
                Navigator.pop(context);
              },
              child: const Text("Gallery"),
            ),
          ],
        );
      },
    );
  }
}
