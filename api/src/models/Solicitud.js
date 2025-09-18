const { DataTypes } = require("sequelize");
const sequelize = require("../config/db");
const Usuario = require("./Usuario");
const Ejemplar = require("./Ejemplar");

const Solicitud = sequelize.define(
  "Solicitud",
  {
    id_solicitud: { type: DataTypes.INTEGER, primaryKey: true, autoIncrement: true },
    id_usuario: { type: DataTypes.INTEGER, allowNull: false },
    id_ejemplar: { type: DataTypes.INTEGER, allowNull: false },
    estado: { type: DataTypes.ENUM("pendiente", "aprobada", "rechazada"), defaultValue: "pendiente" },
    fecha: { type: DataTypes.DATE, defaultValue: DataTypes.NOW },
  },
  {
    tableName: "solicitudes",
    ttimestamps: true,

  }
);

// Relaciones
Usuario.hasMany(Solicitud, { foreignKey: "id_usuario" });
Solicitud.belongsTo(Usuario, { foreignKey: "id_usuario" });

Ejemplar.hasMany(Solicitud, { foreignKey: "id_ejemplar" });
Solicitud.belongsTo(Ejemplar, { foreignKey: "id_ejemplar" });

module.exports = Solicitud;
