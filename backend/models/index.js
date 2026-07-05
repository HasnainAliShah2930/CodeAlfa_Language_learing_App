const { Sequelize } = require('sequelize');
require('dotenv').config();

const sequelize = new Sequelize(
  process.env.DB_NAME || 'language_learning',
  process.env.DB_USER || 'root',
  process.env.DB_PASSWORD || '',
  {
    host: process.env.DB_HOST || 'localhost',
    dialect: 'mysql',
    logging: false,
  }
);

const User = require('./User')(sequelize);
const Language = require('./Language')(sequelize);
const Lesson = require('./Lesson')(sequelize);
const Vocabulary = require('./Vocabulary')(sequelize);
const Phrase = require('./Phrase')(sequelize);
const Quiz = require('./Quiz')(sequelize);
const QuizQuestion = require('./QuizQuestion')(sequelize);
const QuizResult = require('./QuizResult')(sequelize);
const Progress = require('./Progress')(sequelize);
const Achievement = require('./Achievement')(sequelize);
const UserAchievement = require('./UserAchievement')(sequelize);

// Associations (mirrors the foreign keys in schema.sql)
Language.hasMany(Lesson, { foreignKey: 'language_id', onDelete: 'CASCADE' });
Lesson.belongsTo(Language, { foreignKey: 'language_id' });

Language.hasMany(Phrase, { foreignKey: 'language_id', onDelete: 'CASCADE' });
Phrase.belongsTo(Language, { foreignKey: 'language_id' });

Lesson.hasMany(Vocabulary, { foreignKey: 'lesson_id', onDelete: 'CASCADE' });
Vocabulary.belongsTo(Lesson, { foreignKey: 'lesson_id' });

Lesson.hasMany(Quiz, { foreignKey: 'lesson_id', onDelete: 'CASCADE' });
Quiz.belongsTo(Lesson, { foreignKey: 'lesson_id' });

Quiz.hasMany(QuizQuestion, { foreignKey: 'quiz_id', onDelete: 'CASCADE' });
QuizQuestion.belongsTo(Quiz, { foreignKey: 'quiz_id' });

Quiz.hasMany(QuizResult, { foreignKey: 'quiz_id', onDelete: 'CASCADE' });
QuizResult.belongsTo(Quiz, { foreignKey: 'quiz_id' });

User.hasMany(QuizResult, { foreignKey: 'user_id', onDelete: 'CASCADE' });
QuizResult.belongsTo(User, { foreignKey: 'user_id' });

User.hasMany(Progress, { foreignKey: 'user_id', onDelete: 'CASCADE' });
Progress.belongsTo(User, { foreignKey: 'user_id' });

Lesson.hasMany(Progress, { foreignKey: 'lesson_id', onDelete: 'CASCADE' });
Progress.belongsTo(Lesson, { foreignKey: 'lesson_id' });

User.belongsToMany(Achievement, { through: UserAchievement, foreignKey: 'user_id' });
Achievement.belongsToMany(User, { through: UserAchievement, foreignKey: 'achievement_id' });
User.hasMany(UserAchievement, { foreignKey: 'user_id', onDelete: 'CASCADE' });
UserAchievement.belongsTo(User, { foreignKey: 'user_id' });
Achievement.hasMany(UserAchievement, { foreignKey: 'achievement_id', onDelete: 'CASCADE' });
UserAchievement.belongsTo(Achievement, { foreignKey: 'achievement_id' });

module.exports = {
  sequelize,
  User,
  Language,
  Lesson,
  Vocabulary,
  Phrase,
  Quiz,
  QuizQuestion,
  QuizResult,
  Progress,
  Achievement,
  UserAchievement,
};
