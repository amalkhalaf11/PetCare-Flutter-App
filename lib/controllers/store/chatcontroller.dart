// chat_controller.dart
import 'package:get/get.dart';

class ChatController extends GetxController {
  var messages = <Map<String, String>>[].obs;

  void sendMessage(String text, {bool fromUser = true}) {
    if (text.trim().isEmpty) return;
    messages.add({
      'text': text,
      'from': fromUser ? 'user' : 'owner',
    });
  }
}
