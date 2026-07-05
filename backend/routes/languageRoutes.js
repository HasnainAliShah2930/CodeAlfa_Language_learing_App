const express = require("express");

const router = express.Router();

const languageController =
require("../controllers/languageController");

const auth =
require("../middleware/authMiddleware");

// Public
router.get("/", languageController.getLanguages);

// Protected
router.post("/", auth, languageController.addLanguage);

router.put("/:id", auth, languageController.updateLanguage);

router.delete("/:id", auth, languageController.deleteLanguage);

module.exports = router;