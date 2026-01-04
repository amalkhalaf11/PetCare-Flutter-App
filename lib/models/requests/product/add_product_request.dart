//
//
//
import 'dart:io';

class AddProductRequest {
  ///
  String? name;
  int? price;
  String? type;

  String? category;
  String? details;
  File? photo;
  String? shipping;

  ///
  AddProductRequest({
    this.name,
    this.price,
    this.category,
    this.type,
    this.details,
    this.photo,
    this.shipping,
  });

  ///
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'category': category,
      'price': price,
      'type': type,
      'details': details,
      'shipping': shipping,
    };
  }
}
