const mysql = require("mysql2");
require("dotenv").config();

const db = mysql.createConnection({
    host: process.env.DB_HOST || "localhost",
    user: process.env.DB_USER || "root",
    password: process.env.DB_PASSWORD || "",
    database: process.env.DB_NAME || "language_learning"
});

db.connect((err) => {
    if (err) {
        console.log("❌ Database Error:", err.message);
        console.log("Tip: Check if your MySQL password is correct in the .env file.");
    } else {
        console.log("✅ MySQL Connected Successfully");
    }
});

module.exports = db;