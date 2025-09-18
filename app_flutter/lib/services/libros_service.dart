import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../config/api_config.dart';

class LibrosService {
  Future<List> listarLibros({String? titulo, String? autor, String? area}) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString("token");

      final uri = Uri.parse(
        "${ApiConfig.baseUrl}/libros"
        "?titulo=${titulo ?? ''}"
        "&autor=${autor ?? ''}"
        "&area=${area ?? ''}"
        "&page=1&limit=20",
      );

      final resp = await http.get(
        uri,
        headers: {
          "Authorization": "Bearer $token",
        },
      );

      if (resp.statusCode == 200) {
        final json = jsonDecode(resp.body);
        return json["resultados"];
      } else {
        throw Exception("Error al obtener libros: ${resp.body}");
      }
    } catch (e) {
      print("❌ Error LibrosService.listarLibros: $e");
      return [];
    }
  }
}
