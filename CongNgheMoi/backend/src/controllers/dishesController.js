// controllers/monAnController.js
const MonAnModel = require('../models/dishesModel');

const MonAnController = {
    // ==========================================
    // NHÓM API KHÁCH HÀNG (Chỉ Xem)
    // ==========================================
    getAllFoods: async (req, res, next) => {
        try {
            const keyword = req.query.keyword || ''; 
            const limit = req.query.limit || null; // Bắt thêm limit từ URL
            const maDanhMuc = req.query.maDanhMuc || null; // Bộ lọc danh mục từ frontend

            const foods = await MonAnModel.getAll(keyword, limit, maDanhMuc);

            // Map data theo format frontend đang kỳ vọng (name, price, imageUrl, categoryName)
            const mapped = foods.map(f => ({
                id: f.maMonAn,
                name: f.tenMonAn,
                price: Number(f.giaTien),
                imageUrl: f.hinhAnh,
                canteenId: f.maGianHang,
                categoryName: f.tenDanhMuc || 'Khác'
            }));

            res.status(200).json({ success: true, data: mapped });
        } catch (error) { next(error); }
    },

    getFoodById: async (req, res, next) => {
        try {
            const food = await MonAnModel.findById(req.params.id);
            if (!food) return res.status(404).json({ success: false, message: 'Món ăn không tồn tại hoặc đã bị xóa!' });
            res.status(200).json({ success: true, data: food });
        } catch (error) { next(error); }
    },

    getFoodsByGianHang: async (req, res, next) => {
        try {
            const foods = await MonAnModel.findByGianHang(req.params.gianHangId);
            res.status(200).json({ success: true, data: foods });
        } catch (error) { next(error); }
    },

    // ==========================================
    // NHÓM API CHỦ QUÁN (Thêm, Sửa, Xóa)
    // ==========================================
    
    // Lấy menu của chính quán mình
    getMyMenu: async (req, res, next) => {
        try {
            const maGianHang = await MonAnModel.getMaGianHangByTaiKhoan(req.user.maTaiKhoan);
            if (!maGianHang) return res.status(403).json({ success: false, message: 'Bạn chưa có gian hàng!' });
            
            const foods = await MonAnModel.findByGianHang(maGianHang);
            res.status(200).json({ success: true, data: foods });
        } catch (error) { next(error); }
    },

    // Thêm món mới vào quán
    addFood: async (req, res, next) => {
        try {
            const maGianHang = await MonAnModel.getMaGianHangByTaiKhoan(req.user.maTaiKhoan);
            if (!maGianHang) return res.status(403).json({ success: false, message: 'Bạn phải tạo gian hàng trước khi thêm món!' });

            const { tenMonAn, giaTien, hinhAnh, trangThai } = req.body;
            if (!tenMonAn || !giaTien) return res.status(400).json({ success: false, message: 'Tên món và giá tiền là bắt buộc!' });

            const newFoodId = await MonAnModel.create({ maGianHang, tenMonAn, giaTien, hinhAnh, trangThai });
            res.status(201).json({ success: true, message: 'Thêm món thành công!', data: { maMonAn: newFoodId } });
        } catch (error) { next(error); }
    },

    // Sửa thông tin món ăn
    updateFood: async (req, res, next) => {
        try {
            const maMonAn = req.params.id;
            const maGianHang = await MonAnModel.getMaGianHangByTaiKhoan(req.user.maTaiKhoan);
            
            const isUpdated = await MonAnModel.update(maMonAn, maGianHang, req.body);
            if (!isUpdated) return res.status(403).json({ success: false, message: 'Món ăn không tồn tại hoặc không thuộc quyền quản lý của bạn!' });

            res.status(200).json({ success: true, message: 'Cập nhật món ăn thành công!' });
        } catch (error) { next(error); }
    },

    // Xóa mềm món ăn
    deleteFood: async (req, res, next) => {
        try {
            const maMonAn = req.params.id;
            const maGianHang = await MonAnModel.getMaGianHangByTaiKhoan(req.user.maTaiKhoan);
            
            const isDeleted = await MonAnModel.softDelete(maMonAn, maGianHang);
            if (!isDeleted) return res.status(403).json({ success: false, message: 'Không thể xóa! Món ăn không tồn tại hoặc không thuộc gian hàng của bạn.' });

            res.status(200).json({ success: true, message: 'Đã xóa món ăn khỏi thực đơn!' });
        } catch (error) { next(error); }
    }
};

module.exports = MonAnController;