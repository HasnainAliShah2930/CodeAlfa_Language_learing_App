const express = require("express");

const router = express.Router();

const vocabulary =
require("../controllers/vocabularyController");

const auth =
require("../middleware/authMiddleware");

// Public
router.get("/", vocabulary.getVocabulary);

router.get("/lesson/:lessonId",
    vocabulary.getVocabularyByLesson);

router.get("/search/:keyword",
    vocabulary.searchVocabulary);

// Protected
router.post("/", auth,
    vocabulary.addVocabulary);

router.put("/:id", auth,
    vocabulary.updateVocabulary);

router.delete("/:id", auth,
    vocabulary.deleteVocabulary);

module.exports = router;