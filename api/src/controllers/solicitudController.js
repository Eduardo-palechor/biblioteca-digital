const Solicitud = require("../models/Solicitud");
const Ejemplar = require("../models/Ejemplar");
const Usuario = require("../models/Usuario");
const Prestamo = require("../models/Prestamo");

// 📌 Crear solicitud (Estudiante/Profesor)
const crearSolicitud = async (req, res) => {
  try {
    const { id_ejemplar } = req.body;
    const id_usuario = req.user.id;

    const ejemplar = await Ejemplar.findByPk(id_ejemplar);
    if (!ejemplar) {
      return res.status(404).json({ error: "Ejemplar no encontrado" });
    }

    if (ejemplar.disponibilidad !== "disponible") {
      return res.status(400).json({ error: "El ejemplar no está disponible para solicitud" });
    }

    const solicitud = await Solicitud.create({
      id_usuario,
      id_ejemplar,
      estado: "pendiente",
    });

    res.status(201).json({
      message: "Solicitud creada exitosamente",
      solicitud,
    });
  } catch (error) {
    res.status(500).json({ error: "Error al crear solicitud", detalle: error.message });
  }
};

// 📌 Listar solicitudes pendientes (Bibliotecario)
const listarPendientes = async (req, res) => {
  try {
    const pendientes = await Solicitud.findAll({
      where: { estado: "pendiente" },
      include: [
        { model: Usuario, attributes: ["id_usuario", "nombre", "rol"] },
        { model: Ejemplar, attributes: ["id_ejemplar", "disponibilidad"] },
      ],
    });

    res.json(pendientes);
  } catch (error) {
    res.status(500).json({ error: "Error al listar solicitudes pendientes", detalle: error.message });
  }
};

// 📌 Ver mis solicitudes (Estudiante/Profesor)
const listarMisSolicitudes = async (req, res) => {
  try {
    const id_usuario = req.user.id;

    const solicitudes = await Solicitud.findAll({
      where: { id_usuario },
      include: [
        {
          model: Ejemplar,
          attributes: ["id_ejemplar", "condicion", "disponibilidad"],
        },
      ],
      order: [["createdAt", "DESC"]],
    });

    res.json(solicitudes);
  } catch (error) {
    res.status(500).json({ error: "Error al listar tus solicitudes", detalle: error.message });
  }
};

// 📌 Aprobar solicitud (Bibliotecario)
const aprobarSolicitud = async (req, res) => {
  try {
    const { id } = req.params;

    const solicitud = await Solicitud.findByPk(id, { include: [Usuario, Ejemplar] });
    if (!solicitud) {
      return res.status(404).json({ error: "Solicitud no encontrada" });
    }

    if (solicitud.estado !== "pendiente") {
      return res.status(400).json({ error: "La solicitud ya fue gestionada" });
    }

    const ejemplar = await Ejemplar.findByPk(solicitud.id_ejemplar);
    if (ejemplar.disponibilidad !== "disponible") {
      return res.status(400).json({ error: "El ejemplar ya no está disponible" });
    }

    solicitud.estado = "aprobada";
    await solicitud.save();

    ejemplar.disponibilidad = "prestado";
    await ejemplar.save();

    const prestamo = await Prestamo.create({
      id_solicitud: solicitud.id_solicitud,
      estado: "activo",
    });

    res.json({
      message: "Solicitud aprobada y préstamo creado",
      solicitud,
      prestamo,
    });
  } catch (error) {
    res.status(500).json({ error: "Error al aprobar solicitud", detalle: error.message });
  }
};

// 📌 Obtener ejemplares disponibles por libro
const obtenerEjemplaresPorLibro = async (req, res) => {
  const { idLibro } = req.params;

  try {
    const ejemplares = await Ejemplar.findAll({
      where: {
        id_libro: idLibro,
        disponibilidad: "disponible",
      },
      attributes: ["id_ejemplar", "condicion", "disponibilidad"],
    });

    res.json({ ejemplares });
  } catch (error) {
    console.error("❌ Error al obtener ejemplares:", error);
    res.status(500).json({ error: "Error al obtener ejemplares disponibles" });
  }
};

module.exports = {
  crearSolicitud,
  listarPendientes,
  listarMisSolicitudes,     
  aprobarSolicitud,
  obtenerEjemplaresPorLibro,
};
