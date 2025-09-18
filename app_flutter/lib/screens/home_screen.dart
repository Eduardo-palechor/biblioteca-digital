import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'libros_screen.dart';
import 'solicitudes_screen.dart';
import 'prestamos_screen.dart';
import 'gestion_solicitudes_screen.dart'; // 👈 crea esta pantalla luego
import 'login_screen.dart';

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String? rol;

  @override
  void initState() {
    super.initState();
    _cargarRol();
  }

  Future<void> _cargarRol() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      rol = prefs.getString("rol");
    });
  }

  Future<void> _logout(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear(); // borra token y rol
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (rol == null) {
      return Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      appBar: AppBar(title: Text("Biblioteca Digital")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (rol == 'estudiante' || rol == 'profesor') ...[
              ElevatedButton(
                child: Text("📚 Ver Libros"),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => LibrosScreen()),
                  );
                },
              ),
              ElevatedButton(
                child: Text("📑 Mis Solicitudes"),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => SolicitudesScreen()),
                  );
                },
              ),
              ElevatedButton(
                child: Text("📖 Mis Préstamos"),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => PrestamosScreen()),
                  );
                },
              ),
            ],
            if (rol == 'bibliotecario') ...[
              ElevatedButton(
                child: Text("📥 Gestionar Solicitudes"),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => GestionSolicitudesScreen()),
                  );
                },
              ),
            ],
            ElevatedButton(
              child: Text("🚪 Cerrar Sesión"),
              onPressed: () => _logout(context),
            ),
          ],
        ),
      ),
    );
  }
}
