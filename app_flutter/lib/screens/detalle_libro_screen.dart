import 'package:flutter/material.dart';
import '../services/solicitudes_service.dart';

class DetalleLibroScreen extends StatefulWidget {
  final Map libro;

  const DetalleLibroScreen({required this.libro});

  @override
  State<DetalleLibroScreen> createState() => _DetalleLibroScreenState();
}

class _DetalleLibroScreenState extends State<DetalleLibroScreen> {
  final solicitudesService = SolicitudesService();
  List ejemplares = [];
  bool cargando = true;

  @override
  void initState() {
    super.initState();
    _cargarEjemplares();
  }

  void _cargarEjemplares() async {
    final data = await solicitudesService.listarEjemplares(widget.libro["id_libro"]);
    if (!mounted) return;
    setState(() {
      ejemplares = data;
      cargando = false;
    });
  }

  void _solicitarEjemplar(int idEjemplar) async {
    final resultado = await solicitudesService.crearSolicitud(idEjemplar);

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          resultado.containsKey("error")
              ? "❌ ${resultado["error"]}"
              : "✅ Solicitud enviada correctamente",
        ),
      ),
    );

    if (!resultado.containsKey("error")) {
      _cargarEjemplares(); // refrescar lista por si cambia estado
    }
  }

  @override
  Widget build(BuildContext context) {
    final libro = widget.libro;

    return Scaffold(
      appBar: AppBar(title: Text("📖 ${libro["titulo"]}")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("📚 Autor: ${libro["autor"]}", style: TextStyle(fontSize: 16)),
            Text("🏷️ Área: ${libro["area"]}", style: TextStyle(fontSize: 16)),
            SizedBox(height: 16),
            Text("📦 Ejemplares disponibles:", style: TextStyle(fontWeight: FontWeight.bold)),

            cargando
                ? Center(child: CircularProgressIndicator())
                : ejemplares.isEmpty
                    ? Text("No hay ejemplares disponibles.")
                    : Expanded(
                        child: ListView.builder(
                          itemCount: ejemplares.length,
                          itemBuilder: (context, index) {
                            final e = ejemplares[index];
                            return Card(
                              child: ListTile(
                                title: Text("ID: ${e['id_ejemplar']} - Condición: ${e['condicion']}"),
                                subtitle: Text("Disponibilidad: ${e['disponibilidad']}"),
                                trailing: ElevatedButton(
                                  onPressed: e["disponibilidad"] == "disponible"
                                      ? () => _solicitarEjemplar(e["id_ejemplar"])
                                      : null,
                                  child: Text("Solicitar"),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
          ],
        ),
      ),
    );
  }
}
