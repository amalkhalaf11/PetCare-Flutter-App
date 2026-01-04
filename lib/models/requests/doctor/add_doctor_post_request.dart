//
//
//
class AddDoctorPostRequest {
  ///
  String? title;
  String? description;

  ///
  AddDoctorPostRequest({this.title, this.description});

  ///
  Map<String, dynamic> toJson() {
    // return {'title': title, 'description': description};
    return {
      'post_title': title,   // ✅ نفس اسم الحقل بالـ API
      'post': description,   // ✅ نفس اسم الحقل بالـ API
    };
  }
}
