const Usuario = require("../models/Usuario");
const bcrypt = require("bcryptjs");

// Crear usuario manual (ej: estudiante o bibliotecario)
const crearUsuario = async (req, res) => {
  try {
    const { documento, nombre, rol, contrasena } = req.body;

    // Verificar duplicados
    const existente = await Usuario.findOne({ where: { documento } });
    if (existente) {
      return res.status(400).json({ error: `Documento duplicado: ${documento}` });
    }

    // Validar datos mínimos
    if (!documento || !nombre || !rol || !contrasena) {
      return res.status(400).json({ error: "Faltan datos obligatorios" });
    }

    // Encriptar contraseña
    const hashed = bcrypt.hashSync(contrasena, 10);

    const usuario = await Usuario.create({
      documento,
      nombre,
      rol,
      contrasena: hashed,
      estado: "activo",
      primer_ingreso: true, // 👈 Nuevo campo
    });

    res.status(201).json({
      message: "✅ Usuario creado exitosamente",
      usuario: {
        id_usuario: usuario.id_usuario,
        documento: usuario.documento,
        nombre: usuario.nombre,
        rol: usuario.rol,
        estado: usuario.estado,
        primer_ingreso: usuario.primer_ingreso,
      },
    });
  } catch (error) {
    res.status(500).json({ error: "Error al crear usuario", detalle: error.message });
  }
};

// Listar todos o filtrados por rol
const listarUsuarios = async (req, res) => {
  try {
    const { rol } = req.query; // Ej: /usuarios?rol=estudiante

    const filtro = rol ? { rol } : {};

    const usuarios = await Usuario.findAll({
      where: filtro,
      attributes: ["id_usuario", "documento", "nombre", "rol", "estado", "primer_ingreso"],
    });

    res.json(usuarios);
  } catch (error) {
    res.status(500).json({ error: "Error al listar usuarios", detalle: error.message });
  }
};

// Cambiar contraseña
const cambiarPassword = async (req, res) => {
  try {
    const { id } = req.user; // obtenido desde authMiddleware
    const { nuevaContrasena } = req.body;

    if (!nuevaContrasena) {
      return res.status(400).json({ error: "Debes ingresar la nueva contraseña" });
    }

    const usuario = await Usuario.findByPk(id);
    if (!usuario) {
      return res.status(404).json({ error: "Usuario no encontrado" });
    }

    // Validaciones
    if (nuevaContrasena === usuario.documento) {
      return res.status(400).json({ error: "La contraseña no puede ser igual al documento" });
    }
    if (nuevaContrasena.length < 6) {
      return res.status(400).json({ error: "La contraseña debe tener al menos 6 caracteres" });
    }

    // Encriptar y guardar
    usuario.contrasena = bcrypt.hashSync(nuevaContrasena, 10);
    usuario.primer_ingreso = false;
    await usuario.save();

    res.json({ message: "✅ Contraseña actualizada correctamente" });
  } catch (error) {
    res.status(500).json({ error: "Error al cambiar contraseña", detalle: error.message });
  }
};

module.exports = { crearUsuario, listarUsuarios, cambiarPassword };
