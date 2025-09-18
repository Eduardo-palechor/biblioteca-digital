const { DataTypes } = require("sequelize");
const sequelize = require("../config/db");

const Usuario = sequelize.define(
  "Usuario",
  {
    id_usuario: { type: DataTypes.INTEGER, primaryKey: true, autoIncrement: true },
    documento: { type: DataTypes.STRING(20), unique: true, allowNull: false },
    nombre: { type: DataTypes.STRING(100), allowNull: false },
    rol: { type: DataTypes.ENUM("estudiante", "profesor", "bibliotecario", "admin"), allowNull: false },
    contrasena: { type: DataTypes.STRING(255), allowNull: false },
    estado: { type: DataTypes.ENUM("activo", "inactivo"), defaultValue: "activo" }
  },
  {
    tableName: "usuarios",
    timestamps: false
  }
);

module.exports = Usuario;
