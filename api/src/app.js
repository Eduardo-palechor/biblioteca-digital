const express = require("express");
const cors = require("cors");
const sequelize = require("./config/db");

// Rutas principales
const authRoutes = require("./routes/auth");
const librosRoutes = require("./routes/libros");
const solicitudesRoutes = require("./routes/solicitudes");
const prestamoRoutes = require("./routes/prestamos");

// Rutas de administración (separadas en carpeta admin)
const usuariosRoutes = require("./routes/admin/usuarios");
const estudiantesRoutes = require("./routes/admin/estudiantes");

const app = express();

app.use(cors());
app.use(express.json());

// Endpoints principales
app.use("/auth", authRoutes);
app.use("/libros", librosRoutes);
app.use("/solicitudes", solicitudesRoutes);
app.use("/prestamos", prestamoRoutes);

// Endpoints de administración
app.use("/admin/usuarios", usuariosRoutes);
app.use("/admin/estudiantes", estudiantesRoutes);

// Ruta de prueba
app.get("/", (req, res) => {
  res.json({ message: "API Biblioteca Digital funcionando 🚀" });
});

// Conexión a la BD
(async () => {
  try {
    await sequelize.authenticate();
    console.log("✅ Conectado a MySQL");
  } catch (error) {
    console.error("❌ Error en la conexión a la BD:", error);
  }
})();

module.exports = app;
