const Usuario = require("../models/Usuario");
const XLSX = require("xlsx");

// 📌 Cargar estudiantes desde Excel
const uploadEstudiantes = async (req, res) => {
  try {
    if (!req.file) return res.status(400).json({ error: "Debe subir un archivo .xlsx" });

    const workbook = XLSX.readFile(req.file.path);
    const sheet = workbook.Sheets[workbook.SheetNames[0]];
    const data = XLSX.utils.sheet_to_json(sheet);

    const estudiantes = [];
    for (let row of data) {
      if (!row.documento || !row.nombre) {
        return res.status(400).json({ error: "El archivo debe tener columnas: documento, nombre" });
      }

      // Validar duplicados
      const existe = await Usuario.findOne({ where: { documento: row.documento } });
      if (existe) {
        return res.status(400).json({ error: `Documento duplicado: ${row.documento}` });
      }

      estudiantes.push({
        documento: row.documento.toString(),
        nombre: row.nombre,
        rol: "estudiante",
        contrasena: "1234", // inicial (debe cambiar en primer login)
        estado: "activo",
      });
    }

    await Usuario.bulkCreate(estudiantes); // inserción múltiple
    res.json({ message: "Estudiantes cargados exitosamente", cantidad: estudiantes.length });
  } catch (error) {
    res.status(500).json({ error: "Error al cargar estudiantes", detalle: error.message });
  }
};

// 📌 Crear usuario (profesor/admin)
const crearUsuario = async (req, res) => {
  try {
    const { documento, nombre, rol, contrasena } = req.body;

    if (!["profesor", "admin"].includes(rol)) {
      return res.status(400).json({ error: "Rol no válido. Debe ser profesor o admin." });
    }

    if (contrasena === documento) {
      return res.status(400).json({ error: "La contraseña no puede ser igual al documento" });
    }

    const existe = await Usuario.findOne({ where: { documento } });
    if (existe) {
      return res.status(400).json({ error: "El documento ya está registrado" });
    }

    const usuario = await Usuario.create({
      documento,
      nombre,
      rol,
      contrasena,
      estado: "activo",
    });

    res.status(201).json({ message: "Usuario creado exitosamente", usuario });
  } catch (error) {
    res.status(500).json({ error: "Error al crear usuario", detalle: error.message });
  }
};

module.exports = { uploadEstudiantes, crearUsuario };
