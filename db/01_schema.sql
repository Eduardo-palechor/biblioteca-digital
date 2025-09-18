CREATE DATABASE IF NOT EXISTS biblioteca_digital;
USE biblioteca_digital;



DROP TABLE IF EXISTS devoluciones;
DROP TABLE IF EXISTS prestamos;
DROP TABLE IF EXISTS solicitudes;
DROP TABLE IF EXISTS ejemplares;
DROP TABLE IF EXISTS libros;
DROP TABLE IF EXISTS usuarios;


-- TABLA USUARIOS
CREATE TABLE usuarios (
    id_usuario INT AUTO_INCREMENT PRIMARY KEY,
    documento VARCHAR(20) NOT NULL UNIQUE,
    nombre VARCHAR(100) NOT NULL,
    rol ENUM('estudiante','profesor','bibliotecario','admin') NOT NULL,
    contrasena VARCHAR(255) NOT NULL,
    estado ENUM('activo','inactivo') DEFAULT 'activo'
);


-- TABLA LIBROS
CREATE TABLE libros (
    id_libro INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(200) NOT NULL,
    autor VARCHAR(150) NOT NULL,
    area VARCHAR(100) NOT NULL,
    total_ejemplares INT DEFAULT 0
);


-- TABLA EJEMPLARES
CREATE TABLE ejemplares (
    id_ejemplar INT AUTO_INCREMENT PRIMARY KEY,
    id_libro INT NOT NULL,
    condicion ENUM('nuevo','bueno','regular','malo') DEFAULT 'bueno',
    disponibilidad ENUM('disponible','prestado','reservado') DEFAULT 'disponible',
    FOREIGN KEY (id_libro) REFERENCES libros(id_libro) ON DELETE CASCADE
);


-- TABLA SOLICITUDES
CREATE TABLE solicitudes (
    id_solicitud INT AUTO_INCREMENT PRIMARY KEY,
    id_usuario INT NOT NULL,
    id_ejemplar INT NOT NULL,
    estado ENUM('pendiente','aprobada','rechazada') DEFAULT 'pendiente',
    fecha TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario),
    FOREIGN KEY (id_ejemplar) REFERENCES ejemplares(id_ejemplar)
);


-- TABLA PRESTAMOS
CREATE TABLE prestamos (
    id_prestamo INT AUTO_INCREMENT PRIMARY KEY,
    id_solicitud INT NOT NULL,
    fecha_inicio TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    estado ENUM('activo','devuelto') DEFAULT 'activo',
    FOREIGN KEY (id_solicitud) REFERENCES solicitudes(id_solicitud)
);


-- TABLA DEVOLUCIONES
CREATE TABLE devoluciones (
    id_devolucion INT AUTO_INCREMENT PRIMARY KEY,
    id_prestamo INT NOT NULL,
    fecha_fin TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    nueva_condicion ENUM('nuevo','bueno','regular','malo'),
    FOREIGN KEY (id_prestamo) REFERENCES prestamos(id_prestamo)
);
