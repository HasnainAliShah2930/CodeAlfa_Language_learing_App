const { Op } = require("sequelize");
const { Vocabulary, Lesson } = require("../models");

// Get All Vocabulary
exports.getVocabulary = async (req, res) => {
    try {
        const vocabulary = await Vocabulary.findAll({
            include: [{ model: Lesson, attributes: ["lesson_title"] }],
            order: [["id", "ASC"]],
        });

        res.json({
            success: true,
            data: vocabulary
        });
    } catch (error) {
        res.status(500).json(error);
    }
};

// Get Vocabulary By Lesson
exports.getVocabularyByLesson = async (req, res) => {
    try {
        const vocabulary = await Vocabulary.findAll({
            where: { lesson_id: req.params.lessonId },
        });

        res.json({
            success: true,
            data: vocabulary
        });
    } catch (error) {
        res.status(500).json(error);
    }
};

// Add Vocabulary
exports.addVocabulary = async (req, res) => {
    try {
        const { lesson_id, word, meaning, pronunciation, audio_url, example_sentence } = req.body;

        await Vocabulary.create({
            lesson_id, word, meaning, pronunciation, audio_url, example_sentence
        });

        res.json({
            success: true,
            message: "Vocabulary Added Successfully"
        });
    } catch (error) {
        res.status(500).json(error);
    }
};

// Update Vocabulary
exports.updateVocabulary = async (req, res) => {
    try {
        const id = req.params.id;
        const { lesson_id, word, meaning, pronunciation, audio_url, example_sentence } = req.body;

        await Vocabulary.update(
            { lesson_id, word, meaning, pronunciation, audio_url, example_sentence },
            { where: { id } }
        );

        res.json({
            success: true,
            message: "Vocabulary Updated"
        });
    } catch (error) {
        res.status(500).json(error);
    }
};

// Delete Vocabulary
exports.deleteVocabulary = async (req, res) => {
    try {
        await Vocabulary.destroy({ where: { id: req.params.id } });

        res.json({
            success: true,
            message: "Vocabulary Deleted"
        });
    } catch (error) {
        res.status(500).json(error);
    }
};

// Search Vocabulary
exports.searchVocabulary = async (req, res) => {
    try {
        const keyword = `%${req.params.keyword}%`;

        const vocabulary = await Vocabulary.findAll({
            where: { word: { [Op.like]: keyword } },
        });

        res.json({
            success: true,
            data: vocabulary
        });
    } catch (error) {
        res.status(500).json(error);
    }
};
