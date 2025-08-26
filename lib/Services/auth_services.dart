import 'dart:convert';
import 'package:auth_app/Services/globals.dart';
import 'package:http/http.dart' as http;

class AuthServices {
  static Future<http.Response> register(
      String name, String email, String password) async {
    final data = {
      "name": name,
      "email": email,
      "password": password,
    };
    final body = json.encode(data);
    final url = Uri.parse('$baseURL/auth/register');

    final response = await http.post(
      url,
      headers: headers,
      body: body,
    );

    print(response.body);
    return response;
  }

  static Future<http.Response> login(String email, String password) async {
    final data = {
      "email": email,
      "password": password,
    };
    final body = json.encode(data);
    final url = Uri.parse('$baseURL/auth/login');

    final response = await http.post(
      url,
      headers: headers,
      body: body,
    );

    print(response.body);
    return response;
  }
}
