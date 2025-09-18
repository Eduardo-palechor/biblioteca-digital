class Usuario {
  final int idUsuario;
  final String documento;
  final String nombre;
  final String rol;
  final String estado;

  Usuario({
    required this.idUsuario,
    required this.documento,
    required this.nombre,
    required this.rol,
    required this.estado,
  });

  factory Usuario.fromJson(Map<String, dynamic> json) {
    return Usuario(
      idUsuario: json['id_usuario'] ?? json['id'] ?? 0,
      documento: json['documento'] ?? '',
      nombre: json['nombre'] ?? '',
      rol: json['rol'] ?? '',
      estado: json['estado'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id_usuario': idUsuario,
      'documento': documento,
      'nombre': nombre,
      'rol': rol,
      'estado': estado,
    };
  }
}

/// Modelo para manejar la respuesta del login
class LoginResponse {
  final String token;
  final Usuario usuario;

  LoginResponse({
    required this.token,
    required this.usuario,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      token: json['token'],
      usuario: Usuario.fromJson(json['usuario']),
    );
  }
}
