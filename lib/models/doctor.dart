import 'package:pet_care_final1/core/constants.dart';

import 'doctor_post.dart';

class Doctor {
  final int id;
  final String firstName;
  final String lastName;
  final String? photo;
  final String details;
  final int experience;
  final List<DoctorPost> posts;

  Doctor({
    required this.id,
    required this.firstName,
    required this.lastName,
    this.photo,
    required this.details,
    required this.experience,
    required this.posts,
  });

  String get name => "$firstName $lastName";

  factory Doctor.fromJson(Map<String, dynamic> json) {
    return Doctor(
      id: json['id'] ?? 0,
      firstName: json['first_name'] ?? "",
      lastName: json['last_name'] ?? "",
      photo: fullUrl(json['photo']),
      details: json['details'] ?? "",
      experience: json['experience'] ?? 0,
      posts: (json['posts'] as List<dynamic>? ?? [])
          .map((e) => DoctorPost.fromJson(e))
          .toList(),
    );
  }
}
