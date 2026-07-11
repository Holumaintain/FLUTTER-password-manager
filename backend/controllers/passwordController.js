const Password = require("../models/Password");

// Get all passwords
exports.getPasswords = async (req, res) => {
  try {
    const passwords = await Password.find({
      user: req.user._id,
    }).sort({ createdAt: -1 });

    res.json({
      success: true,
      count: passwords.length,
      data: passwords,
    });
  } catch (error) {
    console.error(error);

    res.status(500).json({
      success: false,
      message: "Server Error",
    });
  }
};

// Get one password
exports.getPassword = async (req, res) => {
  try {
    const password = await Password.findOne({
      _id: req.params.id,
      user: req.user._id,
    });

    if (!password) {
      return res.status(404).json({
        success: false,
        message: "Password not found",
      });
    }

    res.json({
      success: true,
      data: password,
    });
  } catch (error) {
    console.error(error);

    res.status(500).json({
      success: false,
      message: "Server Error",
    });
  }
};

// Create password
exports.createPassword = async (req, res) => {
  try {
    const { title, username, password, website, notes } = req.body;

    const newPassword = await Password.create({
      user: req.user._id,
      title,
      username,
      password,
      website,
      notes,
    });

    res.status(201).json({
      success: true,
      data: newPassword,
    });
  } catch (error) {
    console.error(error);

    res.status(500).json({
      success: false,
      message: "Server Error",
    });
  }
};

// Update password
exports.updatePassword = async (req, res) => {
  try {
    const updated = await Password.findOneAndUpdate(
      {
        _id: req.params.id,
        user: req.user._id,
      },
      req.body,
      {
        new: true,
        runValidators: true,
      }
    );

    if (!updated) {
      return res.status(404).json({
        success: false,
        message: "Password not found",
      });
    }

    res.json({
      success: true,
      data: updated,
    });
  } catch (error) {
    console.error(error);

    res.status(500).json({
      success: false,
      message: "Server Error",
    });
  }
};

// Delete password
exports.deletePassword = async (req, res) => {
  try {
    const deleted = await Password.findOneAndDelete({
      _id: req.params.id,
      user: req.user._id,
    });

    if (!deleted) {
      return res.status(404).json({
        success: false,
        message: "Password not found",
      });
    }

    res.json({
      success: true,
      message: "Password deleted successfully",
    });
  } catch (error) {
    console.error(error);

    res.status(500).json({
      success: false,
      message: "Server Error",
    });
  }
};