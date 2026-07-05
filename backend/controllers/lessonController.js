const { Lesson, Language } = require("../models");

// Get All Lessons
exports.getLessons = async (req, res) => {
    try {
        const lessons = await Lesson.findAll({
            include: [{ model: Language, attributes: ["language_name"] }],
            order: [["id", "ASC"]],
        });

        res.json({
            success: true,
            data: lessons
        });
    } catch (error) {
        res.status(500).json(error);
    }
};

// Get Lessons By Language (used by the Flutter app's lesson list screen)
exports.getLessonsByLanguage = async (req, res) => {
    try {
        const lessons = await Lesson.findAll({
            where: { language_id: req.params.languageId },
            include: [{ model: Language, attributes: ["language_name"] }],
            order: [["lesson_order", "ASC"], ["id", "ASC"]],
        });

        res.json({
            success: true,
            data: lessons
        });
    } catch (error) {
        res.status(500).json(error);
    }
};

// Get Single Lesson
exports.getLesson = async (req, res) => {
    try {
        const lesson = await Lesson.findByPk(req.params.id);

        res.json({
            success: true,
            data: lesson
        });
    } catch (error) {
        res.status(500).json(error);
    }
};

// Add Lesson
exports.addLesson = async (req, res) => {
    try {
        const {
            language_id,
            lesson_title,
            lesson_description,
            lesson_level,
            lesson_video
        } = req.body;

        await Lesson.create({
            language_id,
            lesson_title,
            lesson_description,
            lesson_level,
            lesson_video
        });

        res.json({
            success: true,
            message: "Lesson Added Successfully"
        });
    } catch (error) {
        res.status(500).json(error);
    }
};

// Update Lesson
exports.updateLesson = async (req, res) => {
    try {
        const id = req.params.id;
        const {
            language_id,
            lesson_title,
            lesson_description,
            lesson_level,
            lesson_video
        } = req.body;

        await Lesson.update(
            { language_id, lesson_title, lesson_description, lesson_level, lesson_video },
            { where: { id } }
        );

        res.json({
            success: true,
            message: "Lesson Updated"
        });
    } catch (error) {
        res.status(500).json(error);
    }
};

// Delete Lesson
exports.deleteLesson = async (req, res) => {
    try {
        await Lesson.destroy({ where: { id: req.params.id } });

        res.json({
            success: true,
            message: "Lesson Deleted"
        });
    } catch (error) {
        res.status(500).json(error);
    }
};
