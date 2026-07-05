const { Quiz, QuizQuestion, QuizResult, User } = require("../models");

// Get All Quizzes
exports.getQuizzes = async (req, res) => {
    try {
        const quizzes = await Quiz.findAll();

        res.json({
            success: true,
            data: quizzes
        });
    } catch (error) {
        res.status(500).json(error);
    }
};

// Get Quizzes By Lesson (used by the Flutter app to load a lesson's quiz)
exports.getQuizzesByLesson = async (req, res) => {
    try {
        const quizzes = await Quiz.findAll({
            where: { lesson_id: req.params.lessonId },
        });

        res.json({
            success: true,
            data: quizzes
        });
    } catch (error) {
        res.status(500).json(error);
    }
};

// Add Quiz Question
exports.addQuestion = async (req, res) => {
    try {
        const { quiz_id, question, option1, option2, option3, option4, correct_answer } = req.body;

        await QuizQuestion.create({
            quiz_id, question, option1, option2, option3, option4, correct_answer
        });

        res.json({
            success: true,
            message: "Question Added Successfully"
        });
    } catch (error) {
        res.status(500).json(error);
    }
};

// Get Quiz Questions
exports.getQuestions = async (req, res) => {
    try {
        const questions = await QuizQuestion.findAll({
            where: { quiz_id: req.params.quizId },
        });

        res.json({
            success: true,
            data: questions
        });
    } catch (error) {
        res.status(500).json(error);
    }
};

// Add Quiz
exports.addQuiz = async (req, res) => {
    try {
        const { lesson_id, quiz_title, total_questions } = req.body;

        await Quiz.create({ lesson_id, quiz_title, total_questions });

        res.json({
            success: true,
            message: "Quiz Added Successfully"
        });
    } catch (error) {
        res.status(500).json(error);
    }
};

// Submit Quiz Result
exports.submitQuiz = async (req, res) => {
    try {
        // NOTE: user_id now comes from the authenticated token (req.user.id)
        // rather than trusting whatever the client sends in the body.
        const user_id = req.user.id;
        const { quiz_id, score, total_questions } = req.body;

        await QuizResult.create({ user_id, quiz_id, score, total_questions });

        res.json({
            success: true,
            message: "Quiz Submitted Successfully"
        });
    } catch (error) {
        res.status(500).json(error);
    }
};

// Leaderboard
exports.getLeaderboard = async (req, res) => {
    try {
        const results = await QuizResult.findAll({
            include: [{ model: User, attributes: ["full_name"] }],
            order: [["score", "DESC"]],
        });

        res.json({
            success: true,
            data: results
        });
    } catch (error) {
        res.status(500).json(error);
    }
};
