import 'package:pet_care_final1/core/constants.dart';

class Pet {
  int? id;
  String? name;
  String? gender;
  DateTime? birthDate;
  String? breed;
  String? type;
  String? photo;
  int? age;

  Pet({
    this.id,
    this.name,
    this.gender,
    this.birthDate,
    this.breed,
    this.type,
    this.photo,
    this.age,
  });

  factory Pet.fromJson(Map<String, dynamic> json) {
    return Pet(
      id: json['id'],
      name: json['name'],
      gender: json['gender'],
      birthDate: json['birth_date'] != null
          ? DateTime.parse(json['birth_date'])
          : null,
      breed: json['breed'],
      type: json['type'],
      photo: fullUrl(json['photo']), // ✅ رابط كامل
      age: json['age'],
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
      'age': age,
    };
  }

  String get calcAge {
    if (age == null) return "...";
    int years = age! ~/ 365;
    if (years == 0) {
      return "$age days old";
    }
    return "$years years old";
  }
}










// //
// //
// //
// class Pet {
//   ///
//   int? id;
//   String? name;
//   String? gender;
//   DateTime? birthDate;
//   String? breed;
//   String? type;
//   String? photo;
//   int? age;

//   ///
//   Pet({
//     this.id,
//     this.name,
//     this.gender,
//     this.birthDate,
//     this.breed,
//     this.type,
//     this.photo,
//     this.age,
//   });

//   ///
//   factory Pet.fromJson(Map<String, dynamic> json) {
//     return Pet(
//       id: json['id'],
//       name: json['name'],
//       gender: json['gender'],
//       birthDate: json['birth_date'] != null
//           ? DateTime.parse(json['birth_date'])
//           : null,
//       breed: json['breed'],
//       type: json['type'],
//       photo: json['photo'],
//       age: json['age'],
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
//       'age': age,
//     };
//   }

//   ///
//   String get calcAge {
//     if (age == null) return "...";
//     int years = age! ~/ 365;
//     if (years == 0) {
//       return "$age days old";
//     }
//     return "$years years old";
//   }
// }
