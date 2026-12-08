-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 08, 2026 at 04:07 AM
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
-- Database: `ipt2`
--

-- --------------------------------------------------------

--
-- Table structure for table `books`
--

CREATE TABLE `books` (
  `isbn` varchar(20) NOT NULL,
  `title` varchar(150) NOT NULL,
  `author` varchar(100) NOT NULL,
  `year` int(11) NOT NULL,
  `copies` int(11) NOT NULL,
  `available` tinyint(1) NOT NULL,
  `subtitle` varchar(150) DEFAULT NULL,
  `genres` varchar(150) NOT NULL,
  `shelf_floor` int(11) NOT NULL,
  `shelf_section` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `books`
--

INSERT INTO `books` (`isbn`, `title`, `author`, `year`, `copies`, `available`, `subtitle`, `genres`, `shelf_floor`, `shelf_section`) VALUES
('978-971-0000-01', 'Noli Me Tangere', 'Jose Rizal', 1887, 3, 1, NULL, 'Novel,Classic', 2, 'Filipiniana'),
('978-971-0000-02', 'El Filibusterismo', 'Jose Rizal', 1891, 2, 0, 'Sequel to Noli Me Tangere', 'Novel,Classic', 2, 'Filipiniana'),
('978-971-0000-03', 'Florante at Laura', 'Francisco Balagtas', 1838, 4, 1, NULL, 'Poetry,Classic', 2, 'Filipiniana'),
('978-971-0000-05', 'Introduction to PHP', 'Maria Santos', 2020, 5, 1, 'A Beginner\'s Guide', 'Technology,Reference', 1, 'Computing'),
('978-971-0000-06', 'Database Basics', 'Juan Dela Cruz', 2018, 3, 0, NULL, 'Technology,Reference', 1, 'Computing'),
('978-971-0000-07', 'Tula ng Bayan', 'Ana Reyes', 2005, 1, 1, 'Selected Poems', 'Poetry', 2, 'Literature');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `books`
--
ALTER TABLE `books`
  ADD PRIMARY KEY (`isbn`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
