//
//
//

import 'dart:convert';
import 'dart:io';
import 'package:pet_care_final1/constants/api_constants.dart';
import 'package:pet_care_final1/core/utils/api_helper.dart';
import 'package:pet_care_final1/models/user.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserService {
  ///
  static Future<User> getUserInfo(int userId) async {
    try {
      //
      final response = await ApiHelper().get(
          ApiConstants.getAccount.replaceFirst("{user_id}", userId.toString()));
      if (response.statusCode >= 200 && response.statusCode < 300) {
        //
        final Map<String, dynamic> data = jsonDecode(response.body);
        return User.fromJson(data);
      } else {
        final msg = jsonDecode(response.body)['message'] ?? "Server Error";
        throw msg;
      }
    } catch (e) {
      rethrow;
    }
  }

  ///
  static Future<User> updateUserPhoto(File image, int userId) async {
    try {
      //
      final response = await ApiHelper().put(
          ApiConstants.updateUserPhoto
              .replaceFirst("{user_id}", userId.toString()),
          imageName: "user_photo",
          needAuth: true,
          imageFile: image);
      if (response.statusCode >= 200 && response.statusCode < 300) {
        //
        final Map<String, dynamic> data = jsonDecode(response.body);
        return User.fromJson(data);
      } else {
        final msg = jsonDecode(response.body)['message'] ?? "Server Error";
        throw msg;
      }
    } catch (e) {
      rethrow;
    }
  }

  ///=================================================
  ///             Storage User Services
  ///=================================================
  ///
  static Future<void> storeUserInfo(
      String userName, int userId, bool hasStore, int? storeId) async {
    final pref = await SharedPreferences.getInstance();
    await pref.setBool("has_store", hasStore);
    await pref.setInt("user_id", userId);
    await pref.setString("user_name", userName);
    if (storeId != null) {
      await pref.setInt("store_id", storeId);
    }
  }

  static Future<void> setUserId(int userId) async {
    final pref = await SharedPreferences.getInstance();
    await pref.setInt("user_id", userId);
  }

  ///
  static Future<bool> get hasStore async {
    final pref = await SharedPreferences.getInstance();
    return pref.getBool("has_store") ?? false;
  }

  ///
  static Future<int> get userId async {
    final pref = await SharedPreferences.getInstance();
    return pref.getInt("user_id") ?? 0;
  }

  ///
  static Future<String> get userName async {
    final pref = await SharedPreferences.getInstance();
    return pref.getString("user_name") ?? '';
  }

  ///
  static Future<void> clearUserData() async {
    final pref = await SharedPreferences.getInstance();
    await pref.remove("user_id");
    await pref.remove("user_name");
    await pref.remove("has_store");
    await pref.remove("store_id");
  }
}
