-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 06, 2026 at 07:37 AM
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
-- Database: `masyarakat_2410010104`
--

-- --------------------------------------------------------

--
-- Table structure for table `data_admin`
--

CREATE TABLE `data_admin` (
  `id_admin` int(11) NOT NULL,
  `nama_lengkap` varchar(50) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `data_admin`
--

INSERT INTO `data_admin` (`id_admin`, `nama_lengkap`, `username`, `password`) VALUES
(10, 'Salmaa Dzakirah', 'salmaa10', '123456'),
(11, 'Agung Pratama', 'agung11', 'admin123'),
(12, 'Aulia Putri', 'aulia12', 'pass1234'),
(13, 'Rizki Ramadhan', 'rizki11', 'rizki2026'),
(14, 'Dina Maharani', 'dina14', 'dina2026'),
(16, 'Eko Prasetyo', 'eko16', 'eko2026');

-- --------------------------------------------------------

--
-- Table structure for table `data_jenis_potensi`
--

CREATE TABLE `data_jenis_potensi` (
  `id_jenis_potensi` int(11) NOT NULL,
  `jenis_potensi` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `data_jenis_potensi`
--

INSERT INTO `data_jenis_potensi` (`id_jenis_potensi`, `jenis_potensi`) VALUES
(1, 'Sumber Daya Alam'),
(2, 'Wisata'),
(3, 'Budaya'),
(4, 'Adat Istiadat');

-- --------------------------------------------------------

--
-- Table structure for table `data_komentar_potensi`
--

CREATE TABLE `data_komentar_potensi` (
  `id_komen_pot` int(11) NOT NULL,
  `id_user` int(11) NOT NULL,
  `id_potensi` int(11) NOT NULL,
  `komentar` text DEFAULT NULL,
  `dateCreated` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `data_komentar_potensi`
--

INSERT INTO `data_komentar_potensi` (`id_komen_pot`, `id_user`, `id_potensi`, `komentar`, `dateCreated`) VALUES
(1, 1, 1, 'Lahan sawahnya sangat subur', '2026-11-22'),
(2, 2, 2, 'Pemandangannya indah sekali', '2026-11-23'),
(3, 3, 3, 'Tarian adatnya sangat menarik', '2026-11-24'),
(4, 4, 4, 'Upacara panen ini patut dilestarikan	', '2026-11-25');

-- --------------------------------------------------------

--
-- Table structure for table `data_komentar_produk`
--

CREATE TABLE `data_komentar_produk` (
  `id_komen_pro` int(11) NOT NULL,
  `id_user` int(11) NOT NULL,
  `id_produk` int(11) NOT NULL,
  `komentar` text DEFAULT NULL,
  `dateCreated` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `data_komentar_produk`
--

INSERT INTO `data_komentar_produk` (`id_komen_pro`, `id_user`, `id_produk`, `komentar`, `dateCreated`) VALUES
(1, 1, 1, 'Tampinya kuat dan rapi', '2026-11-26'),
(2, 2, 2, 'Capingnya nyaman dipakai', '2026-11-27'),
(3, 3, 3, 'Keranjangnya awet', '2026-11-28'),
(4, 4, 4, 'Madunya manis dan asli', '2026-11-29');

-- --------------------------------------------------------

--
-- Table structure for table `data_penduduk`
--

CREATE TABLE `data_penduduk` (
  `id_penduduk` int(5) NOT NULL,
  `id_admin` int(11) NOT NULL,
  `alamat` text DEFAULT NULL,
  `nama_lengkap` varchar(50) NOT NULL,
  `no_kk` varchar(16) NOT NULL,
  `nik` varchar(16) NOT NULL,
  `jns_kelamin` varchar(10) DEFAULT NULL,
  `tmpt_lhr` text DEFAULT NULL,
  `tgl_lhr` date DEFAULT NULL,
  `agama` varchar(20) DEFAULT NULL,
  `pendidikan_dlm_kk` varchar(20) DEFAULT NULL,
  `pekerjaan` varchar(30) DEFAULT NULL,
  `date_created` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `data_penduduk`
--

INSERT INTO `data_penduduk` (`id_penduduk`, `id_admin`, `alamat`, `nama_lengkap`, `no_kk`, `nik`, `jns_kelamin`, `tmpt_lhr`, `tgl_lhr`, `agama`, `pendidikan_dlm_kk`, `pekerjaan`, `date_created`) VALUES
(1, 10, 'Jl. Raya Mama No. 5', 'Ahmad Fauzi', '5204010101010001', '5204011501900001', 'Laki-laki', 'Sumbawa Besar', '1990-01-15', 'Islam', 'SMA', 'Petani', '2026-11-05'),
(2, 10, 'Jl. Pasar Lama No. 12', 'Siti Rahmawati', '5204010202020002', '5204014502920002', 'Perempuan', 'Sumbawa Besar', '1992-02-05', 'Islam', 'S1', 'Guru', '2026-11-06'),
(3, 11, 'Jl. Pantai Indah No. 7', 'Muhammad Ridwan', '5204010303030003', '5204012003880003', 'Laki-laki', 'Mataram', '1988-03-20', 'Islam', 'SMA', 'Nelayan', '2026-11-07'),
(4, 12, 'Jl. Sawah Hijau No. 3', 'Nurhalimah', '5204010404040004', '5204016004950004', 'Perempuan', 'Bima', '1995-04-20', 'Islam', 'SMP', 'Pedagang', '2026-11-08');

-- --------------------------------------------------------

--
-- Table structure for table `data_potensi`
--

CREATE TABLE `data_potensi` (
  `id_potensi` int(11) NOT NULL,
  `id_admin` int(11) NOT NULL,
  `id_jenis_potensi` int(11) NOT NULL,
  `nama_potensi` varchar(50) NOT NULL,
  `deskripsi_potensi` text DEFAULT NULL,
  `foto_potensi` text DEFAULT NULL,
  `tgl_create` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `data_potensi`
--

INSERT INTO `data_potensi` (`id_potensi`, `id_admin`, `id_jenis_potensi`, `nama_potensi`, `deskripsi_potensi`, `foto_potensi`, `tgl_create`) VALUES
(1, 10, 1, 'Pertanian Padi', 'Lahan persawahan yang subur di Desa Mama', 'padi.jpg', '2026-11-18'),
(2, 10, 2, 'Wisata Persawahan', 'Pemandangan sawah berlatar pegunungan', 'sawah.jpg', '2026-11-19'),
(3, 11, 3, 'Tarian Traditional', 'Tarian adat yang dipentaskan saat panen', 'tarian.jpg', '2026-11-20'),
(4, 12, 4, 'Upacara Adat Panen', 'Upacara syukuran hasil panen desa', 'upacara.jpg', '2026-11-21');

-- --------------------------------------------------------

--
-- Table structure for table `data_produk`
--

CREATE TABLE `data_produk` (
  `id_produk` int(11) NOT NULL,
  `id_admin` int(11) NOT NULL,
  `nama_produk` varchar(50) NOT NULL,
  `deskripsi_produk` text DEFAULT NULL,
  `harga_produk` int(11) DEFAULT NULL,
  `foto_produk` text DEFAULT NULL,
  `telp` varchar(20) DEFAULT NULL,
  `tgl_create` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `data_produk`
--

INSERT INTO `data_produk` (`id_produk`, `id_admin`, `nama_produk`, `deskripsi_produk`, `harga_produk`, `foto_produk`, `telp`, `tgl_create`) VALUES
(1, 10, 'Tampi', 'Anyaman bambu untuk menampi beras', 20000, 'tampi.jpg', '081234567801', '2026-11-14'),
(2, 10, 'Caping', 'Topi petani dari anyaman bambu	', 40000, 'caping.jpg', '081234567802', '2026-11-15'),
(3, 11, 'Keranjang Ikan', 'Keranjang anyaman untuk ikan', 35000, 'keranjang.jpg', '081234567803', '2026-11-16'),
(4, 12, 'Madu Sumbawa', 'Madu hutan asli Sumbawa	', 85000, 'madu.jpg', '081234567804', '2026-11-17');

-- --------------------------------------------------------

--
-- Table structure for table `data_profil`
--

CREATE TABLE `data_profil` (
  `id_profil` int(11) NOT NULL,
  `id_admin` int(11) NOT NULL,
  `judul` text DEFAULT NULL,
  `deskripsi` text DEFAULT NULL,
  `date_created` date DEFAULT NULL,
  `status` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `data_profil`
--

INSERT INTO `data_profil` (`id_profil`, `id_admin`, `judul`, `deskripsi`, `date_created`, `status`) VALUES
(1, 10, 'Visi dan Misi', 'Menjadikan Desa Mama mandiri dan sejahtera', '2026-11-10', 1),
(2, 10, 'Gambaran Umum Desa', 'Desa Mama terletak di Kabupaten Sumbawa', '2026-11-11', 1),
(3, 11, 'Sejarah Desa', 'Desa Mama berdiri sejak masa kesultanan', '2026-11-12', 1),
(4, 12, 'Struktur Pemerintahan', 'Dipimpin oleh Kepala Desa dan perangkatnya', '2026-11-13', 1);

-- --------------------------------------------------------

--
-- Table structure for table `data_users`
--

CREATE TABLE `data_users` (
  `id_user` int(11) NOT NULL,
  `nama_lengkap` varchar(50) NOT NULL,
  `email` varchar(30) NOT NULL,
  `dateCreated` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `data_users`
--

INSERT INTO `data_users` (`id_user`, `nama_lengkap`, `email`, `dateCreated`) VALUES
(1, 'Andi Pratama', 'andi@gmail.com	', '2026-11-01'),
(2, 'Siti Aminah	', 'siti@gmail.com', '2026-11-02'),
(3, 'Budi Hartono', 'budi@gmail.com	', '2026-11-03'),
(4, 'Dewi Lestari', 'dewi@gmail.com', '2026-11-04');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `data_admin`
--
ALTER TABLE `data_admin`
  ADD PRIMARY KEY (`id_admin`);

--
-- Indexes for table `data_jenis_potensi`
--
ALTER TABLE `data_jenis_potensi`
  ADD PRIMARY KEY (`id_jenis_potensi`);

--
-- Indexes for table `data_komentar_potensi`
--
ALTER TABLE `data_komentar_potensi`
  ADD PRIMARY KEY (`id_komen_pot`),
  ADD KEY `id_user` (`id_user`),
  ADD KEY `id_potensi` (`id_potensi`);

--
-- Indexes for table `data_komentar_produk`
--
ALTER TABLE `data_komentar_produk`
  ADD PRIMARY KEY (`id_komen_pro`),
  ADD KEY `id_user` (`id_user`),
  ADD KEY `id_produk` (`id_produk`);

--
-- Indexes for table `data_penduduk`
--
ALTER TABLE `data_penduduk`
  ADD PRIMARY KEY (`id_penduduk`),
  ADD KEY `id_admin` (`id_admin`);

--
-- Indexes for table `data_potensi`
--
ALTER TABLE `data_potensi`
  ADD PRIMARY KEY (`id_potensi`),
  ADD KEY `id_admin` (`id_admin`),
  ADD KEY `id_jenis_potensi` (`id_jenis_potensi`);

--
-- Indexes for table `data_produk`
--
ALTER TABLE `data_produk`
  ADD PRIMARY KEY (`id_produk`),
  ADD KEY `id_admin` (`id_admin`);

--
-- Indexes for table `data_profil`
--
ALTER TABLE `data_profil`
  ADD PRIMARY KEY (`id_profil`),
  ADD KEY `id_admin` (`id_admin`);

--
-- Indexes for table `data_users`
--
ALTER TABLE `data_users`
  ADD PRIMARY KEY (`id_user`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `data_admin`
--
ALTER TABLE `data_admin`
  MODIFY `id_admin` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `data_jenis_potensi`
--
ALTER TABLE `data_jenis_potensi`
  MODIFY `id_jenis_potensi` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `data_komentar_potensi`
--
ALTER TABLE `data_komentar_potensi`
  MODIFY `id_komen_pot` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `data_komentar_produk`
--
ALTER TABLE `data_komentar_produk`
  MODIFY `id_komen_pro` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `data_penduduk`
--
ALTER TABLE `data_penduduk`
  MODIFY `id_penduduk` int(5) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `data_potensi`
--
ALTER TABLE `data_potensi`
  MODIFY `id_potensi` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `data_produk`
--
ALTER TABLE `data_produk`
  MODIFY `id_produk` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `data_profil`
--
ALTER TABLE `data_profil`
  MODIFY `id_profil` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `data_users`
--
ALTER TABLE `data_users`
  MODIFY `id_user` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `data_komentar_potensi`
--
ALTER TABLE `data_komentar_potensi`
  ADD CONSTRAINT `data_komentar_potensi_ibfk_1` FOREIGN KEY (`id_user`) REFERENCES `data_users` (`id_user`),
  ADD CONSTRAINT `data_komentar_potensi_ibfk_2` FOREIGN KEY (`id_potensi`) REFERENCES `data_potensi` (`id_potensi`);

--
-- Constraints for table `data_komentar_produk`
--
ALTER TABLE `data_komentar_produk`
  ADD CONSTRAINT `data_komentar_produk_ibfk_1` FOREIGN KEY (`id_user`) REFERENCES `data_users` (`id_user`),
  ADD CONSTRAINT `data_komentar_produk_ibfk_2` FOREIGN KEY (`id_produk`) REFERENCES `data_produk` (`id_produk`);

--
-- Constraints for table `data_penduduk`
--
ALTER TABLE `data_penduduk`
  ADD CONSTRAINT `data_penduduk_ibfk_1` FOREIGN KEY (`id_admin`) REFERENCES `data_admin` (`id_admin`);

--
-- Constraints for table `data_potensi`
--
ALTER TABLE `data_potensi`
  ADD CONSTRAINT `data_potensi_ibfk_1` FOREIGN KEY (`id_admin`) REFERENCES `data_admin` (`id_admin`),
  ADD CONSTRAINT `data_potensi_ibfk_2` FOREIGN KEY (`id_jenis_potensi`) REFERENCES `data_jenis_potensi` (`id_jenis_potensi`);

--
-- Constraints for table `data_produk`
--
ALTER TABLE `data_produk`
  ADD CONSTRAINT `data_produk_ibfk_1` FOREIGN KEY (`id_admin`) REFERENCES `data_admin` (`id_admin`);

--
-- Constraints for table `data_profil`
--
ALTER TABLE `data_profil`
  ADD CONSTRAINT `data_profil_ibfk_1` FOREIGN KEY (`id_admin`) REFERENCES `data_admin` (`id_admin`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
