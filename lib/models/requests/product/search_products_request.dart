//
//
//
class SearchProductsRequest {
  ///
  String text;

  ///
  SearchProductsRequest({required this.text});

  ///
  Map<String, dynamic> toJson() {
    return {'text': text};
  }
}
