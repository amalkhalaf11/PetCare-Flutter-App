import 'package:pet_care_final1/core/constants.dart';

class ChatModel {
  final int id;
  final String name;
  final String imageUrl;
  final String lastMessage;
  final int unreadCount;
  final DateTime lastMessageAt;

  ChatModel({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.lastMessage,
    required this.unreadCount,
    required this.lastMessageAt,
  });

  factory ChatModel.fromJson(Map<String, dynamic> json) {
    return ChatModel(
      id: json['id'] ?? 0,
      name: json['other_user_username'] ?? '',
      imageUrl: fullUrl(json['other_user_photo']), // ✅ تعديل الرابط
      lastMessage: json['last_message_text'] ?? '',
      unreadCount: json['unread_count'] ?? 0,
      lastMessageAt: DateTime.tryParse(json['last_message_at'] ?? '') ?? DateTime.now(),
    );
  }
}

class MessageModel {
  final int id;
  final String body;
  final String senderUsername;
  final DateTime createdAt;
  final bool seen;

  MessageModel({
    required this.id,
    required this.body,
    required this.senderUsername,
    required this.createdAt,
    required this.seen,
  });

  factory MessageModel.fromJson(Map<String, dynamic> json) {
    return MessageModel(
      id: json['id'] ?? 0,
      body: json['body'] ?? '',
      senderUsername: json['sender_username'] ?? '',
      createdAt: DateTime.tryParse(json['created_at'] ?? '') ?? DateTime.now(),
      seen: json['seen'] ?? false,
    );
  }
}




// class ChatModel {
//   final int id;
//   final String name;
//   final String imageUrl;
//   final String lastMessage;
//   final int unreadCount;
//   final DateTime lastMessageAt;

//   ChatModel({
//     required this.id,
//     required this.name,
//     required this.imageUrl,
//     required this.lastMessage,
//     required this.unreadCount,
//     required this.lastMessageAt,
//   });

//   factory ChatModel.fromJson(Map<String, dynamic> json) {
//     return ChatModel(
//       id: json['id'],
//       name: json['other_user_username'] ?? '',
//       imageUrl: json['other_user_photo'] ?? '',
//       lastMessage: json['last_message_text'] ?? '',
//       unreadCount: json['unread_count'] ?? 0,
//       lastMessageAt: DateTime.parse(json['last_message_at'] ?? DateTime.now().toIso8601String()),
//     );
//   }
// }



// // models/message_model.dart
// class MessageModel {
//   final int id;
//   final String body;
//   final String senderUsername;
//   final DateTime createdAt;
//   final bool seen;

//   MessageModel({
//     required this.id,
//     required this.body,
//     required this.senderUsername,
//     required this.createdAt,
//     required this.seen,
//   });

//   factory MessageModel.fromJson(Map<String, dynamic> json) {
//     return MessageModel(
//       id: json['id'],
//       body: json['body'] ?? '',
//       senderUsername: json['sender_username'] ?? '',
//       createdAt: DateTime.parse(json['created_at'] ?? DateTime.now().toIso8601String()),
//       seen: json['seen'] ?? false,
//     );
//   }
// }
