const express = require("express");
const router = express.Router();
const auth = require("../controllers/authController");
const verifyToken = require("../middleware/authMiddleware");

router.post("/register", auth.register);
router.post("/login", auth.login);
router.get("/profile", verifyToken, auth.getProfile);
router.put("/profile", verifyToken, auth.updateProfile);

module.exports = router;
