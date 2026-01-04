//
//
//

import 'package:pet_care_final1/models/post.dart';
import 'package:pet_care_final1/models/product.dart';

class HomePageContentResponse {
  ///
  final List<Post> adoptionPosts;
  final List<Post> breedingPosts;
  final List<Product> store;

  ///
  const HomePageContentResponse({
    required this.adoptionPosts,
    required this.breedingPosts,
    required this.store,
  });

  ///
  factory HomePageContentResponse.fromJson(Map<String, dynamic> json) {
    return HomePageContentResponse(
      adoptionPosts: json['adoption_posts'] == null
          ? []
          : (json['adoption_posts'] as List)
              .map((e) => Post.fromJson(e))
              .toList(),
      breedingPosts: json['breeding_posts'] == null
          ? []
          : (json['breeding_posts'] as List)
              .map((e) => Post.fromJson(e))
              .toList(),
      store: json['store'] == null
          ? []
          : (json['store'] as List).map((e) => Product.fromJson(e)).toList(),
    );
  }
}
