//
//
//
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:pet_care_final1/constants/api_constants.dart';
import 'package:pet_care_final1/core/utils/api_helper.dart';
import 'package:pet_care_final1/models/responses/home_page_content_response.dart';

class HomePageService {
  Future<HomePageContentResponse> getHomePageContent() async {
    try {
      //
      final http.Response response = await ApiHelper().get(
        ApiConstants.homePageContent,
        needAuth: false,
      );
      //
      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        return HomePageContentResponse.fromJson(data);
      } else {
        throw Exception('Failed to load home content: ${response.statusCode}');
      }
    } catch (e) {
      rethrow;
    }
  }
}
