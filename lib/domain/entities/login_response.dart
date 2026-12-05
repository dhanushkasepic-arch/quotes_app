class LoginResponse {
  final String message;
  final String token;
  final int expiresAt;

  LoginResponse({
    required this.message,
    required this.token,
    required this.expiresAt,
  });
}
