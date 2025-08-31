-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Feb 26, 2025 at 10:37 AM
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
-- Database: `care_compass`
--

-- --------------------------------------------------------

--
-- Table structure for table `appointments`
--

CREATE TABLE `appointments` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `phone` varchar(15) NOT NULL,
  `doctor_id` int(11) NOT NULL,
  `branch` varchar(50) NOT NULL,
  `appointment_date` date NOT NULL,
  `appointment_time` time NOT NULL,
  `notes` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `appointments`
--

INSERT INTO `appointments` (`id`, `name`, `email`, `phone`, `doctor_id`, `branch`, `appointment_date`, `appointment_time`, `notes`, `created_at`) VALUES
(1, 'Harshana', 'harshana@gmail.com', '0267894', 3, 'kandy', '2025-01-30', '20:21:00', 'dr', '2025-01-30 14:51:43'),
(2, 'dilanika', 'samarakoondilanika@gmail.com', '789456', 2, 'kandy', '2025-01-31', '23:17:00', 'hh', '2025-01-30 17:47:04'),
(3, 'prthiba', 'prthibasathsarani@gmail.com', '45678908963', 3, 'kandy', '2025-01-30', '23:23:00', 'd', '2025-01-30 17:53:48'),
(4, 'leela', 'leela@gmail.com', '0766492531', 2, 'kandy', '2025-02-06', '21:25:00', 'jjsw', '2025-02-06 15:55:24');

-- --------------------------------------------------------

--
-- Table structure for table `contact_us`
--

CREATE TABLE `contact_us` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone` varchar(15) NOT NULL,
  `message` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `contact_us`
--

INSERT INTO `contact_us` (`id`, `name`, `email`, `phone`, `message`, `created_at`) VALUES
(1, 'hiran', 'hiran@gmail.com', '45678908963', 'kkk', '2025-01-30 18:13:14'),
(2, 'leela', 'leela@gmail.com', '0766492531', 'dd', '2025-02-06 15:58:05'),
(3, 'leela', 'leela@gmail.com', '0729567083', 'lkjhgfds', '2025-02-22 09:33:04'),
(4, 'leela', 'leela@gmail.com', '0729567083', 'f', '2025-02-25 23:21:41'),
(5, 'leela', 'leela@gmail.com', '0729567083', 'xss', '2025-02-25 23:27:21'),
(6, 'leela', 'leela@gmail.com', '0214578651', 'testing 1', '2025-02-26 00:52:37');

-- --------------------------------------------------------

--
-- Table structure for table `feedback`
--

CREATE TABLE `feedback` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `feedback` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `feedback`
--

INSERT INTO `feedback` (`id`, `name`, `email`, `feedback`, `created_at`) VALUES
(1, 'hiran', 'hiran@gmail.com', 'good', '2025-01-30 14:52:28'),
(3, 'dila', 'dila@gmail.com', 'hhhags', '2025-02-22 04:08:33'),
(4, 'leela', 'leela@gmail.com', 'good', '2025-02-26 05:56:40');

-- --------------------------------------------------------

--
-- Table structure for table `patient_reports`
--

CREATE TABLE `patient_reports` (
  `id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `full_name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `assigned_doctor` varchar(255) NOT NULL,
  `diagnosis` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `patient_reports`
--

INSERT INTO `patient_reports` (`id`, `user_id`, `full_name`, `email`, `assigned_doctor`, `diagnosis`, `created_at`) VALUES
(2, 1, 'hiran', 'hiran@gmail.com', 'Dr. Jane Smith', 'eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee', '2025-01-30 17:48:51'),
(4, 3, 'leela', 'leela@gmail.com', 'Dr. Jane Smith', 'good', '2025-02-26 02:05:11');

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `full_name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `branch` varchar(50) NOT NULL,
  `doctor_fee` decimal(10,2) NOT NULL,
  `additional_charges` decimal(10,2) NOT NULL DEFAULT 0.00,
  `total_amount` decimal(10,2) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `payments`
--

INSERT INTO `payments` (`id`, `user_id`, `full_name`, `email`, `phone`, `branch`, `doctor_fee`, `additional_charges`, `total_amount`, `created_at`) VALUES
(3, 1, 'hiran', 'hiran@gmail.com', '0766492531', 'colombo', 5000.00, 50.00, 5050.00, '2025-02-06 15:51:41');

-- --------------------------------------------------------

--
-- Table structure for table `query`
--

CREATE TABLE `query` (
  `ID` int(11) NOT NULL,
  `Name` varchar(255) NOT NULL,
  `Email` varchar(255) NOT NULL,
  `File` varchar(255) DEFAULT NULL,
  `File_path` varchar(255) DEFAULT NULL,
  `Message` text NOT NULL,
  `Submitted_At` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `staff`
--

CREATE TABLE `staff` (
  `id` int(11) NOT NULL,
  `firstname` varchar(100) NOT NULL,
  `lastname` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone` varchar(15) NOT NULL,
  `role` varchar(50) NOT NULL,
  `available_time` varchar(255) DEFAULT NULL,
  `specialty` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `staff`
--

INSERT INTO `staff` (`id`, `firstname`, `lastname`, `email`, `phone`, `role`, `available_time`, `specialty`, `created_at`) VALUES
(1, 'harshana', 'samarakoon', 'leela@gmail.com', 'sdsg', 'Doctor', '', '', '2025-02-22 14:37:07'),
(3, 'harshana', 'poornajith', 'hiran@gmail.com', '3695220042', 'Doctor', '02.00.pm', 'hair', '2025-02-23 16:12:02'),
(4, 'supun', 'weersooriya', 'supun@gmail.com', '45678908963', 'Doctor', '02.00.pm', 'hair', '2025-02-26 00:30:35');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(10) UNSIGNED NOT NULL,
  `firstname` varchar(100) NOT NULL,
  `lastname` varchar(100) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','patient') DEFAULT 'patient',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `firstname`, `lastname`, `email`, `password`, `role`, `created_at`) VALUES
(1, 'hiran', 'weragoda', 'hiran@gmail.com', '$2y$10$SLP4fQhIY3mJLzMdvbDxietm.CAA/jk8DfSOjtsAVviQrpii4OZVW', 'patient', '2025-01-30 14:49:04'),
(2, 'dilanika', 'samarakoon', 'samarakoondlanika@gmail.com', '$2y$10$vlm1oUdQjh2VRb7tMxWaX.UiaRoqkGKtxkBT3vUidXTjZ/BbOyUeG', 'patient', '2025-01-30 17:57:45'),
(3, 'leela', 'kumari', 'leela@gmail.com', '$2y$10$SNVlsVdn0g/xu7iIX4M2e.tUBynElr3h1uQ4wjkSG0PkuQdmSGLei', 'patient', '2025-02-06 15:54:06'),
(4, 'Kausalya ', 'samarakoon', 'kaushalya@gmail.com', '$2y$10$ZBUa9D2LuUoLSjll20D2sOpsvp2Q7Fzpu0YjX9rSPJzbck9GsM/d.', 'patient', '2025-02-18 04:48:27'),
(5, 'chalani', 'kanchana', 'chaa@gmail.com', 'apple123', 'patient', '2025-02-23 08:12:13'),
(6, 'vimukthi', 'bandara', 'vi@gmail.com', 'v123', 'patient', '2025-02-25 23:18:22'),
(7, 'cat', 'pet', 'cat@gmail.com', 'cat', 'patient', '2025-02-25 23:20:00');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `appointments`
--
ALTER TABLE `appointments`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `contact_us`
--
ALTER TABLE `contact_us`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `feedback`
--
ALTER TABLE `feedback`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `patient_reports`
--
ALTER TABLE `patient_reports`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `query`
--
ALTER TABLE `query`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `staff`
--
ALTER TABLE `staff`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `appointments`
--
ALTER TABLE `appointments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `contact_us`
--
ALTER TABLE `contact_us`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `feedback`
--
ALTER TABLE `feedback`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `patient_reports`
--
ALTER TABLE `patient_reports`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `query`
--
ALTER TABLE `query`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `staff`
--
ALTER TABLE `staff`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `patient_reports`
--
ALTER TABLE `patient_reports`
  ADD CONSTRAINT `patient_reports_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `payments_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
