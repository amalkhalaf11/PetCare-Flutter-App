//
//
//
class FilterProductsRequest {
  ///
  String? category;

  String? country;

  int? price;

  ///
  FilterProductsRequest({
    this.category,
    this.country,
    this.price,
  });

  ///
  Map<String, dynamic> toJson() {
    return {
      'category': category?.toLowerCase(),
      'country': country?.toLowerCase(),
      'price': price,
    };
  }
}
