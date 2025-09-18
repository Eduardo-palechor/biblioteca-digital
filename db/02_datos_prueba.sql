USE biblioteca_digital;

-- =========================
-- USUARIOS
-- =========================
INSERT INTO usuarios (documento, nombre, rol, contrasena, estado) VALUES
('1001', 'Juan Pérez', 'estudiante', '1234', 'activo'),
('1002', 'María Gómez', 'estudiante', '1234', 'activo'),
('2001', 'Carlos Ruiz', 'profesor', '1234', 'activo'),
('3001', 'Laura Torres', 'bibliotecario', '1234', 'activo'),
('4001', 'Admin General', 'admin', '1234', 'activo');

-- =========================
-- LIBROS
-- =========================
INSERT INTO libros (titulo, autor, area, total_ejemplares) VALUES
('Introducción a la Programación', 'Luis Ramírez', 'Informática', 2),
('Álgebra Lineal', 'Ana Rodríguez', 'Matemáticas', 2),
('Historia de Colombia', 'Pedro Martínez', 'Historia', 1);

-- =========================
-- EJEMPLARES
-- =========================
INSERT INTO ejemplares (id_libro, condicion, disponibilidad) VALUES
(1, 'nuevo', 'disponible'),
(1, 'bueno', 'disponible'),
(2, 'nuevo', 'disponible'),
(2, 'regular', 'disponible'),
(3, 'bueno', 'disponible');

-- =========================
-- SOLICITUDES
-- =========================
-- Juan Pérez pide el ejemplar 1
INSERT INTO solicitudes (id_usuario, id_ejemplar, estado) VALUES
(1, 1, 'pendiente');

-- =========================
-- PRESTAMOS
-- =========================
-- Ninguno todavía, se crean cuando el bibliotecario apruebe

-- =========================
-- DEVOLUCIONES
-- =========================
-- Vacío inicialmente
