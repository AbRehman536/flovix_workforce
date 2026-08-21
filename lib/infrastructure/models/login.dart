import 'dart:convert';

/// LOGIN REQUEST
class LoginRequest {
  final String language;
  final String companyCode;
  final String email;
  final String password;
  final String deviceToken;

  LoginRequest({
    required this.language,
    required this.companyCode,
    required this.email,
    required this.password,
    required this.deviceToken,
  });

  Map<String, dynamic> toJson() {
    return {
      "language": language,
      "company_code": companyCode,
      "email": email,
      "password": password,
      "device_token": deviceToken,
    };
  }
}

/// LOGIN RESPONSE
class LoginResponse {
  final bool success;
  final String message;
  final String? token;

  LoginResponse({
    required this.success,
    required this.message,
    this.token,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      success: json["success"] == true,
      message: json["message"]?.toString() ?? "Login failed",
      token: json["token"]?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "success": success,
      "message": message,
      "token": token,
    };
  }
}

LoginResponse loginResponseFromJson(String str) {
  return LoginResponse.fromJson(
    json.decode(str),
  );
}

String loginResponseToJson(LoginResponse data) {
  return json.encode(
    data.toJson(),
  );
}