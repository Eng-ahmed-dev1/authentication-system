import 'dart:convert';

import 'package:authentication_system/Dtos/login_dto.dart';
import 'package:authentication_system/Dtos/register_dto.dart';
import 'package:http/http.dart' as http;

class AuthSerivce {
  static const baseUrl = "http://localhost:5072/api/Auth/";

  static Future<bool> login(LoginDto user) async {
    try {
      final response = await http.post(
        Uri.parse("${baseUrl}login"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(user.toJson()),
      );
      return response.statusCode == 200 || response.statusCode == 201;
    } catch (e) {
      return false;
    }
  }

  static Future<bool> register(RegisterDto user) async {
    try {
      final response = await http.post(
        Uri.parse("${baseUrl}register"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(user.toJson()),
      );
      return response.statusCode == 200 || response.statusCode == 201;
    } catch (e) {
      return false;
    }
  }
}
