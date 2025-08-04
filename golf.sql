-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 04 Agu 2025 pada 16.39
-- Versi server: 10.4.27-MariaDB
-- Versi PHP: 8.2.0

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `golf`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `bookings`
--

CREATE TABLE `bookings` (
  `id` int(11) NOT NULL,
  `booking_code` varchar(10) DEFAULT NULL,
  `name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `booking_date` date DEFAULT NULL,
  `booking_time` text DEFAULT NULL,
  `players` int(11) DEFAULT NULL,
  `status` enum('pending','confirmed','cancelled','completed') DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `bookings`
--

INSERT INTO `bookings` (`id`, `booking_code`, `name`, `email`, `phone`, `booking_date`, `booking_time`, `players`, `status`, `created_at`, `updated_at`) VALUES
(101, 'BK25072182', 'Muhammad Refa Fatur Rahman', 'refafatur97@gmail.com', '081317490001', '2025-07-22', '05:44:00,05:52:00', 1, 'confirmed', '2025-07-21 06:46:41', '2025-07-21 06:47:21'),
(102, 'BK25072143', 'Apoy', 'refafatur97@gmail.com', '081317490001', '2025-07-21', '14:56:00,15:04:00', 1, 'confirmed', '2025-07-21 06:50:35', '2025-07-21 06:57:24');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tbl_courses`
--

CREATE TABLE `tbl_courses` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `length` int(11) NOT NULL,
  `par` int(11) NOT NULL,
  `view_image` varchar(255) NOT NULL,
  `field_image` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tbl_courses`
--

INSERT INTO `tbl_courses` (`id`, `name`, `description`, `length`, `par`, `view_image`, `field_image`, `created_at`) VALUES
(5, 'Phoenix Dactilyfera', 'hole 1 with a length of 477 from the tee box, has a small bunker 6, hole 1 and a beautiful view of the salak mountain bogor.', 477, 5, '../uploads/courses/1747624889_view_1.avif', '../uploads/courses/1747624889_field_1a.avif', '2025-05-19 03:21:29'),
(6, 'Khaya Senegalensis', 'Hole 2 with a length of 374 from the black tee box and a small bunker 4 and a large bunker 1, has a beautiful view that is surrounded by the resort hotel bogor raya development', 374, 4, '../uploads/courses/1747629223_view_Hole 2.avif', '../uploads/courses/1747629223_field_Hole 2 Khaya Senegalensis.avif', '2025-05-19 04:33:43'),
(7, 'Pinus Merkusii', 'Hole 3 with a field length of 168 from the black tee box, has 1 large bunker and a beautiful view surrounded by the resort hotel bogor raya development', 168, 3, '../uploads/courses/1747629692_view_Hole 3.avif', '../uploads/courses/1747629692_field_Hole 3 Pinus Merkusii.avif', '2025-05-19 04:41:32'),
(8, ' Veitchia Mongomeriana', 'Hole 4 with a field length of 362 from the black tee box, has 4 large bunkers and many different types of trees grow.', 362, 4, '../uploads/courses/1747629877_view_Hole 4.avif', '../uploads/courses/1747629877_field_Hole 4 Veitchia Mongomeriana.avif', '2025-05-19 04:44:37'),
(9, 'Chrysalidocarpus Lutescens', 'Hole 5 with a field length of 398 from the black tee box, has 1 large bunker and 2 small bunkers.', 398, 4, '../uploads/courses/1747630030_view_Hole 5.avif', '../uploads/courses/1747630030_field_Hole 5 Chrysalidocarpus Lutescens.avif', '2025-05-19 04:47:10'),
(10, ' Ravenala  Madagascariensis', 'Hole 6 with a field length of 396 from the black tee box, has 4 small bunkers.', 396, 4, '../uploads/courses/1747642242_view_Hole 6.avif', '../uploads/courses/1747642242_field_Hole 6 Revenala Madagascariensis.avif', '2025-05-19 08:10:42'),
(11, 'Livistona Rotundifolia', 'Hole 7 with a field length of 176 from the black tee box, has 2 large bunkers.', 176, 3, '../uploads/courses/1747642315_view_Hole 7.avif', '../uploads/courses/1747642315_field_Hole 7 Livisiona Rotundifolia.avif', '2025-05-19 08:11:55'),
(12, 'Bismarckia Nobilis', 'Hole 8 with a field length of 503 from a black tee box, has 4 small bunkers.', 503, 5, '../uploads/courses/1747642391_view_Hole 8.avif', '../uploads/courses/1747642391_field_Hole 8 Bismarckia Nobilis.avif', '2025-05-19 08:13:11'),
(13, 'Areca Catechu', 'Hole 9 with a field lenght of 355 from the black tee box, has 3 small bunkers and 1 large bunker, surrounded by the Golf Tondano Terrace restaurant.', 355, 4, '../uploads/courses/1747642484_view_Hole 9.avif', '../uploads/courses/1747642484_field_Hole 9 Areca Catechu.avif', '2025-05-19 08:14:44'),
(14, 'Hyophorbe Lagenicaulis', 'Hole 10 with a field length of 351 from the black tee box, has 1 small bunker and 2 large bunkers.', 351, 4, '../uploads/courses/1747642563_view_Hole 10.avif', '../uploads/courses/1747642563_field_Hole 10 Hyophorbe Lagenicaulls.avif', '2025-05-19 08:16:03'),
(15, 'Callistemon Citrinus', 'Hole 11 with a field length of 175 from a black tee box, has 1 small bunker, 2 large bunkers and is surrounded by a lake, this field is always made a hole in one place.', 175, 3, '../uploads/courses/1747642627_view_Hole 11.avif', '../uploads/courses/1747642627_field_Hole 11 Callistemon Citrinus.avif', '2025-05-19 08:17:07'),
(16, 'Arconthophoenix Alexandrae', 'Hole 12 with a field length of 508 from a black tee box, has 3 small bunkers and is surrounded by a lake.', 508, 5, '../uploads/courses/1747642702_view_Hole 12.avif', '../uploads/courses/1747642702_field_Hole 12 Arconthophoenix Alexandrae.avif', '2025-05-19 08:18:22'),
(17, 'Elais Guenensis', 'Hole 13 with a pitch length of 386 from a black tee box, has 3 small bunkers, 1 large bunker and is surrounded by shady plants', 386, 4, '../uploads/courses/1747643094_view_Hole 13.avif', '../uploads/courses/1747643094_field_Hole 13 Elais Guenensis.avif', '2025-05-19 08:24:54'),
(18, 'Araucaria Excelsa', 'Hole 14 with a field length of 393 from a black tee box, has 2 small bunkers, 2 large bunkers and is surrounded by cool plants.', 393, 4, '../uploads/courses/1747643166_view_Untitled-15.avif', '../uploads/courses/1747643166_field_Hole 14 Araucaria Excelsa.avif', '2025-05-19 08:26:06'),
(19, 'Thrinax Radiata', 'Hole 15, field length 216 of the black tee box, has 2 large bunkers.', 216, 3, '../uploads/courses/1747643249_view_Hole 14.avif', '../uploads/courses/1747643249_field_Hole 15 Thrinax Radiata.avif', '2025-05-19 08:27:29'),
(20, 'Phoenix Roebellinii', 'Hole 16, with a pitch length of 505 from a black tee box, has 3 small bunkers and 2 large bunkers', 505, 5, '../uploads/courses/1747643311_view_Untitled-16.avif', '../uploads/courses/1747643311_field_Hole 16 Phoenix Roebellinii.avif', '2025-05-19 08:28:31'),
(21, 'Latania Loddigessi', 'Hole 17, with a pitch length of 175 from a black tee box, has 3 large bunkers and this field is always made a hole in one place.', 175, 3, '../uploads/courses/1747643368_view_Hole 17.avif', '../uploads/courses/1747643368_field_Hole 17 Latani Loddigessi.avif', '2025-05-19 08:29:28'),
(22, 'Caryota No', 'Hole 18 with a length of field 402 from a black tee box, has 3 large bunkers and a field filled with trees.', 402, 4, '../uploads/courses/1747643430_view_Hole 18.avif', '../uploads/courses/1747643430_field_Hole 18 Caryota No.avif', '2025-05-19 08:30:30');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tbl_drivings`
--

CREATE TABLE `tbl_drivings` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `image` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tbl_drivings`
--

INSERT INTO `tbl_drivings` (`id`, `name`, `image`, `created_at`, `updated_at`) VALUES
(1, 'Lapangan', '../uploads/drivings/1747715361_1.avif', '2025-05-20 04:29:22', '2025-05-20 04:29:22'),
(2, 'Tempat', '../uploads/drivings/1747715385_2.avif', '2025-05-20 04:29:45', '2025-05-20 04:29:45'),
(3, 'View', '../uploads/drivings/1747715407_3.avif', '2025-05-20 04:30:07', '2025-05-20 04:30:07');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tbl_events`
--

CREATE TABLE `tbl_events` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `event_date` date NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tbl_events`
--

INSERT INTO `tbl_events` (`id`, `name`, `description`, `event_date`, `image`, `created_at`) VALUES
(1, 'Member & Guest Tournament 1st Qualification Club Champion 2022', 'Warmest Greetings From Klub Golf Bogor Raya... Dear Loyal Golfers\r\n\r\nBCA - Klub Golf Bogor Raya \" *MEMBER & GUEST TOURNAMENT* \"  Venue at @golftondanoterrace\r\n\r\n- The Course - Be With You\r\n\r\n12th December 2021\r\n\r\nIndividual Stroke Play ( The 1st Qualification Round of Club Championship 2022 )  Shotgun 06.30 am\r\n\r\nEarliest Payment is a Priority ( Inc of Green free, Buggy fee, Caddy fee, Breakfast, Lunch, Lucky Draws, Sleeve Ball and Souvenir )\r\n\r\nHOLE IN ONE\r\n\r\nBOOK NOW !! Don\'t Miss It !!\r\n\r\nFor our reservation number and futher information please Call or Chat :\r\n\r\n📱WA 08119718844 ☎ 0251-8271888, 0251-8271392, 0251-8271394, 0251-8271517, 0251-8271513 📠 0251-8271777\r\n\r\n📧 kgbr@bogorraya.co.id\r\n\r\nWebsite www.klubgolfbogorraya.com\r\n\r\n*Dont miss it and Never stop Golfing* ⛳', '2021-12-12', '../uploads/events/1747630893_415c0a_4fbb4d28178b4410ab18669868fa3afd~mv2 (1).webp', '2025-05-19 05:01:33'),
(2, 'Members & Guest Tournament 3rd Qualification Club Champion 2020', 'Warmest Greetings From Klub Golf Bogor Raya... Dear Loyal Golfers\r\nBCA - Klub Golf Bogor Raya\r\n\" *MEMBER & GUEST TOURNAMENT* \"\r\n\" Golf To The Space \"\r\nVenue at @golftondanoterrace\r\n\r\nMay - The Course - Be With You\r\n\r\n\r\nIndividual Stroke Play\r\n( The 3rd Qualification Round of Club Championship 2020 ) \r\nShotgun 06.30 am\r\n\r\n\r\nEarliest Payment is a Priority\r\n( Inc of Green free, Buggy fee, Caddy fee, Breakfast, Lunch, Lucky Draws, Sleeve Ball and Souvenir )\r\n\r\n\r\nHOLE IN ONE :\r\n1 Unit Individual Term Membership Klub Golf Bogor Raya 1 Year\r\n* ✈️ 1 Unit Malaysia Airlines Ticket Return\r\n* 1 Unit Golf Car\r\n* 🚘 1 Unit Mitsubishi Xpander\r\n* Travel to Bangkok or Vietnam 3 Days / 2 Nights 🏃 BOOK NOW !! Don\'t Miss It !! For our reservation number and futher information please Call or Chat :\r\n📱WA 08119718844 ☎ 0251-8271888, 0251-8271392, 0251-8271394, 0251-8271517, 0251-8271513\r\n📠 0251-8271777\r\n📧 kgbr@bogorraya.co.id\r\nWebsite www.klubgolfbogorraya.com\r\n*Dont miss it and Never stop Golfing* ⛳\r\n', '2020-01-26', '../uploads/events/1747639925_415c0a_af0888acc7cc49968f696840db6b4c3b~mv2.webp', '2025-05-19 07:32:05'),
(3, 'Valentine\'s Tournament 2020', 'Warmest Greetings From Klub Golf Bogor Raya... Dear Loyal Golfers \r\n\r\nBCA - Klub Golf Bogor Raya \"Valentine\'s Tournament\"\r\n\r\nVenue at @golftondanoterrace \r\n\r\nMay - The Course - Be With You \r\n\r\nIndividual Stroke Play ( The 3rd Qualification Round of Club Championship 2020 )  \r\n\r\nShotgun 06.30 am \r\n\r\nEarliest Payment is a Priority ( Inc of Green free, Buggy fee, Caddy fee, Breakfast, Lunch, Lucky Draws, Sleeve Ball and Souvenir ) \r\n\r\nHOLE IN ONE : 1 Unit Individual Term Membership Klub Golf Bogor Raya 1 Year * ✈️ 1 Unit Malaysia Airlines Ticket Return * 1 Unit Golf Car * 🚘 1 Unit Mitsubishi Xpander * Travel to Bangkok or Vietnam 3 Days / 2 Nights 🏃 BOOK NOW !! Don\'t Miss It !! For our reservation number and futher information please Call or Chat : 📱WA 08119718844 ☎ 0251-8271888, 0251-8271392, 0251-8271394, 0251-8271517, 0251-8271513 📠 0251-8271777 📧 kgbr@bogorraya.co.id Website www.klubgolfbogorraya.com *Dont miss it and Never stop Golfing* ⛳\r\n', '2020-02-13', '../uploads/events/1747640290_415c0a_a5a8b1d7d3e848a4a4d43399121138e3~mv2.webp', '2025-05-19 07:38:10'),
(4, 'Member & Guest Tournament 4th Qualification Club Champion 2020', 'Warmest Greetings From Klub Golf Bogor Raya... Dear Loyal Golfers \r\n\r\nBCA - Klub Golf Bogor Raya \" *MEMBER & GUEST TOURNAMENT* \" \" Golf To The Space \" Venue at @golftondanoterrace \r\n\r\nMay - The Course - Be With You \r\n\r\nIndividual Stroke Play ( The 3rd Qualification Round of Club Championship 2020 )  Shotgun 06.30 am \r\n\r\nEarliest Payment is a Priority ( Inc of Green free, Buggy fee, Caddy fee, Breakfast, Lunch, Lucky Draws, Sleeve Ball and Souvenir ) \r\n\r\nHOLE IN ONE : 1 Unit Individual Term Membership Klub Golf Bogor Raya 1 Year * ✈️ 1 Unit Malaysia Airlines Ticket Return * 1 Unit Golf Car * 🚘 1 Unit Mitsubishi Xpander * Travel to Bangkok or Vietnam 3 Days / 2 Nights 🏃 BOOK NOW !! Don\'t Miss It !! For our reservation number and futher information please Call or Chat : 📱WA 08119718844 ☎ 0251-8271888, 0251-8271392, 0251-8271394, 0251-8271517, 0251-8271513 📠 0251-8271777 📧 kgbr@bogorraya.co.id Website www.klubgolfbogorraya.com *Dont miss it and Never stop Golfing* ⛳', '2020-03-01', '../uploads/events/1747640443_415c0a_da0a11f4145248f599274836cd8ebfc2~mv2.webp', '2025-05-19 07:40:43'),
(5, 'Final Matchplay 2020', 'Warmest Greetings From Klub Golf Bogor Raya... Dear Loyal Golfers \r\n\r\nBCA - Klub Golf Bogor Raya \"Final Matchplay\" \r\n\r\nIndividual Stroke Play ( The 3rd Qualification Round of Club Championship 2020 )  Shotgun 06.30 am \r\n\r\nEarliest Payment is a Priority ( Inc of Green free, Buggy fee, Caddy fee, Breakfast, Lunch, Lucky Draws, Sleeve Ball and Souvenir ) \r\n\r\nHOLE IN ONE : 1 Unit Individual Term Membership Klub Golf Bogor Raya 1 Year * ✈️ 1 Unit Malaysia Airlines Ticket Return * 1 Unit Golf Car * 🚘 1 Unit Mitsubishi Xpander * Travel to Bangkok or Vietnam 3 Days / 2 Nights 🏃 BOOK NOW !! Don\'t Miss It !! For our reservation number and futher information please Call or Chat : 📱WA 08119718844 ☎ 0251-8271888, 0251-8271392, 0251-8271394, 0251-8271517, 0251-8271513 📠 0251-8271777 📧 kgbr@bogorraya.co.id Website www.klubgolfbogorraya.com *Dont miss it and Never stop Golfing* ⛳', '2020-04-14', '../uploads/events/1747640515_415c0a_1792e79499514f7d90744ea9628a7c39~mv2.webp', '2025-05-19 07:41:55'),
(6, 'The 24th Festival Of Golf 5-8 November 2020', 'Dalam memperingati ulang tahunnya yang ke-24 Klub Golf Bogor Raya akan menggelar turnamen akbar bertajuk The 22nd Festival of Golf 2020 “LAND OF HEROES” pada Kamis hingga Minggu, 5 - 8 November 2020.\r\n\r\nTurnamen golf selama empat hari ini akan mengikutsertakan lebih dari 1.000 pemain. Mereka adalah para pelanggan setia, eksekutif bisnis, pemilik perusahaan, dan pejabat pemerintah. Festival of Golf memainkan delapan turnamen terpisah dengan tee-off pagi dan siang.\r\n', '2020-11-05', '../uploads/events/1747640625_415c0a_ad633c1965f344d5a5040588af094f60~mv2.webp', '2025-05-19 07:43:45');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tbl_food`
--

CREATE TABLE `tbl_food` (
  `id` int(11) NOT NULL,
  `image_path` varchar(255) NOT NULL,
  `category` enum('food','beverage') NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tbl_food`
--

INSERT INTO `tbl_food` (`id`, `image_path`, `category`, `created_at`) VALUES
(1, '../uploads/food/1747884177_2.avif', 'beverage', '2025-05-22 03:22:57'),
(2, '../uploads/food/1747884190_3.avif', 'food', '2025-05-22 03:23:10'),
(3, '../uploads/food/1747884204_1.avif', 'food', '2025-05-22 03:23:24');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tbl_lockers`
--

CREATE TABLE `tbl_lockers` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `image` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tbl_lockers`
--

INSERT INTO `tbl_lockers` (`id`, `name`, `image`, `created_at`) VALUES
(1, 'KP Premier Tipe', '../uploads/lockers/1747711282_3.avif', '2025-05-20 03:21:22'),
(2, 'Archilla', '../uploads/lockers/1747711310_4.avif', '2025-05-20 03:21:50'),
(3, 'Argilla', '../uploads/lockers/1747711691_1.avif', '2025-05-20 03:28:11');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tbl_meet_gathering`
--

CREATE TABLE `tbl_meet_gathering` (
  `id` int(11) NOT NULL,
  `image` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tbl_meet_gathering`
--

INSERT INTO `tbl_meet_gathering` (`id`, `image`, `created_at`) VALUES
(1, '../uploads/meet_gathering/1747898559_2.avif', '2025-05-22 07:22:39'),
(2, '../uploads/meet_gathering/1747898568_1.avif', '2025-05-22 07:22:48'),
(3, '../uploads/meet_gathering/1747898579_3.avif', '2025-05-22 07:22:59');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tbl_menu`
--

CREATE TABLE `tbl_menu` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `category` varchar(50) NOT NULL,
  `subcategory` varchar(50) DEFAULT NULL,
  `image_path` varchar(255) DEFAULT NULL,
  `is_bestseller` tinyint(1) DEFAULT 0,
  `is_popular` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tbl_menu`
--

INSERT INTO `tbl_menu` (`id`, `name`, `description`, `category`, `subcategory`, `image_path`, `is_bestseller`, `is_popular`) VALUES
(1, 'Bobbi Pries', 'French Fries with tartar sauce', 'appetizer', 'small-bites', '../uploads/menu/appetizer/1748334526_small.avif', 0, 0),
(2, 'Spicy Chicken Flow Away', 'Fried chicken wings served with bbq sauce', 'appetizer', 'small-bites', '../uploads/menu/appetizer/1748334639_small.avif', 0, 0),
(3, 'Sprinkle Rings', 'Breaded fried squid served with spicy clear sauce', 'appetizer', 'small-bites', '../uploads/menu/appetizer/1748334712_small.avif', 0, 0),
(4, 'Rolling Ball Vegetable & Chicken', 'Fried bean curd with chopped vegetable and chicken inside', 'appetizer', 'small-bites', '../uploads/menu/appetizer/1748334803_small.avif', 0, 0),
(5, 'Everything Here Tofu', 'Fried bean curd with chopped vegetable and chicken inside', 'appetizer', 'small-bites', '../uploads/menu/appetizer/1748334856_small.avif', 0, 0),
(6, 'Fried Cassava', 'Fried cassava served with spicy clear sauce', 'appetizer', 'small-bites', '../uploads/menu/appetizer/1748334901_small.avif', 0, 0),
(7, 'Fried/Steam Mantau', 'Fried mantau with egg, banana and cheese', 'appetizer', 'small-bites', '../uploads/menu/appetizer/1748334963_small.avif', 0, 0),
(8, 'Ceker Mercon', 'Steamed chicken leg served with spicy sauce', 'appetizer', 'small-bites', '../uploads/menu/appetizer/1748335016_small.avif', 0, 0),
(9, 'Tom Yam Soup', 'Traditional hot and spicy soup with seafood and mushroom', 'appetizer', 'soup-salad', '../uploads/menu/appetizer/1748335107_soup.avif', 0, 0),
(10, 'Tondano Mango Salad', 'Young Mango and lettuce head flushed with special Tondano sauce', 'appetizer', 'soup-salad', '../uploads/menu/appetizer/1748335163_soup.avif', 0, 0),
(11, 'Thai Beef Salad', 'Grilled beef and vegetable served with leaves parsley', 'appetizer', 'soup-salad', '../uploads/menu/appetizer/1748335210_soup.avif', 0, 0),
(12, 'Fruit Salad', 'Mix sliced fruits served with mayonnaise and tartar sauce', 'appetizer', 'soup-salad', '../uploads/menu/appetizer/1748335270_soup.avif', 0, 0),
(13, 'Singapura Fried Noodle', 'Stir noodle and seafood served with curry sauce', 'appetizer', 'noodles', '../uploads/menu/appetizer/1748335344_noodle.avif', 0, 1),
(14, 'Ifu Mie', 'Fried egg noodle topping with stir fried vegetable and seafood', 'appetizer', 'noodles', '../uploads/menu/appetizer/1748335402_noodle.avif', 1, 0),
(15, 'Padthai Noodle', 'Fried egg noodle topping with chicken in thai style', 'appetizer', 'noodles', '../uploads/menu/appetizer/1748335454_noodle.avif', 0, 0),
(16, 'Spaghetti Carbonara', 'Spaghetti noodle with sliced of beef cream sauce', 'appetizer', 'noodles', '../uploads/menu/appetizer/1748335502_noodle.avif', 0, 0),
(17, 'Muhammad Refa Fatur Rahman', 'zdgfchj', 'appetizer', 'small-bites', NULL, 0, 0);

-- --------------------------------------------------------

--
-- Struktur dari tabel `tbl_pre_wedding`
--

CREATE TABLE `tbl_pre_wedding` (
  `id` int(11) NOT NULL,
  `image` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tbl_pre_wedding`
--

INSERT INTO `tbl_pre_wedding` (`id`, `image`, `created_at`) VALUES
(1, '../uploads/rooms/1747814814_1.avif', '2025-05-21 08:06:54'),
(2, '../uploads/rooms/1747814836_2.avif', '2025-05-21 08:07:16'),
(3, '../uploads/rooms/1747814857_3.avif', '2025-05-21 08:07:37');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tbl_promotions`
--

CREATE TABLE `tbl_promotions` (
  `id` int(11) NOT NULL,
  `image` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tbl_promotions`
--

INSERT INTO `tbl_promotions` (`id`, `image`) VALUES
(1, '../uploads/promotions/1747641483_Cuplikan layar 2025-05-19 145059.png'),
(2, '../uploads/promotions/1747641818_Cuplikan layar 2025-05-19 150321.png'),
(3, '../uploads/promotions/1747641892_Cuplikan layar 2025-05-19 150358.png'),
(4, '../uploads/promotions/1747641911_Cuplikan layar 2025-05-19 150413.png'),
(5, '../uploads/promotions/1747641931_Cuplikan layar 2025-05-19 150426.png');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tbl_users`
--

CREATE TABLE `tbl_users` (
  `id` int(11) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `email` varchar(255) NOT NULL,
  `username` varchar(100) NOT NULL,
  `password` varchar(100) NOT NULL,
  `foto` varchar(100) NOT NULL,
  `reset_token` varchar(64) DEFAULT NULL,
  `token_expiry` datetime DEFAULT NULL,
  `otp` varchar(6) DEFAULT NULL,
  `otp_expiry` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tbl_users`
--

INSERT INTO `tbl_users` (`id`, `nama`, `email`, `username`, `password`, `foto`, `reset_token`, `token_expiry`, `otp`, `otp_expiry`) VALUES
(1, 'Muhammad Refa Fatur Rahman', 'refafatur97@gmail.com', 'admin', '$2y$10$ifqpOPWd4LSMUEN5OjmKxevEQyglqWcxmAAuV11oeQlsJm9LO9cQS', '1753965324_one piece wallpaper.jpeg', '3b609cf07a5b9b8e50d646ee1cfc6962397aaa6e67e8cf67809a1fdfbc69d10a', '2025-06-17 22:37:45', NULL, NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `tbl_vip_rooms`
--

CREATE TABLE `tbl_vip_rooms` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `image` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tbl_vip_rooms`
--

INSERT INTO `tbl_vip_rooms` (`id`, `name`, `description`, `image`, `created_at`) VALUES
(1, 'Matana', 'Use this space to tell people more about what you do or a featured service.', '../uploads/rooms/1747810806_matana.avif', '2025-05-21 07:00:06'),
(2, 'Poso', 'Use this space to tell people more about what you do or a featured service.', '../uploads/rooms/1747810840_poso.avif', '2025-05-21 07:00:40'),
(3, 'Bunaken', 'Use this space to tell people more about what you do or a featured service.', '../uploads/rooms/1747810881_bunaken.avif', '2025-05-21 07:01:21'),
(4, 'Towuti', 'Use this space to tell people more about what you do or a featured service.', '../uploads/rooms/1747810917_towuti.avif', '2025-05-21 07:01:57'),
(5, 'Maninjau', 'Use this space to tell people more about what you do or a featured service.', '../uploads/rooms/1747810953_maninjau.avif', '2025-05-21 07:02:33'),
(6, 'Toba', 'Use this space to tell people more about what you do or a featured service.', '../uploads/rooms/1747810980_toba.avif', '2025-05-21 07:03:00'),
(7, 'Batur (Function Room)', 'Use this space to tell people more about what you do or a featured service.', '../uploads/rooms/1747811021_batur.avif', '2025-05-21 07:03:41');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tbl_wedding`
--

CREATE TABLE `tbl_wedding` (
  `id` int(11) NOT NULL,
  `type` enum('Wedding','Pre-Wedding') NOT NULL,
  `foto` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tbl_wedding`
--

INSERT INTO `tbl_wedding` (`id`, `type`, `foto`, `created_at`) VALUES
(1, 'Wedding', '../uploads/rooms/1747888727_1a.avif', '2025-05-22 04:38:47'),
(2, 'Wedding', '../uploads/rooms/1747888738_2.avif', '2025-05-22 04:38:58'),
(3, 'Wedding', '../uploads/rooms/1747888750_3.avif', '2025-05-22 04:39:10'),
(5, 'Pre-Wedding', '../uploads/rooms/1753686934_1.avif', '2025-07-28 07:15:34'),
(6, 'Pre-Wedding', '../uploads/rooms/1753686959_2.avif', '2025-07-28 07:15:59'),
(7, 'Pre-Wedding', '../uploads/rooms/1753686972_3.avif', '2025-07-28 07:16:12');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `bookings`
--
ALTER TABLE `bookings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `booking_code` (`booking_code`);

--
-- Indeks untuk tabel `tbl_courses`
--
ALTER TABLE `tbl_courses`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `tbl_drivings`
--
ALTER TABLE `tbl_drivings`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `tbl_events`
--
ALTER TABLE `tbl_events`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `tbl_food`
--
ALTER TABLE `tbl_food`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `tbl_lockers`
--
ALTER TABLE `tbl_lockers`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `tbl_meet_gathering`
--
ALTER TABLE `tbl_meet_gathering`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `tbl_menu`
--
ALTER TABLE `tbl_menu`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `tbl_pre_wedding`
--
ALTER TABLE `tbl_pre_wedding`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `tbl_promotions`
--
ALTER TABLE `tbl_promotions`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `tbl_users`
--
ALTER TABLE `tbl_users`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `tbl_vip_rooms`
--
ALTER TABLE `tbl_vip_rooms`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `tbl_wedding`
--
ALTER TABLE `tbl_wedding`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `bookings`
--
ALTER TABLE `bookings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=104;

--
-- AUTO_INCREMENT untuk tabel `tbl_courses`
--
ALTER TABLE `tbl_courses`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT untuk tabel `tbl_drivings`
--
ALTER TABLE `tbl_drivings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT untuk tabel `tbl_events`
--
ALTER TABLE `tbl_events`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT untuk tabel `tbl_food`
--
ALTER TABLE `tbl_food`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT untuk tabel `tbl_lockers`
--
ALTER TABLE `tbl_lockers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT untuk tabel `tbl_meet_gathering`
--
ALTER TABLE `tbl_meet_gathering`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT untuk tabel `tbl_menu`
--
ALTER TABLE `tbl_menu`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT untuk tabel `tbl_pre_wedding`
--
ALTER TABLE `tbl_pre_wedding`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT untuk tabel `tbl_promotions`
--
ALTER TABLE `tbl_promotions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT untuk tabel `tbl_users`
--
ALTER TABLE `tbl_users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT untuk tabel `tbl_vip_rooms`
--
ALTER TABLE `tbl_vip_rooms`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT untuk tabel `tbl_wedding`
--
ALTER TABLE `tbl_wedding`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
