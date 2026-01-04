import 'package:pet_care_final1/core/constants.dart';

class Post {
  int? id;
  String? name;
  String? gender;
  DateTime? birthDate;
  String? breed;
  String? type;
  String? photo;
  String? details;
  String? username;
  int? age;
  DateTime? createdAt;
  String? country;
  String? logo;

  Post({
    this.id,
    this.name,
    this.gender,
    this.birthDate,
    this.breed,
    this.type,
    this.photo,
    this.details,
    this.username,
    this.age,
    this.logo,
    this.createdAt,
    this.country,
  });

  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(
      id: json['id'],
      name: json['name'],
      gender: json['gender'],
      birthDate: json['birth_date'] != null
          ? DateTime.parse(json['birth_date'])
          : null,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : null,
      breed: json['breed'],
      type: json['type'],
      photo: fullUrl(json['photo']),    // ✅ تعديل هنا
      details: json['details'],
      username: json['username'],
      logo: fullUrl(json['logo']),      // ✅ تعديل هنا
      age: json['age'],
      country: json['country'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'gender': gender,
      'birthDate': birthDate,
      'breed': breed,
      'type': type,
      'photo': photo,
      'details': details,
      'username': username,
      'logo': logo,
      'age': age,
      'createdAt': createdAt,
      'country': country,
    };
  }

  String get calcAge {
    if (age == null) return "...";
    int years = age! ~/ 365 ;
    if (years == 0) {
      return "$age days old";
    }
    return "$years years old";
  }
}



// //
// //
// //
// class Post {
//   ///
//   int? id;
//   String? name;
//   String? gender;
//   DateTime? birthDate;
//   String? breed;
//   String? type;
//   String? photo;
//   String? details;
//   String? username;
//   int? age;
//   DateTime? createdAt;
//   String? country;
//   String? logo;

//   ///
//   Post({
//     this.id,
//     this.name,
//     this.gender,
//     this.birthDate,
//     this.breed,
//     this.type,
//     this.photo,
//     this.details,
//     this.username,
//     this.age,
//     this.logo,
//     this.createdAt,
//     this.country,
//   });

//   ///
//   factory Post.fromJson(Map<String, dynamic> json) {
//     return Post(
//       id: json['id'],
//       name: json['name'],
//       gender: json['gender'],
//       birthDate: json['birth_date'] != null
//           ? DateTime.parse(json['birth_date'])
//           : null,
//       createdAt: json['created_at'] != null
//           ? DateTime.parse(json['created_at'])
//           : null,
//       breed: json['breed'],
//       type: json['type'],
//       photo: json['photo'],
//       details: json['details'],
//       username: json['username'],
//       logo: json['logo'],
//       age: json['age'],
//       country: json['country'],
//     );
//   }

//   ///
//   Map<String, dynamic> toJson() {
//     return {
//       'id': id,
//       'name': name,
//       'gender': gender,
//       'birthDate': birthDate,
//       'breed': breed,
//       'type': type,
//       'photo': photo,
//       'details': details,
//       'username': username,
//       'logo': logo,
//       'age': age,
//       'createdAt': createdAt,
//       'country': country,
//     };
//   }

//   ///
//   String get calcAge {
//     if (age == null) return "...";
//     int years = age! ~/ 365 ;
//     if (years == 0) {
//       return "$age days old";
//     }
//     return "$years years old";
//   }
// }
