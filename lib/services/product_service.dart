//
//
//

import 'dart:convert';
import 'dart:io';
import 'package:pet_care_final1/constants/api_constants.dart';
import 'package:pet_care_final1/core/utils/api_helper.dart';
import 'package:pet_care_final1/models/product.dart';
import 'package:pet_care_final1/models/requests/product/add_product_request.dart';
import 'package:pet_care_final1/models/requests/product/filter_products_request.dart';
import 'package:pet_care_final1/models/requests/product/search_products_request.dart';

class ProductService {
  ///
  static Future<List<Product>> getAllProducts() async {
    try {
      //
      final response = await ApiHelper().get(ApiConstants.getAllProducts);
      if (response.statusCode >= 200 && response.statusCode < 300) {
        //
        final List<dynamic> data = jsonDecode(response.body);

        // ✅ هنا نطبع كل رابط صورة
        for (var item in data) {
          print("Pet Photo URL: ${item['photo']}");
        }
        //
        return data.map((json) => Product.fromJson(json)).toList();
      } else {
        throw Exception("${response.statusCode} : ${response.body}");
      }
    } catch (e) {
      rethrow;
    }
  }

  ///
  static Future<Product> addProduct(AddProductRequest request) async {
    try {
      //
      final response = await ApiHelper().post(
        ApiConstants.addProduct,
        body: request.toJson(),
        needAuth: true,
      );
      if (response.statusCode >= 200 && response.statusCode < 300) {
        //
        final Map<String, dynamic> data = jsonDecode(response.body);
        return Product.fromJson(data);
      } else {
        throw Exception("${response.statusCode} : ${response.body}");
      }
    } catch (e) {
      rethrow;
    }
  }

  ///
  static Future<Product> getProduct({required int productId}) async {
    try {
      //
      final response = await ApiHelper().get(
        ApiConstants.getProduct.replaceFirst(
          "{product_id}",
          productId.toString(),
        ),
      );
      if (response.statusCode >= 200 && response.statusCode < 300) {
        //
        final Map<String, dynamic> data = jsonDecode(response.body);

        // ✅ اطبع رابط الصورة
        print("Product Photo URL: ${data['photo']}");
        //
        return Product.fromJson(data);
      } else {
        throw Exception("${response.statusCode} : ${response.body}");
      }
    } catch (e) {
      rethrow;
    }
  }

  ///
  static Future<List<Product>> filterProducts(
    FilterProductsRequest request,
  ) async {
    try {
      //
      final response = await ApiHelper().post(
        ApiConstants.filterProducts,
        body: request.toJson(),
      );
      if (response.statusCode >= 200 && response.statusCode < 300) {
        //
        final List<dynamic> data = jsonDecode(response.body);
        //
        return data.map((json) => Product.fromJson(json)).toList();
      } else {
        throw Exception("${response.statusCode} : ${response.body}");
      }
    } catch (e) {
      rethrow;
    }
  }

  ///
  static Future<List<Product>> searchProducts(
    SearchProductsRequest request,
  ) async {
    try {
      //
      final response = await ApiHelper().post(
        ApiConstants.searchProduct,
        body: request.toJson(),
      );
      if (response.statusCode >= 200 && response.statusCode < 300) {
        //
        final List<dynamic> data = jsonDecode(response.body);
        //
        return data.map((json) => Product.fromJson(json)).toList();
      } else {
        throw Exception("${response.statusCode} : ${response.body}");
      }
    } catch (e) {
      rethrow;
    }
  }

  ///
  static Future<Product> updateProductPhoto({
    required int productId,
    required File productPhoto,
  }) async {
    try {
      //
      final response = await ApiHelper().put(
        ApiConstants.updateProductPhoto.replaceFirst(
          "{product_id}",
          productId.toString(),
        ),
        imageFile: productPhoto,
        imageName: "photo",
        needAuth: true,
      );
      if (response.statusCode >= 200 && response.statusCode < 300) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        return Product.fromJson(data);
      } else {
        throw Exception("${response.statusCode} : ${response.body}");
      }
    } catch (e) {
      rethrow;
    }
  }

  ///
  static Future<void> deleteProduct({required int productId}) async {
    try {
      //
      final response = await ApiHelper().delete(
        ApiConstants.deleteProduct.replaceFirst(
          "{product_id}",
          productId.toString(),
        ),
        needAuth: true,
      );
      if (response.statusCode >= 200 && response.statusCode < 300) {
        return;
      } else {
        throw Exception("${response.statusCode} : ${response.body}");
      }
    } catch (e) {
      rethrow;
    }
  }
}
