// routes/monAnRoutes.js
const express = require('express');
const router = express.Router();
const MonAnController = require('../controllers/dishesController');
const { verifyToken, authorizeRole } = require('../middleware/authMiddleware'); // Đảm bảo đường dẫn file auth đúng nhé

// ==========================================
// 1. DÀNH CHO KHÁCH HÀNG (Ai cũng xem được)
// ==========================================
router.get('/', verifyToken, MonAnController.getAllFoods);
router.get('/:id', verifyToken, MonAnController.getFoodById);
router.get('/gian-hang/:gianHangId', verifyToken, MonAnController.getFoodsByGianHang); // Lấy menu của 1 tiệm cụ thể

// ==========================================
// 2. DÀNH CHO CHỦ QUÁN (Bắt buộc Role = 2)
// ==========================================
router.get('/me/menu', verifyToken, authorizeRole([2]), MonAnController.getMyMenu);
router.post('/me/menu', verifyToken, authorizeRole([2]), MonAnController.addFood);
router.put('/me/menu/:id', verifyToken, authorizeRole([2]), MonAnController.updateFood);
router.delete('/me/menu/:id', verifyToken, authorizeRole([2]), MonAnController.deleteFood);

module.exports = router;