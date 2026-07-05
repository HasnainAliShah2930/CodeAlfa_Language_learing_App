const { DataTypes } = require('sequelize');

module.exports = (sequelize) => {
  return sequelize.define(
    'Progress',
    {
      id: { type: DataTypes.INTEGER, autoIncrement: true, primaryKey: true },
      user_id: { type: DataTypes.INTEGER, allowNull: false },
      lesson_id: { type: DataTypes.INTEGER, allowNull: false },
      completed: { type: DataTypes.BOOLEAN, defaultValue: false },
      score: { type: DataTypes.INTEGER, defaultValue: 0 },
    },
    {
      tableName: 'progress',
      timestamps: true,
      createdAt: false,
      updatedAt: 'updated_at',
    }
  );
};
