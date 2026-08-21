import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/login.dart';


class AuthService {
  static const String loginUrl =
      "https://hrapi.flovix.net/api/user/login";

  Future<LoginResponse> loginUser({
    required String email,
    required String password,
  }) async {
    final request = LoginRequest(
      language: "English",
      companyCode: "",
      email: email,
      password: password,
      deviceToken: "test-device-token",
    );

    try {
      final response = await http.post(
        Uri.parse(loginUrl),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
        },
        body: jsonEncode(
          request.toJson(),
        ),
      );

      // Debugging
      print("LOGIN STATUS CODE: ${response.statusCode}");
      print("LOGIN RESPONSE: ${response.body}");
      print("EMAIL: $email");
      print("PASSWORD: $password");
      print("REQUEST BODY: ${jsonEncode(request.toJson())}");

      Map<String, dynamic> responseData;

      try {
        responseData = jsonDecode(response.body);
      } catch (e) {
        throw Exception(
          "Invalid response received from server",
        );
      }

      final result = LoginResponse.fromJson(
        responseData,
      );

      // HTTP success
      if (response.statusCode >= 200 &&
          response.statusCode < 300) {
        return result;
      }

      // HTTP error
      throw Exception(
        result.message.isNotEmpty
            ? result.message
            : "Login failed",
      );
    } catch (e) {
      if (e is Exception) {
        rethrow;
      }

      throw Exception(
        "Something went wrong. Please try again.",
      );
    }
  }
}