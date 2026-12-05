class LoginResponseModel {
  final String message;
  final String token;
  final int expiresAt;

  LoginResponseModel({
    required this.message,
    required this.token,
    required this.expiresAt,
  });


  factory LoginResponseModel.fromJson(Map<String, dynamic> json) {
    return LoginResponseModel(
      message: json['message'] as String,
      token: json['token'] as String,
      expiresAt: json['expiresAt'] as int,
    );
  }
}