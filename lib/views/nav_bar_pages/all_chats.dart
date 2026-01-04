import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pet_care_final1/views/feature/chat/ChatController.dart';
import 'package:pet_care_final1/views/feature/chat/ChatScreen.dart';
import 'package:pet_care_final1/views/feature/chat/ChatsController.dart';

class AllChatsScreen extends StatelessWidget {
  final chatController = Get.put(ChatsController());

  AllChatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // 🔔 استماع لأي رسالة جديدة لتحديث اللستة
    ChatController.newMessageEvent.listen((msg) {
      if (msg != null) {
        chatController.loadChats();
      }
    });

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 30),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black.withOpacity(0.4)),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.search, color: Colors.grey),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        onChanged:
                            (value) => chatController.searchQuery.value = value,
                        decoration: const InputDecoration(
                          hintText: 'Search',
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: Obx(() {
                  if (chatController.chats.isEmpty) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  return ListView.builder(
                    itemCount: chatController.filteredChats.length,
                    itemBuilder: (_, i) {
                      final chat = chatController.filteredChats[i];
                      return Column(
                        children: [
                          ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading: CircleAvatar(
                              radius: 28,
                              backgroundImage: NetworkImage(chat.imageUrl),
                            ),
                            title: Text(
                              chat.name,
                              style: const TextStyle(
                                fontFamily: 'Quicksand',
                                fontWeight: FontWeight.w600,
                                fontSize: 16,
                              ),
                            ),
                            subtitle: Text(
                              chat.lastMessage,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                if (chat.unreadCount > 0)
                                  Container(
                                    padding: const EdgeInsets.all(4),
                                    decoration: const BoxDecoration(
                                      color: Colors.red,
                                      shape: BoxShape.circle,
                                    ),
                                    constraints: const BoxConstraints(
                                      minWidth: 18,
                                      minHeight: 18,
                                    ),
                                    child: Center(
                                      child: Text(
                                        '${chat.unreadCount}',
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 11,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ),
                                const SizedBox(width: 6),
                                const Icon(Icons.arrow_forward_ios, size: 18),
                              ],
                            ),
                            onTap: () {
                              Get.to(
                                () => ChatScreen(
                                  conversationId: chat.id,
                                  otherUserName: chat.name,
                                  otherUserPhoto: chat.imageUrl,
                                ),
                              );
                            },
                          ),
                          const SizedBox(height: 15),
                        ],
                      );
                    },
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
