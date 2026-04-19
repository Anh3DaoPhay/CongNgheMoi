// routes/canteenRoutes.js
const express = require('express');
const router = express.Router();
const GianHangController = require('../controllers/canteenController');
const { verifyToken, authorizeRole } = require('../middleware/authMiddleware');

// ==========================================
// 1. DÀNH CHO KHÁCH HÀNG (Ai đăng nhập cũng xem được)
// ==========================================
router.get('/', verifyToken, GianHangController.getAllStores); 
router.get('/:id', verifyToken, GianHangController.getStoreById);

// ==========================================
// 2. DÀNH CHO CHỦ QUÁN (Bắt buộc maVaiTro = 2)
// ==========================================
router.get('/me/info', verifyToken, authorizeRole([2]), GianHangController.getMyStore);
router.put('/me/info', verifyToken, authorizeRole([2]), GianHangController.updateMyStore);

// Xem các đơn hàng (món ăn) cần chuẩn bị
router.get('/me/orders', verifyToken, authorizeRole([2]), GianHangController.getPendingOrders);
// Đánh dấu món đã xong
router.put('/me/orders/:itemId/status', verifyToken, authorizeRole([2]), GianHangController.markDishDone);

module.exports = router;