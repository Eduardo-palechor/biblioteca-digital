import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/auth_service.dart';
import 'home_screen.dart';

class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final documentoController = TextEditingController();
  final contrasenaController = TextEditingController();
  final authService = AuthService();

  void _login() async {
    final result = await authService.login(
      documentoController.text,
      contrasenaController.text,
    );

    if (result != null && result["token"] != null) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString("token", result["token"]);
      await prefs.setString("rol", result["usuario"]["rol"]);

      // ✅ Aseguramos que no truene si el backend devuelve "id" en lugar de "id_usuario"
      final idUsuario = result["usuario"]["id_usuario"] ?? result["usuario"]["id"];
      if (idUsuario != null) {
        await prefs.setInt("id_usuario", idUsuario);
      }

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => HomeScreen()),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Credenciales inválidas ❌")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Login Biblioteca")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: documentoController,
              decoration: InputDecoration(labelText: "Documento"),
            ),
            TextField(
              controller: contrasenaController,
              obscureText: true,
              decoration: InputDecoration(labelText: "Contraseña"),
            ),
            SizedBox(height: 20),
            ElevatedButton(onPressed: _login, child: Text("Ingresar")),
          ],
        ),
      ),
    );
  }
}
