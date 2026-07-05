const { DataTypes } = require('sequelize');

module.exports = (sequelize) => {
  return sequelize.define(
    'Phrase',
    {
      id: { type: DataTypes.INTEGER, autoIncrement: true, primaryKey: true },
      language_id: { type: DataTypes.INTEGER, allowNull: false },
      phrase: { type: DataTypes.STRING(255), allowNull: false },
      translation: { type: DataTypes.STRING(255), allowNull: false },
      audio_url: { type: DataTypes.STRING(255), allowNull: true },
      category: { type: DataTypes.STRING(100), defaultValue: 'General' },
    },
    {
      tableName: 'phrases',
      timestamps: false,
    }
  );
};
