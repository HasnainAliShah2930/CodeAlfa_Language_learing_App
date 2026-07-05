const { DataTypes } = require('sequelize');

module.exports = (sequelize) => {
  return sequelize.define(
    'Language',
    {
      id: { type: DataTypes.INTEGER, autoIncrement: true, primaryKey: true },
      language_name: { type: DataTypes.STRING(100), allowNull: false },
      language_image: { type: DataTypes.STRING(255), allowNull: true },
    },
    {
      tableName: 'languages',
      timestamps: true,
      createdAt: 'created_at',
      updatedAt: false,
    }
  );
};
