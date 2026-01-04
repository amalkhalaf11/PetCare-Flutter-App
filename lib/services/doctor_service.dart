//
//
//
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:pet_care_final1/Link_files/token_manager.dart';
import 'package:pet_care_final1/constants/api_constants.dart';
import 'package:pet_care_final1/core/utils/api_helper.dart';
import 'package:pet_care_final1/models/doctor.dart';
import 'package:pet_care_final1/models/doctor_post.dart';
import 'package:pet_care_final1/models/requests/doctor/add_doctor_post_request.dart';
import 'package:pet_care_final1/models/requests/doctor/join_as_doctor_request.dart';

class DoctorService {
  ///
  static Future<bool> joinAsDoctor(JoinAsDoctorRequest request) async {
    try {
      //
      final response = await ApiHelper().post(
        ApiConstants.joinAsDoctor,
        body: request.toJson(),
        needAuth: true,
      );
      if (response.statusCode == 201) {
        return true;
      }
      return false;
    } catch (e) {
      rethrow;
    }
  }

  ///
  static Future<void> addPost(AddDoctorPostRequest request) async {
    try {
      final response = await ApiHelper().post(
        ApiConstants.doctorAddPost,
        body: request.toJson(),
        needAuth: true,
      );

      if (response.statusCode >= 200 && response.statusCode < 300) {
        return;
      } else {
        final msg = jsonDecode(response.body)['message'] ?? "Error";
        throw msg;
      }
    } catch (e) {
      rethrow;
    }
  }

  ///
  static Future<List<DoctorPost>> getPosts() async {
    try {
      final response = await ApiHelper().get(
        ApiConstants.doctorGetPosts,
        needAuth: true,
      );
      if (response.statusCode >= 200 && response.statusCode < 300) {
        final List<dynamic> data = jsonDecode(response.body)['posts'];
        return data
            .map((doctorPost) => DoctorPost.fromJson(doctorPost))
            .toList();
      } else {
        final msg = jsonDecode(response.body)['message'] ?? "Error";
        throw msg;
      }
    } catch (e) {
      rethrow;
    }
  }

  ///
  static Future<void> updateCertificateImage(
    File? certificateImage,
    int userId,
  ) async {
    try {
      final response = await ApiHelper().put(
        ApiConstants.updateCertificate.replaceFirst(
          "{user_id}",
          userId.toString(),
        ),
        needAuth: true,
        imageName: "certificate_image",
        imageFile: certificateImage,
      );
      if (response.statusCode >= 200 && response.statusCode < 300) {
        return;
      } else {
        final msg = jsonDecode(response.body)['message'] ?? "Error";
        throw msg;
      }
    } catch (e) {
      rethrow;
    }
  }

  static Future<List<Doctor>> fetchDoctors() async {
    final url = Uri.parse("${ApiConstants.baseUrl}/doctor/get_doctors");

    // جلب التوكن من التخزين
    final token = await TokenManager.getToken();

    final response = await http.get(
      url,
      headers: {
        "Authorization": "Bearer $token",
        "Content-Type": "application/json",
      },
    );

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((e) => Doctor.fromJson(e)).toList();
    } else {
      throw Exception("فشل تحميل الأطباء: ${response.statusCode}");
    }
  }
}
