//
//
//
class SearchPostsRequest {
  ///
  String text;

  ///
  SearchPostsRequest({required this.text});

  ///
  Map<String, dynamic> toJson() {
    return {'text': text};
  }
}
