const { sequelize, User } = require("../models");

exports.dashboard = async (req, res) => {
    try {
        const [rows] = await sequelize.query(`
            SELECT
            (SELECT COUNT(*) FROM users) users,
            (SELECT COUNT(*) FROM languages) languages,
            (SELECT COUNT(*) FROM lessons) lessons,
            (SELECT COUNT(*) FROM vocabulary) vocabulary,
            (SELECT COUNT(*) FROM quizzes) quizzes;
        `);

        res.json({
            success: true,
            dashboard: rows[0]
        });
    } catch (error) {
        res.status(500).json(error);
    }
};

exports.getUsers = async (req, res) => {
    try {
        const users = await User.findAll({
            attributes: ["id", "full_name", "email", "role"],
        });

        res.json({
            success: true,
            data: users
        });
    } catch (error) {
        res.status(500).json(error);
    }
};

exports.deleteUser = async (req, res) => {
    try {
        await User.destroy({ where: { id: req.params.id } });

        res.json({
            success: true,
            message: "User Deleted"
        });
    } catch (error) {
        res.status(500).json(error);
    }
};
