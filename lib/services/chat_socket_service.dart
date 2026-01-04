import 'package:web_socket_channel/web_socket_channel.dart';
import 'package:web_socket_channel/io.dart';

class ChatSocketService {
  WebSocketChannel? _channel;

  /// الاتصال بالـ WebSocket على الـ Local Network
  void connect(int conversationId, String token) {
    // تكوين رابط WebSocket مع التوكن كـ query parameter
    final url = Uri.parse(
        "ws://192.168.42.157:8000/ws/chat/$conversationId/?token=$token");

    print('🌐 Connecting to WebSocket: $url');

    try {
      _channel = IOWebSocketChannel.connect(url);
      print('✅ Connected to WebSocket');
    } catch (e) {
      print('❌ WebSocket connection error: $e');
    }
  }

  /// إرسال رسالة
  void sendMessage(String msg, String sender) {
    if (_channel == null) {
      print('❌ WebSocket not connected');
      return;
    }

    final jsonMsg = '{"message": "$msg", "sender": "$sender"}';
    _channel!.sink.add(jsonMsg);
    print('📤 Sent message: $jsonMsg');
  }

  /// استقبال الرسائل
  Stream get stream {
    if (_channel == null) {
      throw Exception('WebSocket not connected');
    }
    return _channel!.stream;
  }

  /// قطع الاتصال
  void disconnect() {
    if (_channel != null) {
      _channel!.sink.close();
      _channel = null;
      print('🔌 WebSocket disconnected');
    } else {
      print('⚠️ WebSocket already disconnected');
    }
  }
}


// import 'package:web_socket_channel/web_socket_channel.dart';
// import 'package:web_socket_channel/io.dart';
// import 'package:pet_care_final1/constants/api_constants.dart';

// class ChatSocketService {
//   WebSocketChannel? _channel;

//   /// الاتصال بالـ WebSocket
//   void connect(int conversationId, String token) {
//     // تحويل البروتوكول
//     final uri = Uri.parse(ApiConstants.baseUrl);
//     final scheme = uri.scheme == 'https' ? 'wss' : 'ws';
//     final baseUrl = '${scheme}://${uri.host}:${uri.port}';

//     // طباعة الـ debug لكل خطوة
//     print('🌐 Base URL: ${ApiConstants.baseUrl}');
//     print('🌐 Scheme: $scheme');
//     print('🌐 Host: ${uri.host}');
//     print('🌐 Port: ${uri.port}');
    
//     // تكوين رابط WebSocket مع التوكن كـ query parameter
//     final url = Uri.parse("$baseUrl/ws/chat/$conversationId/?token=$token");
//     print('🌐 Full WebSocket URL: $url');

//     // الاتصال
//     _channel = IOWebSocketChannel.connect(url);
//     print('✅ Connected to WebSocket');
//   }

//   /// إرسال رسالة
//   void sendMessage(String msg, String sender) {
//     if (_channel == null) {
//       print('❌ WebSocket not connected');
//       return;
//     }

//     final jsonMsg = '{"message": "$msg", "sender": "$sender"}';
//     _channel!.sink.add(jsonMsg);
//     print('📤 Sent message: $jsonMsg');
//   }

//   /// استقبال الرسائل
//   Stream get stream {
//     if (_channel == null) {
//       throw Exception('WebSocket not connected');
//     }
//     return _channel!.stream;
//   }

//   /// قطع الاتصال
//   void disconnect() {
//     _channel?.sink.close();
//     _channel = null;
//     print('🔌 WebSocket disconnected');
//   }
// }
