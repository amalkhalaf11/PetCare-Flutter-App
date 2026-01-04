// FilteredPostsRequest.dart

import 'package:jiffy/jiffy.dart';

class FilteredPostsRequest {
  ///
  String? type;
  String? country;
  String? breed;
  String? gender;
  int? age;

  ///
  FilteredPostsRequest({
    this.type,
    this.country,
    this.breed,
    this.gender,
    this.age,
  });

  ///
  Map<String, dynamic> toJson() {
    return {
      // ✅ الحل رقم 2: تحويل كل القيم النصية إلى أحرف صغيرة
      'type': type?.toLowerCase(),
      'country': country?.toLowerCase(),// البلدان عادة لا تحتاج لتحويل، لكن يمكن إضافته إذا لزم الأمر
      'breed': breed?.toLowerCase(),
      'gender': gender?.toLowerCase(),
      
      // ✅ الحل رقم 1: استخدام التنسيق الصحيح للتاريخ
      'age': _calcPreDate(age),
    };
  }
 
  ///
  String? _calcPreDate(int? age) {
    if (age == null) return null;

    // 🔲 التنسيق القديم الخاطئ: "y-m-d"
    // ✅ التنسيق الجديد الصحيح: "yyyy-MM-dd"
    String res = Jiffy.now().subtract(years: age).format(pattern: "yyyy-MM-dd");
    return res;
  }
}








// //
// //
// //
// import 'package:jiffy/jiffy.dart';

// class FilteredPostsRequest {
//   ///
//   String? type;
//   String? country;
//   String? breed;
//   String? gender;
//   int? age;

//   ///
//   FilteredPostsRequest({
//     this.type,
//     this.country,
//     this.breed,
//     this.gender,
//     this.age,
//   });

//   ///
//   Map<String, dynamic> toJson() {
//     return {
//       'type': type,
//       'country': country,
//       'breed': breed,
//       'gender': gender,
//       'age': _calcPreDate(age),
//     };
//   }
 
//   ///
//   String? _calcPreDate(int? age) {
//     if (age == null) return null;

//     String res = Jiffy.now().subtract(years: age).format(pattern: "y-m-d");
//     return res;
//   }
// }
