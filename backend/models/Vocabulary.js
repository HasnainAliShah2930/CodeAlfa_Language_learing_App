const { DataTypes } = require('sequelize');

module.exports = (sequelize) => {
  return sequelize.define(
    'Vocabulary',
    {
      id: { type: DataTypes.INTEGER, autoIncrement: true, primaryKey: true },
      lesson_id: { type: DataTypes.INTEGER, allowNull: false },
      word: { type: DataTypes.STRING(150), allowNull: false },
      meaning: { type: DataTypes.STRING(255), allowNull: false },
      pronunciation: { type: DataTypes.STRING(255), allowNull: true },
      audio_url: { type: DataTypes.STRING(255), allowNull: true },
      example_sentence: { type: DataTypes.STRING(255), allowNull: true },
      category: { type: DataTypes.STRING(100), defaultValue: 'General' },
    },
    {
      tableName: 'vocabulary',
      timestamps: false,
    }
  );
};
