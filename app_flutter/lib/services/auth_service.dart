import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/api_config.dart';

class AuthService {
  Future<Map<String, dynamic>?> login(String documento, String contrasena) async {
    final url = Uri.parse("${ApiConfig.baseUrl}/auth/login");

    final response = await http.post(
      url,
      headers: { "Content-Type": "application/json" },
      body: jsonEncode({
        "documento": documento,
        "contrasena": contrasena,
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return {
        "token": data["token"],
        "usuario": data["usuario"], // 👈 Incluye también el usuario
      };
    } else {
      return null;
    }
  }
}
