USE mixue;

-- phpMyAdmin SQL Dump (updated for mixue database, without order_no)
-- Generation Time: Dec 18, 2025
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
-- Database: `mixue`
--

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `id` int(11) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(100) NOT NULL,
  `name` varchar(100) NOT NULL,
  `photo` varchar(100) NOT NULL,
  `role` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`id`, `email`, `password`, `name`, `photo`, `role`) VALUES
(1, '1@gmail.com', '7c4a8d09ca3762af61e59520943dc26494f8941b', 'Dwayne Johnson', '1.jpg', 'Admin'),
(2, '2@gmail.com', '7c4a8d09ca3762af61e59520943dc26494f8941b', 'Vin Diesel', '2.jpg', 'Member');

-- --------------------------------------------------------

--
-- Table structure for table `category`
--

CREATE TABLE `category` (
  `category_id` varchar(4) NOT NULL,
  `category_name` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `category`
--

INSERT INTO `category` (`category_id`, `category_name`) VALUES
('c001', 'Cold Coffee'),
('c002', 'Hot Coffee');

-- --------------------------------------------------------

--
-- Table structure for table `product`
--

CREATE TABLE `product` (
  `id` int(4) NOT NULL,
  `name` varchar(100) NOT NULL,
  `price` decimal(7,2) NOT NULL,
  `description` varchar(300) NOT NULL,
  `photo` varchar(100) NOT NULL,
  `category_id` varchar(4) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `product`
--

INSERT INTO `product` (`id`, `name`, `price`, `description`, `photo`, `category_id`) VALUES
(1, 'Cold - Americano', 9.00, 'A refreshing coffee drink made by pouring espresso over cold water and ice, giving a crisp, strong taste.\r\n\r\n', 'americano.png', 'c001'),
(2, 'Hot - Americano', 8.00, 'A bold, smooth coffee made by adding hot water to rich espresso, creating a clean and classic flavor.', 'H_americano.png', 'c002'),
(3, 'Cold - Latte', 12.00, 'Chilled milk mixed with espresso and poured over ice, creating a cool, silky coffee drink', 'latte.png', 'c001'),
(4, 'Hot - Latte', 11.00, 'A creamy espresso drink made with steamed milk and a light layer of foam for a smooth, mellow flavor.', 'H_latte.png', 'c002'),
(5, 'Cold - Mocha', 14.00, 'Espresso, cold milk, and chocolate served over ice, offering a refreshing and chocolatey coffee treat.', 'mocha.png', 'c001'),
(6, 'Hot - Latte', 13.00, 'A rich blend of espresso, steamed milk, and chocolate syrup, topped with foam or whipped cream for a sweet, indulgent taste.', 'H_mocha.png', 'c002'),
(7, 'Cold - Matcha', 14.00, 'Vibrant matcha mixed with cold milk and poured over ice, giving a refreshing, slightly sweet green tea flavor.', 'matcha.png', 'c001'),
(8, 'Hot - Matcha', 13.00, 'A warm, earthy blend of finely ground matcha green tea whisked with steamed milk for a smooth, calming drink.', 'H_matcha.png', 'c002');

-- --------------------------------------------------------

--
-- Table structure for table `order`
--

CREATE TABLE `order` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `date` datetime DEFAULT NULL,
  `customer_name` varchar(100) DEFAULT NULL,
  `customer_email` varchar(100) DEFAULT NULL,
  `order_type` enum('dine_in','take_away') NOT NULL DEFAULT 'dine_in',
  `table_number` tinyint DEFAULT NULL,
  `delivery_address` text DEFAULT NULL,
  `total_unit` int(11) DEFAULT NULL,
  `total_price` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order`
--

INSERT INTO `order` (`id`, `date`, `customer_name`, `customer_email`, `order_type`, `table_number`, `delivery_address`, `total_unit`, `total_price`) VALUES
(8, '2025-11-25 18:27:01', 'by', '1@gmail.com', 'dine_in', NULL, NULL, 1, 8.00),
(9, '2025-11-25 18:57:28', 'by', '1@gmail.com', 'dine_in', NULL, NULL, 7, 87.00),
(10, '2025-11-25 18:59:50', 'by', '1@gmail.com', 'dine_in', NULL, NULL, 5, 50.00),
(11, '2025-11-25 19:07:47', 'ing', '2@gmail.com', 'dine_in', NULL, NULL, 3, 27.00),
(12, '2025-11-25 20:59:34', 'ing', '2@gmail.com', 'dine_in', NULL, NULL, 2, 18.00);

-- --------------------------------------------------------

--
-- Table structure for table `order_detail`
--

CREATE TABLE `order_detail` (
  `order_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `unit` int(11) DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `subtotal` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order_detail`
--

INSERT INTO `order_detail` (`order_id`, `product_id`, `unit`, `price`, `subtotal`) VALUES
(8, 2, 1, 8.00, 8.00),
(9, 1, 1, 9.00, 9.00),
(9, 3, 1, 12.00, 12.00),
(9, 4, 1, 11.00, 11.00),
(9, 5, 2, 14.00, 28.00),
(9, 6, 1, 13.00, 13.00),
(9, 7, 1, 14.00, 14.00),
(10, 2, 3, 8.00, 24.00),
(10, 8, 2, 13.00, 26.00),
(11, 1, 3, 9.00, 27.00),
(12, 1, 2, 9.00, 18.00);

-- --------------------------------------------------------

--
-- Indexes for dumped tables
--

ALTER TABLE `user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

ALTER TABLE `category`
  ADD PRIMARY KEY (`category_id`);

ALTER TABLE `order`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_user_id` (`user_id`),
  ADD KEY `idx_date` (`date`);

ALTER TABLE `order_detail`
  ADD PRIMARY KEY (`order_id`,`product_id`),
  ADD KEY `product_id` (`product_id`);

ALTER TABLE `product`
  ADD PRIMARY KEY (`id`),
  ADD KEY `category_id` (`category_id`);

-- --------------------------------------------------------

--
-- AUTO_INCREMENT for dumped tables
--

ALTER TABLE `user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

ALTER TABLE `order`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

ALTER TABLE `product`
  MODIFY `id` int(4) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1003;

-- --------------------------------------------------------

--
-- Constraints for dumped tables
--

ALTER TABLE `order`
  ADD CONSTRAINT `fk_order_user` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE SET NULL;

ALTER TABLE `order_detail`
  ADD CONSTRAINT `order_detail_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `order` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_detail_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `product` (`id`);


UPDATE `order` o
JOIN `user` u ON o.customer_email = u.email
SET o.user_id = u.id;

COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;