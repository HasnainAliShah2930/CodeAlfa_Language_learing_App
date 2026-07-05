const { Phrase } = require("../models");

// Get All Phrases
exports.getPhrases = async (req, res) => {
    try {
        const phrases = await Phrase.findAll({ order: [["id", "ASC"]] });

        res.json({
            success: true,
            data: phrases
        });
    } catch (error) {
        res.status(500).json(error);
    }
};

// Get Phrases By Language (used by the Flutter app's phrases screen)
exports.getPhrasesByLanguage = async (req, res) => {
    try {
        const phrases = await Phrase.findAll({
            where: { language_id: req.params.languageId },
        });

        res.json({
            success: true,
            data: phrases
        });
    } catch (error) {
        res.status(500).json(error);
    }
};

// Add Phrase
exports.addPhrase = async (req, res) => {
    try {
        const { language_id, phrase, translation, audio_url, category } = req.body;

        await Phrase.create({
            language_id, phrase, translation, audio_url, category: category || "General"
        });

        res.json({
            success: true,
            message: "Phrase Added Successfully"
        });
    } catch (error) {
        res.status(500).json(error);
    }
};

// Delete Phrase
exports.deletePhrase = async (req, res) => {
    try {
        await Phrase.destroy({ where: { id: req.params.id } });

        res.json({
            success: true,
            message: "Phrase Deleted"
        });
    } catch (error) {
        res.status(500).json(error);
    }
};
