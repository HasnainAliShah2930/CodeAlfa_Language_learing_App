const { DataTypes } = require('sequelize');

module.exports = (sequelize) => {
  return sequelize.define(
    'Quiz',
    {
      id: { type: DataTypes.INTEGER, autoIncrement: true, primaryKey: true },
      lesson_id: { type: DataTypes.INTEGER, allowNull: false },
      quiz_title: { type: DataTypes.STRING(150), allowNull: false },
      total_questions: { type: DataTypes.INTEGER, defaultValue: 0 },
    },
    {
      tableName: 'quizzes',
      timestamps: false,
    }
  );
};
