const db = require('../config/db');

const seedData = async () => {
    // Check if languages exist
    db.query("SELECT COUNT(*) as count FROM languages", (err, results) => {
        if (err) return;
        if (results[0].count > 0) return;

        console.log("Seeding Database...");

        // Insert Languages
        const langs = [
            ['French', '🇫🇷'], ['German', '🇩🇪'],
            ['Spanish', '🇪🇸'], ['Arabic', '🇸🇦'], ['Chinese', '🇨🇳']
        ];

        langs.forEach(lang => {
            db.query("INSERT INTO languages (language_name, language_image) VALUES (?, ?)", lang, (err, res) => {
                if (err) return;
                const langId = res.insertId;

                // Insert Phrases for the language
                db.query("INSERT INTO phrases (language_id, phrase, translation) VALUES (?, ?, ?), (?, ?, ?), (?, ?, ?)",
                [
                    langId, 'Hello', 'Bonjour',
                    langId, 'How are you?', 'Comment allez-vous?',
                    langId, 'Thank you', 'Merci'
                ]);

                // Insert 10 lessons per language
                for (let i = 1; i <= 10; i++) {
                    const level = i < 4 ? 'Beginner' : (i < 8 ? 'Intermediate' : 'Advanced');
                    db.query("INSERT INTO lessons (language_id, lesson_title, lesson_description, lesson_level) VALUES (?, ?, ?, ?)",
                    [langId, `Lesson ${i}: Essential ${lang[0]}`, `Comprehensive learning for ${lang[0]} - Part ${i}`, level], (err, res) => {
                        if (err) return;
                        const lessonId = res.insertId;

                        // Insert Vocabulary (at least 6 per lesson)
                        const vocabData = [
                            [lessonId, 'Apple', 'Pomme'],
                            [lessonId, 'Bread', 'Pain'],
                            [lessonId, 'Water', 'Eau'],
                            [lessonId, 'Milk', 'Lait'],
                            [lessonId, 'Cheese', 'Fromage'],
                            [lessonId, 'Coffee', 'Café']
                        ];

                        vocabData.forEach(v => {
                            db.query("INSERT INTO vocabulary (lesson_id, word, meaning) VALUES (?, ?, ?)", v);
                        });

                        // Insert 2 Quizzes per lesson
                        for (let q = 1; q <= 2; q++) {
                            db.query("INSERT INTO quizzes (lesson_id, quiz_title, total_questions) VALUES (?, ?, ?)",
                            [lessonId, `Quiz ${q} for Lesson ${i}`, 5], (err, res) => {
                                if (err) return;
                                const quizId = res.insertId;

                                // Insert 5 Questions per quiz
                                const questions = [
                                    [quizId, 'What is "Apple"?', 'Pomme', 'Pain', 'Eau', 'Lait', 1],
                                    [quizId, 'What is "Bread"?', 'Eau', 'Pain', 'Lait', 'Pomme', 2],
                                    [quizId, 'What is "Water"?', 'Lait', 'Eau', 'Pain', 'Fromage', 2],
                                    [quizId, 'What is "Milk"?', 'Lait', 'Fromage', 'Café', 'Pain', 1],
                                    [quizId, 'What is "Cheese"?', 'Café', 'Eau', 'Fromage', 'Lait', 3]
                                ];

                                questions.forEach(quest => {
                                    db.query("INSERT INTO quiz_questions (quiz_id, question, option1, option2, option3, option4, correct_answer) VALUES (?, ?, ?, ?, ?, ?, ?)", quest);
                                });
                            });
                        }
                    });
                }
            });
        });
    });
};

module.exports = { seedData };
