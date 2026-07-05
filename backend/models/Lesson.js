const { DataTypes } = require('sequelize');

module.exports = (sequelize) => {
  return sequelize.define(
    'Lesson',
    {
      id: { type: DataTypes.INTEGER, autoIncrement: true, primaryKey: true },
      language_id: { type: DataTypes.INTEGER, allowNull: false },
      lesson_title: { type: DataTypes.STRING(150), allowNull: false },
      lesson_description: { type: DataTypes.TEXT, allowNull: true },
      lesson_level: { type: DataTypes.STRING(50), defaultValue: 'Beginner' },
      lesson_video: { type: DataTypes.STRING(255), allowNull: true },
      lesson_order: { type: DataTypes.INTEGER, defaultValue: 0 },
    },
    {
      tableName: 'lessons',
      timestamps: true,
      createdAt: 'created_at',
      updatedAt: false,
    }
  );
};
