//
//
//
import 'dart:convert';

import 'package:pet_care_final1/constants/api_constants.dart';
import 'package:pet_care_final1/core/utils/api_helper.dart';
import 'package:pet_care_final1/models/pet.dart';

class PetService {
  ///
  static Future<List<Pet>> getUserPets() async {
    try {
      //
      final response =
          await ApiHelper().get(ApiConstants.getUserPets, needAuth: true);
      //
      if (response.statusCode >= 200 && response.statusCode < 300) {
        final List<dynamic> data = jsonDecode(response.body);

         // ✅ هنا نطبع كل رابط صورة
      for (var item in data) {
        print("Pet Photo URL: ${item['photo']}");
      }
        //
        return data.map((json) => Pet.fromJson(json)).toList();
      } else {
        final msg = jsonDecode(response.body)['message'] ?? "Error";
        throw msg;
      }
    } catch (e) {
      rethrow;
    }
  }

  /// Add more...
}
