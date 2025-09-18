const express = require("express");
const router = express.Router();
const { devolverPrestamo, listarActivos, historialUsuario } = require("../controllers/prestamoController");
const verificarToken = require("../middlewares/authMiddleware");

// Bibliotecario/Admin
router.get("/activos", verificarToken, listarActivos);

// Estudiante/Profesor → historial de préstamos
router.get("/historial", verificarToken, historialUsuario);

// Devolver préstamo
router.put("/:id/devolver", verificarToken, devolverPrestamo);

module.exports = router;
