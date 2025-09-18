const { DataTypes } = require("sequelize");
const sequelize = require("../config/db");
const Solicitud = require("./Solicitud");

const Prestamo = sequelize.define(
  "Prestamo",
  {
    id_prestamo: { type: DataTypes.INTEGER, primaryKey: true, autoIncrement: true },
    id_solicitud: { type: DataTypes.INTEGER, allowNull: false },
    fecha_inicio: { type: DataTypes.DATE, defaultValue: DataTypes.NOW },
    estado: { type: DataTypes.ENUM("activo", "devuelto"), defaultValue: "activo" },
  },
  {
    tableName: "prestamos",
    timestamps: false,
  }
);

// Relación: un préstamo pertenece a una solicitud
Solicitud.hasOne(Prestamo, { foreignKey: "id_solicitud" });
Prestamo.belongsTo(Solicitud, { foreignKey: "id_solicitud" });

module.exports = Prestamo;
