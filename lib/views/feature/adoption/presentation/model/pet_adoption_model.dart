class PetAdoptionModel {
  final String name;
  final String type;
  final String breed;
  final int age;
  final String gender;
  final String ownerName;
  final String ownerImage;
  final String petImage;
  final DateTime postDate;
  final String description;
  final String? ownerCountry;

  PetAdoptionModel({
    required this.name,
    required this.type,
    required this.breed,
    required this.age,
    required this.gender,
    required this.ownerName,
    required this.ownerImage,
    required this.petImage,
    required this.postDate,
    required this.description,
    this.ownerCountry,
  });

  PetAdoptionModel copyWith({
    String? name,
    String? type,
    String? breed,
    int? age,
    String? gender,
    String? ownerName,
    String? ownerImage,
    String? petImage,
    DateTime? postDate,
    String? description,
    String? ownerCountry,
  }) {
    return PetAdoptionModel(
      name: name ?? this.name,
      type: type ?? this.type,
      breed: breed ?? this.breed,
      age: age ?? this.age,
      gender: gender ?? this.gender,
      ownerName: ownerName ?? this.ownerName,
      ownerImage: ownerImage ?? this.ownerImage,
      petImage: petImage ?? this.petImage,
      postDate: postDate ?? this.postDate,
      description: description ?? this.description,
      ownerCountry: ownerCountry ?? this.ownerCountry,
    );
  }

  ///
  factory PetAdoptionModel.fromJson(Map<String, dynamic> json) {
    return PetAdoptionModel(
      name: json['name'] ?? '',
      type: json['type'] ?? '',
      breed: json['breed'] ?? '',
      age: json['age'] ?? 0,
      gender: json['gender'] ?? '',
      ownerName: json['owner_name'] ?? '',
      ownerImage: json['owner_image'] ?? '',
      petImage: json['pet_image'] ?? '',
      postDate: DateTime.tryParse(json['post_date'] ?? '') ?? DateTime.now(),
      description: json['description'] ?? '',
      ownerCountry: json['owner_country'],
    );
  }
}
