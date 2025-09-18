class Ejemplar {
  final int idEjemplar;
  final String condicion;
  final String disponibilidad;

  Ejemplar({
    required this.idEjemplar,
    required this.condicion,
    required this.disponibilidad,
  });

  factory Ejemplar.fromJson(Map<String, dynamic> json) {
    return Ejemplar(
      idEjemplar: json['id_ejemplar'],
      condicion: json['condicion'],
      disponibilidad: json['disponibilidad'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id_ejemplar': idEjemplar,
      'condicion': condicion,
      'disponibilidad': disponibilidad,
    };
  }
}

class Libro {
  final int idLibro;
  final String titulo;
  final String autor;
  final String area;
  final int totalEjemplares;
  final List<Ejemplar>? ejemplares; // opcional, solo viene en detalle

  Libro({
    required this.idLibro,
    required this.titulo,
    required this.autor,
    required this.area,
    required this.totalEjemplares,
    this.ejemplares,
  });

  factory Libro.fromJson(Map<String, dynamic> json) {
    return Libro(
      idLibro: json['id_libro'],
      titulo: json['titulo'],
      autor: json['autor'],
      area: json['area'],
      totalEjemplares: json['total_ejemplares'] ?? 0,
      ejemplares: json['Ejemplars'] != null
          ? (json['Ejemplars'] as List)
              .map((e) => Ejemplar.fromJson(e))
              .toList()
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id_libro': idLibro,
      'titulo': titulo,
      'autor': autor,
      'area': area,
      'total_ejemplares': totalEjemplares,
      'Ejemplars': ejemplares?.map((e) => e.toJson()).toList(),
    };
  }
}
