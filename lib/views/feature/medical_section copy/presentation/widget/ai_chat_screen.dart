import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pet_care_final1/views/feature/medical_section%20copy/presentation/controller/ai_controller.dart';

class AIChatScreen extends StatelessWidget {
  final AIController controller = Get.put(AIController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // ===== App Bar Style with Center Title =====
            Padding(
              padding: const EdgeInsets.all(16),
              child: Stack(
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: GestureDetector(
                      onTap: () => Get.back(),
                      child: Icon(Icons.arrow_back),
                    ),
                  ),
                  Center(
                    child: Text(
                      'AI Chat',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ),
                  Align(
                    alignment: Alignment.centerRight,
                    child: IconButton(
                      onPressed: controller.clearChat,
                      icon: Icon(Icons.delete, color: Colors.red),
                    ),
                  ),
                ],
              ),
            ),

            // ===== Pet Selection =====
            Obx(() => Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ChoiceChip(
                      label: Text("Cat"),
                      selected: controller.selectedPet.value == "Cat",
                      onSelected: (_) => controller.selectPet("Cat"),
                    ),
                    SizedBox(width: 12),
                    ChoiceChip(
                      label: Text("Dog"),
                      selected: controller.selectedPet.value == "Dog",
                      onSelected: (_) => controller.selectPet("Dog"),
                    ),
                  ],
                )),
            SizedBox(height: 10),

            // ===== Chat Messages =====
            Expanded(
              child: Obx(() => ListView(
                    padding: EdgeInsets.symmetric(vertical: 10),
                    children: controller.messages,
                  )),
            ),

            // ===== Input Area =====
            GetBuilder<AIController>(
              builder: (ctrl) => Container(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                margin: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Color(0xFFFFF0B3),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    // ==== Pick Image Button ====
                    IconButton(
                      icon: Icon(Icons.image),
                      onPressed: ctrl.pickImage,
                    ),

                    // ==== Image Preview (Full Screen Clickable) ====
                    if (ctrl.selectedImage != null)
                      GestureDetector(
                        onTap: () {
                          // فتح الصورة بحجم كامل مع زوم
                          showGeneralDialog(
                            context: context,
                            barrierDismissible: true,
                            barrierLabel: '',
                            pageBuilder: (context, anim1, anim2) {
                              return GestureDetector(
                                onTap: () => Navigator.pop(context),
                                child: Container(
                                  color: Colors.black,
                                  alignment: Alignment.center,
                                  child: InteractiveViewer(
                                    child: Image.file(ctrl.selectedImage!),
                                  ),
                                ),
                              );
                            },
                          );
                        },
                        child: Container(
                          width: 70,
                          height: 70,
                          margin: EdgeInsets.only(right: 8),
                          child: Stack(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.file(
                                  ctrl.selectedImage!,
                                  width: 70,
                                  height: 70,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              Positioned(
                                right: 0,
                                top: 0,
                                child: GestureDetector(
                                  onTap: () {
                                    ctrl.selectedImage = null;
                                    ctrl.update();
                                  },
                                  child: Container(
                                    padding: EdgeInsets.all(2),
                                    decoration: BoxDecoration(
                                      color: Colors.black54,
                                      shape: BoxShape.circle,
                                    ),
                                    child: Icon(Icons.close, size: 14, color: Colors.white),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                    // ==== Text Input ====
                    Expanded(
                      child: TextField(
                        controller: ctrl.messageController,
                        decoration: InputDecoration(
                          hintText: "Message",
                          border: InputBorder.none,
                        ),
                      ),
                    ),

                    // ==== Send Button ====
                    IconButton(
                      icon: Icon(Icons.send),
                      onPressed: ctrl.sendRequest,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

