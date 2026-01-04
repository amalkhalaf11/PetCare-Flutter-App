import 'package:pet_care_final1/core/constants.dart';

class DoctorPost {
  int? id;
  String? title;
  String? description;
  DateTime? date;
  bool isLiked;
  bool isDisLiked;
  String? doctorName;
  String? doctorImage;

  DoctorPost({
    this.id,
    this.title,
    this.description,
    this.date,
    this.doctorName,
    this.doctorImage,
    this.isLiked = false,      // ✅ default = false
    this.isDisLiked = false,   // ✅ default = false
  });

  factory DoctorPost.fromJson(Map<String, dynamic> json) {
    return DoctorPost(
      id: json['id'],
      title: json['post_title'],
      description: json['post'],
      date: json['date'] != null ? DateTime.tryParse(json['date']) : null,

      // إذا الـ API ما برجع قيم is_liked / is_disliked بنخليهم false
      isLiked: json['is_liked'] ?? false,
      isDisLiked: json['is_disliked'] ?? false,

      // دمج الاسم الأول + الأخير مع مسافة بينهم
      doctorName: [
        json['first_name'] ?? "",
        json['last_name'] ?? ""
      ].where((e) => e.isNotEmpty).join(" ").trim(),

      // ✅ رابط كامل
      doctorImage: json['logo'] != null ? fullUrl(json['logo']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'post_title': title,
      'post': description,
      'date': date?.toIso8601String(),
      'is_liked': isLiked,
      'is_disliked': isDisLiked,
      'first_name': doctorName?.split(" ").first,
      'last_name': doctorName!.split(" ").length > 1
          ? doctorName?.split(" ").last
          : "",
      'logo': doctorImage,
    };
  }
}



// class DoctorPost {
//   int? id;
//   String? title;
//   String? description;
//   DateTime? date;
//   bool isLiked;
//   bool isDisLiked;
//   String? doctorName;
//   String? doctorImage;

//   DoctorPost({
//     this.id,
//     this.title,
//     this.description,
//     this.date,
//     this.doctorName,
//     this.doctorImage,
//     this.isLiked = false,      // ✅ default = false
//     this.isDisLiked = false,   // ✅ default = false
//   });

//   factory DoctorPost.fromJson(Map<String, dynamic> json) {
//     return DoctorPost(
//       id: json['id'],
//       title: json['post_title'],
//       description: json['post'],
//       date: json['date'] != null ? DateTime.tryParse(json['date']) : null,

//       /// إذا الـ API ما برجع قيم is_liked / is_disliked بنخليهم false
//       isLiked: json['is_liked'] ?? false,
//       isDisLiked: json['is_disliked'] ?? false,

//       /// دمج الاسم الأول + الأخير مع مسافة بينهم
//       doctorName: [
//         json['first_name'] ?? "",
//         json['last_name'] ?? ""
//       ].where((e) => e.isNotEmpty).join(" ").trim(),

//       doctorImage: json['logo'],
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'id': id,
//       'post_title': title,
//       'post': description,
//       'date': date?.toIso8601String(),
//       'is_liked': isLiked,
//       'is_disliked': isDisLiked,
//       'first_name': doctorName?.split(" ").first,
//       'last_name': doctorName!.split(" ").length > 1
//           ? doctorName?.split(" ").last
//           : "",
//       'logo': doctorImage,
//     };
//   }
// }




/*
//
//
//
class DoctorPost {
  ///
  int? id;
  String? title;
  String? description;
  DateTime? date;
  bool? isLiked;
  bool? isDisLiked;
  String? doctorName;

  String? doctorImage;

  ///
  DoctorPost(
      {this.title,
      this.description,
      this.id,
      this.date,
      this.isDisLiked,
      this.isLiked,
      this.doctorImage,
      this.doctorName});

  ///
  factory DoctorPost.fromJson(Map<String, dynamic> json) {
    return DoctorPost(
      id: json['id'],
      title: json['post_title'],
      description: json['post'],
      date: json['date'] != null ? DateTime.parse(json['date']) : null,
      isLiked: json['is_liked'],
      isDisLiked: json['is_disliked'],
      doctorName:
          (json['first_name'] ?? "fname") + (json['last_name'] ?? "lname"),
      doctorImage: json['logo'],
    );
  }
}
*/