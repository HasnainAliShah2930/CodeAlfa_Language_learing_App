// =========================================================
// Seed script - populates a large, real dataset into MySQL.
// Run with:  node seed/seed.js
// Requires schema.sql to have already been applied.
// =========================================================

require('dotenv').config();
const mysql = require('mysql2/promise');
const { LANGS, TOPICS, PHRASES, ACHIEVEMENTS } = require('./seedData');

function shuffle(arr) {
  const a = [...arr];
  for (let i = a.length - 1; i > 0; i--) {
    const j = Math.floor(Math.random() * (i + 1));
    [a[i], a[j]] = [a[j], a[i]];
  }
  return a;
}

async function main() {
  const db = await mysql.createConnection({
    host: process.env.DB_HOST || 'localhost',
    user: process.env.DB_USER || 'root',
    password: process.env.DB_PASSWORD || '',
    database: process.env.DB_NAME || 'language_learning',
    multipleStatements: true,
  });

  console.log('Connected. Clearing existing content tables...');
  await db.query('SET FOREIGN_KEY_CHECKS = 0');
  for (const t of ['quiz_results', 'quiz_questions', 'quizzes', 'progress', 'user_achievements', 'achievements', 'vocabulary', 'phrases', 'lessons', 'languages']) {
    await db.query(`DELETE FROM ${t}`);
    await db.query(`ALTER TABLE ${t} AUTO_INCREMENT = 1`);
  }
  await db.query('SET FOREIGN_KEY_CHECKS = 1');

  // 1. Languages
  const languageIds = {};
  for (const lang of LANGS) {
    const [res] = await db.query(
      'INSERT INTO languages (language_name, language_image) VALUES (?, ?)',
      [lang.name, `${lang.code}_flag.png`]
    );
    languageIds[lang.code] = res.insertId;
    console.log(`Language added: ${lang.name} (id ${res.insertId})`);
  }

  let totalLessons = 0;
  let totalVocab = 0;
  let totalQuizzes = 0;
  let totalQuestions = 0;

  // 2. Lessons + Vocabulary + Quizzes, per language
  for (const lang of LANGS) {
    const langId = languageIds[lang.code];

    for (let i = 0; i < TOPICS.length; i++) {
      const topic = TOPICS[i];

      const [lessonRes] = await db.query(
        `INSERT INTO lessons (language_id, lesson_title, lesson_description, lesson_level, lesson_order)
         VALUES (?, ?, ?, ?, ?)`,
        [
          langId,
          topic.title,
          topic.description,
          i < 10 ? 'Beginner' : i < 20 ? 'Intermediate' : 'Advanced',
          i + 1,
        ]
      );
      const lessonId = lessonRes.insertId;
      totalLessons++;

      // Vocabulary for this lesson, in the target language
      const vocabRows = [];
      for (const w of topic.words) {
        // word array: [en, fr, frPron, de, dePron, es, esPron, ar, arPron, zh, zhPron]
        const map = {
          fr: [w[1], w[2]],
          de: [w[3], w[4]],
          es: [w[5], w[6]],
          ar: [w[7], w[8]],
          zh: [w[9], w[10]],
        };
        const [word, pronunciation] = map[lang.code];
        vocabRows.push([lessonId, word, w[0], pronunciation, null, null, topic.title]);
      }

      for (const row of vocabRows) {
        await db.query(
          `INSERT INTO vocabulary (lesson_id, word, meaning, pronunciation, audio_url, example_sentence, category)
           VALUES (?, ?, ?, ?, ?, ?, ?)`,
          row
        );
        totalVocab++;
      }

      // Auto-generate one quiz per lesson from its own vocabulary:
      // "What does '<word>' mean?" with 3 distractor meanings from the same lesson (or language if too few).
      if (vocabRows.length >= 4) {
        const [quizRes] = await db.query(
          `INSERT INTO quizzes (lesson_id, quiz_title, total_questions) VALUES (?, ?, ?)`,
          [lessonId, `${topic.title} Quiz`, Math.min(5, vocabRows.length)]
        );
        const quizId = quizRes.insertId;
        totalQuizzes++;

        const questionCount = Math.min(5, vocabRows.length);
        const chosen = shuffle(vocabRows).slice(0, questionCount);

        for (const correctRow of chosen) {
          const correctWord = correctRow[1];
          const correctMeaning = correctRow[2];
          const distractorPool = vocabRows.filter((v) => v[1] !== correctWord).map((v) => v[2]);
          const distractors = shuffle(distractorPool).slice(0, 3);
          while (distractors.length < 3) distractors.push('None of these');

          const options = shuffle([correctMeaning, ...distractors]);
          const correctIndex = options.indexOf(correctMeaning) + 1; // 1-based

          await db.query(
            `INSERT INTO quiz_questions (quiz_id, question, option1, option2, option3, option4, correct_answer)
             VALUES (?, ?, ?, ?, ?, ?, ?)`,
            [quizId, `What does "${correctWord}" mean?`, options[0], options[1], options[2], options[3], correctIndex]
          );
          totalQuestions++;
        }
      }
    }

    // Phrases for this language
    for (const p of PHRASES) {
      const map = { fr: p[1], de: p[2], es: p[3], ar: p[4], zh: p[5] };
      await db.query(
        `INSERT INTO phrases (language_id, phrase, translation, audio_url, category) VALUES (?, ?, ?, ?, ?)`,
        [langId, map[lang.code], p[0], null, 'Common Phrases']
      );
    }

    console.log(`Seeded ${lang.name}: ${TOPICS.length} lessons, phrases, and quizzes.`);
  }

  // 3. Achievements (shared, not per-language)
  for (const a of ACHIEVEMENTS) {
    await db.query(
      `INSERT INTO achievements (title, description, badge_image) VALUES (?, ?, ?)`,
      [a.title, a.description, a.badge_image]
    );
  }

  console.log('-----------------------------------------');
  console.log(`Done. Inserted:`);
  console.log(`  Languages:  ${LANGS.length}`);
  console.log(`  Lessons:    ${totalLessons}`);
  console.log(`  Vocabulary: ${totalVocab}`);
  console.log(`  Phrases:    ${PHRASES.length * LANGS.length}`);
  console.log(`  Quizzes:    ${totalQuizzes}`);
  console.log(`  Questions:  ${totalQuestions}`);
  console.log(`  Achievements: ${ACHIEVEMENTS.length}`);
  console.log('-----------------------------------------');

  await db.end();
}

main().catch((err) => {
  console.error('Seed failed:', err);
  process.exit(1);
});
