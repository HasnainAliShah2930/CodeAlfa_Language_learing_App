const express = require("express");

const router = express.Router();

const upload = require("../config/multer");

router.post(

"/image",

upload.single("image"),

(req,res)=>{

    res.json({

        success:true,

        filename:req.file.filename

    });

});

module.exports=router;