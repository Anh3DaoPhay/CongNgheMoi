// models/orderModel.js
const db = require('../config/db');

const OrderModel = {
    // 1. Tạo đơn hàng mới (Không dùng GPS)
    createOrder: async (orderData) => {
        const { maTaiKhoan, toaNha, tang, phong, tongTien, items } = orderData;
        const connection = await db.getConnection();

        try {
            await connection.beginTransaction();

            // Tạo bản ghi donhang
            const [orderResult] = await connection.query(
                `INSERT INTO donhang (maTaiKhoan, toaNha, tang, phong, tongTien, trangThaiDonHang, thoiGianDat) 
                 VALUES (?, ?, ?, ?, ?, 'choGhepDon', NOW())`,
                [maTaiKhoan, toaNha, tang, phong, tongTien]
            );
            const newOrderId = orderResult.insertId;

            // Tạo các bản ghi chitietdonhang
            for (const item of items) {
                await connection.query(
                    `INSERT INTO chitietdonhang (maDonHang, maMonAn, soLuong, giaTien) VALUES (?, ?, ?, ?)`,
                    [newOrderId, item.maMonAn, item.soLuong, item.giaTien]
                );
            }

            // Xóa giỏ hàng sau khi đặt thành công
            await connection.query(
                'DELETE FROM giohang WHERE maTaiKhoan = ?',
                [maTaiKhoan]
            );

            await connection.commit();
            return newOrderId;
        } catch (error) {
            await connection.rollback();
            throw error;
        } finally {
            connection.release();
        }
    },

    // 2. Lấy các đơn đang chờ ghép trong cùng khu vực (toaNha + tang)
    getAreaOrders: async (toaNha, tang) => {
        const rows = await db.query(`
            SELECT d.maDonHang, d.trangThaiDonHang, d.thoiGianDat,
                   tk.hoTen as tenKhach,
                   GROUP_CONCAT(m.tenMonAn ORDER BY m.tenMonAn SEPARATOR ', ') as danhSachMon
            FROM donhang d
            JOIN taikhoan tk ON d.maTaiKhoan = tk.maTaiKhoan
            JOIN chitietdonhang ct ON d.maDonHang = ct.maDonHang
            JOIN monan m ON ct.maMonAn = m.maMonAn
            WHERE d.toaNha = ? AND d.tang = ?
              AND d.trangThaiDonHang IN ('choGhepDon', 'dangChuanBi')
            GROUP BY d.maDonHang
            ORDER BY d.thoiGianDat ASC
        `, [toaNha, tang]);
        return rows;
    },

    // 3. Lấy lịch sử đơn của user
    getMyOrders: async (maTaiKhoan) => {
        const rows = await db.query(`
            SELECT d.maDonHang, d.toaNha, d.tang, d.phong,
                   d.tongTien, d.trangThaiDonHang, d.thoiGianDat,
                   GROUP_CONCAT(m.tenMonAn ORDER BY m.tenMonAn SEPARATOR ', ') as danhSachMon
            FROM donhang d
            JOIN chitietdonhang ct ON d.maDonHang = ct.maDonHang
            JOIN monan m ON ct.maMonAn = m.maMonAn
            WHERE d.maTaiKhoan = ?
            GROUP BY d.maDonHang
            ORDER BY d.thoiGianDat DESC
            LIMIT 20
        `, [maTaiKhoan]);
        return rows;
    },

    // 4. Nhân viên gian hàng đánh dấu đơn đã xong
    markOrderReady: async (maDonHang) => {
        const result = await db.query(
            "UPDATE donhang SET trangThaiDonHang = 'choGiaoHang' WHERE maDonHang = ? AND trangThaiDonHang = 'dangChuanBi'",
            [maDonHang]
        );
        return result.affectedRows > 0;
    },

    // 5. Kiểm tra và cập nhật nhóm sang 'dangGiao' nếu tất cả đơn trong nhóm đã xong
    checkAndUpdateGroup: async (maDonHang) => {
        // Lấy maNhomGiaoHang của đơn này
        const rows = await db.query(
            'SELECT maNhomGiaoHang FROM donhang WHERE maDonHang = ?',
            [maDonHang]
        );
        if (!rows[0] || !rows[0].maNhomGiaoHang) return false;

        const maNhom = rows[0].maNhomGiaoHang;

        // Đếm tổng đơn và số đơn đã xong trong nhóm
        const stats = await db.query(`
            SELECT 
                COUNT(*) as tongDon,
                SUM(CASE WHEN trangThaiDonHang = 'choGiaoHang' THEN 1 ELSE 0 END) as donXong
            FROM donhang WHERE maNhomGiaoHang = ?
        `, [maNhom]);

        const { tongDon, donXong } = stats[0];

        // Nếu tất cả đơn trong nhóm đã xong → chuyển nhóm sang 'dangGiao'
        if (Number(tongDon) > 0 && Number(tongDon) === Number(donXong)) {
            await db.query(
                "UPDATE nhomgiaohang SET trangThaiNhom = 'dangGiao' WHERE maNhomGiaoHang = ?",
                [maNhom]
            );
            return true;
        }
        return false;
    },

    // ============ CronJob functions ============

    // Lấy các đơn 'choGhepDon' nhóm theo toaNha và tang (>= 15 phút)
    getPendingGroups: async () => {
        const rows = await db.query(`
            SELECT toaNha, tang, COUNT(*) as slDon, MIN(thoiGianDat) as thoiGianDatCuNhat
            FROM donhang
            WHERE trangThaiDonHang = 'choGhepDon'
            GROUP BY toaNha, tang
            HAVING TIMESTAMPDIFF(MINUTE, MIN(thoiGianDat), NOW()) >= 15
        `);
        return rows;
    },

    getPendingOrdersByGroup: async (toaNha, tang) => {
        const rows = await db.query(
            "SELECT maDonHang FROM donhang WHERE trangThaiDonHang = 'choGhepDon' AND toaNha = ? AND tang = ?",
            [toaNha, tang]
        );
        return rows.map(r => r.maDonHang);
    },

    cancelOrders: async (orderIds) => {
        if (!orderIds || orderIds.length === 0) return;
        return db.query("UPDATE donhang SET trangThaiDonHang = 'daHuy' WHERE maDonHang IN (?)", [orderIds]);
    },

    groupOrdersToDelivery: async (toaNha, tang, orderIds) => {
        const connection = await db.getConnection();
        try {
            await connection.beginTransaction();

            const [nhomRes] = await connection.query(
                "INSERT INTO nhomgiaohang (toaNha, tang, thoiGianTaoNhom, trangThaiNhom) VALUES (?, ?, NOW(), 'choGiaoHang')",
                [toaNha, tang]
            );
            const maNhom = nhomRes.insertId;

            // Chuyển các donhang sang 'dangChuanBi' → nhân viên thấy và chuẩn bị
            await connection.query(
                "UPDATE donhang SET maNhomGiaoHang = ?, trangThaiDonHang = 'dangChuanBi' WHERE maDonHang IN (?)",
                [maNhom, orderIds]
            );

            await connection.commit();
            return maNhom;
        } catch (error) {
            await connection.rollback();
            throw error;
        } finally {
            connection.release();
        }
    },

    // Lấy danh sách đơn 'dangChuanBi' thuộc gian hàng của nhân viên
    getOrdersForStaff: async (maGianHang) => {
        const rows = await db.query(`
            SELECT DISTINCT d.maDonHang, d.toaNha, d.tang, d.phong,
                   d.trangThaiDonHang, d.thoiGianDat, d.maNhomGiaoHang,
                   tk.hoTen as tenKhach,
                   GROUP_CONCAT(m.tenMonAn, ' x', ct.soLuong ORDER BY m.tenMonAn SEPARATOR ', ') as danhSachMon
            FROM donhang d
            JOIN chitietdonhang ct ON d.maDonHang = ct.maDonHang
            JOIN monan m ON ct.maMonAn = m.maMonAn
            JOIN taikhoan tk ON d.maTaiKhoan = tk.maTaiKhoan
            WHERE m.maGianHang = ?
              AND d.trangThaiDonHang = 'dangChuanBi'
            GROUP BY d.maDonHang
            ORDER BY d.thoiGianDat ASC
        `, [maGianHang]);
        return rows;
    }
};

module.exports = OrderModel;
