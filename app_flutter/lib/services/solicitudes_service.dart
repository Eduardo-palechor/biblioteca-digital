import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../config/api_config.dart';

class SolicitudesService {
  // 🔐 Obtener token desde SharedPreferences
  Future<String?> _getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString("token");
  }

  // 📄 Listar solicitudes enviadas por el usuario autenticado
  Future<List> listarSolicitudes() async {
    final token = await _getToken();
    final url = Uri.parse("${ApiConfig.baseUrl}/solicitudes/mias");

    final response = await http.get(url, headers: {
      "Content-Type": "application/json",
      "Authorization": "Bearer $token",
    });

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      print("❌ Error listarSolicitudes: ${response.body}");
      return [];
    }
  }

  // ✅ Crear nueva solicitud
  Future<Map<String, dynamic>> crearSolicitud(int idEjemplar) async {
    try {
      final token = await _getToken();
      final uri = Uri.parse("${ApiConfig.baseUrl}/solicitudes");

      final resp = await http.post(
        uri,
        headers: {
          "Authorization": "Bearer $token",
          "Content-Type": "application/json",
        },
        body: jsonEncode({
          "id_ejemplar": idEjemplar,
        }),
      );

      return jsonDecode(resp.body);
    } catch (e) {
      print("❌ Error crearSolicitud: $e");
      return {"error": "Error al solicitar ejemplar"};
    }
  }

  // 📚 Listar ejemplares disponibles de un libro
  Future<List> listarEjemplares(int idLibro) async {
    try {
      final token = await _getToken();
      final uri = Uri.parse("${ApiConfig.baseUrl}/solicitudes/ejemplares/$idLibro");

      final resp = await http.get(uri, headers: {
        "Authorization": "Bearer $token",
      });

      if (resp.statusCode == 200) {
        final data = jsonDecode(resp.body);
        return data["ejemplares"];
      } else {
        throw Exception("No se pudieron cargar ejemplares");
      }
    } catch (e) {
      print("❌ Error listarEjemplares: $e");
      return [];
    }
  }

  // 📋 Listar solicitudes pendientes (solo para bibliotecario)
  Future<List> listarPendientes() async {
    try {
      final token = await _getToken();
      final uri = Uri.parse("${ApiConfig.baseUrl}/solicitudes/pendientes");

      final resp = await http.get(uri, headers: {
        "Authorization": "Bearer $token",
      });

      if (resp.statusCode == 200) {
        return jsonDecode(resp.body);
      } else {
        print("❌ Error listarPendientes: ${resp.body}");
        return [];
      }
    } catch (e) {
      print("❌ Error listarPendientes: $e");
      return [];
    }
  }

  // 🔓 Aprobar una solicitud (solo bibliotecario)
  Future<Map<String, dynamic>> aprobarSolicitud(int idSolicitud) async {
    try {
      final token = await _getToken();
      final uri = Uri.parse("${ApiConfig.baseUrl}/solicitudes/aprobar/$idSolicitud");

      final resp = await http.put(uri, headers: {
        "Authorization": "Bearer $token",
      });

      if (resp.statusCode == 200) {
        return {"success": true};
      } else {
        final data = jsonDecode(resp.body);
        return {"error": data["error"] ?? "Error desconocido"};
      }
    } catch (e) {
      print("❌ Error aprobarSolicitud: $e");
      return {"error": "Error de conexión: $e"};
    }
  }

  // ❌ Rechazar una solicitud (solo bibliotecario)
  Future<Map<String, dynamic>> rechazarSolicitud(int idSolicitud) async {
    try {
      final token = await _getToken();
      final uri = Uri.parse("${ApiConfig.baseUrl}/solicitudes/rechazar/$idSolicitud");

      final resp = await http.put(uri, headers: {
        "Authorization": "Bearer $token",
      });

      if (resp.statusCode == 200) {
        return {"success": true};
      } else {
        final data = jsonDecode(resp.body);
        return {"error": data["error"] ?? "Error desconocido"};
      }
    } catch (e) {
      print("❌ Error rechazarSolicitud: $e");
      return {"error": "Error de conexión: $e"};
    }
  }
}
