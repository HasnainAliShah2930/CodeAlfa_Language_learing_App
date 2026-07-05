const { DataTypes } = require('sequelize');

module.exports = (sequelize) => {
  return sequelize.define(
    'UserAchievement',
    {
      id: { type: DataTypes.INTEGER, autoIncrement: true, primaryKey: true },
      user_id: { type: DataTypes.INTEGER, allowNull: false },
      achievement_id: { type: DataTypes.INTEGER, allowNull: false },
    },
    {
      tableName: 'user_achievements',
      timestamps: true,
      createdAt: 'earned_at',
      updatedAt: false,
    }
  );
};
