-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 30, 2026 at 10:00 AM
-- Server version: 10.11.19-MariaDB
-- PHP Version: 8.3.37

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `ban_do_cd_soc_trang`
--

-- --------------------------------------------------------

--
-- Table structure for table `dia_diem`
--

CREATE TABLE `dia_diem` (
  `id` int(11) NOT NULL,
  `ten_dia_diem` varchar(150) NOT NULL,
  `loai_khu_vuc` enum('hanh_chinh','khoa_chuyen_mon','giang_duong','tien_ich') NOT NULL,
  `mo_ta` text DEFAULT NULL,
  `vi_do` decimal(10,7) NOT NULL,
  `kinh_do` decimal(10,7) NOT NULL,
  `hinh_anh` varchar(255) DEFAULT 'default.jpg',
  `ngay_tao` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `dia_diem`
--

INSERT INTO `dia_diem` (`id`, `ten_dia_diem`, `loai_khu_vuc`, `mo_ta`, `vi_do`, `kinh_do`, `hinh_anh`, `ngay_tao`) VALUES
(1, 'Cổng chính & Khu Hiệu bộ', 'hanh_chinh', 'Phòng Đào tạo, Phòng Công tác HSSV, Ban Giám hiệu.', 9.5936500, 105.9735200, 'default.jpg', '2026-11-27 06:24:56'),
(2, 'Khoa Công nghệ Thông tin', 'khoa_chuyen_mon', 'Các phòng thực hành máy tính, mạng máy tính và thiết kế đồ họa.', 9.5939200, 105.9731500, 'default.jpg', '2026-11-27 06:24:56'),
(3, 'Xưởng Thực hành Cơ khí - Ô tô', 'khoa_chuyen_mon', 'Khu xưởng thực hành công nghệ ô tô, hàn, cắt gọt kim loại.', 9.5941500, 105.9728000, 'default.jpg', '2026-11-27 06:24:56'),
(4, 'Khoa Điện - Điện tử', 'khoa_chuyen_mon', 'Phòng thí nghiệm điện công nghiệp, điện lạnh và tự động hóa.', 9.5934800, 105.9729500, 'default.jpg', '2026-11-27 06:24:56'),
(5, 'Khu Ký túc xá & Căn tin', 'tien_ich', 'Khu lưu trú sinh viên nội trú, nhà ăn và sân thể thao.', 9.5943000, 105.9734000, 'default.jpg', '2026-11-27 06:24:56');

-- --------------------------------------------------------

--
-- Table structure for table `quan_tri_vien`
--

CREATE TABLE `quan_tri_vien` (
  `id` int(11) NOT NULL,
  `ten_dang_nhap` varchar(50) NOT NULL,
  `mat_khau` varchar(255) NOT NULL,
  `ho_ten` varchar(100) NOT NULL,
  `ngay_tao` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `quan_tri_vien`
--

INSERT INTO `quan_tri_vien` (`id`, `ten_dang_nhap`, `mat_khau`, `ho_ten`, `ngay_tao`) VALUES
(1, 'admin', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'Quản trị viên CĐ Nghề ST', '2026-11-30 00:50:16'),
(2, 'như khìn', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'như khìn', '2026-11-30 07:30:17');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `full_name`, `password`, `created_at`) VALUES
(1, 'vinh', 'Vinh Nguyễn Quang', '$2y$10$C6DLbLNJVt6z4/2h8zRXu.nDcm/roATt7U9OLwRRMSLjUI2GpeAvW', '2026-11-30 07:37:50'),
(2, 'vinhhh', 'Vinh Nguyễn Quang', '$2y$10$uT.rPDSYi0.EorNQPFgab.zg8EeNORTTwMIU.coOkC5zgKW9TCaea', '2026-11-30 07:38:44'),
(3, 'như tẻn tẻn tẻn', 'Nguyễn Thị Diệu Như', '$2y$10$YXxkySkkUnD2DAlctsG9Ue.fSfDYnzAmR8uG8AAdW3PqbO86W.3K6', '2026-11-30 07:45:47'),
(4, 'kkkkkkkkk', 'kkkkkkkkkkkk', '$2y$10$VZX3BVxwXPDcd2sXmAcxRec9487QQQdsM2jtxU7DPvRN2ycbSCOHm', '2026-11-30 07:47:39'),
(5, 'kkkk', 'kkkkkkkkkk', '$2y$10$S53WLvB7AWYpczCEnw0zoONaA/NbD1sST4iMIAg54/6N6JVhbCGwC', '2026-11-30 08:26:38');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `dia_diem`
--
ALTER TABLE `dia_diem`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `quan_tri_vien`
--
ALTER TABLE `quan_tri_vien`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `ten_dang_nhap` (`ten_dang_nhap`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `dia_diem`
--
ALTER TABLE `dia_diem`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `quan_tri_vien`
--
ALTER TABLE `quan_tri_vien`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
