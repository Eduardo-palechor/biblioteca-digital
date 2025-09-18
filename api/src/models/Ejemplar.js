const { DataTypes } = require("sequelize");
const sequelize = require("../config/db");
const Libro = require("./Libro");

const Ejemplar = sequelize.define(
  "Ejemplar",
  {
    id_ejemplar: { type: DataTypes.INTEGER, primaryKey: true, autoIncrement: true },
    id_libro: { type: DataTypes.INTEGER, allowNull: false },
    condicion: { type: DataTypes.ENUM("nuevo", "bueno", "regular", "malo"), defaultValue: "bueno" },
    disponibilidad: { type: DataTypes.ENUM("disponible", "prestado", "reservado"), defaultValue: "disponible" },
  },
  {
    tableName: "ejemplares",
    timestamps: false,
  }
);

// Relación: Un libro tiene muchos ejemplares
Libro.hasMany(Ejemplar, { foreignKey: "id_libro" });
Ejemplar.belongsTo(Libro, { foreignKey: "id_libro" });

module.exports = Ejemplar;
