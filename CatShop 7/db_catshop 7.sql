-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Nov 15, 2026 at 03:39 PM
-- Server version: 8.4.3
-- PHP Version: 8.3.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_catshop`
--

-- --------------------------------------------------------

--
-- Table structure for table `tb_admin`
--

CREATE TABLE `tb_admin` (
  `id` int NOT NULL,
  `email` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `username` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `tb_admin`
--

INSERT INTO `tb_admin` (`id`, `email`, `password`, `username`) VALUES
(1, 'admin@catshop.com', '0192023a7bbd73250516f069df18b500', 'admin'),
(2, 'dinda@catshop.com', 'a1b7b1ddfd296af4899e8ba338657e9d', 'dinda'),
(3, 'dhandi@catshop.com', '7bd833229aa845f9dd752657478dc9b1', 'dhandi'),
(4, 'maya@catshop.com', 'f4a637ba636f4a3b258273c5605d4266', 'maya'),
(5, 'owner@catshop.com', '5be057accb25758101fa5eadbbd79503', 'owner'),
(6, 'amada777@gmail.com', '$2y$10$tiohRWtlIzlNLfRZ3UmrquibAbTdRbiMWrhK.pXLHXInuuN2rLgVK', 'root'),
(7, 'amada777@gmail.com', '$2y$10$Sy2PdF8baccjH4q4BSeIHuRSfLmcRQw2k5xDBwdO6fu0mkMHjLZZS', 'Amada');

-- --------------------------------------------------------

--
-- Table structure for table `tb_categories`
--

CREATE TABLE `tb_categories` (
  `id` int NOT NULL,
  `photo` varchar(50) NOT NULL,
  `categories` varchar(50) NOT NULL,
  `price` int NOT NULL,
  `description` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `tb_categories`
--

INSERT INTO `tb_categories` (`id`, `photo`, `categories`, `price`, `description`) VALUES
(1, '6af9c2a715a33.jpg', 'Kucing Persia', 2500000, 'Kucing berbulu panjang dan tebal, jinak dan tenang.'),
(2, '6af9c293d17a0.jpg', 'Kucing Anggora', 2000000, 'Kucing berbulu lebat, aktif dan suka bermain.'),
(3, '6af9c3e15e915.jpg', 'Kucing Maine Coon', 5000000, 'Ras kucing besar dengan bulu tebal dan sifat bersahabat.'),
(4, '6af9c404c416b.jpg', 'Kucing British Shorthair', 3500000, 'Kucing berbulu pendek dengan badan bulat dan wajah menggemaskan.'),
(5, '6af9c419ae8a5.jpg', 'Kucing Kampung', 300000, 'Kucing lokal yang kuat, mudah dirawat, dan tahan penyakit.');

-- --------------------------------------------------------

--
-- Table structure for table `tb_transaction`
--

CREATE TABLE `tb_transaction` (
  `id` int NOT NULL,
  `nama` varchar(50) NOT NULL,
  `nomorhp` varchar(15) NOT NULL,
  `alamat` text NOT NULL,
  `jenis` varchar(50) NOT NULL,
  `harga` varchar(50) NOT NULL,
  `status` varchar(50) NOT NULL,
  `ongkir` int NOT NULL DEFAULT '0',
  `tanggal` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `tb_transaction`
--

INSERT INTO `tb_transaction` (`id`, `nama`, `nomorhp`, `alamat`, `jenis`, `harga`, `status`, `ongkir`, `tanggal`) VALUES
(1, 'Dhandi', '082323232323', 'Bantur, Malang', 'Kucing Persia', '2500000', 'success', 0, '2026-11-10'),
(2, 'Dinda', '081212121212', 'Malang', 'Kucing Anggora', '2000000', 'success', 0, '2026-11-11'),
(3, 'Maya', '085678901234', 'Jl. Veteran No. 8, Malang', 'Kucing Maine Coon', '5000000', 'pending', 0, '2026-11-12'),
(4, 'Budi Santoso', '081234567890', 'Jl. Sigura-gura No. 10, Malang', 'Kucing Kampung', '300000', 'success', 0, '2026-11-13'),
(5, 'Siti Aminah', '087890123456', 'Jl. Tlogomas No. 3, Malang', 'Kucing British Shorthair', '3500000', 'pending', 0, '2026-11-14');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `tb_admin`
--
ALTER TABLE `tb_admin`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tb_categories`
--
ALTER TABLE `tb_categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tb_transaction`
--
ALTER TABLE `tb_transaction`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `tb_admin`
--
ALTER TABLE `tb_admin`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `tb_categories`
--
ALTER TABLE `tb_categories`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `tb_transaction`
--
ALTER TABLE `tb_transaction`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
