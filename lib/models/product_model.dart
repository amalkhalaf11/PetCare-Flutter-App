import 'package:pet_care_final1/core/constants.dart';

class ProductModel {
  final String id;
  final String name;
  final int price;
  final String category;
  final String type;
  final String details;
  final bool shipping;
  final String productPhoto;
  final String storeName;
  final String location;
  final String logo;
  final String? ownerCountry;

  ProductModel({
    required this.id,
    required this.name,
    required this.price,
    required this.category,
    required this.type,
    required this.details,
    required this.shipping,
    required this.productPhoto,
    required this.storeName,
    required this.location,
    required this.logo,
    this.ownerCountry,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: '0',
      name: json['name'] ?? '',
      price: json['price'] ?? 0,
      category: json['category'] ?? '',
      type: json['type'] ?? '',
      details: json['details'] ?? '',
      shipping: json['shipping'] ?? false,
      productPhoto: fullUrl(json['product_photo'] ?? ''), // ✅ رابط كامل
      location: json['location'] ?? '',
      logo: fullUrl(json['logo'] ?? ''),                   // ✅ رابط كامل
      storeName: json['store_name'] ?? '',
      ownerCountry: json['ownerCountry'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'price': price,
      'category': category,
      'type': type,
      'details': details,
      'shipping': shipping,
      'product_photo': productPhoto,
      'store_name': storeName,
      'location': location,
      'logo': logo,
      if (ownerCountry != null) 'ownerCountry': ownerCountry,
    };
  }
}







// class ProductModel {
//   final String id;
//   final String name;
//   final int price;
//   final String category;
//   final String type;
//   final String details;
//   final bool shipping;
//   final String productPhoto;
//   final String storeName;
//   final String location;
//   final String logo;
//   final String? ownerCountry;


//   ProductModel({
//     required this.id,
//     required this.name,
//     required this.price,
//     required this.category,
//     required this.type,
//     required this.details,
//     required this.shipping,
//     required this.productPhoto,
//     required this.storeName,
//     required this.location,
//     required this.logo,
//     this.ownerCountry, 
//   });

//   factory ProductModel.fromJson(Map<String, dynamic> json) {
//     return ProductModel(
//       id: '0' ,
//       name: json['name'] ?? '',
//       price: json['price'] ?? 0,
//       category: json['category'] ?? '',
//       type: json['type'] ?? '',
//       details: json['details'] ?? '',
//       shipping: json['shipping'] ?? false,
//       productPhoto: json['product_photo'] ?? '',
//       location: json['location'] ?? '',
//       logo: json['logo'] ?? '',
//       storeName: json['store_name'] ?? '',
//       ownerCountry: json['ownerCountry'], 
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'id': id,
//       'name': name,
//       'price': price,
//       'category': category,
//       'type': type,
//       'details': details,
//       'shipping': shipping,
//       'product_photo': productPhoto,
//       'store_name': storeName,
//       'location': location,
//       'logo': logo,
//       if (ownerCountry != null) 'ownerCountry': ownerCountry, 
//     };
//   }
// }
