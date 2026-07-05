const express=require("express");

const router=express.Router();

const lesson=require("../controllers/lessonController");

const auth=require("../middleware/authMiddleware");

router.get("/",lesson.getLessons);

// IMPORTANT: this must come before "/:id" or Express will treat
// "language" as a lesson id and match the wrong handler.
router.get("/language/:languageId",lesson.getLessonsByLanguage);

router.get("/:id",lesson.getLesson);

router.post("/",auth,lesson.addLesson);

router.put("/:id",auth,lesson.updateLesson);

router.delete("/:id",auth,lesson.deleteLesson);

module.exports=router;