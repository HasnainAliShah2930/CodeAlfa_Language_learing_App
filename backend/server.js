require("dotenv").config();

const express = require("express");
const cors = require("cors");

const { sequelize } = require("./models");
const authRoutes = require("./routes/authRoutes"); 
const languageRoutes = require("./routes/languageRoutes"); 
const lessonRoutes = require("./routes/lessonRoutes"); 
const vocabularyRoutes = require("./routes/vocabularyRoutes"); 
const phraseRoutes = require("./routes/phraseRoutes"); // <-- ADDED HERE
const quizRoutes = require("./routes/quizRoutes"); 
const progressRoutes = require("./routes/progressRoutes");       
const achievementRoutes = require("./routes/achievementRoutes"); 
const adminRoutes = require("./routes/adminRoutes");   // <-- ADDED HERE
const uploadRoutes = require("./routes/uploadRoutes"); // <-- ADDED HERE

const app = express();

app.use(cors());
app.use(express.json());

// Serve static files from the 'uploads' directory
app.use("/uploads", express.static("uploads"));        // <-- ADDED HERE

app.use("/api/auth", authRoutes); 
app.use("/api/languages", languageRoutes); 
app.use("/api/lessons", lessonRoutes); 
app.use("/api/vocabulary", vocabularyRoutes); 
app.use("/api/phrases", phraseRoutes);        // <-- ADDED HERE
app.use("/api/quizzes", quizRoutes); 
app.use("/api/progress", progressRoutes);       
app.use("/api/achievements", achievementRoutes); 
app.use("/api/admin", adminRoutes);                    // <-- ADDED HERE
app.use("/api/upload", uploadRoutes);                  // <-- ADDED HERE

app.get("/", (req, res) => {
    res.json({
        status: true,
        message: "Language Learning API Running"
    });
});

const PORT = process.env.PORT || 5000;

sequelize.authenticate()
    .then(() => {
        console.log("✅ MySQL Connected Successfully (Sequelize)");
        app.listen(PORT, '0.0.0.0', () => {
            console.log(`Server running on port ${PORT}`);
        });
    })
    .catch((err) => {
        console.error("❌ Database connection failed:", err.message);
        process.exit(1);
    });