import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:pet_care_final1/views/feature/chat/ChatController.dart';
import 'package:pet_care_final1/views/feature/chat/ChatModel.dart';
import 'package:pet_care_final1/views/feature/chat/widgets/chat_bubble.dart';

class ChatScreen extends StatefulWidget {
  final int conversationId;
  final String otherUserName;
  final String otherUserPhoto;

  const ChatScreen({
    super.key,
    required this.conversationId,
    required this.otherUserName,
    required this.otherUserPhoto,
  });

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  late final ChatController controller;
  final TextEditingController _controllerText = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    
    final conversationTag = widget.conversationId.toString();
    if (Get.isRegistered<ChatController>(tag: conversationTag)) {
      controller = Get.find<ChatController>(tag: conversationTag);
    } else {
      controller = Get.put(ChatController(), tag: conversationTag);
    }

    controller.onNewMessageReceived = _scrollToBottom;

    if (controller.messages.isEmpty) {
      controller.loadCurrentUser().then((_) async {
        await controller.loadMessages(widget.conversationId);
        await controller.connectSocket(widget.conversationId);
        // لا داعي للتمرير هنا، سيتم البناء من الأسفل تلقائياً
      });
    } else {
       controller.connectSocket(widget.conversationId);
    }
  }

  @override
  void dispose() {
    final conversationTag = widget.conversationId.toString();
    Get.delete<ChatController>(tag: conversationTag, force: true);
    
    _controllerText.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  // ✅ --- تم التعديل هنا --- ✅
  void _scrollToBottom() {
    // بما أن القائمة معكوسة، "الأسفل" هو في الحقيقة بداية القائمة
    // لذا نقوم بالتحريك إلى minScrollExtent
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.minScrollExtent, // <-- التعديل هنا
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _sendMessage() async {
    final text = _controllerText.text.trim();
    if (text.isEmpty) return;

    _controllerText.clear();
    await controller.sendMessage(widget.conversationId, text);
    // استدعاء التمرير يدوياً هنا يضمن استجابة فورية
    _scrollToBottom(); 
  }

  String _formatTime(dynamic createdAt) {
    try {
      DateTime? dt;
      if (createdAt == null) return '';
      if (createdAt is DateTime) dt = createdAt;
      else if (createdAt is String) dt = DateTime.tryParse(createdAt);
      else if (createdAt is int) dt = DateTime.fromMillisecondsSinceEpoch(createdAt);
      if (dt == null) return '';
      return DateFormat('hh:mm a').format(dt);
    } catch (_) {
      return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            CircleAvatar(
              backgroundImage: widget.otherUserPhoto.isNotEmpty
                  ? NetworkImage(widget.otherUserPhoto)
                  : const AssetImage("assets/images/placeholder.png") as ImageProvider,
            ),
            const SizedBox(width: 8),
            Text(widget.otherUserName),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return const Center(child: CircularProgressIndicator());
              }
              return ListView.builder(
                // ✅ --- التأكيد على هذا السطر --- ✅
                reverse: true, 
                controller: _scrollController,
                itemCount: controller.messages.length,
                itemBuilder: (_, i) {
                  final MessageModel msg = controller.messages[i];
                  final isMine = msg.senderUsername == controller.currentUsername.value;
                  final timeText = _formatTime(msg.createdAt);

                  return ChatBubble(
                    isMine: isMine,
                    text: msg.body,
                    timeText: timeText,
                  );
                },
              );
            }),
          ),
          Container(
            padding: const EdgeInsets.all(8),
            color: Colors.grey[100],
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controllerText,
                    decoration: const InputDecoration(
                      hintText: "Type a message...",
                      border: OutlineInputBorder(),
                      contentPadding:
                          EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    ),
                    onSubmitted: (_) => _sendMessage(),
                  ),
                ),
                const SizedBox(width: 5),
                IconButton(
                  icon: const Icon(Icons.send, color: Colors.teal),
                  onPressed: _sendMessage,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}





