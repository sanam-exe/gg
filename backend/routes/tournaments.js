const express = require('express');
const router = express.Router();
const multer = require('multer');
const path = require('path');
const fs = require('fs');
const tournamentController = require('../controllers/tournamentController');
const authMiddleware = require('../middleware/auth');

// Configure multer for file uploads
const uploadsDir = path.join(__dirname, '../uploads');
if (!fs.existsSync(uploadsDir)) {
  fs.mkdirSync(uploadsDir, { recursive: true });
}

const storage = multer.diskStorage({
  destination: function (req, file, cb) {
    cb(null, uploadsDir);
  },
  filename: function (req, file, cb) {
    const uniqueSuffix = Date.now() + '-' + Math.round(Math.random() * 1E9);
    cb(null, 'qr-' + uniqueSuffix + path.extname(file.originalname));
  }
});

const upload = multer({
  storage: storage,
  fileFilter: (req, file, cb) => {
    if (file.mimetype.startsWith('image/')) {
      cb(null, true);
    } else {
      cb(new Error('Only image files are allowed'));
    }
  },
  limits: { fileSize: 5 * 1024 * 1024 }
});

// Public routes
router.get('/', tournamentController.getAll);
router.get('/:id', tournamentController.getById);

// Protected routes
router.post('/', authMiddleware, upload.single('qr'), tournamentController.create);
router.put('/:id', authMiddleware, upload.single('qr'), tournamentController.update);
router.delete('/:id', authMiddleware, tournamentController.delete);
router.get('/creator/my-tournaments', authMiddleware, tournamentController.getByCreator);
router.post('/:id/join', authMiddleware, tournamentController.join);
router.post('/:id/register-team', authMiddleware, tournamentController.registerTeam);

module.exports = router;
