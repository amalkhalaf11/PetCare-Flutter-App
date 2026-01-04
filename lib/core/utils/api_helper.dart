import 'dart:convert';
import 'dart:io';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:pet_care_final1/Link_files/token_manager.dart';
import 'package:pet_care_final1/constants/api_constants.dart';
import 'package:pet_care_final1/services/user_service.dart';
import 'package:pet_care_final1/views/feature/login/presentation/login_wedget_view.dart';

class ApiHelper {
  /// Apply Singleton
  static final ApiHelper _instance = ApiHelper._internal();

  factory ApiHelper() {
    return _instance;
  }

  ApiHelper._internal();

  static const String _baseUrl = ApiConstants.baseUrl;

  /// Get current access token
  Future<String> _getToken() async {
    final token = await TokenManager.getToken();
    if (token == null) {
      throw UnimplementedError('_getToken must be implemented');
    }
    return token;
  }

  Future<Map<String, String>> _buildHeaders(bool needAuth) async {
    final headers = <String, String>{
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };

    if (needAuth) {
      final token = await _getToken();
      headers['Authorization'] = 'Bearer $token';
    }

    return headers;
  }

  /// Refresh token
  Future<bool> _refreshToken() async {
    try {
      final refreshToken = await TokenManager.getRefreshToken();
      if (refreshToken == null) return false;

      final url = Uri.parse(ApiConstants.refreshToken);
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'refresh': refreshToken}),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final newAccessToken = data['access'];
        final newRefreshToken = data['refresh'];
        await TokenManager.saveToken(newAccessToken);
        await TokenManager.saveRefreshToken(newRefreshToken);
        return true;
      } else {
        await TokenManager.clearAllTokens();
        await UserService.clearUserData();
        _navigateToLogin();
        return false;
      }
    } catch (e) {
      await TokenManager.clearAllTokens();
      await UserService.clearUserData();
      _navigateToLogin();
      return false;
    }
  }

  /// Redirect to login
  void _navigateToLogin() {
    Get.offAll(() => LoginScreen());
  }

  /// Retry mechanism
  Future<http.Response> _retryRequest(
    Future<http.Response> Function() requestFn,
  ) async {
    final response = await requestFn();
    if (response.statusCode == 401) {
      final refreshed = await _refreshToken();
      if (refreshed) {
        /// Try to refresh token once
        return await requestFn();
      }
    }
    return response;
  }

  /// GET
  Future<http.Response> get(String endpoint, {bool needAuth = false}) async {
    return _retryRequest(() async {
      final url = Uri.parse('$_baseUrl$endpoint');
      final headers = await _buildHeaders(needAuth);
      return http.get(url, headers: headers);
    });
  }

  /// POST
  Future<http.Response> post(
    String endpoint, {
    Map<String, dynamic>? body,
    File? imageFile,
    String? imageName,
    bool needAuth = false,
  }) async {
    return _retryRequest(() async {
      final url = Uri.parse('$_baseUrl$endpoint');
      final headers = await _buildHeaders(needAuth);

      if (imageFile != null) {
        final request =
            http.MultipartRequest('POST', url)
              ..headers.addAll(headers)
              ..files.add(
                await http.MultipartFile.fromPath(imageName!, imageFile.path),
              );

        if (body != null) {
          request.fields.addAll(
            body.map((key, value) => MapEntry(key, value.toString())),
          );
        }

        final streamedResponse = await request.send();
        return http.Response.fromStream(streamedResponse);
      } else {
        return http.post(url, headers: headers, body: jsonEncode(body));
      }
    });
  }

  // Future<http.Response> postAsFormData(
  //   String endpoint, {
  //   Map<String, dynamic>? body,
  //   bool needAuth = false,
  // }) async {
  //   return _retryRequest(() async {
  //     final url = Uri.parse('$_baseUrl$endpoint');

  //     // بناء الترويسات بدون 'Content-Type'
  //     final headers = await _buildHeaders(needAuth);
  //     headers.remove('Content-Type');

  //     // إنشاء وإرسال الطلب من نوع MultipartRequest
  //     final request = http.MultipartRequest('POST', url)
  //       ..headers.addAll(headers);

  //     // إضافة حقول الـ body
  //     if (body != null) {
  //       // إزالة أي قيم فارغة (null) من الخريطة قبل إرسالها
  //       final validBody = Map<String, String>.fromEntries(
  //         body.entries
  //             .where((entry) => entry.value != null)
  //             .map((entry) => MapEntry(entry.key, entry.value.toString())),
  //       );
  //       request.fields.addAll(validBody);
  //     }

  //     final streamedResponse = await request.send();
  //     return http.Response.fromStream(streamedResponse);
  //   });
  // }

  
Future<http.Response> postAsFormData(
    String endpoint, {
    Map<String, dynamic>? body,
    bool needAuth = false,
  } ) async {
    return _retryRequest(() async {
      final url = Uri.parse('$_baseUrl$endpoint');

      final headers = await _buildHeaders(needAuth);
      headers.remove('Content-Type');

      final request = http.MultipartRequest('POST', url )
        ..headers.addAll(headers);

      if (body != null) {
        // هذا الكود البسيط هو الأصح: يرسل كل شيء كما هو، والخادم يتعامل معه
        final validBody = Map<String, String>.fromEntries(
          body.entries
              // نحذف فقط الحقول التي قيمتها null
              .where((entry) => entry.value != null)
              .map((entry) => MapEntry(entry.key, entry.value.toString())),
        );
        request.fields.addAll(validBody);
      }

      final streamedResponse = await request.send();
      return http.Response.fromStream(streamedResponse );
    });
  }

  /// PUT
  Future<http.Response> put(
    String endpoint, {
    Map<String, dynamic>? body,
    File? imageFile,
    String? imageName,
    bool needAuth = false,
  }) async {
    return _retryRequest(() async {
      final url = Uri.parse('$_baseUrl$endpoint');
      final headers = await _buildHeaders(needAuth);

      if (imageFile != null) {
        final request =
            http.MultipartRequest('PUT', url)
              ..headers.addAll(headers)
              ..files.add(
                await http.MultipartFile.fromPath(imageName!, imageFile.path),
              );

        if (body != null) {
          request.fields.addAll(
            body.map((key, value) => MapEntry(key, value.toString())),
          );
        }

        final streamedResponse = await request.send();
        return http.Response.fromStream(streamedResponse);
      } else {
        return http.put(url, headers: headers, body: jsonEncode(body));
      }
    });
  }

  /// DELETE
  Future<http.Response> delete(
    String endpoint, {
    Map<String, dynamic>? body,
    bool needAuth = false,
  }) async {
    return _retryRequest(() async {
      final url = Uri.parse('$_baseUrl$endpoint');
      final headers = await _buildHeaders(needAuth);
      return http.delete(
        url,
        headers: headers,
        body: body != null ? jsonEncode(body) : null,
      );
    });
  }
}
