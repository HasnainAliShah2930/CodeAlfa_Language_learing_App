const { Language } = require("../models");

// Get All Languages
exports.getLanguages = async (req, res) => {
    try {
        const languages = await Language.findAll({ order: [["id", "ASC"]] });

        res.json({
            success: true,
            count: languages.length,
            data: languages
        });
    } catch (error) {
        res.status(500).json(error);
    }
};

// Add Language
exports.addLanguage = async (req, res) => {
    try {
        const { language_name, language_image } = req.body;

        await Language.create({ language_name, language_image });

        res.json({
            success: true,
            message: "Language Added Successfully"
        });
    } catch (error) {
        res.status(500).json(error);
    }
};

// Update Language
exports.updateLanguage = async (req, res) => {
    try {
        const id = req.params.id;
        const { language_name, language_image } = req.body;

        await Language.update(
            { language_name, language_image },
            { where: { id } }
        );

        res.json({
            success: true,
            message: "Language Updated Successfully"
        });
    } catch (error) {
        res.status(500).json(error);
    }
};

// Delete Language
exports.deleteLanguage = async (req, res) => {
    try {
        const id = req.params.id;

        await Language.destroy({ where: { id } });

        res.json({
            success: true,
            message: "Language Deleted Successfully"
        });
    } catch (error) {
        res.status(500).json(error);
    }
};
