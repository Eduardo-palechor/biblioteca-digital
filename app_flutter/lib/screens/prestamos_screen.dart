import 'package:flutter/material.dart';
import '../services/prestamos_service.dart';

class PrestamosScreen extends StatefulWidget {
  @override
  _PrestamosScreenState createState() => _PrestamosScreenState();
}

class _PrestamosScreenState extends State<PrestamosScreen> {
  final prestamosService = PrestamosService();
  List prestamosActivos = [];
  List historial = [];
  bool cargando = true;

  @override
  void initState() {
    super.initState();
    _cargarDatos();
  }

  void _cargarDatos() async {
    final activos = await prestamosService.listarActivos();
    final hist = await prestamosService.historialUsuario();
    setState(() {
      prestamosActivos = activos;
      historial = hist;
      cargando = false;
    });
  }

  Widget _buildPrestamoCard(Map p) {
    return Card(
      child: ListTile(
        title: Text("Préstamo #${p['id_prestamo']}"),
        subtitle: Text(
          "Estado: ${p['estado']} - Solicitud: ${p['id_solicitud']}",
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Mis Préstamos")),
      body: cargando
          ? Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ListTile(title: Text("📖 Activos", style: TextStyle(fontWeight: FontWeight.bold))),
                  prestamosActivos.isEmpty
                      ? Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text("No tienes préstamos activos"),
                        )
                      : Column(children: prestamosActivos.map((p) => _buildPrestamoCard(p)).toList()),

                  Divider(),

                  ListTile(title: Text("📜 Historial", style: TextStyle(fontWeight: FontWeight.bold))),
                  historial.isEmpty
                      ? Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text("No tienes historial de préstamos"),
                        )
                      : Column(children: historial.map((p) => _buildPrestamoCard(p)).toList()),
                ],
              ),
            ),
    );
  }
}
