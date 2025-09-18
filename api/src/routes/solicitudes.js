const express = require("express");
const router = express.Router();
const {
  crearSolicitud,
  listarPendientes,
  aprobarSolicitud,
  obtenerEjemplaresPorLibro,
  listarMisSolicitudes, // 👈 este también lo estás usando
} = require("../controllers/solicitudController");

//Agrega esta línea para que funcione el middleware de autenticación
const authMiddleware = require("../middlewares/authMiddleware");

// Rutas protegidas
router.post("/", authMiddleware, crearSolicitud);
router.get("/mias", authMiddleware, listarMisSolicitudes); // esta línea te daba el error
router.get("/pendientes", authMiddleware, listarPendientes);
router.put("/aprobar/:id", authMiddleware, aprobarSolicitud);
router.get("/ejemplares/:idLibro", authMiddleware, obtenerEjemplaresPorLibro);

module.exports = router;
