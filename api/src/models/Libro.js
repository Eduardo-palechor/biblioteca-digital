const { DataTypes } = require("sequelize");
const sequelize = require("../config/db");

const Libro = sequelize.define(
  "Libro",
  {
    id_libro: { type: DataTypes.INTEGER, primaryKey: true, autoIncrement: true },
    titulo: { type: DataTypes.STRING(200), allowNull: false },
    autor: { type: DataTypes.STRING(150), allowNull: false },
    area: { type: DataTypes.STRING(100), allowNull: false },
    total_ejemplares: { type: DataTypes.INTEGER, defaultValue: 0 },
  },
  {
    tableName: "libros",
    timestamps: false,
  }
);

module.exports = Libro;
