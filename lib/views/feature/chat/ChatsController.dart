
import 'package:get/get.dart';
import 'package:pet_care_final1/models/chatModel.dart';
import 'package:pet_care_final1/services/chat_service.dart';
import 'package:pet_care_final1/views/feature/chat/ChatController.dart';

class ChatsController extends GetxController {
  var chats = <ChatModel>[].obs;
  var searchQuery = "".obs;

  @override
  void onInit() {
    super.onInit();
    loadChats();

    // ✅ استمع لإشعار جديد من ChatController
    ever(ChatController.newMessageEvent, (msg) {
      loadChats();
    });
  }

  Future<void> loadChats() async {
    try {
      final data = await ChatService.getAllChats();
      chats.value = data.map<ChatModel>((e) => ChatModel.fromJson(e)).toList();
    } catch (e) {
      Get.snackbar("Error", "Failed to load chats");
    }
  }

  List<ChatModel> get filteredChats {
    if (searchQuery.isEmpty) return chats;
    return chats
        .where((c) =>
            c.name.toLowerCase().contains(searchQuery.value.toLowerCase()))
        .toList();
  }
}



