-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: sql204.infinityfree.com
-- Waktu pembuatan: 14 Des 2026 pada 03.10
-- Versi server: 11.8.10-MariaDB
-- Versi PHP: 8.4.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

-- Dibuat otomatis untuk XAMPP (nama harus sama dengan config/database.php)
CREATE DATABASE IF NOT EXISTS `db_seblak` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `db_seblak`;

--
-- Basis data: `if0_43495355_db_seblak`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `detail_pesanan`
--

CREATE TABLE `detail_pesanan` (
  `id_detail` int(11) NOT NULL,
  `id_pesanan` int(11) NOT NULL,
  `id_isian` int(11) NOT NULL,
  `jumlah` int(11) NOT NULL,
  `harga_satuan` decimal(12,2) NOT NULL,
  `subtotal` decimal(12,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `isian`
--

CREATE TABLE `isian` (
  `id_isian` int(11) NOT NULL,
  `nama_isian` varchar(100) NOT NULL,
  `gambar` varchar(255) DEFAULT NULL,
  `harga` decimal(12,2) NOT NULL,
  `stok` int(11) NOT NULL DEFAULT 0,
  `status_isian` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `isian`
--

INSERT INTO `isian` (`id_isian`, `nama_isian`, `gambar`, `harga`, `stok`, `status_isian`) VALUES
(1, 'Kerupuk Bawang', '1795358060_502.jpg', 1000.00, 25, 'Tersedia'),
(2, 'Kerupuk Udang', NULL, 1000.00, 95, 'Tersedia'),
(3, 'Kerupuk Mawar Putih', NULL, 1000.00, 62, 'Tersedia'),
(4, 'Kerupuk Mawar Warna Warni', NULL, 1000.00, 29, 'Tersedia'),
(5, 'Makaroni', NULL, 1000.00, 88, 'Tersedia'),
(6, 'Makaroni Spiral', NULL, 1000.00, 88, 'Tersedia'),
(7, 'Kerupuk Rantai', NULL, 1000.00, 90, 'Tersedia'),
(8, 'Cikuwa', NULL, 1000.00, 72, 'Tersedia'),
(9, 'Fishball', NULL, 2000.00, 89, 'Tersedia'),
(10, 'Salmonball', NULL, 2000.00, 80, 'Tersedia'),
(11, 'Odeng', '1795191438_175.jpg', 2000.00, 76, 'Tersedia'),
(12, 'Crabb Stick', NULL, 2000.00, 88, 'Tersedia'),
(13, 'Otak-Otak', NULL, 1000.00, 98, 'Tersedia'),
(14, 'Scallob', NULL, 1000.00, 98, 'Tersedia'),
(15, 'Fish Roll', NULL, 2000.00, 82, 'Tersedia'),
(16, 'Twister', NULL, 2000.00, 90, 'Tersedia'),
(17, 'Tempura', NULL, 1000.00, 100, 'Tersedia'),
(18, 'Telur', NULL, 3000.00, 43, 'Tersedia'),
(19, 'Cumi', NULL, 1000.00, 94, 'Tersedia'),
(20, 'Tofu', NULL, 1000.00, 98, 'Tersedia'),
(21, 'Bihun', NULL, 1000.00, 99, 'Tersedia'),
(22, 'Bakso', NULL, 1000.00, 80, 'Tersedia'),
(23, 'Ceker', NULL, 2000.00, 60, 'Tersedia'),
(24, 'Sosis Kecil', NULL, 2000.00, 70, 'Tersedia'),
(25, 'Sosis Merah', NULL, 2000.00, 98, 'Tersedia'),
(26, 'Sosis Besar', NULL, 2000.00, 100, 'Tersedia'),
(27, 'Cuanki Lidah', '1795234611_200.jpg', 2000.00, 99, 'Tersedia'),
(28, 'Pilus Cikur', NULL, 1000.00, 99, 'Tersedia'),
(29, 'Siomay Kering', NULL, 1000.00, 99, 'Tersedia'),
(30, 'Jamur Enoki', NULL, 2000.00, 76, 'Tersedia'),
(31, 'Pokcoy', NULL, 2000.00, 100, 'Tersedia'),
(32, 'Dumpling Ayam', NULL, 2000.00, 97, 'Tersedia'),
(33, 'Dumpling Keju', NULL, 2000.00, 85, 'Tersedia'),
(34, 'Mie Kuning', '1795235643_113.jpg', 1000.00, 99, 'Tersedia'),
(35, 'Sawi Putih', NULL, 2000.00, 96, 'Tersedia'),
(36, 'Sawi Hijau', NULL, 2000.00, 40, 'Tersedia');

-- --------------------------------------------------------

--
-- Struktur dari tabel `pembayaran`
--

CREATE TABLE `pembayaran` (
  `id_pembayaran` int(11) NOT NULL,
  `id_pesanan` int(11) NOT NULL,
  `metode_pembayaran` varchar(20) DEFAULT NULL,
  `bukti_pembayaran` varchar(255) DEFAULT NULL,
  `tanggal_upload_bukti` datetime DEFAULT NULL,
  `uang_diterima` decimal(12,2) DEFAULT 0.00,
  `kembalian` decimal(12,2) DEFAULT 0.00,
  `status_pembayaran` varchar(30) NOT NULL,
  `catatan_verifikasi` varchar(255) DEFAULT NULL,
  `tanggal_pembayaran` datetime DEFAULT current_timestamp(),
  `tanggal_verifikasi` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `penjual`
--

CREATE TABLE `penjual` (
  `id_penjual` int(11) NOT NULL,
  `nama_pengguna` varchar(100) NOT NULL,
  `kata_sandi` varchar(255) NOT NULL,
  `peran` enum('admin','kasir') NOT NULL DEFAULT 'kasir',
  `nama_cabang` varchar(100) DEFAULT NULL,
  `dihapus` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `penjual`
--

INSERT INTO `penjual` (`id_penjual`, `nama_pengguna`, `kata_sandi`, `peran`, `nama_cabang`, `dihapus`) VALUES
(1, 'admin', '$2y$10$DdaLpudbEk2BRoA6fjGtPu5b0INyJ0eWHjNi0uN41b3yJizLbVKJ6', 'admin', 'Cabang GBB', 0);

-- --------------------------------------------------------

--
-- Struktur dari tabel `pesanan`
--

CREATE TABLE `pesanan` (
  `id_pesanan` int(11) NOT NULL,
  `id_penjual` int(11) DEFAULT NULL,
  `nama_pembeli` varchar(100) NOT NULL,
  `level_pedas` int(11) NOT NULL,
  `jenis_kuah` varchar(20) NOT NULL,
  `jenis_penyajian` varchar(30) NOT NULL,
  `total_harga` decimal(12,2) NOT NULL DEFAULT 0.00,
  `status_pesanan` varchar(30) NOT NULL,
  `tanggal_pesanan` datetime NOT NULL DEFAULT current_timestamp(),
  `nomor_antrean` int(11) DEFAULT NULL,
  `sumber_pesanan` enum('Online','Offline') NOT NULL DEFAULT 'Offline',
  `google_id` varchar(64) DEFAULT NULL,
  `token_pelanggan` varchar(64) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Indeks untuk tabel yang dibuang
--

--
-- Indeks untuk tabel `detail_pesanan`
--
ALTER TABLE `detail_pesanan`
  ADD PRIMARY KEY (`id_detail`),
  ADD KEY `id_pesanan` (`id_pesanan`),
  ADD KEY `id_isian` (`id_isian`);

--
-- Indeks untuk tabel `isian`
--
ALTER TABLE `isian`
  ADD PRIMARY KEY (`id_isian`);

--
-- Indeks untuk tabel `pembayaran`
--
ALTER TABLE `pembayaran`
  ADD PRIMARY KEY (`id_pembayaran`),
  ADD UNIQUE KEY `id_pesanan` (`id_pesanan`);

--
-- Indeks untuk tabel `penjual`
--
ALTER TABLE `penjual`
  ADD PRIMARY KEY (`id_penjual`),
  ADD UNIQUE KEY `nama_pengguna` (`nama_pengguna`);

--
-- Indeks untuk tabel `pesanan`
--
ALTER TABLE `pesanan`
  ADD PRIMARY KEY (`id_pesanan`),
  ADD KEY `id_penjual` (`id_penjual`),
  ADD KEY `idx_google_id` (`google_id`),
  ADD KEY `idx_token_pelanggan` (`token_pelanggan`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `detail_pesanan`
--
ALTER TABLE `detail_pesanan`
  MODIFY `id_detail` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=261;

--
-- AUTO_INCREMENT untuk tabel `isian`
--
ALTER TABLE `isian`
  MODIFY `id_isian` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=50;

--
-- AUTO_INCREMENT untuk tabel `pembayaran`
--
ALTER TABLE `pembayaran`
  MODIFY `id_pembayaran` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=64;

--
-- AUTO_INCREMENT untuk tabel `penjual`
--
ALTER TABLE `penjual`
  MODIFY `id_penjual` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT untuk tabel `pesanan`
--
ALTER TABLE `pesanan`
  MODIFY `id_pesanan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=68;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `detail_pesanan`
--
ALTER TABLE `detail_pesanan`
  ADD CONSTRAINT `detail_pesanan_ibfk_1` FOREIGN KEY (`id_pesanan`) REFERENCES `pesanan` (`id_pesanan`) ON DELETE CASCADE,
  ADD CONSTRAINT `detail_pesanan_ibfk_2` FOREIGN KEY (`id_isian`) REFERENCES `isian` (`id_isian`);

--
-- Ketidakleluasaan untuk tabel `pembayaran`
--
ALTER TABLE `pembayaran`
  ADD CONSTRAINT `pembayaran_ibfk_1` FOREIGN KEY (`id_pesanan`) REFERENCES `pesanan` (`id_pesanan`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `pesanan`
--
ALTER TABLE `pesanan`
  ADD CONSTRAINT `pesanan_ibfk_1` FOREIGN KEY (`id_penjual`) REFERENCES `penjual` (`id_penjual`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
