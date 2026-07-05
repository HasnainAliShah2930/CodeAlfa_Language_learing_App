const { DataTypes } = require('sequelize');

module.exports = (sequelize) => {
  return sequelize.define(
    'QuizResult',
    {
      id: { type: DataTypes.INTEGER, autoIncrement: true, primaryKey: true },
      user_id: { type: DataTypes.INTEGER, allowNull: false },
      quiz_id: { type: DataTypes.INTEGER, allowNull: false },
      score: { type: DataTypes.INTEGER, allowNull: false },
      total_questions: { type: DataTypes.INTEGER, allowNull: false },
    },
    {
      tableName: 'quiz_results',
      timestamps: true,
      createdAt: 'created_at',
      updatedAt: false,
    }
  );
};
