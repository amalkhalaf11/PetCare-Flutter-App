import 'package:pet_care_final1/core/constants.dart';

class ProductDetailsModel {
  final String name;
  final int price;
  final String category;
  final String details;
  final bool shipping;
  final String productPhoto;
  final String storeName;
  final String location;
  final String logo;

  ProductDetailsModel({
    required this.name,
    required this.price,
    required this.category,
    required this.details,
    required this.shipping,
    required this.productPhoto,
    required this.storeName,
    required this.location,
    required this.logo,
  });

  factory ProductDetailsModel.fromJson(Map<String, dynamic> json) {
    return ProductDetailsModel(
      name: json['name'],
      price: json['price'],
      category: json['category'],
      details: json['details'],
      shipping: json['shipping'],
      productPhoto: fullUrl(json['photo']), // ✅ رابط كامل
      storeName: json['store_name'],
      location: json['location'],
      logo: fullUrl(json['logo']),         // ✅ رابط كامل
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'price': price,
      'category': category,
      'details': details,
      'shipping': shipping,
      'photo': productPhoto,
      'store_name': storeName,
      'location': location,
      'logo': logo,
    };
  }
}





// class ProductDetailsModel {
//   final String name;

//   final int price;

//   final String category;

//   final String details;

//   final bool shipping;

//   final String productPhoto;

//   final String storeName;

//   final String location;

//   final String logo;

//   ProductDetailsModel({
//     required this.name,

//     required this.price,

//     required this.category,

//     required this.details,

//     required this.shipping,

//     required this.productPhoto,

//     required this.storeName,

//     required this.location,

//     required this.logo,
//   });

//   factory ProductDetailsModel.fromJson(Map<String, dynamic> json) {
//     return ProductDetailsModel(
//       name: json['name'],

//       price: json['price'],

//       category: json['category'],

//       details: json['details'],

//       shipping: json['shipping'],

//       productPhoto: json['photo'],

//       storeName: json['store_name'],

//       location: json['location'],

//       logo: json['logo'],
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'name': name,

//       'price': price,

//       'category': category,

//       'details': details,

//       'shipping': shipping,

//       'photo': productPhoto,

//       'store_name': storeName,

//       'location': location,

//       'logo': logo,
//     };
//   }
// }
