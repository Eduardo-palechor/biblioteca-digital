const jwt = require("jsonwebtoken");
const bcrypt = require("bcryptjs");
const Usuario = require("../models/Usuario");

const login = async (req, res) => {
  try {
    const { documento, contrasena } = req.body;

    // Buscar usuario
    const usuario = await Usuario.findOne({ where: { documento } });
    if (!usuario) {
      return res.status(401).json({ error: "Credenciales inválidas" });
    }

    // Comparar contraseñas (ahora son texto plano, luego las encriptamos)
    const esValido = contrasena === usuario.contrasena || bcrypt.compareSync(contrasena, usuario.contrasena);
    if (!esValido) {
      return res.status(401).json({ error: "Credenciales inválidas" });
    }

    // Generar JWT
    const token = jwt.sign(
      { id: usuario.id_usuario, rol: usuario.rol },
      process.env.JWT_SECRET,
      { expiresIn: "1h" }
    );

    res.json({
      message: "Login exitoso",
      token,
      usuario: {
        id: usuario.id_usuario,
        nombre: usuario.nombre,
        rol: usuario.rol
      }
    });
  } catch (error) {
    res.status(500).json({ error: "Error en el servidor", detalle: error.message });
  }
};

module.exports = { login };
