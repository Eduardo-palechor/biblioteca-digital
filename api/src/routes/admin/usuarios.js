const express = require("express");
const router = express.Router();
const { crearUsuario, listarUsuarios } = require("../../controllers/usuarioController");
const verificarToken = require("../../middlewares/authMiddleware");

// Crear profesor/admin
router.post("/", verificarToken, crearUsuario);

// Listar usuarios (todos o por rol)
router.get("/", verificarToken, listarUsuarios);



module.exports = router;
