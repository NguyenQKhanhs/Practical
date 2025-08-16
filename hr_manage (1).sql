-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: 127.0.0.1
-- Thời gian đã tạo: Th8 16, 2025 lúc 09:27 AM
-- Phiên bản máy phục vụ: 10.4.32-MariaDB
-- Phiên bản PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `hr_manage`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `employee`
--

CREATE TABLE `employee` (
  `employee_id` varchar(20) NOT NULL,
  `employee_name` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `birthday` date NOT NULL,
  `phone_number` varchar(11) NOT NULL,
  `email` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `employee`
--

INSERT INTO `employee` (`employee_id`, `employee_name`, `birthday`, `phone_number`, `email`) VALUES
('E001', 'Nguyen Van A', '1990-01-15', '0901234567', 'a.nguyen@example.com'),
('E002', 'Tran Thi B', '1988-05-20', '0912345678', 'b.tran@example.com'),
('E003', 'Le Van C', '1992-09-12', '0923456789', 'c.le@example.com'),
('E004', 'Pham Thi D', '1995-02-28', '0934567890', 'd.pham@example.com'),
('E005', 'Hoang Van E', '1991-11-05', '0945678901', 'e.hoang@example.com'),
('E006', 'Nguyen Thi F', '1989-07-18', '0956789012', 'f.nguyen@example.com'),
('E007', 'Tran Van G', '1993-03-22', '0967890123', 'g.tran@example.com'),
('E008', 'Le Thi H', '1994-06-30', '0978901234', 'h.le@example.com'),
('E009', 'Pham Van I', '1990-12-10', '0989012345', 'i.pham@example.com'),
('E010', 'Hoang Thi J', '1992-08-25', '0990123456', 'j.hoang@example.com'),
('EMP001', 'Nguyễn Văn An', '1990-05-15', '0912345678', 'an.nguyen@example.com'),
('EMP002', 'Trần Thị Bình', '1988-11-22', '0987654321', 'binh.tran@example.com'),
('EMP003', 'Lê Minh Châu', '1995-03-10', '0901234567', 'chau.le@example.com'),
('EMP004', 'Phạm Quốc Dũng', '1992-07-30', '0932145678', 'dung.pham@example.com'),
('EMP005', 'Hoàng Thị Mai', '1993-12-05', '0978765432', 'mai.hoang@example.com'),
('EMP006', 'Vũ Đức Hùng', '1990-09-18', '0919876543', 'hung.vu@example.com'),
('EMP007', 'Đỗ Thị Lan', '1987-04-25', '0943216789', 'lan.do@example.com'),
('EMP008', 'Bùi Văn Nam', '1994-08-12', '0923456789', 'nam.bui@example.com'),
('EMP009', 'Ngô Thị Hồng', '1991-06-20', '0965432109', 'hong.ngo@example.com'),
('EMP010', 'Trương Minh Tuấn', '1989-02-28', '0956781234', 'tuan.truong@example.com');

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `employee`
--
ALTER TABLE `employee`
  ADD PRIMARY KEY (`employee_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
