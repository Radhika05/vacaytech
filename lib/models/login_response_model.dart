class LoginResponseModel {
  final bool success;
  final String token;
  final String message;

  LoginResponseModel({
    required this.success,
    required this.token,
    required this.message,
  });

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) =>
      LoginResponseModel(
        success: json["success"] ?? false,
        token: json["token"] ?? "",
        message: json["message"] ?? "",
      );
}
