import 'package:flutter/material.dart';
import '../services/libros_service.dart';
import 'detalle_libro_screen.dart'; // 👈 Importación agregada

class LibrosScreen extends StatefulWidget {
  @override
  _LibrosScreenState createState() => _LibrosScreenState();
}

class _LibrosScreenState extends State<LibrosScreen> {
  final librosService = LibrosService();
  List libros = [];
  final tituloCtrl = TextEditingController();
  final autorCtrl = TextEditingController();
  final areaCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _cargarLibros();
  }

  void _cargarLibros({String? titulo, String? autor, String? area}) async {
    final data = await librosService.listarLibros(
      titulo: titulo,
      autor: autor,
      area: area,
    );
    if (mounted) {
      setState(() {
        libros = data;
      });
    }
  }

  void _buscar() {
    _cargarLibros(
      titulo: tituloCtrl.text,
      autor: autorCtrl.text,
      area: areaCtrl.text,
    );
  }

  void _limpiar() {
    tituloCtrl.clear();
    autorCtrl.clear();
    areaCtrl.clear();
    _cargarLibros();
  }

  @override
  void dispose() {
    tituloCtrl.dispose();
    autorCtrl.dispose();
    areaCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("📚 Buscar Libros")),
      body: Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          children: [
            TextField(
              controller: tituloCtrl,
              decoration: InputDecoration(labelText: "Título"),
            ),
            TextField(
              controller: autorCtrl,
              decoration: InputDecoration(labelText: "Autor"),
            ),
            TextField(
              controller: areaCtrl,
              decoration: InputDecoration(labelText: "Área"),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(onPressed: _buscar, child: Text("🔍 Buscar")),
                TextButton(onPressed: _limpiar, child: Text("🧹 Limpiar")),
              ],
            ),
            SizedBox(height: 12),
            Expanded(
              child: libros.isEmpty
                  ? Center(child: Text("No se encontraron libros"))
                  : ListView.builder(
                      itemCount: libros.length,
                      itemBuilder: (context, index) {
                        final libro = libros[index];
                        return Card(
                          child: ListTile(
                            title: Text(libro["titulo"]),
                            subtitle: Text("Autor: ${libro["autor"]} • Área: ${libro["area"]}"),
                            trailing: Icon(Icons.arrow_forward_ios),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => DetalleLibroScreen(libro: libro),
                                ),
                              );
                            },
                          ),
                        );
                      },
                    ),
            )
          ],
        ),
      ),
    );
  }
}
