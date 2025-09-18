import 'package:flutter/material.dart';
import '../services/solicitudes_service.dart';

class GestionSolicitudesScreen extends StatefulWidget {
  @override
  State<GestionSolicitudesScreen> createState() =>
      _GestionSolicitudesScreenState();
}

class _GestionSolicitudesScreenState extends State<GestionSolicitudesScreen> {
  final solicitudesService = SolicitudesService();
  List solicitudes = [];
  bool cargando = true;

  @override
  void initState() {
    super.initState();
    _cargarSolicitudes();
  }

  void _cargarSolicitudes() async {
    try {
      final data = await solicitudesService.listarPendientes();
      if (!mounted) return;
      setState(() {
        solicitudes = data;
        cargando = false;
      });
    } catch (e) {
      print("❌ Error al cargar pendientes: $e");
    }
  }

  void _aprobarSolicitud(int idSolicitud) async {
    final resultado = await solicitudesService.aprobarSolicitud(idSolicitud);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          resultado.containsKey("error")
              ? "❌ ${resultado["error"]}"
              : "✅ Solicitud aprobada correctamente",
        ),
      ),
    );

    if (!resultado.containsKey("error")) {
      _cargarSolicitudes(); // refrescar lista
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("📥 Gestionar Solicitudes")),
      body: cargando
          ? Center(child: CircularProgressIndicator())
          : solicitudes.isEmpty
              ? Center(child: Text("No hay solicitudes pendientes"))
              : ListView.builder(
                  itemCount: solicitudes.length,
                  itemBuilder: (context, index) {
                    final s = solicitudes[index];
                    final usuario = s["Usuario"];
                    final ejemplar = s["Ejemplar"];

                    return Card(
                      child: ListTile(
                        title: Text(
                            "${usuario["nombre"]} - Solicitud #${s["id_solicitud"]}"),
                        subtitle: Text(
                          "Ejemplar: ${ejemplar["id_ejemplar"]} (${ejemplar["disponibilidad"]})",
                        ),
                        trailing: ElevatedButton(
                          onPressed: () => _aprobarSolicitud(s["id_solicitud"]),
                          child: Text("Aprobar"),
                        ),
                      ),
                    );
                  },
                ),
    );
  }
}
