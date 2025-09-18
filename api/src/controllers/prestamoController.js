const Prestamo = require("../models/Prestamo");
const Ejemplar = require("../models/Ejemplar");
const Solicitud = require("../models/Solicitud");
const Usuario = require("../models/Usuario");

// 📌 Devolver préstamo
const devolverPrestamo = async (req, res) => {
  try {
    const { id } = req.params;

    // Buscar préstamo
    const prestamo = await Prestamo.findByPk(id);
    if (!prestamo) {
      return res.status(404).json({ error: "Préstamo no encontrado" });
    }

    if (prestamo.estado === "devuelto") {
      return res.status(400).json({ error: "El préstamo ya fue devuelto" });
    }

    // Cambiar estado del préstamo
    prestamo.estado = "devuelto";
    prestamo.fecha_fin = new Date();
    await prestamo.save();

    // Liberar ejemplar
    const ejemplar = await Ejemplar.findByPk(prestamo.id_ejemplar);
    if (ejemplar) {
      ejemplar.disponibilidad = "disponible";
      await ejemplar.save();
    }

    res.json({
      message: "Préstamo devuelto correctamente",
      prestamo,
    });
  } catch (error) {
    res.status(500).json({ error: "Error al devolver préstamo", detalle: error.message });
  }
};

// 📌 Listar préstamos activos (bibliotecario/admin)
const listarActivos = async (req, res) => {
  try {
    const prestamos = await Prestamo.findAll({
      where: { estado: "activo" },
      include: [
        { model: Solicitud, include: [Usuario, Ejemplar] }
      ]
    });
    res.json(prestamos);
  } catch (error) {
    res.status(500).json({ error: "Error al listar préstamos activos", detalle: error.message });
  }
};

// 📌 Historial de préstamos de un usuario (estudiante/profesor)
const historialUsuario = async (req, res) => {
  try {
    const id_usuario = req.user.id; // viene del token
    const prestamos = await Prestamo.findAll({
      include: [
        { model: Solicitud, where: { id_usuario }, include: [Ejemplar] }
      ]
    });
    res.json(prestamos);
  } catch (error) {
    res.status(500).json({ error: "Error al obtener historial", detalle: error.message });
  }
};

module.exports = { devolverPrestamo, listarActivos, historialUsuario };
