import 'package:pet_care_final1/core/constants.dart';
import 'package:pet_care_final1/models/product.dart';

class Store {
  final int? id;
  final String? storeName;
  final String? logo;
  final List<Product>? products;

  Store({
    required this.id,
    required this.storeName,
    this.logo,
    required this.products,
  });

  factory Store.fromJson(Map<String, dynamic> json) {
    return Store(
      id: json['id'],
      storeName: json['store_name'],
      logo: fullUrl(json['logo']), // ✅ رابط كامل
      products: json['products'] != null
          ? (json['products'] as List)
              .map((product) => Product.fromJson(product))
              .toList()
          : [],
    );
  }
}






// //
// //
// //
// import 'package:pet_care_final1/models/product.dart';

// class Store {
//   ///
//   final int? id;
//   final String? storeName;
//   final String? logo;
//   final List<Product>? products;

//   ///
//   Store({
//     required this.id,
//     required this.storeName,
//     this.logo,
//     required this.products,
//   });

//   ///
//   factory Store.fromJson(Map<String, dynamic> json) {
//     return Store(
//       id: json['id'],
//       storeName: json['store_name'],
//       logo: json['logo'],
//       products: json['products']!= null ?  (json['products'] as List)
//           .map((product) => Product.fromJson(product))
//           .toList() : [],
//     );
//   }
// }
