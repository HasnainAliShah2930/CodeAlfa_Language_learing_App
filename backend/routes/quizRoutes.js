const express = require("express");

const router = express.Router();

const quiz =
require("../controllers/quizController");

const auth =
require("../middleware/authMiddleware");

// Public
router.get("/", quiz.getQuizzes);

router.get("/lesson/:lessonId",
    quiz.getQuizzesByLesson);

router.get("/:quizId/questions",
    quiz.getQuestions);

router.get("/leaderboard/all",
    quiz.getLeaderboard);

// Protected
router.post("/", auth,
    quiz.addQuiz);

router.post("/questions", auth,
    quiz.addQuestion);

router.post("/submit", auth,
    quiz.submitQuiz);

module.exports = router;