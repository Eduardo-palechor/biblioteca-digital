import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../config/api_config.dart';

class PrestamosService {
  // 🔐 Obtener token desde SharedPreferences
  Future<String?> _getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString("token");
  }

  // 📚 Préstamos activos
  Future<List> listarActivos() async {
    try {
      final token = await _getToken();
      final url = Uri.parse("${ApiConfig.baseUrl}/prestamos/activos");

      final response = await http.get(url, headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      });

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        print("❌ Error listarActivos: ${response.body}");
        return [];
      }
    } catch (e) {
      print("❌ Error listarActivos: $e");
      return [];
    }
  }

  // 📜 Historial del usuario
  Future<List> historialUsuario() async {
    try {
      final token = await _getToken();
      final url = Uri.parse("${ApiConfig.baseUrl}/prestamos/historial");

      final response = await http.get(url, headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      });

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        print("❌ Error historialUsuario: ${response.body}");
        return [];
      }
    } catch (e) {
      print("❌ Error historialUsuario: $e");
      return [];
    }
  }
}
