import 'dart:convert';
import 'dart:io';
import 'package:pet_care_final1/constants/api_constants.dart';
import 'package:pet_care_final1/core/utils/api_helper.dart';
import 'package:pet_care_final1/models/requests/store/create_store_request.dart';
import 'package:pet_care_final1/models/store.dart';
import 'package:shared_preferences/shared_preferences.dart';

class StoreService {
  static const String _hasStoreKey = 'has_store';
  static const String _storeUserKey = 'storeUserId';
  static const String _storeNameKey = 'storeName';
  static const String _storeLogoKey = 'storeLogo';

  static Future<bool> getHasStore() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_hasStoreKey) ?? false;
  }

  static Future<void> setHasStore(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_hasStoreKey, value);
  }

  static Future<void> saveStoreData(String name, String logoPath) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_storeNameKey, name);
    await prefs.setString(_storeLogoKey, logoPath);
    await prefs.setString(_storeUserKey, name);
  }

  static Future<String> getStoreUserId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_storeUserKey) ?? '';
  }

  static Future<String?> getStoreName() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_storeNameKey);
  }

  static Future<String?> getStoreLogo() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_storeLogoKey);
  }

  static Future<void> clearStoreData() async {
    final pref = await SharedPreferences.getInstance() ;
    await pref.remove("store_id") ;
    await pref.setBool("has_store", false) ;
  }

  ///====================================
  ///        API Store Services
  ///====================================
  ///
  static Future<Store> createStore(CreateStoreRequest request) async {
    try {
      //
      final response = await ApiHelper().post(ApiConstants.createStore,
          body: request.toJson(), needAuth: true);
      //
      final Map<String, dynamic> data = jsonDecode(response.body);
      //
      return Store.fromJson(data);
    } catch (e) {
      rethrow;
    }
  }

  ///
  static Future<Store> getStore({required int storeId}) async {
    try {
      //
      final response = await ApiHelper().get(
          ApiConstants.getStore.replaceFirst("{store_id}", storeId.toString()));
      //
      final Map<String, dynamic> data = jsonDecode(response.body);
      //
      return Store.fromJson(data);
    } catch (e) {
      rethrow;
    }
  }

  ///
  static Future<Store> updateStoreLogo(
      {required int storeId, required File logo}) async {
    try {
      //
      final response = await ApiHelper().put(
          ApiConstants.updateStoreLogo
              .replaceFirst("{store_id}", storeId.toString()),
          imageFile: logo,
          imageName: "logo",
          needAuth: true);
      //
      final Map<String, dynamic> data = jsonDecode(response.body);
      //
      return Store.fromJson(data);
    } catch (e) {
      rethrow;
    }
  }

  ///
  static Future<void> deleteStore({required int storeId}) async {
    try {
      //
      await ApiHelper().delete(
          ApiConstants.deleteStore
              .replaceFirst("{store_id}", storeId.toString()),
          needAuth: true);
    } catch (e) {
      rethrow;
    }
  }

  ///
  static Future<void> setStoreId(int storeId) async {
    final pref = await SharedPreferences.getInstance();
    pref.setInt("store_id", storeId);
  }

  ///
  static Future<int> get storeId async {
    final pref = await SharedPreferences.getInstance();
    return pref.getInt("store_id")!;
  }
}

//قبل الربط بالshared pref
// import 'package:shared_preferences/shared_preferences.dart';

// class StoreService {
//   static const String _hasStoreKey = 'hasStore';

//   static Future<bool> getHasStore() async {
//     final prefs = await SharedPreferences.getInstance();
//     return prefs.getBool(_hasStoreKey) ?? false;
//   }

//   static Future<void> setHasStore(bool value) async {
//     final prefs = await SharedPreferences.getInstance();
//     await prefs.setBool(_hasStoreKey, value);
//   }

//   static Future<void> saveStoreData(String name, String logoPath) async {
//   final prefs = await SharedPreferences.getInstance();
//   await prefs.setString('storeName', name);
//   await prefs.setString('storeLogo', logoPath);
// }

// }
