const express=require("express");

const router=express.Router();

const admin=require("../controllers/adminController");

const auth=require("../middleware/authMiddleware");

const adminOnly=require("../middleware/adminMiddleware");

router.get(

"/dashboard",

auth,

adminOnly,

admin.dashboard

);

router.get(

"/users",

auth,

adminOnly,

admin.getUsers

);

router.delete(

"/users/:id",

auth,

adminOnly,

admin.deleteUser

);

module.exports=router;