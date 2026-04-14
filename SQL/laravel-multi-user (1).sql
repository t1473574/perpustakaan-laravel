-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 13 Apr 2026 pada 03.37
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `laravel-multi-user`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `articles`
--

CREATE TABLE `articles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `judul` varchar(255) NOT NULL,
  `isi` text NOT NULL,
  `link` varchar(255) NOT NULL,
  `gambar` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `penulis` varchar(255) NOT NULL,
  `tanggal` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `articles`
--

INSERT INTO `articles` (`id`, `judul`, `isi`, `link`, `gambar`, `created_at`, `updated_at`, `penulis`, `tanggal`) VALUES
(1, 'Perkembangan AI di Dunia Pendidikan', 'Perkembangan kecerdasan buatan (Artificial Intelligence/AI) dalam beberapa tahun terakhir membawa perubahan signifikan pada cara kita mengajar, belajar, dan mengelola sistem pendidikan.', 'https://binus.ac.id/bekasi/2025/10/teknologi-ai-di-dunia-pendidikan/', 'articles/6lcat78Wbi6viN5ra5KcTIy3R5nzonz0qHEEghmY.jpg', '2026-04-01 16:09:19', '2026-04-04 09:23:47', 'BINUS university', '2024-01-10'),
(2, 'Perpustakaan Digital Semakin Populer', 'Perpustakaan telah lama menjadi pusat informasi bagi masyarakat, menyediakan berbagai sumber pengetahuan dalam bentuk buku, jurnal, dan dokumen lainnya. Namun, perkembangan teknologi, terutama internet dan media sosial, telah mengubah cara masyarakat megakses informasi. Kini, banyak orang lebih memilih mencari informasi secara daring karena dianggap lebih cepat dan praktis.', 'https://unair.ac.id/perpustakaan-di-era-digital-apakah-mereka-bertahan/', 'articles/a2OYEASkc3ytFAnJGakwfer69w9JOiGbjDG9bth1.jpg', '2026-04-01 16:09:19', '2026-04-04 09:25:15', 'univrsitas airlangga', '2024-02-05'),
(3, 'Manfaat Membaca Buku Setiap Hari', 'Membaca buku adalah kegiatan yang tidak hanya menghibur, tetapi juga memberikan berbagai manfaat yang dapat meningkatkan kualitas hidup seseorang.\r\n\r\nSumber: https://buku.kompas.com/read/5144/10-manfaat-membaca-buku-yang-wajib-kamu-tahu-apa-saja.', 'https://buku.kompas.com/read/5144/10-manfaat-membaca-buku-yang-wajib-kamu-tahu-apa-saja', 'articles/MHVLmEczRuwuNNmuotnIIj00M8zkK89uKKKMt2f3.jpg', '2026-04-01 16:09:19', '2026-04-04 09:22:07', 'Muhammad Alfian | Editor Puteri', '2024-02-20');

-- --------------------------------------------------------

--
-- Struktur dari tabel `books`
--

CREATE TABLE `books` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `judul` varchar(255) NOT NULL,
  `penulis` varchar(255) NOT NULL,
  `penerbit` varchar(255) NOT NULL,
  `tahun` int(11) NOT NULL,
  `category_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `status` enum('Tersedia','Dipinjam') NOT NULL DEFAULT 'Tersedia',
  `stock` int(11) NOT NULL,
  `isbn` varchar(20) DEFAULT NULL,
  `cover` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `books`
--

INSERT INTO `books` (`id`, `judul`, `penulis`, `penerbit`, `tahun`, `category_id`, `created_at`, `updated_at`, `status`, `stock`, `isbn`, `cover`) VALUES
(1, 'Rumah Untuk Alie', 'Lenn Liu', 'Tekad', 2026, 1, '2026-04-01 08:51:04', '2026-04-04 09:00:19', 'Tersedia', 10, '978-6623-09-7961-3', 'books/Y0xtrwmcEraq7pRnCCRNkVErPl4ptIBAETrLZuw7.jpg'),
(14, 'Laskar Pelangi', 'Andrea Hirata', 'Bentang Pustaka', 2005, 1, NULL, '2026-04-01 18:18:01', 'Tersedia', 10, NULL, 'books/t4DB7CBJ9ukWllPGVIn23kqUXHQQVInUSuFve4rr.jpg'),
(16, 'Meditations', 'Marcus Aurelius', 'Penguin Classics', 1980, 2, NULL, '2026-04-01 21:12:01', 'Tersedia', 7, NULL, 'books/049VOb53FMgLLBfxoXswzmPo27M1vhgAF1DPvB60.jpg'),
(17, 'Man\'s Search for Meaning', 'Viktor Frankl', 'Beacon Press', 1946, 2, NULL, '2026-04-01 21:09:35', 'Tersedia', 9, NULL, 'books/mlnaZ9SRs94VzcI3AzGFEj7jEiaHJRCkuaqCbHgy.jpg'),
(18, 'Sapiens', 'Yuval Noah Harari', 'Harper', 2011, 3, NULL, '2026-04-01 21:22:20', 'Tersedia', 12, NULL, 'books/le8bjWjnujV0wU8j8Ixje8Mb3gK3BHMLwzLWPXGX.jpg'),
(20, 'Naruto Vol 1', 'Masashi Kishimoto', 'Shonen Jump', 1999, 4, NULL, '2026-04-01 21:13:05', 'Tersedia', 15, NULL, 'books/qD0xPtXv7Q0rCotzvFKYbUBZEzls8foTwVeavHI1.jpg'),
(21, 'One Piece Vol 1', 'Eiichiro Oda', 'Shonen Jump', 1997, 4, NULL, '2026-04-01 21:15:03', 'Tersedia', 15, NULL, 'books/lBBCRGMVMgrAA0vk17KJ6uwqN0ePVq1MFJNqjTfW.jpg'),
(22, 'The Guns of August', 'Barbara Tuchman', 'Macmillan', 1962, 5, NULL, '2026-04-01 21:28:32', 'Tersedia', 5, NULL, 'books/fj0rDIZi66Bq2AV4N2T9p5Adu11iy8pbVTYgwQhk.jpg'),
(23, 'A People\'s History of the United States', 'Howard Zinn', 'Harper', 1980, 5, NULL, '2026-04-01 18:11:59', 'Tersedia', 7, NULL, 'books/EILkxRtQmMRaM1YZWmw89qf7xPHGhU4nohoTRIFC.webp'),
(24, 'Harry Potter 1', 'J.K Rowling', 'Bloomsbury', 1997, 6, NULL, '2026-04-01 18:13:41', 'Tersedia', 20, NULL, 'books/8XRM9Z8zIVIo1O8jalFr4hwEWQb4dE1hyo4HaNuS.jpg'),
(25, 'The Great Gatsby', 'F. Scott Fitzgerald', 'Scribner', 1925, 6, NULL, '2026-04-01 21:28:00', 'Tersedia', 10, NULL, 'books/6qX5i1W5jboOq7GAs9jjouPzTtaTH9cIZ3yAl4dG.jpg'),
(26, 'Filsafat Ilmu Perspektif Barat Dan Islam', 'Dr. Adian Husaini', 'Gema Insani SC', 2013, 7, '2026-04-01 21:35:32', '2026-04-01 21:35:32', 'Tersedia', 10, NULL, 'books/0WLb3ikfDXow4S2B2ddG59zWYHqcLO4Z98qt4ql2.jpg'),
(29, 'Sebuah Seni untuk Bersikap Bodo Amat', 'Mark Manson', 'Grasindo', 2016, 12, '2026-04-08 17:48:32', '2026-04-08 17:48:32', 'Tersedia', 10, NULL, 'books/udUfu7QrcVH1JASlqA5ntU6TZX8EhVpjrcAmUnm8.jpg'),
(30, 'Home Sweet Loan', 'Almira Bastari', 'Gramedia pustaka utama', 2026, 1, '2026-04-08 18:02:46', '2026-04-08 18:02:46', 'Tersedia', 10, NULL, 'books/JYETHWXWen2whdutcFDv201P03YqSxwASg6oxb4N.jpg'),
(31, 'The Star and I', 'Ilana Tan', 'Gramedia pustaka utama', 2026, 1, '2026-04-08 18:09:58', '2026-04-08 18:09:58', 'Tersedia', 10, NULL, 'books/snitUDsSftlsoxlkgGLVMbZ9UE3gLvavKpsdCqIv.jpg');

-- --------------------------------------------------------

--
-- Struktur dari tabel `book_loans`
--

CREATE TABLE `book_loans` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `kode_pinjam` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `book_id` bigint(20) UNSIGNED NOT NULL,
  `tanggal_pinjam` datetime DEFAULT NULL,
  `tanggal_jatuh_tempo` datetime DEFAULT NULL,
  `tanggal_kembali` datetime DEFAULT NULL,
  `status` enum('dipinjam','menunggu_konfirmasi','dikembalikan') NOT NULL DEFAULT 'dipinjam',
  `tanggal_request_return` datetime DEFAULT NULL,
  `denda` int(11) DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `book_loans`
--

INSERT INTO `book_loans` (`id`, `kode_pinjam`, `user_id`, `book_id`, `tanggal_pinjam`, `tanggal_jatuh_tempo`, `tanggal_kembali`, `status`, `tanggal_request_return`, `denda`, `created_at`, `updated_at`) VALUES
(1, '', 2, 1, '2026-03-26 12:06:26', '2026-04-05 16:22:47', NULL, '', NULL, 0, '2026-04-01 09:22:47', '2026-04-01 09:24:23'),
(2, '', 2, 2, '2026-04-01 16:24:48', '2026-04-05 16:24:48', NULL, '', NULL, 0, '2026-04-01 09:24:48', '2026-04-01 09:24:52'),
(3, '', 2, 1, '2026-04-01 16:29:35', '2026-04-05 16:29:35', NULL, '', NULL, 0, '2026-04-01 09:29:35', '2026-04-01 09:30:19'),
(4, '', 2, 1, '2026-04-01 16:33:03', '2026-04-05 16:33:03', NULL, '', NULL, 0, '2026-04-01 09:33:03', '2026-04-01 09:33:07'),
(5, '', 2, 1, '2026-04-02 00:26:42', '2026-04-06 00:26:42', NULL, '', NULL, 0, '2026-04-01 17:26:42', '2026-04-01 17:26:57'),
(6, '', 2, 1, '2026-04-02 00:36:14', '2026-04-06 00:36:14', '2026-04-02 00:44:23', 'dikembalikan', NULL, 0, '2026-04-01 17:36:14', '2026-04-01 17:44:23'),
(7, '', 2, 1, '2026-04-02 00:45:21', '2026-04-06 00:45:21', '2026-04-02 00:45:45', 'dikembalikan', NULL, 0, '2026-04-01 17:45:21', '2026-04-01 17:45:45'),
(8, '', 2, 1, '2026-04-02 00:53:04', '2026-04-06 00:53:04', '2026-04-02 00:55:09', 'dikembalikan', NULL, 0, '2026-04-01 17:53:04', '2026-04-01 17:55:09'),
(9, '', 2, 1, '2026-04-02 00:55:19', '2026-04-06 00:55:19', '2026-04-02 05:29:10', 'dikembalikan', NULL, 0, '2026-04-01 17:55:19', '2026-04-01 22:29:10'),
(10, '', 2, 1, '2026-04-02 04:53:32', '2026-03-30 05:13:59', '2026-04-05 13:50:43', 'dikembalikan', NULL, 15000, '2026-04-01 21:53:32', '2026-04-05 06:50:43'),
(11, '', 2, 14, '2026-04-02 05:44:14', '2026-04-06 05:44:14', '2026-04-02 05:46:21', 'dikembalikan', '2026-04-02 05:46:07', 0, '2026-04-01 22:44:14', '2026-04-01 22:46:21'),
(12, '', 2, 16, '2026-04-02 05:47:42', '2026-04-06 05:47:42', NULL, 'menunggu_konfirmasi', '2026-04-02 06:53:21', 0, '2026-04-01 22:47:42', '2026-04-01 23:53:21'),
(13, '', 2, 14, '2026-04-02 05:48:21', '2026-04-06 05:48:21', '2026-04-02 05:48:51', 'dikembalikan', '2026-04-02 05:48:40', 0, '2026-04-01 22:48:21', '2026-04-01 22:48:51'),
(14, '', 2, 14, '2026-04-02 06:53:41', '2026-04-02 06:56:41', '2026-04-05 13:50:38', 'dikembalikan', NULL, 0, '2026-04-01 23:53:41', '2026-04-05 06:50:38'),
(15, '', 3, 16, '2026-04-02 06:59:34', '2026-04-06 06:59:34', '2026-04-02 07:00:07', 'dikembalikan', '2026-04-02 06:59:50', 0, '2026-04-01 23:59:34', '2026-04-02 00:00:07'),
(16, '', 3, 17, '2026-04-02 07:05:12', '2026-04-06 07:05:12', NULL, 'menunggu_konfirmasi', '2026-04-02 07:06:17', 0, '2026-04-02 00:05:12', '2026-04-02 00:06:17'),
(17, '', 3, 16, '2026-04-02 07:10:44', '2026-04-06 07:10:44', '2026-04-02 07:11:52', 'dikembalikan', '2026-04-02 07:10:50', 0, '2026-04-02 00:10:44', '2026-04-02 00:11:52'),
(18, 'LOAN-2026-00018', 3, 16, '2026-04-04 16:01:27', '2026-04-08 16:01:27', '2026-04-04 16:14:32', 'dikembalikan', NULL, 0, '2026-04-04 09:01:27', '2026-04-04 09:14:32'),
(19, 'LOAN-2026-00019', 2, 16, '2026-04-04 16:04:20', '2026-04-08 16:04:20', '2026-04-04 16:14:06', 'dikembalikan', NULL, 0, '2026-04-04 09:04:20', '2026-04-04 09:14:06'),
(20, 'LOAN-2026-00020', 2, 14, '2026-04-05 14:18:05', '2026-04-09 14:18:05', '2026-04-06 13:57:40', 'dikembalikan', NULL, 0, '2026-04-05 07:18:05', '2026-04-06 06:57:40'),
(21, 'LOAN-2026-00021', 3, 26, '2026-04-06 00:50:53', '2026-04-10 00:50:53', '2026-04-06 13:57:45', 'dikembalikan', NULL, 0, '2026-04-05 17:50:53', '2026-04-06 06:57:45'),
(22, 'LOAN-2026-00022', 3, 22, '2026-04-06 00:53:49', '2026-04-10 00:53:49', '2026-04-06 13:57:50', 'dikembalikan', NULL, 0, '2026-04-05 17:53:49', '2026-04-06 06:57:50'),
(23, 'LOAN-2026-00023', 4, 14, '2026-04-06 00:58:05', '2026-04-10 00:58:05', '2026-04-06 13:57:55', 'dikembalikan', NULL, 0, '2026-04-05 17:58:05', '2026-04-06 06:57:55'),
(24, 'LOAN-2026-00024', 4, 1, '2026-04-06 00:58:18', '2026-04-10 00:58:18', '2026-04-06 13:57:34', 'dikembalikan', NULL, 0, '2026-04-05 17:58:18', '2026-04-06 06:57:34'),
(25, 'LOAN-2026-00025', 4, 16, '2026-04-06 00:58:50', '2026-04-10 00:58:50', '2026-04-06 13:57:26', 'dikembalikan', NULL, 0, '2026-04-05 17:58:50', '2026-04-06 06:57:26'),
(26, 'LOAN-2026-00026', 4, 21, '2026-04-06 01:05:49', '2026-04-10 01:05:49', '2026-04-06 13:57:20', 'dikembalikan', NULL, 0, '2026-04-05 18:05:49', '2026-04-06 06:57:20'),
(27, 'LOAN-2026-00027', 4, 20, '2026-04-06 01:57:28', '2026-04-10 01:57:28', '2026-04-06 13:57:14', 'dikembalikan', NULL, 0, '2026-04-05 18:57:28', '2026-04-06 06:57:14'),
(28, 'LOAN-2026-00028', 3, 1, '2026-04-06 12:53:20', NULL, '2026-04-06 13:56:49', 'dikembalikan', NULL, 0, '2026-04-06 05:53:20', '2026-04-06 06:56:49'),
(29, 'LOAN-2026-00029', 3, 22, '2026-04-06 12:53:20', NULL, '2026-04-06 13:56:56', 'dikembalikan', NULL, 0, '2026-04-06 05:53:20', '2026-04-06 06:56:56'),
(30, 'LOAN-2026-00030', 3, 25, '2026-04-06 12:53:20', NULL, '2026-04-06 13:57:06', 'dikembalikan', NULL, 0, '2026-04-06 05:53:20', '2026-04-06 06:57:06'),
(31, 'LOAN-2026-00031', 3, 1, '2026-04-06 12:55:16', NULL, '2026-04-06 13:56:37', 'dikembalikan', NULL, 0, '2026-04-06 05:55:16', '2026-04-06 06:56:37'),
(32, 'LOAN-2026-00032', 3, 23, '2026-04-06 12:55:16', NULL, '2026-04-06 13:56:43', 'dikembalikan', NULL, 0, '2026-04-06 05:55:16', '2026-04-06 06:56:43'),
(33, 'LOAN-2026-00033', 3, 1, '2026-04-06 13:03:36', NULL, '2026-04-06 13:56:26', 'dikembalikan', NULL, 0, '2026-04-06 06:03:36', '2026-04-06 06:56:26'),
(34, 'LOAN-2026-00034', 3, 14, '2026-04-06 13:03:36', NULL, '2026-04-06 13:56:32', 'dikembalikan', NULL, 0, '2026-04-06 06:03:36', '2026-04-06 06:56:32'),
(35, 'LOAN-2026-00035', 3, 25, '2026-04-06 13:58:23', NULL, '2026-04-06 14:28:09', 'dikembalikan', NULL, 0, '2026-04-06 06:58:23', '2026-04-06 07:28:09'),
(36, 'LOAN-2026-00036', 3, 18, '2026-04-06 13:58:23', NULL, '2026-04-06 14:28:14', 'dikembalikan', NULL, 0, '2026-04-06 06:58:23', '2026-04-06 07:28:14'),
(37, 'LOAN-20260406155221', 6, 1, '2026-04-06 15:52:21', '2026-04-13 15:52:21', '2026-04-06 15:54:47', 'dikembalikan', NULL, 0, '2026-04-06 08:52:21', '2026-04-06 08:54:47'),
(38, 'LOAN-20260406155221', 6, 14, '2026-04-06 15:52:21', '2026-04-13 15:52:21', '2026-04-06 15:54:39', 'dikembalikan', NULL, 0, '2026-04-06 08:52:21', '2026-04-06 08:54:39'),
(39, 'LOAN-20260406155311', 6, 1, '2026-04-06 15:53:11', '2026-04-13 15:53:11', '2026-04-06 16:10:54', 'dikembalikan', NULL, 0, '2026-04-06 08:53:11', '2026-04-06 09:10:54'),
(40, 'LOAN-20260406155311', 6, 14, '2026-04-06 15:53:11', '2026-04-13 15:53:11', '2026-04-06 16:10:23', 'dikembalikan', NULL, 0, '2026-04-06 08:53:11', '2026-04-06 09:10:23'),
(41, 'LOAN-2026-85928', 3, 21, '2026-04-06 16:13:41', '2026-04-10 16:13:41', '2026-04-07 02:03:05', 'dikembalikan', NULL, 0, '2026-04-06 09:13:41', '2026-04-06 19:03:05'),
(42, 'LOAN-20260407003828', 3, 1, '2026-04-07 00:38:28', '2026-04-14 00:38:28', '2026-04-07 02:02:48', 'dikembalikan', NULL, 0, '2026-04-06 17:38:28', '2026-04-06 19:02:48'),
(43, 'LOAN-20260407003828', 3, 21, '2026-04-07 00:38:28', '2026-04-14 00:38:28', '2026-04-07 02:02:54', 'dikembalikan', NULL, 0, '2026-04-06 17:38:28', '2026-04-06 19:02:54'),
(44, 'LOAN-20260407003828', 3, 24, '2026-04-07 00:38:28', '2026-04-14 00:38:28', '2026-04-07 02:02:59', 'dikembalikan', NULL, 0, '2026-04-06 17:38:28', '2026-04-06 19:02:59'),
(45, 'LOAN-2026-00045', 3, 26, '2026-04-07 00:40:04', '2026-04-11 00:40:04', '2026-04-07 02:02:43', 'dikembalikan', NULL, 0, '2026-04-06 17:40:04', '2026-04-06 19:02:43'),
(46, 'LOAN-2026-00046', 3, 14, '2026-04-07 02:01:51', '2026-04-11 02:01:51', '2026-04-07 02:02:38', 'dikembalikan', NULL, 0, '2026-04-06 19:01:51', '2026-04-06 19:02:38'),
(47, 'LOAN-20260407020430', 6, 1, '2026-04-07 02:04:30', '2026-04-14 02:04:30', NULL, 'dipinjam', NULL, 0, '2026-04-06 19:04:30', '2026-04-06 19:04:30'),
(48, 'LOAN-20260407020430', 6, 14, '2026-04-07 02:04:30', '2026-04-14 02:04:30', NULL, 'dipinjam', NULL, 0, '2026-04-06 19:04:30', '2026-04-06 19:04:30'),
(49, 'LOAN-2026-00049', 6, 31, '2026-04-09 04:57:00', '2026-04-13 04:57:00', NULL, 'dipinjam', NULL, 0, '2026-04-08 21:57:00', '2026-04-08 21:57:00'),
(50, 'LOAN-20260409045730', 6, 20, '2026-04-09 04:57:30', '2026-04-16 04:57:30', NULL, 'dipinjam', NULL, 0, '2026-04-08 21:57:30', '2026-04-08 21:57:30'),
(51, 'LOAN-20260409045730', 6, 21, '2026-04-09 04:57:30', '2026-04-16 04:57:30', NULL, 'dipinjam', NULL, 0, '2026-04-08 21:57:30', '2026-04-08 21:57:30'),
(52, 'LOAN-2026-00052', 6, 29, '2026-04-09 05:30:43', '2026-04-13 05:30:43', NULL, 'dipinjam', NULL, 0, '2026-04-08 22:30:43', '2026-04-08 22:30:43');

-- --------------------------------------------------------

--
-- Struktur dari tabel `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `categories`
--

CREATE TABLE `categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `categories`
--

INSERT INTO `categories` (`id`, `nama`, `created_at`, `updated_at`) VALUES
(1, 'Novel', '2026-04-01 08:41:19', '2026-04-01 08:41:19'),
(2, 'Sejarah', '2026-04-01 08:41:34', '2026-04-01 08:41:34'),
(3, 'komik', '2026-04-01 08:41:53', '2026-04-01 08:41:53'),
(4, 'Ilmu sosial', '2026-04-01 08:43:26', '2026-04-01 08:43:26'),
(5, 'Filsafat dan psikologi', '2026-04-01 08:43:47', '2026-04-01 08:43:47'),
(6, 'Sastra', '2026-04-01 08:44:10', '2026-04-01 08:44:10'),
(7, 'Agama', '2026-04-01 09:01:42', '2026-04-01 09:01:42'),
(8, 'dongeng', '2026-04-05 06:38:17', '2026-04-05 06:38:17'),
(9, 'Informatika', '2026-04-05 06:38:38', '2026-04-05 06:38:38'),
(12, 'Pengembangan diri', '2026-04-08 17:46:17', '2026-04-08 17:46:17');

-- --------------------------------------------------------

--
-- Struktur dari tabel `collections`
--

CREATE TABLE `collections` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `book_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `collections`
--

INSERT INTO `collections` (`id`, `user_id`, `book_id`, `created_at`, `updated_at`) VALUES
(1, 4, 1, '2026-04-05 19:46:08', '2026-04-05 19:46:08'),
(20, 3, 16, '2026-04-06 19:01:34', '2026-04-06 19:01:34'),
(21, 3, 20, '2026-04-06 19:02:03', '2026-04-06 19:02:03');

-- --------------------------------------------------------

--
-- Struktur dari tabel `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '2026_03_27_091525_create_books_table', 1),
(4, '2026_03_27_091530_create_categories_table', 1),
(5, '0001_01_01_000000_create_users_table', 1),
(6, '0001_01_01_000001_create_cache_table', 1),
(7, '0001_01_01_000002_create_jobs_table', 1),
(8, '2026_03_27_091525_create_books_table', 1),
(9, '2026_03_27_091530_create_categories_table', 1),
(10, '0001_01_01_000000_create_users_table', 1),
(11, '0001_01_01_000001_create_cache_table', 1),
(12, '0001_01_01_000002_create_jobs_table', 1),
(13, '2026_03_27_081525_create_categories_table', 1),
(14, '2026_03_27_091525_create_books_table', 1),
(15, '2026_03_28_044421_update_books_category_id_nullable', 1),
(16, '2026_03_28_045030_add_cover_to_books_table', 1),
(17, '2026_03_28_051353_add_isbn_and_status_to_books_table', 1),
(18, '2026_03_28_061137_create_loans_table', 1),
(19, '2026_03_28_063249_add_fields_to_users_table', 1),
(20, '2026_03_28_063520_add_anggota_fields_to_users_table', 1),
(21, '2026_03_28_091859_create_articles_table', 1),
(22, '2026_03_28_133445_add_profile_fields_to_users_table', 1),
(23, '2026_03_28_153518_create_user_activities_table', 1),
(24, '2026_03_28_165727_add_penulis_to_articles_table', 1),
(25, '2026_03_31_013533_add_stock_to_books_table', 1),
(26, '2026_03_28_133520_create_user_activities_table', 2),
(27, '2026_03_28_135518_create_book_loans_table', 2),
(28, '2026_03_28_163024_create_articles_table', 2),
(29, '2026_04_01_053939_add_default_status_to_books_table', 3),
(30, '2026_04_01_144404_drop_unique_book_status_on_loans', 4),
(31, '2026_04_06_020847_create_collections_table', 5);

-- --------------------------------------------------------

--
-- Struktur dari tabel `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('hEwfKQWlCorvJZ9fhH4U2rm7UqVhbhHDEcncnnk1', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36 Edg/146.0.0.0', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiUEdUMHJTNFh4eGt3aDR3dWQzallmZGNVWHBYWTFONUJMZXRtR3ZRSCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC91c2VyL2xvYW5zIjtzOjU6InJvdXRlIjtzOjE2OiJ1c2VyLmxvYW5zLmluZGV4Ijt9czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6NDt9', 1775789976),
('Niuz541kUOcTaKz28ZKrPWYIRyApbmfjDly4Gd71', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiUnppNEpUQTJ6T1NONmtVajMyc0Z1OTJKaTFMaW5vamQ2SDRaQ1FBUCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hZG1pbi9sb2Fucz9zZWFyY2g9TE9BTi0yMDI2LTAwMDQ2IjtzOjU6InJvdXRlIjtzOjE3OiJhZG1pbi5sb2Fucy5pbmRleCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fXM6NTA6ImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjtpOjE7fQ==', 1775789255);

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `nim_nis` varchar(50) DEFAULT NULL,
  `kelas_jurusan` varchar(100) DEFAULT NULL,
  `no_hp` varchar(50) DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','user') NOT NULL DEFAULT 'user',
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `profile_photo` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `nim_nis`, `kelas_jurusan`, `no_hp`, `email_verified_at`, `password`, `role`, `remember_token`, `created_at`, `updated_at`, `profile_photo`) VALUES
(1, 'admin', 'admin123@gmail.com', NULL, NULL, NULL, NULL, '$2y$12$sp96j5BkxGOdI7GH4KtAEO8Hw.qnPAaoSSpf4.8cJg0yB22CJBvWG', 'admin', NULL, '2026-04-01 08:33:57', '2026-04-01 08:33:57', ''),
(2, 'tia lestari', 'uut@gmail.com', NULL, NULL, NULL, NULL, '$2y$12$zaGC1RdJd4zYwq40lZNJc.Zv5GezSK7EUX7xau5/EioUKdEDTu2m.', 'user', NULL, '2026-04-01 09:10:41', '2026-04-01 09:10:41', ''),
(3, 'apipah', 'apip@gmail', '12345678', 'XII PPLG', '2345678', NULL, '$2y$12$Bpq4BpV8JgmZh3RMcnDuAuUfGRFJpqezZzdUTFYaCNE2GFmHaANNm', 'user', NULL, '2026-04-01 23:57:28', '2026-04-06 18:22:47', 'profiles/dYD5Y0PiJwY303DbjlRtDn2P3rTwQ5sTwSTSrufT.jpg'),
(4, 'diar', 'diar@gmail.com', NULL, NULL, NULL, NULL, '$2y$12$xqTiV4EKk1j6/fv3iIFDKO42XNIcmB/fhEB.N4NJEh77pV0DFhvXO', 'user', NULL, '2026-04-05 17:56:00', '2026-04-05 17:56:00', ''),
(6, 'pira', 'pira@gmail', '12345', 'XI TKJ', '0987654', NULL, '$2y$12$eHrpOUy.U/SwqyKmHYyeXOXuMpNckHlhHRPeEu4NMoOjzpXPGHjRK', 'user', NULL, '2026-04-06 07:13:36', '2026-04-06 07:20:05', '');

-- --------------------------------------------------------

--
-- Struktur dari tabel `user_activities`
--

CREATE TABLE `user_activities` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `icon` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `articles`
--
ALTER TABLE `articles`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `books`
--
ALTER TABLE `books`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `book_loans`
--
ALTER TABLE `book_loans`
  ADD PRIMARY KEY (`id`),
  ADD KEY `book_loans_user_id_foreign` (`user_id`),
  ADD KEY `book_loans_book_id_foreign` (`book_id`);

--
-- Indeks untuk tabel `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Indeks untuk tabel `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

--
-- Indeks untuk tabel `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `collections`
--
ALTER TABLE `collections`
  ADD PRIMARY KEY (`id`),
  ADD KEY `collections_user_id_foreign` (`user_id`),
  ADD KEY `collections_book_id_foreign` (`book_id`);

--
-- Indeks untuk tabel `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indeks untuk tabel `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indeks untuk tabel `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indeks untuk tabel `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- Indeks untuk tabel `user_activities`
--
ALTER TABLE `user_activities`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_activities_user_id_foreign` (`user_id`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `articles`
--
ALTER TABLE `articles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT untuk tabel `books`
--
ALTER TABLE `books`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT untuk tabel `book_loans`
--
ALTER TABLE `book_loans`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=53;

--
-- AUTO_INCREMENT untuk tabel `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT untuk tabel `collections`
--
ALTER TABLE `collections`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT untuk tabel `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT untuk tabel `user_activities`
--
ALTER TABLE `user_activities`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `book_loans`
--
ALTER TABLE `book_loans`
  ADD CONSTRAINT `book_loans_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `collections`
--
ALTER TABLE `collections`
  ADD CONSTRAINT `collections_book_id_foreign` FOREIGN KEY (`book_id`) REFERENCES `books` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `collections_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `user_activities`
--
ALTER TABLE `user_activities`
  ADD CONSTRAINT `user_activities_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
