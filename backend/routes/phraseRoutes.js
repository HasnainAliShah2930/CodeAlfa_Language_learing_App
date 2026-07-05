const express = require("express");

const router = express.Router();

const phrase = require("../controllers/phraseController");

const auth = require("../middleware/authMiddleware");

// Public
router.get("/", phrase.getPhrases);

router.get("/:languageId", phrase.getPhrasesByLanguage);

// Protected
router.post("/", auth, phrase.addPhrase);

router.delete("/:id", auth, phrase.deletePhrase);

module.exports = router;
