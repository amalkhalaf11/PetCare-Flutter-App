//
//
//
class SignUpResponse {
  ///
  final String message;
  final String otp;
  final int userId;

  ///
  const SignUpResponse({
    required this.message,
    required this.otp,
    required this.userId,
  });

  ///
  factory SignUpResponse.fromJson(Map<String, dynamic> json) {
    return SignUpResponse(
      message: json['message'] ?? '',
      otp: json['otp'] ?? '',
      userId: json['user_id'] ?? 0,
    );
  }
}
