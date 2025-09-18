const express = require("express");
const router = express.Router();
const multer = require("multer");
const upload = multer({ dest: "uploads/" });
const { uploadEstudiantes } = require("../../controllers/adminController");
const verificarToken = require("../../middlewares/authMiddleware");

// Subir estudiantes desde Excel
router.post("/upload", verificarToken, upload.single("file"), uploadEstudiantes);

module.exports = router;
