const { Achievement, UserAchievement } = require("../models");

// Get Achievements
exports.getAchievements = async (req, res) => {
    try {
        const achievements = await Achievement.findAll();

        res.json({
            success: true,
            data: achievements
        });
    } catch (error) {
        res.status(500).json(error);
    }
};

// User Achievements
exports.userAchievements = async (req, res) => {
    try {
        const earned = await UserAchievement.findAll({
            where: { user_id: req.params.userId },
            include: [{ model: Achievement }],
        });

        const achievements = earned.map((e) => e.Achievement);

        res.json({
            success: true,
            data: achievements
        });
    } catch (error) {
        res.status(500).json(error);
    }
};
