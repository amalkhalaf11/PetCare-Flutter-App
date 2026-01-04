class PostModel {
  final String doctorName;
  final String doctorImage;
  final String title;
  final String description;
  bool isLiked;
  bool isDisliked;

  PostModel({
    required this.doctorName,
    required this.doctorImage,
    required this.title,
    required this.description,
    this.isLiked = false,
    this.isDisliked = false,
  });
}
