// services/chat_service.dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:pet_care_final1/Link_files/token_manager.dart';

class ChatService {
  static const String baseUrl = "http://192.168.5.8:8000/chat";

  static Future<Map<String, String>> _getHeaders() async {
    final token = await TokenManager.getToken();
    if (token == null) throw Exception("❌ No token found, user not authenticated");
    return {
      "Content-Type": "application/json",
      "Authorization": "Bearer $token",
    };
  }

  static Future<void> _refreshToken() async {
    final refreshToken = await TokenManager.getRefreshToken();
    if (refreshToken == null) throw Exception("❌ No refresh token found");

    final url = Uri.parse("$baseUrl/token/refresh/");
    final res = await http.post(url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"refresh": refreshToken}));

    if (res.statusCode == 200) {
      final data = jsonDecode(res.body);
      final newAccessToken = data['access'];
      await TokenManager.saveToken(newAccessToken);
      print("✅ Token refreshed successfully");
    } else {
      throw Exception("❌ Failed to refresh token: ${res.body}");
    }
  }

  static Future<http.Response> _retryIfUnauthorized(
      Future<http.Response> Function() request) async {
    final res = await request();
    if (res.statusCode != 401) return res;

    await _refreshToken();
    return await request();
  }

  static Future<List<dynamic>> getAllChats() async {
    final url = Uri.parse("$baseUrl/conversations/");
    final res = await _retryIfUnauthorized(() async {
      final headers = await _getHeaders();
      return await http.get(url, headers: headers);
    });

    print("📩 getAllChats => ${res.statusCode}");
    print("📩 Response: ${res.body}");

    if (res.statusCode == 200) return jsonDecode(res.body);
    throw Exception("❌ Failed to load chats: ${res.body}");
  }

  static Future<List<dynamic>> getMessages(int conversationId) async {
    final url = Uri.parse("$baseUrl/conversations/$conversationId/messages/");
    final res = await _retryIfUnauthorized(() async {
      final headers = await _getHeaders();
      return await http.get(url, headers: headers);
    });

    print("📩 getMessages($conversationId) => ${res.statusCode}");
    print("📩 Response: ${res.body}");

    if (res.statusCode == 200) return jsonDecode(res.body);
    throw Exception("❌ Failed to load messages: ${res.body}");
  }

  static Future<Map<String, dynamic>> sendMessage(
      int conversationId, String body) async {
    final url =
        Uri.parse("$baseUrl/conversations/$conversationId/messages/send/");

    final res = await _retryIfUnauthorized(() async {
      final headers = await _getHeaders();
      return await http.post(url,
          headers: headers, body: jsonEncode({"body": body}));
    });

    print("📤 sendMessage => ${res.statusCode}");
    print("📤 Response: ${res.body}");

    if (res.statusCode == 201) return jsonDecode(res.body);
    throw Exception("❌ Failed to send message: ${res.body}");
  }

  /// ✅ إنشاء محادثة جديدة أو جلب محادثة موجودة
  static Future<Map<String, dynamic>> createConversation(String username) async {
    final url = Uri.parse("$baseUrl/conversations/create/");

    final res = await _retryIfUnauthorized(() async {
      final headers = await _getHeaders();
      return await http.post(
        url,
        headers: headers,
        body: jsonEncode({"username": username}),
      );
    });

    print("💬 createConversation => ${res.statusCode}");
    print("💬 Response: ${res.body}");

    if (res.statusCode == 200) {
      final data = jsonDecode(res.body);
      return {
        "conversation_id": data["conversation_id"],
        "created": data["created"],
      };
    }
    throw Exception("❌ Failed to create conversation: ${res.body}");
  }
}









// // services/chat_service.dart
// import 'dart:convert';
// import 'package:http/http.dart' as http;
// import 'package:pet_care_final1/Link_files/token_manager.dart';

// class ChatService {
//   // ✅ تم تصحيح الـ baseUrl
//   static const String baseUrl =
//       "http://192.168.138.157:8000/chat";

//   /// 🔹 استدعاء التوكن
//   static Future<Map<String, String>> _getHeaders() async {
//     final token = await TokenManager.getToken();
//     if (token == null) throw Exception("❌ No token found, user not authenticated");
//     return {
//       "Content-Type": "application/json",
//       "Authorization": "Bearer $token",
//     };
//   }

//   /// 🔹 جلب كل المحادثات
//   static Future<List<dynamic>> getAllChats() async {
//     final url = Uri.parse("$baseUrl/conversations/");
//     final headers = await _getHeaders();
//     final res = await http.get(url, headers: headers);

//     print("📩 getAllChats => ${res.statusCode}");
//     print("📩 Response: ${res.body}");

//     if (res.statusCode == 200) {
//       return jsonDecode(res.body);
//     }
//     throw Exception("❌ Failed to load chats: ${res.body}");
//   }

//   /// 🔹 جلب الرسائل لمحادثة معينة
//   static Future<List<dynamic>> getMessages(int conversationId) async {
//     final url = Uri.parse("$baseUrl/conversations/$conversationId/messages/");
//     final headers = await _getHeaders();
//     final res = await http.get(url, headers: headers);

//     print("📩 getMessages($conversationId) => ${res.statusCode}");
//     print("📩 Response: ${res.body}");

//     if (res.statusCode == 200) {
//       return jsonDecode(res.body);
//     }
//     throw Exception("❌ Failed to load messages: ${res.body}");
//   }

//   /// 🔹 إرسال رسالة داخل محادثة
//   static Future<Map<String, dynamic>> sendMessage(
//       int conversationId, String body) async {
//     final url =
//         Uri.parse("$baseUrl/conversations/$conversationId/messages/send/");
//     final headers = await _getHeaders();
//     final res =
//         await http.post(url, headers: headers, body: jsonEncode({"body": body}));

//     print("📤 sendMessage => ${res.statusCode}");
//     print("📤 Response: ${res.body}");

//     if (res.statusCode == 201) {
//       return jsonDecode(res.body);
//     }
//     throw Exception("❌ Failed to send message: ${res.body}");
//   }

//   /// 🔹 إنشاء محادثة جديدة مع مستخدم (بناءً على username)
//   static Future<Map<String, dynamic>> createConversation(String username) async {
//     final url = Uri.parse("$baseUrl/conversations/create/");
//     final headers = await _getHeaders();
//     final res = await http.post(
//       url,
//       headers: headers,
//       body: jsonEncode({"username": username}),
//     );

//     print("💬 createConversation => ${res.statusCode}");
//     print("💬 Response: ${res.body}");

//     if (res.statusCode == 200) {
//       return jsonDecode(res.body);
//     }
//     throw Exception("❌ Failed to create conversation: ${res.body}");
//   }
// }
