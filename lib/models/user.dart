import 'package:pet_care_final1/core/constants.dart';
import 'package:pet_care_final1/models/doctor_post.dart';
import 'package:pet_care_final1/models/post.dart';

class User {
  int? id;
  String? username;
  String? email;
  String? firstName;
  String? lastName;
  String? photo;
  int? storeId;
  String? country;
  int? experience;
  String? details;
  List<DoctorPost>? posts;
  List<Post>? adoptionPosts;
  List<Post>? breedingPosts;

  User({
    this.id,
    this.username,
    this.email,
    this.firstName,
    this.lastName,
    this.photo,
    this.adoptionPosts,
    this.breedingPosts,
    this.storeId,
    this.country,
    this.details,
    this.experience,
    this.posts,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      username: json['username'],
      email: json['email'],
      country: json['country'],
      firstName: json['first_name'],
      lastName: json['last_name'],
      photo: fullUrl(json['user_photo']),  // ✅ صار رابط كامل
      experience: json['experience'],
      details: json['details'],
      storeId: json['store_id'],
      posts: json['posts'] == null
          ? []
          : (json['posts'] as List)
              .map((post) => DoctorPost.fromJson(post))
              .toList(),
      adoptionPosts: json['adoption_posts'] == null
          ? []
          : (json['adoption_posts'] as List)
              .map((post) => Post.fromJson(post))
              .toList(),
      breedingPosts: json['breeding_posts'] == null
          ? []
          : (json['breeding_posts'] as List)
              .map((post) => Post.fromJson(post))
              .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'username': username,
      'email': email,
      'first_name': firstName,
      'last_name': lastName,
      'user_photo': photo,
      'store_id': storeId,
      'country': country,
      'experience': experience,
      'details': details,
    };
  }
}





// import 'package:pet_care_final1/models/doctor_post.dart';
// import 'package:pet_care_final1/models/post.dart';

// class User {
//   ///
//   int? id;
//   String? username;
//   String? email;
//   String? firstName;
//   String? lastName;
//   String? photo;
//   int? storeId;
//   String? country;
//   int? experience;
//   String? details;
//   List<DoctorPost>? posts;
//   List<Post>? adoptionPosts;
//   List<Post>? breedingPosts;

//   ///
//   User(
//       {this.id,
//       this.username,
//       this.email,
//       this.firstName,
//       this.lastName,
//       this.photo,
//       this.adoptionPosts,
//       this.breedingPosts,
//       this.storeId,
//       this.country,
//       this.details,
//       this.experience,
//       this.posts});

//   ///
//   factory User.fromJson(Map<String, dynamic> json) {
//     return User(
//       id: json['id'],
//       username: json['username'],
//       email: json['email'],
//       country: json['country'],
//       firstName: json['first_name'],
//       lastName: json['last_name'],
//       photo: json['user_photo'],
//       experience: json['experience'],
//       details: json['details'],
//       storeId: json['store_id'],
//       posts: json['posts'] == null
//           ? []
//           : (json['posts'] as List)
//               .map((post) => DoctorPost.fromJson(post))
//               .toList(),
//       adoptionPosts: json['adoption_posts'] == null
//           ? []
//           : (json['adoption_posts'] as List)
//               .map((post) => Post.fromJson(post))
//               .toList(),
//       breedingPosts: json['breeding_posts'] == null
//           ? []
//           : (json['breeding_posts'] as List)
//               .map((post) => Post.fromJson(post))
//               .toList(),
//     );
//   }

//   /// 🔹 دالة التحويل لـ JSON
//   Map<String, dynamic> toJson() {
//     return {
//       'id': id,
//       'username': username,
//       'email': email,
//       'first_name': firstName,
//       'last_name': lastName,
//       'user_photo': photo,
//       'store_id': storeId,
//       'country': country,
//       'experience': experience,
//       'details': details,
//       // ما رح نرجع posts/adoptionPosts/breedingPosts لتجنب recursion
//     };
//   }
// }







// //
// //
// //

// import 'package:pet_care_final1/models/doctor_post.dart';
// import 'package:pet_care_final1/models/post.dart';

// class User {
//   ///
//   int? id;
//   String? username;
//   String? email;
//   String? firstName;
//   String? lastName;
//   String? photo;
//   int? storeId;
//   String? country;
//   int? experience;
//   String? details;
//   List<DoctorPost>? posts;
//   List<Post>? adoptionPosts;
//   List<Post>? breedingPosts;

//   ///
//   User(
//       {this.id,
//       this.username,
//       this.email,
//       this.firstName,
//       this.lastName,
//       this.photo,
//       this.adoptionPosts,
//       this.breedingPosts,
//       this.storeId,
//       this.country,
//       this.details,
//       this.experience,
//       this.posts});

//   ///
//   factory User.fromJson(Map<String, dynamic> json) {
//     return User(
//         id: json['id'],
//         username: json['username'],
//         email: json['email'],
//         country: json['country'],
//         firstName: json['first_name'],
//         lastName: json['last_name'],
//         photo: json['user_photo'],
//         experience: json['experience'],
//         details: json['details'],
//         storeId: json['store_id'],
//         posts: json['posts'] == null
//             ? []
//             : (json['posts'] as List)
//                 .map((post) => DoctorPost.fromJson(post))
//                 .toList(),
//         adoptionPosts: json['adoption_posts'] == null
//             ? []
//             : (json['adoption_posts'] as List)
//                 .map((post) => Post.fromJson(post))
//                 .toList(),
//         breedingPosts: json['breeding_posts'] == null
//             ? []
//             : (json['breeding_posts'] as List)
//                 .map((post) => Post.fromJson(post))
//                 .toList());


                
//   }
// }
