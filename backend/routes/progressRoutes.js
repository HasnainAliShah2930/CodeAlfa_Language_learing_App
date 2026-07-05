const express=require("express");

const router=express.Router();

const progress=require("../controllers/progressController");

const auth=require("../middleware/authMiddleware");

router.post("/",auth,progress.saveProgress);

router.get("/:userId",auth,progress.getProgress);

router.get("/dashboard/:userId",auth,progress.dashboard);

module.exports=router;