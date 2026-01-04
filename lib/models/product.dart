import 'package:pet_care_final1/core/constants.dart';

class Product {
  int? id;
  String? name;
  int? price;
  String? photo;
  String? category;
  String? details;
  String? logo;
  String? storeName;
  int? storeId;   
  bool? shipping;
  String? country;

  Product({
    this.id,
    this.name,
    this.price,
    this.photo,
    this.category,
    this.details,
    this.logo,
    this.storeName,
    this.storeId,  
    this.shipping,
    this.country,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      price: json['price'] ?? 0,
      photo: fullUrl(json['photo']),       // ✅ تعديل هنا
      category: json['category'] ?? '',
      details: json['details'] ?? '',
      logo: fullUrl(json['logo']),         // ✅ تعديل هنا
      country: json['country'] ?? '',
      storeName: json['store_name'] ?? '',   
      storeId: json['store_id'],             
      shipping: json['shipping'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'price': price,
      'photo': photo,
      'category': category,
      'details': details,
      'logo': logo,
      'store_name': storeName,   
      'store_id': storeId,       
      'shipping': shipping,
      'country': country,
    };
  }
}



// class Product {
//   int? id;
//   String? name;
//   int? price;
//   String? photo;
//   String? category;
//   String? details;
//   String? logo;
//   String? storeName;
//   int? storeId;   
//   bool? shipping;
//   String? country;

//   Product({
//     this.id,
//     this.name,
//     this.price,
//     this.photo,
//     this.category,
//     this.details,
//     this.logo,
//     this.storeName,
//     this.storeId,  
//     this.shipping,
//     this.country,
//   });

//   factory Product.fromJson(Map<String, dynamic> json) {
//     return Product(
//       id: json['id'] ?? 0,
//       name: json['name'] ?? '',
//       price: json['price'] ?? 0,
//       photo: json['photo'] ?? '',
//       category: json['category'] ?? '',
//       details: json['details'] ?? '',
//       logo: json['logo'] ?? '',
//       country: json['country'] ?? '',
//       storeName: json['store_name'] ?? '',   
//       storeId: json['store_id'],             
//       shipping: json['shipping'] ?? false,
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'id': id,
//       'name': name,
//       'price': price,
//       'photo': photo,
//       'category': category,
//       'details': details,
//       'logo': logo,
//       'store_name': storeName,   
//       'store_id': storeId,       
//       'shipping': shipping,
//       'country': country,
//     };
//   }
// }




// //
// //
// //
// class Product {
//   ///
//   int? id;

//   String? name;

//   int? price;

//   String? photo;

//   String? category;

//   String? details;

//   String? logo;

//   String? storeName;

//   bool? shipping;

//   String? country;

//   ///
//   Product({
//     this.id,
//     this.name,
//     this.price,
//     this.photo,
//     this.category,
//     this.details,
//     this.logo,
//     this.storeName,
//     this.shipping,
//     this.country,
//   });

//   ///
//   factory Product.fromJson(Map<String, dynamic> json) {
//     return Product(
//       id: json['id'] ?? 0,
//       name: json['name'] ?? '',
//       price: json['price'] ?? 0,
//       photo: json['photo'] ?? '',
//       category: json['category'] ?? '',
//       details: json['details'] ?? '',
//       logo: json['logo'] ?? '',
//       country: json['country '] ?? '',
//       storeName: json['storeName'] ?? '',
//       shipping: json['shipping'] ?? false,
//     );
//   }

//   ///
//   Map<String, dynamic> toJson() {
//     return {
//       'id': id,
//       'name': name,
//       'price': price,
//       'photo': photo,
//       'category': category,
//       'details': details,
//       'logo': logo,
//       'storeName': storeName,
//       'shipping': shipping,
//     };
//   }
// }
