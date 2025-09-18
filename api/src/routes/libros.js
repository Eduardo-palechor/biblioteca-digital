const express = require("express");
const router = express.Router();
const { listarLibros, detalleLibro } = require("../controllers/libroController");
const verificarToken = require("../middlewares/authMiddleware");

// Ruta para listar libros con filtros
router.get("/", verificarToken, listarLibros);

// Ruta para detalle de libro con ejemplares
router.get("/:id", verificarToken, detalleLibro);

module.exports = router;
