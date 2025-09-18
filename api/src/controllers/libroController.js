const { Op, fn, col, where } = require("sequelize");
const Libro = require("../models/Libro");
const Ejemplar = require("../models/Ejemplar");

// 📌 Listar libros con filtros y paginación
const listarLibros = async (req, res) => {
  try {
    const { titulo, autor, area, page = 1, limit = 5 } = req.query;

    // filtros dinámicos (case-insensitive)
    const filtros = {};
    if (titulo) {
      filtros.titulo = where(fn("LOWER", col("titulo")), {
        [Op.like]: `%${titulo.toLowerCase()}%`,
      });
    }
    if (autor) {
      filtros.autor = where(fn("LOWER", col("autor")), {
        [Op.like]: `%${autor.toLowerCase()}%`,
      });
    }
    if (area) {
      filtros.area = where(fn("LOWER", col("area")), {
        [Op.like]: `%${area.toLowerCase()}%`,
      });
    }

    const offset = (page - 1) * limit;

    const libros = await Libro.findAndCountAll({
      where: filtros,
      limit: parseInt(limit),
      offset: parseInt(offset),
    });

    res.json({
      total: libros.count,
      pagina: parseInt(page),
      resultados: libros.rows,
    });
  } catch (error) {
    res.status(500).json({ error: "Error al listar libros", detalle: error.message });
  }
};

// 📌 Detalle de un libro con ejemplares
const detalleLibro = async (req, res) => {
  try {
    const { id } = req.params;

    const libro = await Libro.findByPk(id, {
      include: [
        {
          model: Ejemplar,
          attributes: ["id_ejemplar", "condicion", "disponibilidad"],
        },
      ],
    });

    if (!libro) {
      return res.status(404).json({ error: "Libro no encontrado" });
    }

    res.json(libro);
  } catch (error) {
    res.status(500).json({ error: "Error al obtener detalle", detalle: error.message });
  }
};

module.exports = { listarLibros, detalleLibro };
