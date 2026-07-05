# Language Learning Backend - Setup & What Changed

## 1. Setup (one time)

```bash
cd language_learning_backend
npm install

# 1) Create the database
mysql -u root -p -e "CREATE DATABASE language_learning;"

# 2) Apply the schema (this file was missing entirely before - see below)
mysql -u root -p language_learning < schema.sql

# 3) Load a large set of real lessons/vocabulary/phrases/quizzes/achievements
node seed/seed.js

# 4) Start the server
node server.js
```

Adjust `DB_USER` / `DB_PASSWORD` in `.env` to match your local MySQL install.

Re-running `node seed/seed.js` is safe - it clears and re-inserts all content
tables each time (it does NOT touch your `users` table's accounts... actually
note: it does clear `languages`/`lessons`/etc. but not `users`).

## 2. What was actually broken

- **There was no database schema at all.** No `.sql` file existed anywhere in
  the project, so the app had nothing to connect to. Added `schema.sql`.
- **No seed data.** Even with a schema, all tables would be empty ("no lessons
  show up"). Added `seed/seedData.js` (real vocabulary/phrases in French,
  German, Spanish, Arabic and Chinese - not placeholder text) and `seed/seed.js`
  which loads it: **5 languages, 150 lessons (30 per language), 930
  vocabulary words, 100 common phrases, 150 auto-generated quizzes (750
  questions), and 10 achievements.**
- **`GET /lessons/:languageId` didn't exist** - the app called this to load a
  language's lesson list, but it actually hit the single-lesson-by-id route,
  silently returning the wrong lesson (or nothing). Added a real
  `GET /lessons/language/:languageId` endpoint.
- **Quiz-by-lesson endpoint didn't exist** - the app called `/quiz/:lessonId`
  (wrong path; the router is mounted at `/api/quizzes`, and there was no
  lesson-scoped route anyway). Added `GET /quizzes/lesson/:lessonId` and a
  `POST /quizzes/questions` endpoint for adding questions.
- **Phrases feature was entirely missing from the backend** - the app called
  `/phrases/:languageId` but there was no controller, no routes file, and it
  wasn't mounted in `server.js`. Added `phraseController.js`,
  `phraseRoutes.js`, and mounted it.

All of the above were tested end-to-end against a real MySQL instance and
confirmed working (register/login, languages, lessons-by-language, single
lesson, vocabulary-by-lesson, phrases-by-language, quizzes-by-lesson,
questions-by-quiz, achievements, admin auth guard).

## 3. Flutter app fixes (see the app's own notes in code comments)

- Fixed the lesson repository to call the corrected `/lessons/language/:id`
  endpoint (it was calling `/lessons/:languageId`, which hit the wrong
  handler).
- Fixed the quiz repository's broken endpoint path.
- Fixed the phrases repository, which parsed the API response as a bare
  list when the backend actually returns `{success, data: [...]}` - it was
  silently always returning zero phrases.
- **Grammar and Flashcards screens would crash immediately on open** -
  `GrammarRepository` and `FlashcardRepository` were referenced with
  `sl<...>()` but were never registered in the dependency-injection
  container at all. Registered them (with their Hive boxes) plus the
  missing `FlashcardBloc` registration.
- Grammar screen was hardcoded to `getGrammarTopics('es')` ("Defaulting to
  Spanish for demo") no matter which language the user picked. Now reads the
  user's actual selected language.
- Flashcards screen was hardcoded to always load lesson `'1'`. Now uses the
  user's real last-active lesson, and also accepts an explicit lesson id.
  Flashcards also had **no entry point anywhere in the UI** - added a
  "Flashcards" category tile on the home screen.
- Flashcard content was previously always the same 2 hardcoded Spanish words
  ("Hola"/"Gracias") regardless of lesson or language. Flashcards are now
  generated from that lesson's real vocabulary.
- Grammar content was 2 generic, always-Spanish-flavoured topics regardless
  of language. Replaced with real, distinct grammar content for all 5
  languages (30 topics total): gender/articles, present tense, word order,
  plurals, negation, question formation, etc., each tailored to that
  language's actual grammar.
- Added a large offline content generator (`content_generator.dart` +
  `offline_content_data.dart`) so the app still works with real (not
  placeholder) lessons/vocabulary/phrases/quizzes even if the backend is
  unreachable - every content repository now tries the API first and falls
  back to this offline data instead of showing an empty screen.
- Achievement/progress repositories used to `throw` on any network failure,
  which would surface as an unhandled error in the UI; they now fail
  gracefully and return empty results instead.

## 5. Sequelize ORM conversion

The `models/` folder used to be empty even though the code expected an ORM
layer. All controllers now go through real Sequelize models instead of raw
`db.query(...)` calls:

- `models/index.js` sets up the Sequelize connection and all associations
  (Language→Lesson, Lesson→Vocabulary, Lesson→Quiz, Quiz→QuizQuestion,
  Quiz→QuizResult, User→Progress, User↔Achievement through
  `user_achievements`, etc.), matching the foreign keys in `schema.sql`.
- One model file per table: `User`, `Language`, `Lesson`, `Vocabulary`,
  `Phrase`, `Quiz`, `QuizQuestion`, `QuizResult`, `Progress`, `Achievement`,
  `UserAchievement`.
- Every controller (`authController`, `languageController`,
  `lessonController`, `vocabularyController`, `phraseController`,
  `quizController`, `progressController`, `achievementController`,
  `adminController`) was rewritten to use these models.
- `config/db.js` (the old raw `mysql2` connection) was removed since
  nothing references it anymore; `server.js` now calls
  `sequelize.authenticate()` on startup instead.
- Along the way, fixed a small security gap: `POST /quizzes/submit` and
  `POST /progress` used to trust a `user_id` sent in the request body (on
  routes that are already behind the `auth` JWT middleware). They now use
  the authenticated user's id from the token instead.
- `seed/seed.js` intentionally still uses raw `mysql2` directly - it's a
  one-off bulk loader, not part of the request-handling code path, so
  there was no benefit to converting it.

All of the above was re-tested end-to-end against a live MySQL database
after the conversion (register, login, profile, languages, lessons,
lessons-by-language, vocabulary, phrases, quizzes, quiz questions, quiz
submission, progress, dashboard stats, achievements, admin auth guard) -
everything still returns the same shapes the app expects.

## 6. Known limitation (not fixed)

The **Listening screen** (`listening_screen.dart`) is a static mockup - it
always shows 5 fake "Basic Words / 5:20 min" entries and its buttons/filters
don't do anything. There's no audio content (files or URLs) anywhere in the
project to wire it up to, and generating real audio recordings for 5
languages is outside what could be done here. Flagging this clearly rather
than leaving you with a screen that looks connected but isn't.
