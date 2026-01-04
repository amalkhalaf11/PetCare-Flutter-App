class SignUpOtp {
  String? message;
  String? otp;
  int? userId;

  SignUpOtp({this.message, this.otp, this.userId});

  SignUpOtp.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    otp = json['otp'];
    userId = json['user_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['message'] = this.message;
    data['otp'] = this.otp;
    data['user_id'] = this.userId;
    return data;
  }
}