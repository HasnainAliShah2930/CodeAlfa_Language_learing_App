const { DataTypes } = require('sequelize');

module.exports = (sequelize) => {
  return sequelize.define(
    'QuizQuestion',
    {
      id: { type: DataTypes.INTEGER, autoIncrement: true, primaryKey: true },
      quiz_id: { type: DataTypes.INTEGER, allowNull: false },
      question: { type: DataTypes.STRING(255), allowNull: false },
      option1: { type: DataTypes.STRING(150), allowNull: false },
      option2: { type: DataTypes.STRING(150), allowNull: false },
      option3: { type: DataTypes.STRING(150), allowNull: false },
      option4: { type: DataTypes.STRING(150), allowNull: false },
      correct_answer: { type: DataTypes.INTEGER, allowNull: false },
    },
    {
      tableName: 'quiz_questions',
      timestamps: false,
    }
  );
};
