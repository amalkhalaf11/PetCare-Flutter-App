import 'package:pet_care_final1/core/constants.dart';
import 'package:pet_care_final1/models/product_model.dart';

class StoreModel {
  final int id;
  final String storeName;
  final String location;
  final String logo;
  final List<ProductModel> products;
  final String user;

  StoreModel({
    required this.id,
    required this.storeName,
    required this.location,
    required this.logo,
    required this.products,
    required this.user,
  });

  factory StoreModel.fromJson(Map<String, dynamic> json) {
    return StoreModel(
      id: json['id'],
      storeName: json['store_name'],
      location: json['location'],
      logo: fullUrl(json['logo']), // ✅ رابط كامل
      products: (json['products'] as List)
          .map((product) => ProductModel.fromJson(product))
          .toList(),
      user: json['user'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'store_name': storeName,
      'location': location,
      'logo': logo,
      'products': products.map((product) => product.toJson()).toList(),
      'user': user,
    };
  }
}






// import 'package:pet_care_final1/models/product_model.dart';

// class StoreModel {
//   final int id;
//   final String storeName;
//   final String location;
//   final String logo;
//   final List<ProductModel> products;
//   final String user; 

//   StoreModel({
//     required this.id,
//     required this.storeName,
//     required this.location,
//     required this.logo,
//     required this.products,
//     required this.user,   
//   });

//   factory StoreModel.fromJson(Map<String, dynamic> json) {
//     return StoreModel(
//       id: json['id'],
//       storeName: json['store_name'],
//       location: json['location'],
//       logo: json['logo'],
//       products: (json['products'] as List)
//           .map((product) => ProductModel.fromJson(product))
//           .toList(),
//       user: json['user'],  
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'id': id,
//       'store_name': storeName,
//       'location': location,
//       'logo': logo,
//       'products': products.map((product) => product.toJson()).toList(),
//       'user': user,   
//     };
//   }
// }
