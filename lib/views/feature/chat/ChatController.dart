import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pet_care_final1/Link_files/token_manager.dart';
import 'package:pet_care_final1/services/chat_service.dart';
import 'package:pet_care_final1/services/user_service.dart';
import 'package:pet_care_final1/views/feature/chat/ChatModel.dart';
import 'package:web_socket_client/web_socket_client.dart';

class ChatController extends GetxController {
  // --- متغيرات الحالة (State Variables) ---
  var messages = <MessageModel>[].obs;
  var isLoading = false.obs;
  var currentUsername = ''.obs;
  var connectionStatus = 'Disconnected'.obs;

  // --- متغيرات الـ WebSocket ---
  WebSocket? _socket;
  StreamSubscription? _connectionSubscription;
  StreamSubscription? _messagesSubscription;

  // --- متغيرات للتواصل مع الواجهة ---
  VoidCallback? onNewMessageReceived;
  static var newMessageEvent = Rxn<MessageModel>();

  // --- دورة حياة الـ Controller (Lifecycle) ---
  @override
  void onClose() {
    print("🔌 [Controller Lifecycle] Closing resources for ChatController...");
    disconnectSocket();
    super.onClose();
  }

  // --- تحميل البيانات الأولية ---
  Future<void> loadCurrentUser() async {
    currentUsername.value = await UserService.userName;
  }

  Future<void> loadMessages(int conversationId) async {
    isLoading.value = true;
    try {
      final data = await ChatService.getMessages(conversationId);
      // ✅ تم حذف .reversed.toList() للحفاظ على الترتيب القادم من الـ API
      messages.value =
          data.map((e) => MessageModel.fromJson(e)).toList();
    } catch (e) {
      Get.snackbar("Error", "Failed to load messages: ${e.toString()}");
    } finally {
      isLoading.value = false;
    }
  }

  // --- دوال الـ WebSocket (باستخدام web_socket_client) ---
  Future<void> connectSocket(int conversationId) async {
    if (_socket != null) {
      print('⚠️ WebSocket connection already exists or is in progress.');
      return;
    }

    final token = await TokenManager.getToken();
    if (token == null) {
      Get.snackbar("Error", "Authentication token not found.");
      return;
    }

    final url = Uri.parse("ws://192.168.5.8:8000/ws/chat/$conversationId/?token=$token");
    print('🌐 [WebSocket] Attempting to connect to: $url');

    const backoff = ConstantBackoff(Duration(seconds: 5));
    _socket = WebSocket(url, backoff: backoff);

    _connectionSubscription?.cancel();
    _messagesSubscription?.cancel();

    _connectionSubscription = _socket!.connection.listen((state) {
      if (state is Connected) {
        connectionStatus.value = 'Connected';
        print('✅ [WebSocket] Connection successful!');
      } else if (state is Reconnecting) {
        connectionStatus.value = 'Reconnecting...';
        print('🔄 [WebSocket] Reconnecting...');
      } else if (state is Disconnected) {
        connectionStatus.value = 'Disconnected';
        print('❌ [WebSocket] Disconnected. Reason: ${state.reason}, Code: ${state.code}');
      }
    });

    _messagesSubscription = _socket!.messages.listen((event) {
      print('📥 [WebSocket] Received raw message: $event');
      try {
        final data = jsonDecode(event as String);
        if (data['id'] == null || data['body'] == null || data['sender_username'] == null) {
          print('⚠️ [WebSocket] Received message with missing required fields.');
          return;
        }
        final msg = MessageModel.fromJson(data);
        
        // ✅ إضافة الرسالة الجديدة في بداية القائمة
        messages.insert(0, msg);
        onNewMessageReceived?.call();
        newMessageEvent.value = msg;

      } catch (e) {
        print("🚨 [WebSocket] Parsing Error: $e");
      }
    });
  }

  void disconnectSocket() {
    print('🔌 [WebSocket] Manually closing connection...');
    _connectionSubscription?.cancel();
    _messagesSubscription?.cancel();
    _socket?.close(1000, 'User disconnected');
    _socket = null;
    _connectionSubscription = null;
    _messagesSubscription = null;
    connectionStatus.value = 'Disconnected';
  }

  // --- إرسال الرسائل (عبر REST API كما هو) ---
  Future<void> sendMessage(int conversationId, String text) async {
    if (text.trim().isEmpty) return;
    try {
     
      final msgJson = await ChatService.sendMessage(conversationId, text);
      // final msg = MessageModel.fromJson(msgJson);

      // // ✅ إضافة الرسالة الجديدة في بداية القائمة
      // messages.insert(0, msg);
      // onNewMessageReceived?.call();
      // newMessageEvent.value = msg;
      
     
    } catch (e) {
      Get.snackbar("Error", "Failed to send message: ${e.toString()}");
    }
  }
}



