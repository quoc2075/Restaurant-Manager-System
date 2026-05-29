-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: 127.0.0.1
-- Thời gian đã tạo: Th12 12, 2025 lúc 07:11 PM
-- Phiên bản máy phục vụ: 10.4.32-MariaDB
-- Phiên bản PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `restaurant_management`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `categories`
--

CREATE TABLE `categories` (
  `category_id` int(11) NOT NULL,
  `category_name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `display_order` int(11) DEFAULT 0,
  `status` enum('active','inactive') DEFAULT 'active'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `categories`
--

INSERT INTO `categories` (`category_id`, `category_name`, `description`, `display_order`, `status`) VALUES
(1, 'Món chính', 'Các món ăn chính của nhà hàng', 1, 'active'),
(2, 'Món phụ', 'Các món ăn kèm theo', 2, 'active'),
(3, 'Đồ uống', 'Nước uống các loại', 3, 'active'),
(4, 'Tráng miệng', 'Món tráng miệng', 4, 'active');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `menu_items`
--

CREATE TABLE `menu_items` (
  `item_id` int(11) NOT NULL,
  `item_name` varchar(200) NOT NULL,
  `category_id` int(11) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `image_url` varchar(255) DEFAULT NULL,
  `status` enum('available','unavailable') DEFAULT 'available',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `menu_items`
--

INSERT INTO `menu_items` (`item_id`, `item_name`, `category_id`, `description`, `price`, `image_url`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Phở bò', 1, 'Phở bò truyền thống Hà Nội với nước dùng thanh ngọt từ xương', 50000.00, 'pho-bo.jpg', 'available', '2025-12-02 09:30:06', '2025-12-02 09:30:06'),
(2, 'Phở gà', 1, 'Phở gà thơm ngon với nước dùng trong vắt', 45000.00, 'pho-ga.jpg', 'available', '2025-12-02 09:30:06', '2025-12-02 09:30:06'),
(3, 'Bún chả', 1, 'Bún chả Hà Nội đặc biệt với thịt nướng thơm lừng', 55000.00, 'bun-cha.jpg', 'available', '2025-12-02 09:30:06', '2025-12-02 09:30:06'),
(4, 'Cơm tấm', 1, 'Cơm tấm sườn bì chả với nước mắm đặc biệt', 45000.00, 'com-tam.jpg', 'available', '2025-12-02 09:30:06', '2025-12-02 09:30:06'),
(5, 'Bánh mì', 1, 'Bánh mì Việt Nam với nhiều loại nhân thơm ngon', 25000.00, 'banh-mi.jpg', 'available', '2025-12-02 09:30:06', '2025-12-02 09:30:06'),
(6, 'Bún bò Huế', 1, 'Bún bò Huế cay nồng đậm đà hương vị xứ Huế', 50000.00, 'bun-bo-hue.jpg', 'available', '2025-12-02 09:30:06', '2025-12-02 09:30:06'),
(7, 'Cơm gà', 1, 'Cơm gà Hải Nam thơm ngon với nước chấm đặc biệt', 48000.00, 'com-ga.jpg', 'available', '2025-12-02 09:30:06', '2025-12-02 09:30:06'),
(8, 'Mì Quảng', 1, 'Mì Quảng đặc sản miền Trung với đầy đủ topping', 52000.00, 'mi-quang.jpg', 'available', '2025-12-02 09:30:06', '2025-12-02 09:30:06'),
(9, 'Nem rán', 2, 'Nem rán giòn rụm, thơm ngon', 30000.00, 'nem-ran.jpg', 'available', '2025-12-02 09:30:06', '2025-12-02 09:30:06'),
(10, 'Gỏi cuốn', 2, 'Gỏi cuốn tôm thịt tươi ngon', 30000.00, 'goi-cuon.jpg', 'available', '2025-12-02 09:30:06', '2025-12-02 09:30:06'),
(11, 'Chả giò', 2, 'Chả giò chiên giòn vàng ươm', 35000.00, 'cha-gio.jpg', 'available', '2025-12-02 09:30:06', '2025-12-02 09:30:06'),
(12, 'Salad trộn', 2, 'Salad rau củ tươi mát lành', 28000.00, 'salad.jpg', 'available', '2025-12-02 09:30:06', '2025-12-02 09:30:06'),
(13, 'Khoai tây chiên', 2, 'Khoai tây chiên giòn tan', 25000.00, 'khoai-tay-chien.jpg', 'available', '2025-12-02 09:30:06', '2025-12-02 09:30:06'),
(14, 'Trà đá', 3, 'Trà đá truyền thống mát lạnh', 5000.00, 'tra-da.jpg', 'available', '2025-12-02 09:30:06', '2025-12-02 09:30:06'),
(15, 'Coca Cola', 3, 'Nước ngọt Coca Cola', 15000.00, 'coca.jpg', 'available', '2025-12-02 09:30:06', '2025-12-02 09:30:06'),
(16, 'Pepsi', 3, 'Nước ngọt Pepsi', 15000.00, 'pepsi.jpg', 'available', '2025-12-02 09:30:06', '2025-12-02 09:30:06'),
(17, 'Nước cam', 3, 'Nước cam ép tươi 100%', 25000.00, 'nuoc-cam.jpg', 'available', '2025-12-02 09:30:06', '2025-12-02 09:30:06'),
(18, 'Sinh tố bơ', 3, 'Sinh tố bơ béo ngậy thơm ngon', 30000.00, 'sinh-to-bo.jpg', 'available', '2025-12-02 09:30:06', '2025-12-02 09:30:06'),
(19, 'Sinh tố dâu', 3, 'Sinh tố dâu tươi mát lạnh', 30000.00, 'sinh-to-dau.jpg', 'available', '2025-12-02 09:30:06', '2025-12-02 09:30:06'),
(20, 'Cà phê sữa đá', 3, 'Cà phê sữa đá truyền thống Việt Nam', 20000.00, 'ca-phe-sua-da.jpg', 'available', '2025-12-02 09:30:06', '2025-12-02 09:30:06'),
(21, 'Trà sữa', 3, 'Trà sữa trân châu đường đen', 28000.00, 'tra-sua.jpg', 'available', '2025-12-02 09:30:06', '2025-12-02 09:30:06'),
(22, 'Chè ba màu', 4, 'Chè ba màu mát lạnh ngọt dịu', 25000.00, 'che-ba-mau.jpg', 'available', '2025-12-02 09:30:06', '2025-12-02 09:30:06'),
(23, 'Sương sáo', 4, 'Sương sáo mát lạnh giải nhiệt', 20000.00, 'suong-sao.jpg', 'available', '2025-12-02 09:30:06', '2025-12-02 09:30:06'),
(24, 'Kem dừa', 4, 'Kem dừa thơm ngon béo ngậy', 30000.00, 'kem-dua.jpg', 'available', '2025-12-02 09:30:06', '2025-12-02 09:30:06'),
(25, 'Chè thái', 4, 'Chè thái nhiều màu sắc ngọt mát', 28000.00, 'che-thai.jpg', 'available', '2025-12-02 09:30:06', '2025-12-02 09:30:06'),
(27, 'Gỏi cuốn', 1, 'Ngon ngon', 45000.00, 'goi-cuon.jpg', 'available', '2025-12-04 03:32:00', '2025-12-04 03:32:00');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `orders`
--

CREATE TABLE `orders` (
  `order_id` int(11) NOT NULL,
  `customer_id` int(11) NOT NULL,
  `staff_id` int(11) DEFAULT NULL,
  `table_id` int(11) DEFAULT NULL,
  `order_type` enum('online','dine-in') DEFAULT 'online',
  `order_status` enum('pending','confirmed','preparing','delivering','completed','cancelled') DEFAULT 'pending',
  `payment_method` enum('cash','card','e-wallet') DEFAULT 'cash',
  `payment_status` enum('unpaid','paid') DEFAULT 'unpaid',
  `total_amount` decimal(10,2) NOT NULL,
  `customer_note` text DEFAULT NULL,
  `delivery_address` varchar(255) DEFAULT NULL,
  `staff_note` text DEFAULT NULL,
  `cancel_reason` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `orders`
--

INSERT INTO `orders` (`order_id`, `customer_id`, `staff_id`, `table_id`, `order_type`, `order_status`, `payment_method`, `payment_status`, `total_amount`, `customer_note`, `delivery_address`, `staff_note`, `cancel_reason`, `created_at`, `updated_at`) VALUES
(1, 9, NULL, NULL, 'online', 'cancelled', 'cash', 'unpaid', 25000.00, 'giòn', 'Quảng Nam', NULL, 'lười ăn', '2025-12-12 16:12:19', '2025-12-12 16:45:50'),
(2, 9, NULL, NULL, 'online', 'cancelled', 'cash', 'unpaid', 50000.00, '', 'Quảng Nam', NULL, 'lười ăn', '2025-12-12 16:51:59', '2025-12-12 16:52:16'),
(3, 9, 2, NULL, 'online', 'completed', 'cash', 'unpaid', 25000.00, '', 'Quảng Nam', NULL, NULL, '2025-12-12 16:54:50', '2025-12-12 16:55:06'),
(4, 9, 2, NULL, 'online', 'completed', 'cash', 'unpaid', 130000.00, 'giao trước 12h', 'Quảng Nam', NULL, NULL, '2025-12-12 17:07:47', '2025-12-12 17:09:03'),
(5, 9, NULL, NULL, 'online', 'pending', 'cash', 'unpaid', 25000.00, '', 'Quảng Nam', NULL, NULL, '2025-12-12 17:53:49', '2025-12-12 17:53:49');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `order_details`
--

CREATE TABLE `order_details` (
  `detail_id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `item_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `unit_price` decimal(10,2) NOT NULL,
  `item_note` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `order_details`
--

INSERT INTO `order_details` (`detail_id`, `order_id`, `item_id`, `quantity`, `unit_price`, `item_note`) VALUES
(38, 1, 5, 1, 25000.00, ''),
(39, 2, 6, 1, 50000.00, ''),
(40, 3, 5, 1, 25000.00, ''),
(41, 4, 3, 1, 55000.00, ''),
(42, 4, 5, 1, 25000.00, ''),
(43, 4, 6, 1, 50000.00, ''),
(44, 5, 5, 1, 25000.00, '');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `reviews`
--

CREATE TABLE `reviews` (
  `review_id` int(11) NOT NULL,
  `customer_id` int(11) NOT NULL,
  `item_id` int(11) DEFAULT NULL,
  `order_id` int(11) DEFAULT NULL,
  `rating` int(11) DEFAULT NULL CHECK (`rating` >= 1 and `rating` <= 5),
  `comment` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `roles`
--

CREATE TABLE `roles` (
  `role_id` int(11) NOT NULL,
  `role_name` varchar(50) NOT NULL,
  `description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `roles`
--

INSERT INTO `roles` (`role_id`, `role_name`, `description`) VALUES
(1, 'admin', 'Quản trị viên hệ thống - toàn quyền'),
(2, 'employee', 'Nhân viên phục vụ - quản lý đơn hàng'),
(3, 'customer', 'Khách hàng - đặt món online');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `tables`
--

CREATE TABLE `tables` (
  `table_id` int(11) NOT NULL,
  `table_number` varchar(10) NOT NULL,
  `capacity` int(11) NOT NULL,
  `status` enum('available','occupied','reserved') DEFAULT 'available'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `tables`
--

INSERT INTO `tables` (`table_id`, `table_number`, `capacity`, `status`) VALUES
(1, 'B01', 2, 'available'),
(2, 'B02', 4, 'available'),
(3, 'B03', 4, 'available'),
(4, 'B04', 6, 'available'),
(5, 'B05', 8, 'available'),
(6, 'B06', 2, 'available'),
(7, 'B07', 4, 'available'),
(8, 'B08', 4, 'available'),
(9, 'B09', 6, 'available'),
(10, 'B10', 4, 'available'),
(11, 'B11', 2, 'available'),
(12, 'B12', 8, 'available');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `role_id` int(11) NOT NULL,
  `status` enum('active','locked') DEFAULT 'active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `users`
--

INSERT INTO `users` (`user_id`, `username`, `password`, `full_name`, `email`, `phone`, `address`, `role_id`, `status`, `created_at`, `updated_at`) VALUES
(1, 'bonh', '2625', 'Trần Thị Bình', 'bong@restaurant.com', '0901234567', NULL, 1, 'active', '2025-12-02 09:30:06', '2025-12-02 09:30:06'),
(2, 'quoc', '2705', 'Dinh Ngoc Quoc', 'quoc@restaurant.com', '0912345678', '', 2, 'active', '2025-12-02 09:30:06', '2025-12-03 08:21:31'),
(3, 'thao', '1303', 'Trần Hồng Thảo', 'thao@restaurant.com', '0913456789', NULL, 3, 'active', '2025-12-02 09:30:06', '2025-12-02 09:30:06'),
(4, 'hieu', '3101', 'Lê Công Ngọc Hiếu', 'hieu@restaurant.com', '0914567890', NULL, 2, 'active', '2025-12-02 09:30:06', '2025-12-02 09:30:06'),
(5, 'minh', '1111', 'Đỗ Thị Minh', 'minh@gmail.com', '0923456789', NULL, 3, 'active', '2025-12-02 09:30:06', '2025-12-02 09:30:06'),
(6, 'wan', '1102', 'Nguyễn Thành Quân', 'quan@gmail.com', '0934567890', NULL, 2, 'active', '2025-12-02 09:30:06', '2025-12-02 09:30:06'),
(7, 'truc', '0405', 'Thi Nguyễn Thanh Trúc', 'truc@gmail.com', '0945678901', NULL, 3, 'active', '2025-12-02 09:30:06', '2025-12-02 09:30:06'),
(8, 'chuquan', 'zxczxc123', 'Nguyễn Văn An', 'an21@gmail.com', '0903234567', '', 3, 'active', '2025-12-03 08:22:06', '2025-12-03 08:22:06'),
(9, 'nhu', '2702', 'Trần Tâm Như', 'trantamnhu@gmail.com', '961022251', 'Quảng Nam', 3, 'active', '2025-12-10 17:36:12', '2025-12-10 17:36:12');

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`category_id`);

--
-- Chỉ mục cho bảng `menu_items`
--
ALTER TABLE `menu_items`
  ADD PRIMARY KEY (`item_id`),
  ADD KEY `idx_menu_items_category` (`category_id`),
  ADD KEY `idx_menu_items_status` (`status`);

--
-- Chỉ mục cho bảng `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`order_id`),
  ADD KEY `staff_id` (`staff_id`),
  ADD KEY `table_id` (`table_id`),
  ADD KEY `idx_orders_customer` (`customer_id`),
  ADD KEY `idx_orders_status` (`order_status`),
  ADD KEY `idx_orders_created` (`created_at`);

--
-- Chỉ mục cho bảng `order_details`
--
ALTER TABLE `order_details`
  ADD PRIMARY KEY (`detail_id`),
  ADD KEY `item_id` (`item_id`),
  ADD KEY `idx_order_details_order` (`order_id`);

--
-- Chỉ mục cho bảng `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`review_id`),
  ADD KEY `customer_id` (`customer_id`),
  ADD KEY `item_id` (`item_id`),
  ADD KEY `order_id` (`order_id`);

--
-- Chỉ mục cho bảng `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`role_id`),
  ADD UNIQUE KEY `role_name` (`role_name`);

--
-- Chỉ mục cho bảng `tables`
--
ALTER TABLE `tables`
  ADD PRIMARY KEY (`table_id`),
  ADD UNIQUE KEY `table_number` (`table_number`);

--
-- Chỉ mục cho bảng `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `idx_users_username` (`username`),
  ADD KEY `idx_users_email` (`email`),
  ADD KEY `idx_users_role` (`role_id`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `categories`
--
ALTER TABLE `categories`
  MODIFY `category_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT cho bảng `menu_items`
--
ALTER TABLE `menu_items`
  MODIFY `item_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT cho bảng `orders`
--
ALTER TABLE `orders`
  MODIFY `order_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT cho bảng `order_details`
--
ALTER TABLE `order_details`
  MODIFY `detail_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=45;

--
-- AUTO_INCREMENT cho bảng `reviews`
--
ALTER TABLE `reviews`
  MODIFY `review_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT cho bảng `roles`
--
ALTER TABLE `roles`
  MODIFY `role_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT cho bảng `tables`
--
ALTER TABLE `tables`
  MODIFY `table_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT cho bảng `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- Các ràng buộc cho các bảng đã đổ
--

--
-- Các ràng buộc cho bảng `menu_items`
--
ALTER TABLE `menu_items`
  ADD CONSTRAINT `menu_items_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`category_id`);

--
-- Các ràng buộc cho bảng `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `users` (`user_id`),
  ADD CONSTRAINT `orders_ibfk_2` FOREIGN KEY (`staff_id`) REFERENCES `users` (`user_id`),
  ADD CONSTRAINT `orders_ibfk_3` FOREIGN KEY (`table_id`) REFERENCES `tables` (`table_id`);

--
-- Các ràng buộc cho bảng `order_details`
--
ALTER TABLE `order_details`
  ADD CONSTRAINT `order_details_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_details_ibfk_2` FOREIGN KEY (`item_id`) REFERENCES `menu_items` (`item_id`);

--
-- Các ràng buộc cho bảng `reviews`
--
ALTER TABLE `reviews`
  ADD CONSTRAINT `reviews_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `users` (`user_id`),
  ADD CONSTRAINT `reviews_ibfk_2` FOREIGN KEY (`item_id`) REFERENCES `menu_items` (`item_id`),
  ADD CONSTRAINT `reviews_ibfk_3` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`);

--
-- Các ràng buộc cho bảng `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_ibfk_1` FOREIGN KEY (`role_id`) REFERENCES `roles` (`role_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
