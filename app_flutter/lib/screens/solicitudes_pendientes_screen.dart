import 'package:flutter/material.dart';
import '../services/solicitudes_service.dart';

class SolicitudesPendientesScreen extends StatefulWidget {
  @override
  State<SolicitudesPendientesScreen> createState() => _SolicitudesPendientesScreenState();
}

class _SolicitudesPendientesScreenState extends State<SolicitudesPendientesScreen> {
  final solicitudesService = SolicitudesService();
  List solicitudes = [];
  bool cargando = true;

  @override
  void initState() {
    super.initState();
    _cargarPendientes();
  }

  void _cargarPendientes() async {
    final data = await solicitudesService.listarPendientes();
    setState(() {
      solicitudes = data;
      cargando = false;
    });
  }

  void _aprobarSolicitud(int id) async {
    final resultado = await solicitudesService.aprobarSolicitud(id);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          resultado.containsKey("error")
              ? "❌ ${resultado["error"]}"
              : "✅ Solicitud aprobada",
        ),
      ),
    );

    if (!resultado.containsKey("error")) _cargarPendientes();
  }

  void _rechazarSolicitud(int id) async {
    final resultado = await solicitudesService.rechazarSolicitud(id);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          resultado.containsKey("error")
              ? "❌ ${resultado["error"]}"
              : "🚫 Solicitud rechazada",
        ),
      ),
    );

    if (!resultado.containsKey("error")) _cargarPendientes();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("📄 Solicitudes Pendientes")),
      body: cargando
          ? Center(child: CircularProgressIndicator())
          : solicitudes.isEmpty
              ? Center(child: Text("No hay solicitudes pendientes"))
              : ListView.builder(
                  itemCount: solicitudes.length,
                  itemBuilder: (context, index) {
                    final s = solicitudes[index];
                    return Card(
                      child: ListTile(
                        title: Text("Solicitud #${s['id_solicitud']}"),
                        subtitle: Text("Usuario: ${s['Usuario']['nombre']}"),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            ElevatedButton(
                              onPressed: () => _aprobarSolicitud(s['id_solicitud']),
                              child: Text("Aprobar"),
                            ),
                            SizedBox(width: 8),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.red,
                              ),
                              onPressed: () => _rechazarSolicitud(s['id_solicitud']),
                              child: Text("Rechazar"),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
    );
  }
}
