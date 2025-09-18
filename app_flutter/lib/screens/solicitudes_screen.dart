import 'package:flutter/material.dart';
import '../services/solicitudes_service.dart';

class SolicitudesScreen extends StatefulWidget {
  @override
  _SolicitudesScreenState createState() => _SolicitudesScreenState();
}

class _SolicitudesScreenState extends State<SolicitudesScreen> {
  final solicitudesService = SolicitudesService();
  List solicitudes = [];
  bool cargando = true;

  @override
  void initState() {
    super.initState();
    _cargarSolicitudes();
  }

  void _cargarSolicitudes() async {
    final data = await solicitudesService.listarSolicitudes();
    setState(() {
      solicitudes = data;
      cargando = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("📥 Mis Solicitudes")),
      body: cargando
          ? Center(child: CircularProgressIndicator())
          : solicitudes.isEmpty
              ? Center(child: Text("No tienes solicitudes registradas"))
              : ListView.builder(
                  itemCount: solicitudes.length,
                  itemBuilder: (context, index) {
                    final s = solicitudes[index];
                    return Card(
                      child: ListTile(
                        leading: Icon(Icons.assignment),
                        title: Text("Solicitud #${s['id_solicitud']}"),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("🆔 Ejemplar: ${s['id_ejemplar']}"),
                            Text("📌 Estado: ${s['estado']}"),
                          ],
                        ),
                      ),
                    );
                  },
                ),
    );
  }
}
