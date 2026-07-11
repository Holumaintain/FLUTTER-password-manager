const express = require("express");
const router = express.Router();

const {
  getPasswords,
  getPassword,
  createPassword,
  updatePassword,
  deletePassword,
} = require("../controllers/passwordController");

const { protect } = require("../middleware/authMiddleware");

router.use(protect);

router.get("/", getPasswords);
router.get("/:id", getPassword);
router.post("/", createPassword);
router.put("/:id", updatePassword);
router.delete("/:id", deletePassword);

module.exports = router;