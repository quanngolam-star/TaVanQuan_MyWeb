-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 23, 2026 at 05:19 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `myshop`
--

-- --------------------------------------------------------

--
-- Table structure for table `brands`
--

CREATE TABLE `brands` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `slug` varchar(150) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `brands`
--

INSERT INTO `brands` (`id`, `name`, `slug`, `description`, `image`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Logitech', 'logitech', 'Thương hiệu phụ kiện máy tính Thụy Sĩ', NULL, 1, '2026-12-23 11:17:38', '2026-12-23 11:17:38'),
(2, 'Dell', 'dell', 'Thương hiệu máy tính và màn hình Mỹ', NULL, 1, '2026-12-23 11:17:38', '2026-12-23 11:17:38'),
(3, 'Sony', 'sony', 'Thương hiệu âm thanh và điện tử Nhật Bản', NULL, 1, '2026-12-23 11:17:38', '2026-12-23 11:17:38'),
(4, 'Keychron', 'keychron', 'Thương hiệu bàn phím cơ nổi tiếng', NULL, 1, '2026-12-23 11:17:38', '2026-12-23 11:17:38'),
(5, 'Asus', 'asus', 'Thương hiệu phần cứng và thiết bị gaming', NULL, 1, '2026-12-23 11:17:38', '2026-12-23 11:17:38');

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `slug` varchar(150) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `slug`, `description`, `image`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Phụ kiện & laptop', 'phu-kien-laptop', 'Thiết bị kết nối và laptop', NULL, 1, '2026-12-23 11:17:38', '2026-12-23 11:17:38'),
(2, 'Tai nghe', 'tai-nghe', 'Tai nghe có dây và không dây', NULL, 1, '2026-12-23 11:17:38', '2026-12-23 11:17:38'),
(3, 'Màn hình', 'man-hinh', 'Màn hình học tập và làm việc', NULL, 1, '2026-12-23 11:17:38', '2026-12-23 11:17:38'),
(4, 'Bàn phím', 'ban-phim', 'Bàn phím cơ và văn phòng', NULL, 1, '2026-12-23 11:17:38', '2026-12-23 11:17:38'),
(5, 'Chuột máy tính', 'chuot-may-tinh', 'Chuột văn phòng và gaming', NULL, 1, '2026-12-23 11:17:38', '2026-12-23 11:17:38');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `category_id` int(11) NOT NULL,
  `brand_id` int(11) DEFAULT NULL,
  `sku` varchar(50) DEFAULT NULL,
  `name` varchar(200) NOT NULL,
  `slug` varchar(250) DEFAULT NULL,
  `price` decimal(12,2) NOT NULL DEFAULT 0.00,
  `sale_price` decimal(12,2) DEFAULT NULL,
  `quantity` int(11) NOT NULL DEFAULT 0,
  `image` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `is_featured` tinyint(4) NOT NULL DEFAULT 0,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `category_id`, `brand_id`, `sku`, `name`, `slug`, `price`, `sale_price`, `quantity`, `image`, `description`, `is_featured`, `status`, `created_at`, `updated_at`) VALUES
(1, 1, 2, 'SP01', 'Túi chống sốc Laptop 14 inch', 'tui-chong-soc-laptop-14', 250000.00, NULL, 50, NULL, NULL, 1, 1, '2026-12-23 11:17:38', '2026-12-23 11:17:38'),
(2, 1, 5, 'SP02', 'Đế tản nhiệt Laptop RGB', 'de-tan-nhiet-laptop-rgb', 450000.00, NULL, 30, NULL, NULL, 0, 1, '2026-12-23 11:17:38', '2026-12-23 11:17:38'),
(3, 1, 1, 'SP03', 'Hub chuyển đổi Type-C 5 in 1', 'hub-chuyen-doi-type-c', 690000.00, NULL, 25, NULL, NULL, 1, 1, '2026-12-23 11:17:38', '2026-12-23 11:17:38'),
(4, 1, 2, 'SP04', 'Sạc Laptop Dell 65W Type-C', 'sac-laptop-dell-65w', 850000.00, NULL, 15, NULL, NULL, 0, 1, '2026-12-23 11:17:38', '2026-12-23 11:17:38'),
(5, 2, 3, 'SP05', 'Tai nghe chống ồn Sony WH-1000XM5', 'tai-nghe-sony-wh1000xm5', 6990000.00, NULL, 10, NULL, NULL, 1, 1, '2026-12-23 11:17:38', '2026-12-23 11:17:38'),
(6, 2, 3, 'SP06', 'Tai nghe True Wireless Sony WF-C700N', 'tai-nghe-sony-wfc700n', 2190000.00, NULL, 20, NULL, NULL, 0, 1, '2026-12-23 11:17:38', '2026-12-23 11:17:38'),
(7, 2, 1, 'SP07', 'Tai nghe Gaming Logitech G733', 'tai-nghe-logitech-g733', 2890000.00, NULL, 18, NULL, NULL, 1, 1, '2026-12-23 11:17:38', '2026-12-23 11:17:38'),
(8, 2, 5, 'SP08', 'Tai nghe Asus ROG Cetra True Wireless', 'tai-nghe-asus-rog-cetra', 1990000.00, NULL, 22, NULL, NULL, 0, 1, '2026-12-23 11:17:38', '2026-12-23 11:17:38'),
(9, 3, 2, 'SP09', 'Màn hình Dell UltraSharp U2424H 24 inch', 'man-hinh-dell-u2424h', 5890000.00, NULL, 12, NULL, NULL, 1, 1, '2026-12-23 11:17:38', '2026-12-23 11:17:38'),
(10, 3, 2, 'SP10', 'Màn hình Dell P2723DE 27 inch 2K', 'man-hinh-dell-p2723de', 7490000.00, NULL, 8, NULL, NULL, 0, 1, '2026-12-23 11:17:38', '2026-12-23 11:17:38'),
(11, 3, 5, 'SP11', 'Màn hình Gaming Asus TUF VG249Q3A 180Hz', 'man-hinh-asus-vg249q3a', 3690000.00, NULL, 15, NULL, NULL, 1, 1, '2026-12-23 11:17:38', '2026-12-23 11:17:38'),
(12, 3, 5, 'SP12', 'Màn hình đồ họa Asus ProArt PA248QV', 'man-hinh-asus-pa248qv', 5290000.00, NULL, 10, NULL, NULL, 0, 1, '2026-12-23 11:17:38', '2026-12-23 11:17:38'),
(13, 4, 4, 'SP13', 'Bàn phím cơ Keychron K2 Pro', 'ban-phim-keychron-k2-pro', 2150000.00, NULL, 25, NULL, NULL, 1, 1, '2026-12-23 11:17:38', '2026-12-23 11:17:38'),
(14, 4, 4, 'SP14', 'Bàn phím cơ Keychron Q1 V2', 'ban-phim-keychron-q1-v2', 3850000.00, NULL, 10, NULL, NULL, 0, 1, '2026-12-23 11:17:38', '2026-12-23 11:17:38'),
(15, 4, 1, 'SP15', 'Bàn phím không dây Logitech MX Keys S', 'ban-phim-logitech-mx-keys-s', 2690000.00, NULL, 14, NULL, NULL, 1, 1, '2026-12-23 11:17:38', '2026-12-23 11:17:38'),
(16, 4, 5, 'SP16', 'Bàn phím cơ Asus ROG Strix Scope II', 'ban-phim-asus-rog-scope-2', 3190000.00, NULL, 12, NULL, NULL, 0, 1, '2026-12-23 11:17:38', '2026-12-23 11:17:38'),
(17, 5, 1, 'SP17', 'Chuột không dây Logitech MX Master 3S', 'chuot-logitech-mx-master-3s', 2390000.00, NULL, 30, NULL, NULL, 1, 1, '2026-12-23 11:17:38', '2026-12-23 11:17:38'),
(18, 5, 1, 'SP18', 'Chuột Gaming Logitech G Pro X Superlight', 'chuot-logitech-g-pro-x', 2790000.00, NULL, 20, NULL, NULL, 1, 1, '2026-12-23 11:17:38', '2026-12-23 11:17:38'),
(19, 5, 5, 'SP19', 'Chuột Gaming Asus ROG Gladius III', 'chuot-asus-rog-gladius-3', 1690000.00, NULL, 18, NULL, NULL, 0, 1, '2026-12-23 11:17:38', '2026-12-23 11:17:38'),
(20, 5, 2, 'SP20', 'Chuột không dây văn phòng Dell MS3320W', 'chuot-dell-ms3320w', 490000.00, NULL, 40, NULL, NULL, 0, 1, '2026-12-23 11:17:38', '2026-12-23 11:17:38');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `fullname` varchar(100) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `avatar` varchar(255) DEFAULT NULL,
  `role` varchar(20) NOT NULL DEFAULT 'customer',
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `fullname`, `username`, `email`, `password_hash`, `phone`, `address`, `avatar`, `role`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Quản trị viên', 'admin', 'admin@myshop.local', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '0901234567', 'TP.HCM', NULL, 'admin', 1, '2026-12-23 11:17:38', '2026-12-23 11:17:38'),
(2, 'Nhân viên bán hàng', 'staff', 'staff@myshop.local', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '0901234568', 'TP.HCM', NULL, 'staff', 1, '2026-12-23 11:17:38', '2026-12-23 11:17:38'),
(3, 'Khách hàng mẫu', 'customer', 'customer@myshop.local', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '0901234569', 'TP.HCM', NULL, 'customer', 1, '2026-12-23 11:17:38', '2026-12-23 11:17:38');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `brands`
--
ALTER TABLE `brands`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `sku` (`sku`),
  ADD UNIQUE KEY `slug` (`slug`),
  ADD KEY `category_id` (`category_id`),
  ADD KEY `brand_id` (`brand_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `brands`
--
ALTER TABLE `brands`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`),
  ADD CONSTRAINT `products_ibfk_2` FOREIGN KEY (`brand_id`) REFERENCES `brands` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
