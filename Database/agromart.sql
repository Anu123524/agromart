-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 16, 2025 at 11:30 PM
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
-- Database: `agromart`
--

-- --------------------------------------------------------

--
-- Table structure for table `article`
--

CREATE TABLE `article` (
  `id` int(10) NOT NULL,
  `title` varchar(100) NOT NULL,
  `description` text NOT NULL,
  `date` datetime NOT NULL DEFAULT current_timestamp(),
  `image` varchar(100) NOT NULL,
  `status` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `article`
--

INSERT INTO `article` (`id`, `title`, `description`, `date`, `image`, `status`) VALUES
(1, 'Smart Agriculture: Enhancing Farming Efficiency through Technology', 'Smart agriculture integrates advanced technologies like IoT, data analytics, and AI to improve farming practices. These tools help farmers monitor soil health, predict weather patterns, and optimize crop yields. With real-time insights, users can make informed decisions, reduce resource waste, and increase productivity. This approach not only supports sustainable agriculture but also empowers farmers with better access to market trends and farm management tools.', '2025-04-16 22:34:06', '1744835646.png', 1),
(2, 'Sustainable Farming with Smart Irrigation Systems', 'Water scarcity is a major concern in agriculture, especially in regions dependent on seasonal rainfall. Smart irrigation systems address this issue by using real-time data from soil moisture sensors, weather forecasts, and crop requirements to automate and optimize watering schedules. These systems ensure crops receive the right amount of water at the right time, improving plant health and reducing water waste. Solar-powered pumps and cloud-based dashboards allow farmers to control irrigation remotely, even in remote areas. Sustainable practices like these help preserve water resources and promote long-term agricultural productivity.', '2025-04-16 22:35:09', '1744835709.jpeg', 1);

-- --------------------------------------------------------

--
-- Table structure for table `career`
--

CREATE TABLE `career` (
  `id` int(10) NOT NULL,
  `title` varchar(100) NOT NULL,
  `description` text NOT NULL,
  `jobtype` varchar(50) NOT NULL,
  `date` datetime NOT NULL DEFAULT current_timestamp(),
  `status` tinyint(1) NOT NULL,
  `city` varchar(25) NOT NULL,
  `salary` varchar(25) DEFAULT NULL,
  `farmerid` int(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `career`
--

INSERT INTO `career` (`id`, `title`, `description`, `jobtype`, `date`, `status`, `city`, `salary`, `farmerid`) VALUES
(1, 'Harvest Helper', 'Assist in harvesting seasonal crops such as tomatoes and strawberries. Requires basic field work.', 'Part-Time', '2025-04-10 00:00:00', 1, 'Nashik', '8000', 2),
(2, 'Tractor Operator', 'Operate tractors and agricultural machinery on large-scale farms. Must have prior experience.', 'Full-Time', '2025-04-12 00:00:00', 1, 'Pune', '15000', 2),
(3, 'Irrigation Technician', 'Responsible for maintaining irrigation systems to ensure efficient water usage on the farm.', 'Contract', '2025-04-13 00:00:00', 1, 'Ahmednagar', '12000', 2),
(4, 'Farm Produce Delivery', 'Deliver fresh fruits and vegetables from the farm to local markets daily. Requires valid license.', 'Part-Time', '2025-04-15 00:00:00', 1, 'Mumbai', '10000', 2),
(5, 'Crop Sorting Assistant', 'Help in sorting and packing farm produce for storage and sale.', 'Temporary', '2025-04-16 00:00:00', 1, 'Satara', '7000', 2);

-- --------------------------------------------------------

--
-- Table structure for table `category`
--

CREATE TABLE `category` (
  `id` int(10) NOT NULL,
  `category_name` varchar(50) NOT NULL,
  `description` text NOT NULL,
  `status` tinyint(1) NOT NULL,
  `date` datetime NOT NULL DEFAULT current_timestamp(),
  `image` varchar(50) NOT NULL,
  `color` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `category`
--

INSERT INTO `category` (`id`, `category_name`, `description`, `status`, `date`, `image`, `color`) VALUES
(1, 'Fruits', 'Edible fruits grown in orchards or farms', 1, '2025-04-16 22:37:11', '', '#FF4C4C'),
(2, 'Vegetables', 'Leafy greens, roots, and other veggies', 1, '2025-04-16 22:37:36', '', '#4CAF50'),
(3, 'Grains', 'Includes rice, wheat, maize, etc.', 1, '2025-04-16 22:38:00', '', '#DAA520'),
(4, 'Others', 'Miscellaneous or uncategorized items', 1, '2025-04-16 22:38:27', '', '#009688');

-- --------------------------------------------------------

--
-- Table structure for table `payment`
--

CREATE TABLE `payment` (
  `id` int(10) NOT NULL,
  `userid` int(10) NOT NULL,
  `productid` int(10) NOT NULL,
  `payment_number` varchar(25) NOT NULL,
  `status` tinyint(1) NOT NULL,
  `date` datetime NOT NULL DEFAULT current_timestamp(),
  `price` varchar(15) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `product`
--

CREATE TABLE `product` (
  `id` int(10) NOT NULL,
  `pname` varchar(50) NOT NULL,
  `description` text NOT NULL,
  `image` varchar(100) NOT NULL,
  `price` varchar(10) NOT NULL,
  `pricetype` varchar(50) NOT NULL,
  `date` datetime NOT NULL DEFAULT current_timestamp(),
  `status` tinyint(1) NOT NULL,
  `userid` int(10) NOT NULL,
  `categoryid` int(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `product`
--

INSERT INTO `product` (`id`, `pname`, `description`, `image`, `price`, `pricetype`, `date`, `status`, `userid`, `categoryid`) VALUES
(1, 'Apple', 'Fresh, juicy red apples rich in fiber and antioxidants.', '1744836560.jpg', '42', '1 kg', '2025-04-16 22:49:20', 1, 2, 1),
(2, 'Mango', 'Sweet and aromatic mangoes perfect for juices and desserts.', '1744836571.jpeg', '234', '1 kg', '2025-04-16 22:49:31', 1, 2, 1),
(3, 'Banana', 'Ripe bananas, rich in potassium and energy—ideal for snacking.', '1744836581.jpeg', '42', '1 kg', '2025-04-16 22:49:41', 1, 2, 1),
(4, 'Pineapple', 'Tropical pineapples with sweet and tangy flavor, high in vitamin C.', '1744836592.jpeg', '234', '1 kg', '2025-04-16 22:49:52', 1, 2, 1),
(5, 'Driller', 'High-quality driller for agricultural and home use.', '1744836605.jpeg', '42', '1 piece', '2025-04-16 22:50:05', 1, 2, 4),
(6, 'Orange', 'Juicy oranges packed with vitamin C for a refreshing treat.', '1744836617.jpeg', '234', '1 piece', '2025-04-16 22:50:17', 1, 2, 1),
(7, 'Strawberry', 'Sweet, red strawberries ideal for desserts, shakes, and snacking.', '1744836635.jpeg', '42', '1 kg', '2025-04-16 22:50:35', 1, 2, 2),
(8, 'Blueberries', 'Fresh blueberries, loaded with antioxidants and nutrients.', '1744836650.jpeg', '234', '1 kg', '2025-04-16 22:50:50', 1, 2, 2),
(9, 'Tomato', 'Farm-fresh tomatoes used in cooking, salads, and sauces.', '1744836663.jpeg', '42', '1 kg', '2025-04-16 22:51:03', 1, 2, 1),
(15, 'Cabbage', 'Crisp and fresh cabbage—ideal for salads, curries, and stir-fries.', 'cabage.webp', '234', '1 kg', '2021-04-15 15:25:12', 0, 2, 3),
(17, 'Test Fruit', 'Sample item for testing—placeholder data.', '/Images/productImage/1704445869001.jpg', '12', '1 unit', '2024-01-05 14:41:09', 0, 2, 2),
(18, 'Test Fruit', 'Sample item for testing—placeholder data.', '/Images/productImage/1704446014183.jpg', '12', '1 unit', '2024-01-05 14:43:34', 0, 2, 2),
(19, 'Mango', 'High-quality seasonal mangoes rich in flavor and nutrients.', 'mango1.jpg', '12', '1 kg', '2024-01-05 14:45:05', 0, 2, 2),
(21, 'Orange', 'Pulpy oranges with a sweet taste—great for fresh juice.', 'orange', '100', '1 kg', '2024-01-27 08:11:30', 0, 2, 1);

-- --------------------------------------------------------

--
-- Table structure for table `subsidy`
--

CREATE TABLE `subsidy` (
  `subsidy_id` int(11) NOT NULL,
  `subsidy_no` varchar(50) NOT NULL,
  `user_id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `price` varchar(50) NOT NULL,
  `subject` varchar(100) NOT NULL,
  `adhar_no` varchar(100) NOT NULL,
  `phone` varchar(25) NOT NULL,
  `email` varchar(50) NOT NULL,
  `description` varchar(500) NOT NULL,
  `status` varchar(50) NOT NULL,
  `date` date NOT NULL,
  `otp_status` varchar(50) NOT NULL,
  `otp` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `id` int(100) NOT NULL,
  `name` varchar(100) NOT NULL,
  `contact` varchar(12) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(25) NOT NULL,
  `date` datetime NOT NULL DEFAULT current_timestamp(),
  `status` tinyint(1) NOT NULL,
  `userRole` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`id`, `name`, `contact`, `email`, `password`, `date`, `status`, `userRole`) VALUES
(1, 'admin', '1234', 'admin@gmail.com', 'admin@123', '2024-01-03 14:44:53', 1, 'Admin'),
(2, 'Akash k', '9865326535', 'akashk@gmail.com', 'farmer@123', '2021-04-12 16:19:57', 1, 'Farmer'),
(3, 'Dharmendar', '8569856952', 'dar@gmail.com', 'user@123', '2021-04-12 16:19:57', 1, 'User');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `article`
--
ALTER TABLE `article`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `career`
--
ALTER TABLE `career`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `category`
--
ALTER TABLE `category`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `payment`
--
ALTER TABLE `payment`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `product`
--
ALTER TABLE `product`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `subsidy`
--
ALTER TABLE `subsidy`
  ADD PRIMARY KEY (`subsidy_id`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `article`
--
ALTER TABLE `article`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `career`
--
ALTER TABLE `career`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `category`
--
ALTER TABLE `category`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `payment`
--
ALTER TABLE `payment`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `product`
--
ALTER TABLE `product`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `subsidy`
--
ALTER TABLE `subsidy`
  MODIFY `subsidy_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
