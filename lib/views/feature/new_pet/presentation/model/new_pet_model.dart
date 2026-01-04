import 'package:pet_care_final1/constants/api_constants.dart';

class Pet {
  int? id;
  String? name;
  String? gender;
  String? birthDate;
  String? breed;
  String? type;
  String? photo;

  Pet({
    this.id,
    this.name,
    this.gender,
    this.birthDate,
    this.breed,
    this.type,
    this.photo,
  });

  final String baseUrl = ApiConstants.baseUrl;


  Pet.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    gender = json['gender'];
    birthDate = json['birth_date'];
    breed = json['breed'];
    type = json['type'];

    final photoPath = json['photo'];
    if (photoPath != null) {
      photo = photoPath.startsWith('http') ? photoPath : '$baseUrl$photoPath';
    } else {
      photo = null;
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['id'] = id;
    data['name'] = name;
    data['gender'] = gender;
    data['birth_date'] = birthDate;
    data['breed'] = breed;
    data['type'] = type;
    data['photo'] = photo;
    return data;
  }

  Pet copyWith({
    int? id,
    String? name,
    String? gender,
    String? birthDate,
    String? breed,
    String? type,
    String? photo,
  }) {
    return Pet(
      id: id ?? this.id,
      name: name ?? this.name,
      gender: gender ?? this.gender,
      birthDate: birthDate ?? this.birthDate,
      breed: breed ?? this.breed,
      type: type ?? this.type,
      photo: photo ?? this.photo,
    );
  }
}
