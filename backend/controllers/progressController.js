const { sequelize } = require("../models");
const { Progress, Lesson } = require("../models");

// Save Progress
exports.saveProgress = async (req, res) => {
    try {
        // NOTE: user_id now comes from the authenticated token rather than
        // the request body.
        const user_id = req.user.id;
        const { lesson_id, completed, score } = req.body;

        await Progress.create({ user_id, lesson_id, completed, score });

        res.json({
            success: true,
            message: "Progress Saved"
        });
    } catch (error) {
        res.status(500).json(error);
    }
};

// Get User Progress
exports.getProgress = async (req, res) => {
    try {
        const progress = await Progress.findAll({
            where: { user_id: req.params.userId },
            include: [{ model: Lesson, attributes: ["lesson_title"] }],
        });

        res.json({
            success: true,
            data: progress
        });
    } catch (error) {
        res.status(500).json(error);
    }
};

// Dashboard Statistics
exports.dashboard = async (req, res) => {
    try {
        const [stats] = await sequelize.query(
            `SELECT
                COUNT(*) total_lessons,
                SUM(completed) completed_lessons,
                SUM(score) total_score
             FROM progress
             WHERE user_id = ?`,
            { replacements: [req.params.userId] }
        );

        res.json({
            success: true,
            stats: stats[0]
        });
    } catch (error) {
        res.status(500).json(error);
    }
};
