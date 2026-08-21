import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/login.dart';

class AuthService {
  final String baseURL = "https://todo-nu-plum-19.vercel.app";

  Future<LoginModel> loginUser({
    required String email,
    required String password,
  }) async {
    final url = Uri.parse("$baseURL/users/login");

    try {
      final response = await http.post(
        url,
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
        },
        body: jsonEncode({
          "email": email,
          "password": password,
        }),
      );

      // DEBUG
      print("====================================");
      print("LOGIN URL: $url");
      print("STATUS CODE: ${response.statusCode}");
      print("REASON: ${response.reasonPhrase}");
      print("RAW RESPONSE: ${response.body}");
      print("====================================");

      // SUCCESS
      if (response.statusCode == 200 ||
          response.statusCode == 201) {
        final jsonData = jsonDecode(response.body);

        return LoginModel.fromJson(jsonData);
      }

      // Get error from response
      String message = "";

      if (response.body.isNotEmpty) {
        try {
          final decoded = jsonDecode(response.body);

          print("DECODED RESPONSE: $decoded");

          if (decoded is Map) {
            message = decoded["message"]?.toString() ?? "";

            if (message.isEmpty) {
              message = decoded["error"]?.toString() ?? "";
            }

            if (message.isEmpty) {
              message = decoded["detail"]?.toString() ?? "";
            }

            if (message.isEmpty) {
              message = decoded["msg"]?.toString() ?? "";
            }
          }
        } catch (e) {
          print("JSON DECODE ERROR: $e");
        }
      }

      // If backend didn't send a message
      if (message.isEmpty || message == "{}") {
        if (response.statusCode == 400) {
          message = "Invalid email or password";
        } else if (response.statusCode == 401) {
          message = "Invalid email or password";
        } else if (response.statusCode == 403) {
          message = "Access denied";
        } else if (response.statusCode == 404) {
          message = "Login endpoint not found";
        } else if (response.statusCode >= 500) {
          message = "Server error. Please try again later";
        } else {
          message = "Login failed";
        }
      }

      throw Exception(message);
    } catch (e) {
      print("LOGIN ERROR: $e");

      throw Exception(
        e.toString().replaceFirst("Exception: ", ""),
      );
    }
  }
}