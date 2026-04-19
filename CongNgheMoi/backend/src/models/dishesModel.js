// models/monAnModel.js
const db = require('../config/db');

const MonAnModel = {
    // 1. [KHÁCH HÀNG] Lấy tất cả món ăn chưa bị xóa
    getAll: async (keyword = '', limit = null, maDanhMuc = null) => {
        let sql = `
            SELECT m.*, d.tenDanhMuc 
            FROM monAn m 
            LEFT JOIN danhmuc d ON m.maDanhMuc = d.maDanhMuc 
            WHERE m.daXoa = 0 AND m.tenMonAn LIKE ?
        `;
        const params = [`%${keyword}%`];

        if (maDanhMuc) {
            sql += ' AND m.maDanhMuc = ?';
            params.push(Number(maDanhMuc));
        }

        // Nếu có truyền limit vào thì thêm lệnh giới hạn số lượng
        if (limit) {
            sql += ' LIMIT ?';
            params.push(Number(limit)); // Bắt buộc ép kiểu về Number cho an toàn
        }

        const rows = await db.query(sql, params);
        return rows;
    },

    // 2. [KHÁCH HÀNG] Lấy chi tiết món ăn
    findById: async (maMonAn) => {
        const rows = await db.query('SELECT * FROM monAn WHERE maMonAn = ? AND daXoa = 0', [maMonAn]);
        return rows[0]; // Trả về phần tử đầu tiên của mảng kết quả
    },

    // 3. [KHÁCH HÀNG / CHỦ QUÁN] Lấy danh sách món ăn theo mã gian hàng
    findByGianHang: async (maGianHang) => {
        const rows = await db.query('SELECT * FROM monAn WHERE maGianHang = ? AND daXoa = 0', [maGianHang]);
        return rows;
    },

    // 4. Tìm maGianHang dựa vào maTaiKhoan
    getMaGianHangByTaiKhoan: async (maTaiKhoan) => {
        const rows = await db.query('SELECT maGianHang FROM gianHang WHERE maTaiKhoan = ?', [maTaiKhoan]);
        return rows[0] ? rows[0].maGianHang : null;
    },

    // 5. [CHỦ QUÁN] Thêm món ăn mới
    create: async (data) => {
        const { maGianHang, tenMonAn, giaTien, hinhAnh, trangThai } = data;
        
        // Ép các trường không bắt buộc thành null nếu client không gửi lên
        const hinhAnhSafe = hinhAnh !== undefined ? hinhAnh : null;
        const trangThaiSafe = trangThai !== undefined ? trangThai : 1; // Mặc định là 1 (Còn hàng)

        const result = await db.query(
            'INSERT INTO monAn (maGianHang, tenMonAn, giaTien, hinhAnh, trangThai, daXoa) VALUES (?, ?, ?, ?, ?, 0)',
            [maGianHang, tenMonAn, giaTien, hinhAnhSafe, trangThaiSafe]
        );
        return result.insertId;
    },

    // 6. [CHỦ QUÁN] Sửa món ăn
    update: async (maMonAn, maGianHang, data) => {
        const { tenMonAn, giaTien, hinhAnh, trangThai } = data;
        
        // Trong trường hợp PUT, client có thể chỉ gửi lên 1 trường (ví dụ chỉ đổi giá tiền). 
        // Các trường khác sẽ bị undefined, ta phải ép hết về null để hàm COALESCE trong SQL hoạt động đúng.
        const tenMonAnSafe = tenMonAn !== undefined ? tenMonAn : null;
        const giaTienSafe = giaTien !== undefined ? giaTien : null;
        const hinhAnhSafe = hinhAnh !== undefined ? hinhAnh : null;
        const trangThaiSafe = trangThai !== undefined ? trangThai : null;

        const result = await db.query(
            `UPDATE monAn 
             SET tenMonAn = COALESCE(?, tenMonAn), 
                 giaTien = COALESCE(?, giaTien), 
                 hinhAnh = COALESCE(?, hinhAnh), 
                 trangThai = COALESCE(?, trangThai)
             WHERE maMonAn = ? AND maGianHang = ? AND daXoa = 0`,
            [tenMonAnSafe, giaTienSafe, hinhAnhSafe, trangThaiSafe, maMonAn, maGianHang]
        );
        return result.affectedRows > 0;
    },

    // 7. [CHỦ QUÁN] Xóa mềm món ăn
    softDelete: async (maMonAn, maGianHang) => {
        const result = await db.query(
            'UPDATE monAn SET daXoa = 1 WHERE maMonAn = ? AND maGianHang = ?',
            [maMonAn, maGianHang]
        );
        return result.affectedRows > 0;
    }
};

module.exports = MonAnModel;