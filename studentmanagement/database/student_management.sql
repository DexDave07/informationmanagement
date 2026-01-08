-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 08, 2026 at 12:06 PM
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
-- Database: `student_management`
--

-- --------------------------------------------------------

--
-- Table structure for table `students`
--

CREATE TABLE `students` (
  `id` int(11) NOT NULL,
  `student_id` varchar(20) NOT NULL,
  `age` int(11) NOT NULL,
  `course` varchar(100) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `first_name` varchar(50) NOT NULL,
  `middle_name` varchar(50) DEFAULT NULL,
  `surname` varchar(50) NOT NULL,
  `other_info` text DEFAULT NULL,
  `dob` date DEFAULT NULL,
  `gender` varchar(10) DEFAULT NULL,
  `year_level` varchar(50) DEFAULT NULL,
  `section` varchar(50) DEFAULT NULL,
  `contact_number` varchar(20) DEFAULT NULL,
  `email_address` varchar(100) DEFAULT NULL,
  `parent_name` varchar(100) DEFAULT NULL,
  `emergency_contact` varchar(20) DEFAULT NULL,
  `student_picture` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `students`
--

INSERT INTO `students` (`id`, `student_id`, `age`, `course`, `created_at`, `first_name`, `middle_name`, `surname`, `other_info`, `dob`, `gender`, `year_level`, `section`, `contact_number`, `email_address`, `parent_name`, `emergency_contact`, `student_picture`) VALUES
(7, '454923912', 24, 'BSCRIM', '2026-01-08 08:47:09', 'Juan', 'Bacay', 'Dela Cruz', NULL, '2000-01-02', 'Male', '2nd', 'A', '09544765673', 'Unknown@gmail.com', 'Kim Casimiro', '09544765673', '1767868236_2.png'),
(10, '576834762', 24, 'BSCS', '2026-01-08 08:48:01', 'Daniel', 'Balbon', 'Guitierrez', NULL, '2026-01-03', 'Male', '4th', 'F', '09544765673', 'Unknown@gmail.com', 'Kim Fernando', '09544765673', '1767868251_3.png'),
(12, '78964675', 24, 'BSIT', '2026-01-08 09:21:27', 'Claire', 'Latayan', 'Saludes', NULL, '2026-01-08', 'Female', '2nd', 'A', '09544765673', 'Unknown@gmail.com', 'Kim Casimiro', '09544765673', '1767868268_1.png'),
(13, '5259473', 24, 'BSE', '2026-01-08 10:31:36', 'Unknown', 'Unknown', 'Unknown', NULL, '2026-01-08', 'Male', '2nd', 'A', '09544765673', 'sample@gmail.com', 'Unknown', '09544765673', '1767868483_icon1.png'),
(14, '389578', 24, 'BSCS', '2026-01-08 10:31:50', 'Unknown', 'Unknown', 'Unknown', NULL, '2026-01-08', 'Male', '2nd', 'A', '09544765673', 'Unknown@gmail.com', 'Unknown', '09544765673', '1767868328_icon6.png'),
(16, '595730', 24, 'BEED', '2026-01-08 10:32:50', 'Unknown', 'Unknown', 'Unknown', NULL, '2026-01-08', 'Female', '2nd', 'A', '09544765673', 'dexdvebantang777@gmail.com', 'Unknown', '09544765673', '1767868409_icon11.png'),
(17, '666876', 24, 'BSCS', '2026-01-08 10:33:49', 'Unknown', 'Unknown', 'Unknown', NULL, '2026-01-08', 'Male', '2nd', 'A', '09544765673', 'dexdvebantang777@gmail.com', 'Unknown', '09544765673', '1767868429_icon12.png'),
(18, '786780', 24, 'BSCS', '2026-01-08 10:34:17', 'Unknown', 'Unknown', 'Unknown', NULL, '2026-01-08', 'Female', '2nd', 'A', '09544765673', 'Unknown@gmail.com', 'Unknown', '09544765673', '1767868457_icon2.png');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `password`) VALUES
(1, 'admin', '$2y$10$kzL4GkGkK9YH0gJS0lRZruEa0V4hk3v6kt4mrWT53QkDqxJrj66r2');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `students`
--
ALTER TABLE `students`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `student_id` (`student_id`);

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
-- AUTO_INCREMENT for table `students`
--
ALTER TABLE `students`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
