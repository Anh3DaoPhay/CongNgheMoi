-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 15, 2026 at 01:03 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `school_canteen`
--

-- --------------------------------------------------------

--
-- Table structure for table `chitietdonhang`
--

CREATE TABLE `chitietdonhang` (
  `maChiTietDonHang` int(11) NOT NULL,
  `maDonHang` int(11) DEFAULT NULL,
  `maMonAn` int(11) DEFAULT NULL,
  `soLuong` int(11) NOT NULL,
  `giaTien` decimal(12,0) NOT NULL COMMENT 'Lưu giá tại thời điểm đặt'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `danhgia`
--

CREATE TABLE `danhgia` (
  `maDanhGia` int(11) NOT NULL,
  `maDonHang` int(11) DEFAULT NULL,
  `maMonAn` int(11) DEFAULT NULL,
  `soSao` int(11) DEFAULT NULL CHECK (`soSao` >= 1 and `soSao` <= 5),
  `binhLuan` text DEFAULT NULL,
  `thoiGianDanhGia` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `donhang`
--

CREATE TABLE `donhang` (
  `maDonHang` int(11) NOT NULL,
  `maTaiKhoan` int(11) DEFAULT NULL,
  `maNhomGiaoHang` int(11) DEFAULT NULL,
  `tongTien` decimal(12,0) DEFAULT NULL,
  `toaNha` varchar(50) DEFAULT NULL,
  `tang` varchar(50) DEFAULT NULL,
  `phong` varchar(50) DEFAULT NULL,
  `trangThaiDonHang` varchar(50) DEFAULT NULL COMMENT 'choXacNhan, dangChuanBi, choGiaoHang, dangGiao, daGiao, daHuy',
  `thoiGianDat` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `gianhang`
--

CREATE TABLE `gianhang` (
  `maGianHang` int(11) NOT NULL,
  `maTaiKhoan` int(11) DEFAULT NULL,
  `tenGianHang` varchar(100) NOT NULL,
  `moTa` text DEFAULT NULL,
  `banner` varchar(255) DEFAULT NULL,
  `soDienThoai` varchar(20) DEFAULT NULL,
  `gioMoCua` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `gianhang`
--

INSERT INTO `gianhang` (`maGianHang`, `maTaiKhoan`, `tenGianHang`, `moTa`, `banner`, `soDienThoai`, `gioMoCua`) VALUES
(1, 101, 'Cơm Gà Xối Mỡ Cô Ba', 'Chuyên cơm gà xối mỡ đùi góc tư siêu to, da giòn rụm, kèm canh rong biển thanh mát. Có thêm cơm chiên dương châu.', 'https://img.freepik.com/free-photo/roasted-chicken-rice-served-with-chili-sauce-cucumber_1150-35678.jpg', '0911111111', '07:00 - 15:30'),
(2, 102, 'Bún Bò & Hủ Tiếu Chú Năm', 'Đậm đà hương vị truyền thống. Nước dùng hầm từ xương bò 10 tiếng. Quán có bán kèm hủ tiếu gõ và mì xào giòn.', 'https://img.freepik.com/free-photo/vietnamese-beef-noodle-soup-pho-with-herbs-lime_1150-35682.jpg', '0922222222', '06:00 - 13:00'),
(3, 103, 'Trà Sữa T-Station', 'Trạm tiếp nhiên liệu cho những giờ học căng thẳng! Menu đa dạng từ trà sữa trân châu đường đen, trà đào cam sả đến các loại đá xay.', 'https://img.freepik.com/free-photo/bubble-tea-with-tapioca-pearls_1150-42861.jpg', '0933333333', '07:30 - 17:00'),
(4, 104, 'Cơm Tấm Sinh Viên', 'Bao no, bao rẻ. Sườn nướng than hoa thơm lừng mắm tỏi. Có thêm chả cua, trứng ốp la đào và bì thính tự làm.', 'https://img.freepik.com/free-photo/vietnamese-broken-rice-with-grilled-pork-chop_1150-42862.jpg', '0944444444', '09:00 - 14:00'),
(5, 105, 'Bánh Mì Kẹp & Fast Food', 'Giải pháp ăn sáng thần tốc cho sinh viên chạy deadline. Bánh mì heo quay, xíu mại trứng muối và hamburger bò băm.', 'https://img.freepik.com/free-photo/vietnamese-sandwich-banh-mi-with-pork-vegetables_1150-35680.jpg', '0955555555', '06:30 - 16:00'),
(6, 106, 'Góc Ăn Vặt Tòa H', 'Thiên đường ăn vặt với cá viên chiên mắm, bánh tráng trộn, trái cây tô và xúc xích nướng đá. Freeship tận phòng nếu đặt trên 5 món.', 'https://img.freepik.com/free-photo/assortment-fried-snacks-with-sauce_1150-35685.jpg', '0966666666', '08:00 - 17:30');

-- --------------------------------------------------------

--
-- Table structure for table `giohang`
--

CREATE TABLE `giohang` (
  `maTaiKhoan` int(11) NOT NULL,
  `maMonAn` int(11) NOT NULL,
  `soLuong` int(11) NOT NULL DEFAULT 1 COMMENT 'Số lượng món ăn trong giỏ'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Lưu trữ giỏ hàng của người dùng';

--
-- Dumping data for table `giohang`
--

INSERT INTO `giohang` (`maTaiKhoan`, `maMonAn`, `soLuong`) VALUES
(4, 4, 2);

-- --------------------------------------------------------

--
-- Table structure for table `monan`
--

CREATE TABLE `monan` (
  `maMonAn` int(11) NOT NULL,
  `maGianHang` int(11) DEFAULT NULL,
  `tenMonAn` varchar(100) NOT NULL,
  `giaTien` decimal(12,0) NOT NULL COMMENT 'Giá VND',
  `hinhAnh` varchar(255) DEFAULT NULL,
  `trangThai` tinyint(1) DEFAULT 1 COMMENT '1: Còn hàng, 0: Hết hàng',
  `daXoa` tinyint(1) DEFAULT 0 COMMENT '0: Bình thường, 1: Đã xóa mềm'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `monan`
--

INSERT INTO `monan` (`maMonAn`, `maGianHang`, `tenMonAn`, `giaTien`, `hinhAnh`, `trangThai`, `daXoa`) VALUES
(1, 1, 'Cơm gà xối mỡ đùi góc tư', 38000, 'https://example.com/com-ga-dui.jpg', 0, 0),
(2, 1, 'Cơm gà xối mỡ cánh', 30000, 'https://example.com/com-ga-canh.jpg', 1, 1),
(3, 1, 'Cơm chiên Dương Châu', 25000, 'https://example.com/com-chien.jpg', 1, 0),
(4, 2, 'Bún bò Huế tô đặc biệt', 40000, 'https://example.com/bun-bo-dac-biet.jpg', 1, 0),
(5, 2, 'Bún bò giò heo', 35000, 'https://example.com/bun-bo-gio.jpg', 1, 0),
(6, 2, 'Hủ tiếu gõ thịt băm', 20000, 'https://example.com/hu-tieu.jpg', 1, 0),
(7, 3, 'Trà sữa trân châu đường đen', 25000, 'https://example.com/tra-sua-tcdd.jpg', 1, 0),
(8, 3, 'Trà đào cam sả', 20000, 'https://example.com/tra-dao.jpg', 1, 0),
(9, 3, 'Sữa tươi trân châu đường đen', 25000, 'https://example.com/sua-tuoi.jpg', 1, 0),
(10, 4, 'Cơm tấm sườn nướng', 25000, 'https://example.com/com-suon.jpg', 1, 0),
(11, 4, 'Cơm tấm sườn bì chả', 35000, 'https://example.com/com-suon-bi-cha.jpg', 1, 0),
(12, 5, 'Bánh mì heo quay', 18000, 'https://example.com/bm-heo-quay.jpg', 1, 0),
(13, 5, 'Bánh mì xíu mại trứng muối', 20000, 'https://example.com/bm-xiu-mai.jpg', 1, 0),
(14, 6, 'Cá viên chiên mắm (Phần nhỏ)', 20000, 'https://example.com/ca-vien.jpg', 1, 0),
(15, 6, 'Bánh tráng trộn khô bò', 15000, 'https://example.com/banh-trang.jpg', 1, 0),
(16, 1, 'Canh rong biển thêm', 10000, 'https://example.com/canh-rong-bien.jpg', 1, 0);

-- --------------------------------------------------------

--
-- Table structure for table `nhomgiaohang`
--

CREATE TABLE `nhomgiaohang` (
  `maNhomGiaoHang` int(11) NOT NULL,
  `maNhanVienGiaoHang` int(11) DEFAULT NULL COMMENT 'Nhân viên tiếp nhận',
  `toaNha` varchar(50) NOT NULL,
  `tang` varchar(50) NOT NULL,
  `thoiGianTaoNhom` datetime DEFAULT NULL,
  `trangThaiNhom` varchar(50) DEFAULT NULL COMMENT 'choGiaoHang, dangGiao, hoanThanh'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `taikhoan`
--

CREATE TABLE `taikhoan` (
  `maTaiKhoan` int(11) NOT NULL,
  `maVaiTro` int(11) DEFAULT NULL,
  `tenDangNhap` varchar(50) NOT NULL,
  `matKhau` varchar(255) NOT NULL COMMENT 'Chuỗi Hash',
  `hoTen` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `soDienThoai` varchar(20) DEFAULT NULL,
  `anhDaiDien` varchar(255) DEFAULT NULL,
  `trangThai` tinyint(1) DEFAULT 1 COMMENT '1: Hoạt động, 0: Khóa'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `taikhoan`
--

INSERT INTO `taikhoan` (`maTaiKhoan`, `maVaiTro`, `tenDangNhap`, `matKhau`, `hoTen`, `email`, `soDienThoai`, `anhDaiDien`, `trangThai`) VALUES
(2, 1, 'baostudent', '$2b$10$WFcjK6tD.pD36grkjqQsZO5emUBC8.Wu3ZpwaEaQa9YRN7Ppa4jeu', 'Nguyễn Văn Bảo', 'bao@student.edu.vn', '0912345678', NULL, 1),
(4, 1, '123', '$2b$10$/HhEj0cf0ZfygX/3qnpPeOZR3XtwriJNT0Z1X0hzBh6oTEaEWuv7S', 'Nguyễn Văn Bảo', NULL, '0912345678', NULL, 1),
(101, 2, 'coba_comga', '$2b$10$/HhEj0cf0ZfygX/3qnpPeOZR3XtwriJNT0Z1X0hzBh6oTEaEWuv7S', 'Cô Ba Cơm Gà', NULL, '0911111111', NULL, 1),
(102, 2, 'chunam_bunbo', '$2b$10$DBZrrKqHc9IPJ8LT2UboleeaNmUGl81kWBhq.sBuRoz...', 'Chú Năm Bún Bò', NULL, '0922222222', NULL, 1),
(103, 2, 'trasua_station', '$2b$10$DBZrrKqHc9IPJ8LT2UboleeaNmUGl81kWBhq.sBuRoz...', 'Nguyễn Thị Nước', NULL, '0933333333', NULL, 1),
(104, 2, 'comtam_sv', '$2b$10$DBZrrKqHc9IPJ8LT2UboleeaNmUGl81kWBhq.sBuRoz...', 'Trần Cơm Tấm', NULL, '0944444444', NULL, 1),
(105, 2, 'banhmi_hot', '$2b$10$DBZrrKqHc9IPJ8LT2UboleeaNmUGl81kWBhq.sBuRoz...', 'Lê Bánh Mì', NULL, '0955555555', NULL, 1),
(106, 2, 'anvat_toah', '$2b$10$DBZrrKqHc9IPJ8LT2UboleeaNmUGl81kWBhq.sBuRoz...', 'Phạm Ăn Vặt', NULL, '0966666666', NULL, 1);

-- --------------------------------------------------------

--
-- Table structure for table `thanhtoan`
--

CREATE TABLE `thanhtoan` (
  `maThanhToan` int(11) NOT NULL,
  `maDonHang` int(11) DEFAULT NULL,
  `phuongThuc` varchar(50) DEFAULT NULL COMMENT 'tienMat, chuyenKhoan',
  `trangThai` varchar(50) DEFAULT NULL COMMENT 'chuaThanhToan, daThanhToan, hoanTien'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `vaitro`
--

CREATE TABLE `vaitro` (
  `maVaiTro` int(11) NOT NULL,
  `tenVaiTro` varchar(50) NOT NULL COMMENT 'khachHang, nhanVienCanTin, nhanVienGiaoHang'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `vaitro`
--

INSERT INTO `vaitro` (`maVaiTro`, `tenVaiTro`) VALUES
(1, 'khachHang'),
(2, 'nhanVienCanTin'),
(3, 'nhanVienGiaoHang');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `chitietdonhang`
--
ALTER TABLE `chitietdonhang`
  ADD PRIMARY KEY (`maChiTietDonHang`),
  ADD KEY `maDonHang` (`maDonHang`),
  ADD KEY `maMonAn` (`maMonAn`);

--
-- Indexes for table `danhgia`
--
ALTER TABLE `danhgia`
  ADD PRIMARY KEY (`maDanhGia`),
  ADD KEY `maDonHang` (`maDonHang`),
  ADD KEY `maMonAn` (`maMonAn`);

--
-- Indexes for table `donhang`
--
ALTER TABLE `donhang`
  ADD PRIMARY KEY (`maDonHang`),
  ADD KEY `maTaiKhoan` (`maTaiKhoan`),
  ADD KEY `maNhomGiaoHang` (`maNhomGiaoHang`);

--
-- Indexes for table `gianhang`
--
ALTER TABLE `gianhang`
  ADD PRIMARY KEY (`maGianHang`),
  ADD KEY `maTaiKhoan` (`maTaiKhoan`);

--
-- Indexes for table `giohang`
--
ALTER TABLE `giohang`
  ADD PRIMARY KEY (`maTaiKhoan`,`maMonAn`),
  ADD KEY `maMonAn` (`maMonAn`);

--
-- Indexes for table `monan`
--
ALTER TABLE `monan`
  ADD PRIMARY KEY (`maMonAn`),
  ADD KEY `maGianHang` (`maGianHang`);

--
-- Indexes for table `nhomgiaohang`
--
ALTER TABLE `nhomgiaohang`
  ADD PRIMARY KEY (`maNhomGiaoHang`),
  ADD KEY `maNhanVienGiaoHang` (`maNhanVienGiaoHang`);

--
-- Indexes for table `taikhoan`
--
ALTER TABLE `taikhoan`
  ADD PRIMARY KEY (`maTaiKhoan`),
  ADD UNIQUE KEY `tenDangNhap` (`tenDangNhap`),
  ADD KEY `maVaiTro` (`maVaiTro`);

--
-- Indexes for table `thanhtoan`
--
ALTER TABLE `thanhtoan`
  ADD PRIMARY KEY (`maThanhToan`),
  ADD KEY `maDonHang` (`maDonHang`);

--
-- Indexes for table `vaitro`
--
ALTER TABLE `vaitro`
  ADD PRIMARY KEY (`maVaiTro`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `chitietdonhang`
--
ALTER TABLE `chitietdonhang`
  MODIFY `maChiTietDonHang` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `danhgia`
--
ALTER TABLE `danhgia`
  MODIFY `maDanhGia` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `donhang`
--
ALTER TABLE `donhang`
  MODIFY `maDonHang` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `gianhang`
--
ALTER TABLE `gianhang`
  MODIFY `maGianHang` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `monan`
--
ALTER TABLE `monan`
  MODIFY `maMonAn` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `nhomgiaohang`
--
ALTER TABLE `nhomgiaohang`
  MODIFY `maNhomGiaoHang` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `taikhoan`
--
ALTER TABLE `taikhoan`
  MODIFY `maTaiKhoan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=107;

--
-- AUTO_INCREMENT for table `thanhtoan`
--
ALTER TABLE `thanhtoan`
  MODIFY `maThanhToan` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `vaitro`
--
ALTER TABLE `vaitro`
  MODIFY `maVaiTro` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `chitietdonhang`
--
ALTER TABLE `chitietdonhang`
  ADD CONSTRAINT `chitietdonhang_ibfk_1` FOREIGN KEY (`maDonHang`) REFERENCES `donhang` (`maDonHang`),
  ADD CONSTRAINT `chitietdonhang_ibfk_2` FOREIGN KEY (`maMonAn`) REFERENCES `monan` (`maMonAn`);

--
-- Constraints for table `danhgia`
--
ALTER TABLE `danhgia`
  ADD CONSTRAINT `danhgia_ibfk_1` FOREIGN KEY (`maDonHang`) REFERENCES `donhang` (`maDonHang`),
  ADD CONSTRAINT `danhgia_ibfk_2` FOREIGN KEY (`maMonAn`) REFERENCES `monan` (`maMonAn`);

--
-- Constraints for table `donhang`
--
ALTER TABLE `donhang`
  ADD CONSTRAINT `donhang_ibfk_1` FOREIGN KEY (`maTaiKhoan`) REFERENCES `taikhoan` (`maTaiKhoan`),
  ADD CONSTRAINT `donhang_ibfk_2` FOREIGN KEY (`maNhomGiaoHang`) REFERENCES `nhomgiaohang` (`maNhomGiaoHang`);

--
-- Constraints for table `gianhang`
--
ALTER TABLE `gianhang`
  ADD CONSTRAINT `gianhang_ibfk_1` FOREIGN KEY (`maTaiKhoan`) REFERENCES `taikhoan` (`maTaiKhoan`);

--
-- Constraints for table `giohang`
--
ALTER TABLE `giohang`
  ADD CONSTRAINT `giohang_ibfk_1` FOREIGN KEY (`maTaiKhoan`) REFERENCES `taikhoan` (`maTaiKhoan`) ON DELETE CASCADE,
  ADD CONSTRAINT `giohang_ibfk_2` FOREIGN KEY (`maMonAn`) REFERENCES `monan` (`maMonAn`) ON DELETE CASCADE;

--
-- Constraints for table `monan`
--
ALTER TABLE `monan`
  ADD CONSTRAINT `monan_ibfk_1` FOREIGN KEY (`maGianHang`) REFERENCES `gianhang` (`maGianHang`);

--
-- Constraints for table `nhomgiaohang`
--
ALTER TABLE `nhomgiaohang`
  ADD CONSTRAINT `nhomgiaohang_ibfk_1` FOREIGN KEY (`maNhanVienGiaoHang`) REFERENCES `taikhoan` (`maTaiKhoan`);

--
-- Constraints for table `taikhoan`
--
ALTER TABLE `taikhoan`
  ADD CONSTRAINT `taikhoan_ibfk_1` FOREIGN KEY (`maVaiTro`) REFERENCES `vaitro` (`maVaiTro`);

--
-- Constraints for table `thanhtoan`
--
ALTER TABLE `thanhtoan`
  ADD CONSTRAINT `thanhtoan_ibfk_1` FOREIGN KEY (`maDonHang`) REFERENCES `donhang` (`maDonHang`);

-- --------------------------------------------------------

--
-- Bảng Danh Mục Sản Phẩm `danhmuc`
--
CREATE TABLE `danhmuc` (
  `maDanhMuc` int(11) NOT NULL AUTO_INCREMENT,
  `tenDanhMuc` varchar(100) NOT NULL,
  PRIMARY KEY (`maDanhMuc`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `danhmuc` (`maDanhMuc`, `tenDanhMuc`) VALUES
(1, 'Cơm'),
(2, 'Đồ uống'),
(3, 'Trà sữa'),
(4, 'Ăn vặt'),
(5, 'Tráng miệng');

--
-- Thêm cột Danh Mục vào `monan`
--
ALTER TABLE `monan`
  ADD COLUMN `maDanhMuc` int(11) DEFAULT NULL AFTER `maGianHang`,
  ADD KEY `maDanhMuc` (`maDanhMuc`),
  ADD CONSTRAINT `monan_ibfk_2` FOREIGN KEY (`maDanhMuc`) REFERENCES `danhmuc` (`maDanhMuc`) ON DELETE SET NULL;

--
-- Map dữ liệu sẵn có vào danh mục
--
UPDATE `monan` SET `maDanhMuc` = 1 WHERE `tenMonAn` LIKE '%Cơm%' OR `tenMonAn` LIKE '%Bún%' OR `tenMonAn` LIKE '%Hủ tiếu%';
UPDATE `monan` SET `maDanhMuc` = 2 WHERE `tenMonAn` LIKE '%Trà đào%';
UPDATE `monan` SET `maDanhMuc` = 3 WHERE `tenMonAn` LIKE '%Trà sữa%' OR `tenMonAn` LIKE '%Sữa tươi%';
UPDATE `monan` SET `maDanhMuc` = 4 WHERE `tenMonAn` LIKE '%Bánh%' OR `tenMonAn` LIKE '%Cá viên%';

--
-- Thêm cột email vào `taikhoan` (chạy câu này nếu DB đã có sẵn)
--
ALTER TABLE `taikhoan`
  ADD COLUMN `email` varchar(100) DEFAULT NULL AFTER `hoTen`;

COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
