const express = require("express");

const router = express.Router();

const achievement =
require("../controllers/achievementController");

const auth =
require("../middleware/authMiddleware");

router.get("/", achievement.getAchievements);

router.get("/user/:userId",
    auth,
    achievement.userAchievements);

module.exports = router;