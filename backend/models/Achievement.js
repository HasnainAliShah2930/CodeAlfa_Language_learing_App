const { DataTypes } = require('sequelize');

module.exports = (sequelize) => {
  return sequelize.define(
    'Achievement',
    {
      id: { type: DataTypes.INTEGER, autoIncrement: true, primaryKey: true },
      title: { type: DataTypes.STRING(150), allowNull: false },
      description: { type: DataTypes.STRING(255), allowNull: false },
      badge_image: { type: DataTypes.STRING(255), allowNull: true },
    },
    {
      tableName: 'achievements',
      timestamps: false,
    }
  );
};
