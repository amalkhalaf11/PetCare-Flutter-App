// lib/bindings/chat_binding.dart
import 'package:get/get.dart';
import 'package:pet_care_final1/controllers/store/chatcontroller.dart';

class ChatBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ChatController());
  }
}
