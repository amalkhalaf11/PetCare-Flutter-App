//
//
//
import 'dart:convert';
import 'package:pet_care_final1/constants/api_constants.dart';
import 'package:pet_care_final1/core/utils/api_helper.dart';
import 'package:pet_care_final1/models/post.dart';
import 'package:pet_care_final1/models/requests/post/add_post_request.dart';
import 'package:pet_care_final1/models/requests/post/filter_posts_request.dart';
import 'package:pet_care_final1/models/requests/post/search_posts_request.dart';

class PostService {
  ///
  static Future<Post> addPost({
    required int petId,
    required String type,
    required AddPostRequest request,
  }) async {
    try {
      //
      final response = await ApiHelper().post(
          ApiConstants.addPost
              .replaceFirst("{post_type}", type)
              .replaceFirst("{pet_id}", petId.toString()),
          body: request.toJson(),
          needAuth: true);
      if (response.statusCode >= 200 && response.statusCode < 300) {
        //
        final Map<String, dynamic> data = jsonDecode(response.body);
        //
        return Post.fromJson(data);
      } else {
        final msg = jsonDecode(response.body)['message'] ?? "Error";
        throw msg;
      }
    } catch (e) {
      rethrow;
    }
  }

  ///
  static Future<Post> getPost({
    required int postId,
    required String type,
  }) async {
    try {
      //
      final response = await ApiHelper().get(ApiConstants.getPost
          .replaceFirst("{post_type}", type)
          .replaceFirst("{post_id}", postId.toString()));
      //
      if (response.statusCode >= 200 && response.statusCode < 300) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        //
        return Post.fromJson(data);
      } else {
        final msg = jsonDecode(response.body)['message'] ?? "Error";
        throw msg;
      }
    } catch (e) {
      rethrow;
    }
  }

  ///
  static Future<List<Post>> getAllPosts({required String type}) async {
    try {
      //
      final response = await ApiHelper()
          .get(ApiConstants.getAllPosts.replaceFirst("{post_type}", type));
      //
      if (response.statusCode >= 200 && response.statusCode < 300) {
        final List<dynamic> data = jsonDecode(response.body);
        //
        return data.map((post) => Post.fromJson(post)).toList();
      } else {
        final msg = jsonDecode(response.body)['message'] ?? "Error";
        throw msg;
      }
    } catch (e) {
      rethrow;
    }
  }

  ///
  static Future<void> deletePost(
      {required int postId, required String type}) async {
    try {
      //
      await ApiHelper().delete(
          ApiConstants.deletePost
              .replaceFirst("{type_id}", type)
              .replaceFirst("{post_id}", postId.toString()),
          needAuth: true);
    } catch (e) {
      rethrow;
    }
  }

  ///
  ///
  static Future<List<Post>> filterPosts(FilteredPostsRequest request,
      {required String type}) async {
    try {
      //
      final response = await ApiHelper().postAsFormData(
        ApiConstants.filterPosts.replaceFirst("{post_type}", type),
        body: request.toJson(),
      );

      // 🔎 Debug prints
      print("filterPosts statusCode: ${response.statusCode}");
      print("filterPosts body: ${response.body}");

      //
      if (response.statusCode >= 200 && response.statusCode < 300) {
        final List<dynamic> data = jsonDecode(response.body);
        return data.map((json) => Post.fromJson(json)).toList();
      } else {
        final msg = jsonDecode(response.body)['message'] ?? "Error";
        throw msg;
      }
    } catch (e) {
      print("filterPosts error: $e"); // 🔎 حتى لو وقع الخطأ يبين معك
      rethrow;
    }
  }


  ///
  static Future<List<Post>> searchPosts(SearchPostsRequest request,
      {required String type}) async {
    try {
      //
      final response = await ApiHelper().postAsFormData(
          ApiConstants.searchPosts.replaceFirst("{post_type}", type),
          body: request.toJson());
      //
      if (response.statusCode >= 200 && response.statusCode < 300) {
        final List<dynamic> data = jsonDecode(response.body);
        //
        return data.map((json) => Post.fromJson(json)).toList();
      } else {
        final msg = jsonDecode(response.body)['message'] ?? "Error";
        throw msg;
      }
    } catch (e) {
      rethrow;
    }
  }
}
