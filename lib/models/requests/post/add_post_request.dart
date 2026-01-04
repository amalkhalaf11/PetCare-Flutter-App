//
//
//
class AddPostRequest {
  ///
  final String details;

  ///
  AddPostRequest({required this.details});

  ///
  Map<String, dynamic> toJson() {
    return {
      'details': details,
    };
  }
}
