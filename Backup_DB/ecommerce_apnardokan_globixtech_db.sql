-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Aug 16, 2026 at 06:23 PM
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
-- Database: `ecommerce_blunel_globixtech_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `brands`
--

CREATE TABLE `brands` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `status` int(11) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `brands`
--

INSERT INTO `brands` (`id`, `name`, `image`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Blunel', NULL, 1, '2026-08-07 03:49:20', '2026-08-07 03:49:20');

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `parent_id` bigint(20) UNSIGNED DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `status` int(11) NOT NULL DEFAULT 1,
  `description` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `parent_id`, `name`, `status`, `description`, `image`, `created_at`, `updated_at`) VALUES
(1, NULL, 'Salwar Kameez', 1, 'Designer, Embroidered & Printed Salwar Suits', 'https://images.unsplash.com/photo-1583391733956-3750e0ff4e8b?auto=format&fit=crop&w=600&q=80', '2026-08-07 03:49:20', '2026-08-07 10:52:03'),
(2, NULL, 'Saree', 1, 'Georgette, Katan, Silk & Traditional Sarees', 'https://images.unsplash.com/photo-1610030469983-98e550d6193c?auto=format&fit=crop&w=600&q=80', '2026-08-07 03:49:20', '2026-08-07 10:52:03'),
(3, NULL, 'Women\'s Fashion', 1, 'Gowns, Co-Ord Sets & Designer Wear', 'https://images.unsplash.com/photo-1617627143750-d86bc21e42bb?auto=format&fit=crop&w=600&q=80', '2026-08-07 03:49:20', '2026-08-07 10:52:03'),
(4, NULL, 'Modest Fashion', 1, 'Dubai Abayas, Kaftans & Premium Hijabs', 'https://images.unsplash.com/photo-1567401893414-76b7b1e5a7a5?auto=format&fit=crop&w=600&q=80', '2026-08-07 03:49:20', '2026-08-07 10:52:03'),
(5, NULL, 'Jewelry & Accessories', 1, 'Kundan Sets, Diamond Cut Earrings & Bangles', 'https://images.unsplash.com/photo-1535632066927-ab7c9ab60908?auto=format&fit=crop&w=600&q=80', '2026-08-07 03:49:20', '2026-08-07 10:52:03'),
(6, NULL, 'Kurti & Tops', 1, 'Trendy Kurtis & Everyday Tops', 'https://images.unsplash.com/photo-1583391733956-3750e0ff4e8b?auto=format&fit=crop&w=600&q=80', '2026-08-07 03:49:20', '2026-08-07 10:52:03'),
(7, NULL, 'Unstitched Suits', 1, '3-Piece & 4-Piece Unstitched Collection', 'https://images.unsplash.com/photo-1617627143750-d86bc21e42bb?auto=format&fit=crop&w=600&q=80', '2026-08-07 03:49:20', '2026-08-07 10:52:03'),
(8, NULL, 'Test Category 2', 1, 'Test Description 2', NULL, '2026-08-07 13:00:42', '2026-08-07 13:00:42'),
(10, NULL, 'AA', 1, 'A', '/storage/uploads/categories/J9PpsCKzOJDyjmxKxroXASfWGvnSoTekMEcDfxTz.webp', '2026-08-07 13:03:56', '2026-08-07 13:06:12'),
(12, NULL, 'Uncategorized', 1, 'Default fallback category for general and reassigned items', 'https://images.unsplash.com/photo-1583391733956-3750e0ff4e8b?auto=format&fit=crop&w=600&q=80', '2026-08-15 14:58:38', '2026-08-15 14:58:38');

-- --------------------------------------------------------

--
-- Table structure for table `checkouts`
--

CREATE TABLE `checkouts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `session_id` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `first_name` varchar(255) DEFAULT NULL,
  `last_name` varchar(255) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `city` varchar(255) DEFAULT NULL,
  `state` varchar(255) DEFAULT NULL,
  `zip_code` varchar(255) DEFAULT NULL,
  `country` varchar(255) DEFAULT NULL,
  `cart_items` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`cart_items`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `checkouts`
--

INSERT INTO `checkouts` (`id`, `user_id`, `session_id`, `email`, `phone`, `first_name`, `last_name`, `address`, `city`, `state`, `zip_code`, `country`, `cart_items`, `created_at`, `updated_at`) VALUES
(3, 14, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '[]', '2026-08-09 08:11:44', '2026-08-15 14:11:13'),
(4, 15, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '[]', '2026-08-11 03:04:38', '2026-08-11 03:04:38'),
(5, 12, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '[{\"cartItemId\":\"34-default-default\",\"productId\":\"34\",\"title\":\"AA\",\"price\":189027,\"originalPrice\":242342,\"image\":\"http:\\/\\/127.0.0.1:8000\\/storage\\/uploads\\/products\\/p82opC0DTDksW3ULNTJyviXBgGaWCE6QepIkisyK.webp\",\"quantity\":1}]', '2026-08-12 08:31:51', '2026-08-16 05:54:46'),
(6, 16, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '[]', '2026-08-14 03:34:15', '2026-08-15 09:03:42'),
(7, 17, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '[]', '2026-08-15 09:14:58', '2026-08-15 09:14:58');

-- --------------------------------------------------------

--
-- Table structure for table `coupons`
--

CREATE TABLE `coupons` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `code` varchar(50) NOT NULL,
  `description` text DEFAULT NULL,
  `discount_type` enum('percentage','fixed') NOT NULL,
  `discount_value` decimal(10,2) NOT NULL,
  `min_purchase_amount` decimal(10,2) NOT NULL DEFAULT 0.00,
  `max_discount_amount` decimal(10,2) DEFAULT NULL,
  `valid_from` date DEFAULT NULL,
  `valid_to` date DEFAULT NULL,
  `usage_limit` int(11) NOT NULL DEFAULT 0,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `visibility` enum('public','private','activity') NOT NULL DEFAULT 'public',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `assigned_user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `activity_type` varchar(255) DEFAULT NULL,
  `activity_threshold` int(11) NOT NULL DEFAULT 1,
  `activity_description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `coupons`
--

INSERT INTO `coupons` (`id`, `code`, `description`, `discount_type`, `discount_value`, `min_purchase_amount`, `max_discount_amount`, `valid_from`, `valid_to`, `usage_limit`, `status`, `visibility`, `created_at`, `updated_at`, `assigned_user_id`, `activity_type`, `activity_threshold`, `activity_description`) VALUES
(1, 'BLUNEL-BAINO32', NULL, 'percentage', 11.00, 111.00, NULL, NULL, NULL, 11, 'active', 'public', '2026-08-09 00:00:14', '2026-08-13 08:43:19', NULL, NULL, 1, NULL),
(2, 'SAVE-00GUA', NULL, 'percentage', 23.00, 111.00, NULL, NULL, NULL, 100, 'active', 'public', '2026-08-09 00:11:49', '2026-08-09 09:18:58', NULL, NULL, 1, NULL),
(3, 'BLUNEL10', NULL, 'percentage', 10.00, 0.00, NULL, NULL, NULL, 9999, 'active', 'public', '2026-08-09 08:12:45', '2026-08-09 08:12:45', NULL, NULL, 1, NULL),
(4, 'AAAAAAAAAAA', 'ddsfs', 'fixed', 222.00, 1111.00, NULL, NULL, NULL, 2, 'active', 'public', '2026-08-16 05:43:19', '2026-08-16 05:43:19', NULL, NULL, 1, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `coupon_usages`
--

CREATE TABLE `coupon_usages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `coupon_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `used_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `coupon_usages`
--

INSERT INTO `coupon_usages` (`id`, `coupon_id`, `user_id`, `order_id`, `used_at`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 2, 14, 18, '2026-08-09 10:24:43', '2026-08-09 10:24:43', '2026-08-09 10:24:43', NULL),
(2, 2, 14, 19, '2026-08-09 10:42:03', '2026-08-09 10:42:03', '2026-08-09 10:42:03', NULL),
(3, 1, 14, 20, '2026-08-13 08:43:25', '2026-08-13 08:43:25', '2026-08-13 08:43:25', NULL),
(4, 1, 14, 21, '2026-08-13 09:05:54', '2026-08-13 09:05:54', '2026-08-13 09:05:54', NULL),
(5, 1, 14, 29, '2026-08-13 11:30:12', '2026-08-13 11:30:12', '2026-08-13 11:30:12', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `discounts`
--

CREATE TABLE `discounts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `product_id` bigint(20) UNSIGNED DEFAULT NULL,
  `category_id` bigint(20) UNSIGNED DEFAULT NULL,
  `discount_type` enum('percentage','fixed') NOT NULL,
  `discount_value` decimal(10,2) NOT NULL,
  `valid_from` date NOT NULL,
  `valid_to` date NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `discounts`
--

INSERT INTO `discounts` (`id`, `title`, `product_id`, `category_id`, `discount_type`, `discount_value`, `valid_from`, `valid_to`, `created_at`, `updated_at`) VALUES
(3, 'wdwd', 34, NULL, 'percentage', 11.00, '2026-08-09', '2026-08-29', '2026-08-09 07:45:35', '2026-08-14 03:54:27'),
(4, 'wdwd', 26, NULL, 'percentage', 33.00, '2026-08-09', '2026-08-29', '2026-08-09 07:45:36', '2026-08-09 07:45:36'),
(5, 'wdwd', 28, NULL, 'percentage', 33.00, '2026-08-09', '2026-08-29', '2026-08-09 07:45:36', '2026-08-09 07:45:36'),
(6, 'wdwd', 30, NULL, 'percentage', 33.00, '2026-08-09', '2026-08-29', '2026-08-09 07:45:36', '2026-08-09 07:45:36'),
(7, 'aaaa', 37, NULL, 'percentage', 44.00, '2026-08-16', '2026-11-30', '2026-08-16 05:44:28', '2026-08-16 05:45:15');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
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
-- Table structure for table `inventory_logs`
--

CREATE TABLE `inventory_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `variant_id` bigint(20) UNSIGNED DEFAULT NULL,
  `change_type` enum('in','out') NOT NULL,
  `quantity_changed` int(11) NOT NULL,
  `note` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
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
-- Table structure for table `job_batches`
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
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2025_10_04_095633_create_personal_access_tokens_table', 1),
(5, '2025_10_04_104815_add_role_to_users_table', 1),
(6, '2025_10_04_130511_create_brands_table', 1),
(7, '2025_10_05_120444_create_categories_table', 1),
(8, '2025_10_05_134913_create_sizes_table', 1),
(9, '2025_10_06_010808_create_shippings_table', 1),
(10, '2025_10_06_021259_create_products_table', 1),
(11, '2025_10_06_043128_create_product_images_table', 1),
(12, '2025_10_06_103138_create_coupons_table', 1),
(13, '2025_10_06_130916_create_orders_table', 1),
(14, '2025_10_08_080120_create_product_variants_table', 1),
(15, '2025_10_08_090130_create_wishlists_table', 1),
(16, '2025_10_09_042242_create_order_items_table', 1),
(17, '2025_10_09_052116_create_reviews_table', 1),
(18, '2025_10_09_061456_create_inventory_logs_table', 1),
(19, '2025_10_09_072251_create_discounts_table', 1),
(20, '2025_10_09_083520_create_notifications_table', 1),
(21, '2025_10_09_085528_create_shipping_methods_table', 1),
(22, '2025_10_09_104434_create_coupon_usages_table', 1),
(23, '2025_10_09_111940_create_order_shippings_table', 1),
(24, '2025_10_09_120216_create_transactions_table', 1),
(25, '2025_10_09_153109_create_payments_table', 1),
(26, '2026_07_23_102842_add_visibility_and_assigned_user_id_to_coupons_table', 1),
(27, '2026_07_23_103139_add_activity_fields_to_coupons_table', 1),
(28, '2026_07_23_104517_add_order_code_to_orders_table', 1),
(29, '2026_07_23_105237_update_order_status_enum_to_processing', 1),
(30, '2026_07_30_053511_create_checkouts_table', 1),
(31, '2026_07_30_140141_add_image_to_categories_table', 1),
(32, '2026_08_01_062300_add_parent_id_to_categories_table', 1),
(33, '2026_08_01_141830_add_image_to_brands_table', 1),
(34, '2026_08_01_144120_add_image_to_product_variants_table', 1),
(35, '2026_08_02_044101_change_weight_precision_in_products_table', 1),
(36, '2026_08_02_210000_create_product_chats_table', 1),
(37, '2026_08_08_000001_add_phone_and_address_to_users_table', 2),
(38, '2026_08_09_000001_add_title_to_discounts_table', 3),
(39, '2026_08_09_000002_add_is_featured_to_products_table', 4),
(40, '2026_08_13_212900_update_payments_and_transactions_status_enum', 5);

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `message` text NOT NULL,
  `status` enum('unread','read') NOT NULL DEFAULT 'unread',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_code` varchar(10) DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `total_amount` decimal(10,2) NOT NULL DEFAULT 0.00,
  `discount_amount` decimal(10,2) NOT NULL DEFAULT 0.00,
  `shipping_fee` decimal(10,2) NOT NULL DEFAULT 0.00,
  `final_amount` decimal(10,2) NOT NULL DEFAULT 0.00,
  `status` enum('pending','processing','shipped','delivered','cancelled') NOT NULL DEFAULT 'pending',
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `order_code`, `user_id`, `total_amount`, `discount_amount`, `shipping_fee`, `final_amount`, `status`, `deleted_at`, `created_at`, `updated_at`) VALUES
(12, 'B92LWL4E', 12, 3100.00, 0.00, 60.00, 3160.00, 'pending', NULL, '2026-08-09 08:08:53', '2026-08-09 08:08:53'),
(13, 'QJYPHL98', 13, 1850.00, 0.00, 60.00, 1910.00, 'pending', NULL, '2026-08-09 08:08:53', '2026-08-09 08:08:53'),
(14, '8VG9GCHY', 13, 1550.00, 0.00, 60.00, 1610.00, 'pending', NULL, '2026-08-09 08:08:53', '2026-08-09 08:08:53'),
(15, 'SJLMVNHR', 13, 6800.00, 0.00, 60.00, 6860.00, 'pending', NULL, '2026-08-09 08:08:53', '2026-08-09 08:08:53'),
(16, 'U2ADIBPS', 12, 5200.00, 0.00, 60.00, 5260.00, 'pending', NULL, '2026-08-09 08:08:53', '2026-08-09 08:08:53'),
(17, 'SQKL8GBT', 14, 436732.37, 130428.63, 80.00, 436732.37, 'pending', NULL, '2026-08-09 10:07:08', '2026-08-09 10:07:08'),
(18, '4FTI7DM3', 14, 1602.29, 454.71, 80.00, 1602.29, 'pending', NULL, '2026-08-09 10:24:43', '2026-08-09 10:24:43'),
(19, '7L49J0EH', 14, 777.62, 208.38, 80.00, 777.62, 'delivered', NULL, '2026-08-09 10:42:03', '2026-08-09 10:52:25'),
(20, 'CAVUCBTD', 14, 8877.65, 1087.35, 80.00, 8877.65, 'delivered', NULL, '2026-08-13 08:43:25', '2026-08-13 08:55:19'),
(21, 'DB73HRX6', 14, 29005.00, 3575.00, 80.00, 29005.00, 'cancelled', NULL, '2026-08-13 09:05:54', '2026-08-13 09:45:06'),
(22, 'OSYVHL47', 14, 15896.00, 0.00, 80.00, 15896.00, 'cancelled', NULL, '2026-08-13 09:07:48', '2026-08-13 09:45:02'),
(23, '1ABAF0QT', 14, 382.00, 0.00, 80.00, 382.00, 'cancelled', NULL, '2026-08-13 09:24:09', '2026-08-13 09:44:58'),
(24, '7NQED4GH', 14, 382.00, 0.00, 80.00, 382.00, 'cancelled', NULL, '2026-08-13 09:24:21', '2026-08-13 09:44:54'),
(25, 'CBB15MLQ', 14, 382.00, 0.00, 80.00, 382.00, 'cancelled', NULL, '2026-08-13 09:27:34', '2026-08-13 09:31:07'),
(26, 'O5NBYONR', 14, 3330.00, 0.00, 80.00, 3330.00, 'pending', NULL, '2026-08-13 09:45:37', '2026-08-13 09:45:37'),
(27, 'WUTIGN94', 14, 3330.00, 0.00, 80.00, 3330.00, 'cancelled', NULL, '2026-08-13 10:04:10', '2026-08-15 12:34:32'),
(28, 'Z8X6DQBG', 14, 2057.00, 0.00, 80.00, 2057.00, 'delivered', NULL, '2026-08-13 10:04:21', '2026-08-15 09:29:20'),
(29, 'R43JX478', 14, 1009484.18, 124757.82, 80.00, 1009484.18, 'cancelled', NULL, '2026-08-13 11:30:12', '2026-08-13 11:57:07'),
(30, '6VT1KGHB', 14, 189107.00, 0.00, 80.00, 189107.00, 'delivered', NULL, '2026-08-13 11:50:48', '2026-08-13 11:57:00'),
(31, '9NJ66P6K', 14, 189107.00, 0.00, 80.00, 189107.00, 'delivered', NULL, '2026-08-13 11:55:50', '2026-08-13 11:56:58'),
(32, 'JUFP6I7O', 14, 189107.00, 0.00, 80.00, 189107.00, 'delivered', NULL, '2026-08-13 11:56:26', '2026-08-13 11:56:56'),
(33, 'D8OIGV5M', 16, 26080.00, 0.00, 80.00, 26080.00, 'pending', NULL, '2026-08-14 03:57:56', '2026-08-14 03:57:56'),
(34, 'MJ7XZHN8', 16, 2588288.00, 0.00, 80.00, 2588288.00, 'cancelled', NULL, '2026-08-14 04:20:31', '2026-08-14 04:21:02'),
(35, 'CXMKRJU8', 16, 215764.00, 0.00, 80.00, 215764.00, 'delivered', NULL, '2026-08-14 04:21:20', '2026-08-14 04:21:51'),
(36, '2ZLXB9SX', 16, 2127.00, 0.00, 150.00, 2127.00, 'pending', NULL, '2026-08-15 09:03:42', '2026-08-15 09:03:42'),
(37, '2UKN0A62', 14, 3080.00, 0.00, 80.00, 3080.00, 'pending', NULL, '2026-08-15 14:11:13', '2026-08-15 14:11:13');

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `variant_id` bigint(20) UNSIGNED DEFAULT NULL,
  `quantity` int(11) NOT NULL,
  `price_at_purchase` decimal(10,2) NOT NULL,
  `discount_applied` decimal(10,2) NOT NULL DEFAULT 0.00,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`id`, `order_id`, `product_id`, `variant_id`, `quantity`, `price_at_purchase`, `discount_applied`, `created_at`, `updated_at`, `deleted_at`) VALUES
(9, 12, 25, NULL, 1, 3100.00, 0.00, '2026-08-09 08:08:53', '2026-08-09 08:08:53', NULL),
(10, 13, 29, NULL, 1, 1850.00, 0.00, '2026-08-09 08:08:53', '2026-08-09 08:08:53', NULL),
(11, 14, 18, NULL, 1, 1550.00, 0.00, '2026-08-09 08:08:53', '2026-08-09 08:08:53', NULL),
(12, 15, 3, NULL, 1, 6800.00, 0.00, '2026-08-09 08:08:53', '2026-08-09 08:08:53', NULL),
(13, 16, 14, NULL, 1, 5200.00, 0.00, '2026-08-09 08:08:53', '2026-08-09 08:08:53', NULL),
(14, 17, 34, NULL, 2, 189027.00, 0.00, '2026-08-09 10:07:08', '2026-08-09 10:07:08', NULL),
(15, 17, 34, NULL, 1, 189027.00, 0.00, '2026-08-09 10:07:08', '2026-08-09 10:07:08', NULL),
(16, 18, 26, NULL, 1, 1977.00, 0.00, '2026-08-09 10:24:43', '2026-08-09 10:24:43', NULL),
(17, 19, 28, NULL, 3, 302.00, 0.00, '2026-08-09 10:42:03', '2026-08-09 10:42:03', NULL),
(18, 20, 26, NULL, 5, 1977.00, 0.00, '2026-08-13 08:43:25', '2026-08-13 08:43:25', NULL),
(19, 21, 17, NULL, 10, 3250.00, 0.00, '2026-08-13 09:05:54', '2026-08-13 09:05:54', NULL),
(20, 22, 26, NULL, 8, 1977.00, 0.00, '2026-08-13 09:07:48', '2026-08-13 09:07:48', NULL),
(21, 23, 28, NULL, 1, 302.00, 0.00, '2026-08-13 09:24:09', '2026-08-13 09:24:09', NULL),
(22, 24, 28, NULL, 1, 302.00, 0.00, '2026-08-13 09:24:21', '2026-08-13 09:24:21', NULL),
(23, 25, 28, NULL, 1, 302.00, 0.00, '2026-08-13 09:27:34', '2026-08-13 09:27:34', NULL),
(24, 26, 17, NULL, 1, 3250.00, 0.00, '2026-08-13 09:45:37', '2026-08-13 09:45:37', NULL),
(25, 27, 17, NULL, 1, 3250.00, 0.00, '2026-08-13 10:04:10', '2026-08-13 10:04:10', NULL),
(26, 28, 26, NULL, 1, 1977.00, 0.00, '2026-08-13 10:04:21', '2026-08-13 10:04:21', NULL),
(27, 29, 34, NULL, 6, 189027.00, 0.00, '2026-08-13 11:30:12', '2026-08-13 11:30:12', NULL),
(28, 30, 34, NULL, 1, 189027.00, 0.00, '2026-08-13 11:50:48', '2026-08-13 11:50:48', NULL),
(29, 31, 34, NULL, 1, 189027.00, 0.00, '2026-08-13 11:55:50', '2026-08-13 11:55:50', NULL),
(30, 32, 34, NULL, 1, 189027.00, 0.00, '2026-08-13 11:56:26', '2026-08-13 11:56:26', NULL),
(31, 33, 17, NULL, 8, 3250.00, 0.00, '2026-08-14 03:57:56', '2026-08-14 03:57:56', NULL),
(32, 34, 34, NULL, 12, 215684.00, 0.00, '2026-08-14 04:20:31', '2026-08-14 04:20:31', NULL),
(33, 35, 34, NULL, 1, 215684.00, 0.00, '2026-08-14 04:21:20', '2026-08-14 04:21:20', NULL),
(34, 36, 26, NULL, 1, 1977.00, 0.00, '2026-08-15 09:03:42', '2026-08-15 09:03:42', NULL),
(35, 37, 37, NULL, 3, 1000.00, 0.00, '2026-08-15 14:11:13', '2026-08-15 14:11:13', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `order_shippings`
--

CREATE TABLE `order_shippings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `shipping_method_id` bigint(20) UNSIGNED NOT NULL,
  `address` text NOT NULL,
  `tracking_number` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `order_shippings`
--

INSERT INTO `order_shippings` (`id`, `order_id`, `shipping_method_id`, `address`, `tracking_number`, `created_at`, `updated_at`, `deleted_at`) VALUES
(10, 12, 1, '99 Uttara Sector 3, Sonargaon Janapath, Dhaka 1230', 'TRK-B87E0A8D', '2026-08-09 08:08:53', '2026-08-09 08:08:53', NULL),
(11, 13, 1, '12 Gulshan Avenue, Suite 402, Dhaka 1212', 'TRK-D50BEFCB', '2026-08-09 08:08:53', '2026-08-09 08:08:53', NULL),
(12, 14, 1, '45 Banani Road 11, Block C, Dhaka 1213', 'TRK-53FD653D', '2026-08-09 08:08:53', '2026-08-09 08:08:53', NULL),
(13, 15, 1, '99 Uttara Sector 3, Sonargaon Janapath, Dhaka 1230', 'TRK-FD631E88', '2026-08-09 08:08:53', '2026-08-09 08:08:53', NULL),
(14, 16, 1, '45 Banani Road 11, Block C, Dhaka 1213', 'TRK-ABF22E32', '2026-08-09 08:08:53', '2026-08-09 08:08:53', NULL),
(15, 17, 1, 'sdvsvvverdv', NULL, '2026-08-09 10:07:08', '2026-08-09 10:07:08', NULL),
(16, 18, 1, 'AAAAAAAAA', NULL, '2026-08-09 10:24:43', '2026-08-09 10:24:43', NULL),
(17, 19, 1, 'AAAAAAAAA', NULL, '2026-08-09 10:42:03', '2026-08-09 10:42:03', NULL),
(18, 20, 1, 'AAAAAAAAA', NULL, '2026-08-13 08:43:25', '2026-08-13 08:43:25', NULL),
(19, 21, 1, 'AAAAAAAAA', NULL, '2026-08-13 09:05:54', '2026-08-13 09:05:54', NULL),
(20, 22, 1, 'AAAAAAAAA', NULL, '2026-08-13 09:07:48', '2026-08-13 09:07:48', NULL),
(21, 23, 1, 'AAAAAAAAA', NULL, '2026-08-13 09:24:09', '2026-08-13 09:24:09', NULL),
(22, 24, 1, 'AAAAAAAAA', NULL, '2026-08-13 09:24:21', '2026-08-13 09:24:21', NULL),
(23, 25, 1, 'AAAAAAAAA', NULL, '2026-08-13 09:27:34', '2026-08-13 09:27:34', NULL),
(24, 26, 1, 'AAAAAAAAA', NULL, '2026-08-13 09:45:37', '2026-08-13 09:45:37', NULL),
(25, 27, 1, 'AAAAAAAAA', NULL, '2026-08-13 10:04:10', '2026-08-13 10:04:10', NULL),
(26, 28, 1, 'AAAAAAAAA', NULL, '2026-08-13 10:04:21', '2026-08-13 10:04:21', NULL),
(27, 29, 1, 'AAAAAAAAA', NULL, '2026-08-13 11:30:12', '2026-08-13 11:30:12', NULL),
(28, 30, 1, 'AAAAAAAAA', NULL, '2026-08-13 11:50:48', '2026-08-13 11:50:48', NULL),
(29, 31, 1, 'AAAAAAAAA', NULL, '2026-08-13 11:55:50', '2026-08-13 11:55:50', NULL),
(30, 32, 1, 'AAAAAAAAA', NULL, '2026-08-13 11:56:26', '2026-08-13 11:56:26', NULL),
(31, 33, 1, 'BBBBBBBB', NULL, '2026-08-14 03:57:56', '2026-08-14 03:57:56', NULL),
(32, 34, 1, 'BBB', NULL, '2026-08-14 04:20:31', '2026-08-14 04:20:31', NULL),
(33, 35, 1, 'BBBBBB', NULL, '2026-08-14 04:21:20', '2026-08-14 04:21:20', NULL),
(34, 36, 1, 'BABBBBBAB', NULL, '2026-08-15 09:03:42', '2026-08-15 09:03:42', NULL),
(35, 37, 1, 'AAAAAAAAA', NULL, '2026-08-15 14:11:13', '2026-08-15 14:11:13', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `payment_method` enum('card','mobile_banking','COD') NOT NULL,
  `transaction_id` varchar(150) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `status` enum('pending','success','failed','cancelled') NOT NULL DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `payments`
--

INSERT INTO `payments` (`id`, `order_id`, `payment_method`, `transaction_id`, `amount`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 12, 'COD', 'PAY-70BF2404', 3160.00, 'pending', '2026-08-09 08:08:53', '2026-08-09 08:08:53', NULL),
(2, 13, 'COD', 'PAY-352CC494', 1910.00, 'pending', '2026-08-09 08:08:53', '2026-08-09 08:08:53', NULL),
(3, 14, 'COD', 'PAY-7AC3E477', 1610.00, 'pending', '2026-08-09 08:08:53', '2026-08-09 08:08:53', NULL),
(4, 15, 'COD', 'PAY-B0F6D9FA', 6860.00, 'pending', '2026-08-09 08:08:53', '2026-08-09 08:08:53', NULL),
(5, 16, 'COD', 'PAY-3F9198D0', 5260.00, 'pending', '2026-08-09 08:08:53', '2026-08-09 08:08:53', NULL),
(6, 20, 'COD', 'TRX-84D79D87', 8877.65, 'success', '2026-08-13 08:43:25', '2026-08-13 08:43:25', NULL),
(7, 21, 'COD', 'TRX-F98D5D6E', 29005.00, 'cancelled', '2026-08-13 09:05:54', '2026-08-13 09:45:06', NULL),
(8, 22, 'COD', 'TRX-6E970D22', 15896.00, 'cancelled', '2026-08-13 09:07:48', '2026-08-13 09:45:02', NULL),
(9, 23, 'COD', 'TRX-515AAAC0', 382.00, 'cancelled', '2026-08-13 09:24:09', '2026-08-13 09:44:58', NULL),
(10, 24, 'COD', 'TRX-4B90D0D7', 382.00, 'cancelled', '2026-08-13 09:24:21', '2026-08-13 09:44:54', NULL),
(11, 25, 'COD', 'TRX-6B0C572C', 382.00, 'cancelled', '2026-08-13 09:27:34', '2026-08-13 09:31:07', NULL),
(12, 26, 'COD', 'TRX-7CD0925C', 3330.00, 'success', '2026-08-13 09:45:37', '2026-08-13 09:45:37', NULL),
(13, 27, 'COD', 'TRX-4EF313BC', 3330.00, 'cancelled', '2026-08-13 10:04:10', '2026-08-15 12:34:32', NULL),
(14, 28, 'COD', 'TRX-EFA05FF3', 2057.00, 'success', '2026-08-13 10:04:21', '2026-08-13 10:04:21', NULL),
(15, 29, 'COD', 'TRX-911DADB7', 1009484.18, 'cancelled', '2026-08-13 11:30:12', '2026-08-13 11:57:07', NULL),
(16, 30, 'COD', 'TRX-CD32A7B5', 189107.00, 'success', '2026-08-13 11:50:48', '2026-08-13 11:50:48', NULL),
(17, 31, 'COD', 'TRX-CC5DB01D', 189107.00, 'success', '2026-08-13 11:55:50', '2026-08-13 11:55:50', NULL),
(18, 32, 'COD', 'TRX-111CEC86', 189107.00, 'success', '2026-08-13 11:56:26', '2026-08-13 11:56:26', NULL),
(19, 33, 'COD', 'TRX-2EAF3848', 26080.00, 'success', '2026-08-14 03:57:56', '2026-08-14 03:57:56', NULL),
(20, 34, 'COD', 'TRX-DD99F11F', 2588288.00, 'cancelled', '2026-08-14 04:20:31', '2026-08-14 04:21:02', NULL),
(21, 35, 'COD', 'TRX-4393B109', 215764.00, 'success', '2026-08-14 04:21:20', '2026-08-14 04:21:20', NULL),
(22, 36, 'COD', 'TRX-E89C90C7', 2127.00, 'success', '2026-08-15 09:03:42', '2026-08-15 09:03:42', NULL),
(23, 37, 'COD', 'TRX-273206CB', 3080.00, 'success', '2026-08-15 14:11:13', '2026-08-15 14:11:13', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` text NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `personal_access_tokens`
--

INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES
(1, 'App\\Models\\User', 8, 'token', '9d8150b16fb13102efa3576f467d851e33d69311727f3a15fe323f4f62833cb2', '[\"*\"]', NULL, NULL, '2026-08-07 13:42:58', '2026-08-07 13:42:58'),
(2, 'App\\Models\\User', 7, 'token', 'af6b8c8d991fddd2e8808c88141ce74eac1da0944c3be2076751650e8bb9325b', '[\"*\"]', NULL, NULL, '2026-08-07 13:43:42', '2026-08-07 13:43:42'),
(3, 'App\\Models\\User', 8, 'token', '2988696e18f4871582da7d028a56c64790531d63345521e9421ac5d92f75a31f', '[\"*\"]', NULL, NULL, '2026-08-07 13:44:57', '2026-08-07 13:44:57'),
(4, 'App\\Models\\User', 9, 'token', 'b6c5cd3e684079781547ac2783c4feb0ccbc33976752fc8ca00de9d0a32f733b', '[\"*\"]', NULL, NULL, '2026-08-07 13:48:27', '2026-08-07 13:48:27'),
(5, 'App\\Models\\User', 9, 'token', '118dc3c61d39cdbab1e247ac803e04679646766c4a3525969664c30410cf5d85', '[\"*\"]', '2026-08-08 00:02:23', NULL, '2026-08-07 15:00:19', '2026-08-08 00:02:23'),
(6, 'App\\Models\\User', 10, 'token', '80c0f92caa4a9fa2f58a2c6ec1e0f5bc4d29e6af648b73423475d058e1e56bf9', '[\"*\"]', NULL, NULL, '2026-08-08 00:04:39', '2026-08-08 00:04:39'),
(7, 'App\\Models\\User', 10, 'token', '73cabb007d0319a050815e8f63bfc777c9220f05600679b8758a350e2c96c63b', '[\"*\"]', NULL, NULL, '2026-08-08 00:17:53', '2026-08-08 00:17:53'),
(8, 'App\\Models\\User', 10, 'token', 'dd44935d706ffc7396ad213993290a2108c58cbb594d6912983a93fefdb620d5', '[\"*\"]', NULL, NULL, '2026-08-08 00:18:21', '2026-08-08 00:18:21'),
(9, 'App\\Models\\User', 11, 'token', 'b6640a1955d6536d1927950241fbcfb9a43df164fcbe76bd087c2b666f480639', '[\"*\"]', NULL, NULL, '2026-08-08 00:18:53', '2026-08-08 00:18:53'),
(10, 'App\\Models\\User', 10, 'token', '13c4aade6769f4f74b52f0877cbd2bdbb2257d5e13d7c17cc35789050407ce43', '[\"*\"]', NULL, NULL, '2026-08-08 00:19:36', '2026-08-08 00:19:36'),
(11, 'App\\Models\\User', 11, 'token', '67201a8b30fa6a2d67df1219ade2ec52c95011bc3f1ca3cfd7c20eb1a193e4e1', '[\"*\"]', NULL, NULL, '2026-08-08 00:20:02', '2026-08-08 00:20:02'),
(12, 'App\\Models\\User', 10, 'token', 'a30092c0c3952b9f61d9820cbe553b8dc50e5ea306ca6993c0c17080b5f260d5', '[\"*\"]', NULL, NULL, '2026-08-08 00:20:20', '2026-08-08 00:20:20'),
(13, 'App\\Models\\User', 11, 'token', 'c55e69be89c51ccd4b32dbe7466dc9da945520435beee9aafa203473f279a76b', '[\"*\"]', NULL, NULL, '2026-08-08 00:20:44', '2026-08-08 00:20:44'),
(14, 'App\\Models\\User', 11, 'token', '46fe72860e3da7b8cd3ee98295adb5c704be6b5d5899c171771204c7ec6f541d', '[\"*\"]', NULL, NULL, '2026-08-08 00:24:03', '2026-08-08 00:24:03'),
(15, 'App\\Models\\User', 11, 'token', '75f537dda4134c8459aebe0fdf9ef6651dcbdd53f7772b22cbf5235b87f9cf78', '[\"*\"]', NULL, NULL, '2026-08-08 00:26:01', '2026-08-08 00:26:01'),
(16, 'App\\Models\\User', 10, 'token', '8afbc28d93f6f8981ff71c67ad112de7170faacbe12634ae4fb04d07814451de', '[\"*\"]', NULL, NULL, '2026-08-08 00:27:11', '2026-08-08 00:27:11'),
(17, 'App\\Models\\User', 11, 'token', '990598608ae528e672a131c3556068485c69061464c60b8d7fc276314fcd7187', '[\"*\"]', NULL, NULL, '2026-08-08 00:27:46', '2026-08-08 00:27:46'),
(18, 'App\\Models\\User', 10, 'token', '73dc644db9ca2aa011e6ca7af87da9f43b306840ab2a9f3ffb6bc09c8ff169a3', '[\"*\"]', NULL, NULL, '2026-08-08 00:28:20', '2026-08-08 00:28:20'),
(19, 'App\\Models\\User', 11, 'token', '6ccc8c68d904ae5d388986b15bdf0d3a9e5cc7c8418527669b1ebf7adaa606e1', '[\"*\"]', '2026-08-08 00:34:45', NULL, '2026-08-08 00:28:30', '2026-08-08 00:34:45'),
(20, 'App\\Models\\User', 11, 'token', '26900ccbbb33303bf80d1ab3ddc5fe1fbc580077b8b4885148e1572a104d0e20', '[\"*\"]', NULL, NULL, '2026-08-08 00:37:11', '2026-08-08 00:37:11'),
(21, 'App\\Models\\User', 10, 'token', '4dbf98ac3fe9dfd9828b84e3a091adda03241da277cdbf5f63065471048cf372', '[\"*\"]', NULL, NULL, '2026-08-08 00:40:51', '2026-08-08 00:40:51'),
(22, 'App\\Models\\User', 11, 'token', '635c925134a4f94081e8bad5855ad77884332d15d0c05b9ba8e78d418e2e4b86', '[\"*\"]', NULL, NULL, '2026-08-08 00:41:04', '2026-08-08 00:41:04'),
(23, 'App\\Models\\User', 10, 'token', '59d114d0cff718f5eddcd78f7e301a8dad703e2216568d4cf7156eb7351811aa', '[\"*\"]', NULL, NULL, '2026-08-08 07:13:54', '2026-08-08 07:13:54'),
(24, 'App\\Models\\User', 10, 'token', '64d5264ea6ef43e0f71370e365d90830f9c72eaf2552fa74b089702ccc006644', '[\"*\"]', '2026-08-09 07:48:15', NULL, '2026-08-08 07:25:38', '2026-08-09 07:48:15'),
(25, 'App\\Models\\User', 14, 'token', 'd842600d0c4ff9c7844c8bd43bf7deecb506e507d59a438afe3d4adc829de91a', '[\"*\"]', '2026-08-09 10:06:31', NULL, '2026-08-09 08:11:43', '2026-08-09 10:06:31'),
(26, 'App\\Models\\User', 14, 'token', '51a53949f593b4033890bf0a72c3e7feace5035318c158a150afc0b934c097c9', '[\"*\"]', '2026-08-09 10:51:40', NULL, '2026-08-09 10:06:41', '2026-08-09 10:51:40'),
(27, 'App\\Models\\User', 14, 'token', 'd363c9174a6b643b3bf9ccf2d7bd42dbb1d2c907b09e7e67ed335ae246733126', '[\"*\"]', '2026-08-12 08:31:22', NULL, '2026-08-09 10:51:58', '2026-08-12 08:31:22'),
(28, 'App\\Models\\User', 15, 'token', '88251ebf8a63608808a243fdbc68cb63eb7e43de363b1bd521f36d40620e11b3', '[\"*\"]', '2026-08-11 03:10:59', NULL, '2026-08-11 03:04:37', '2026-08-11 03:10:59'),
(29, 'App\\Models\\User', 12, 'token', '01b8efdf56797a6cc4f96b24160658e07c3693eef5775e9524e51543e98d4676', '[\"*\"]', '2026-08-13 08:24:30', NULL, '2026-08-12 08:31:50', '2026-08-13 08:24:30'),
(30, 'App\\Models\\User', 14, 'token', 'ba5494190ed2123088edcb1024347b75cd4d2ec0bd7abd5dd23667ceb15c5613', '[\"*\"]', '2026-08-14 03:05:15', NULL, '2026-08-13 08:25:21', '2026-08-14 03:05:15'),
(31, 'App\\Models\\User', 14, 'token', 'd456385b1130847df76a2f7790a59c1ae9467c9c00f41edce209dbf75b486b0f', '[\"*\"]', '2026-08-14 03:33:37', NULL, '2026-08-14 03:05:33', '2026-08-14 03:33:37'),
(32, 'App\\Models\\User', 16, 'token', 'bcdb652a428c3105b24309660328894fc210000b89bfdc68b469ff00b7c19d23', '[\"*\"]', '2026-08-14 03:35:15', NULL, '2026-08-14 03:34:14', '2026-08-14 03:35:15'),
(33, 'App\\Models\\User', 14, 'token', '97a73008877a6c839252651de0df18af067f518ed8574d77782b7ca62594a916', '[\"*\"]', '2026-08-14 03:54:35', NULL, '2026-08-14 03:36:10', '2026-08-14 03:54:35'),
(34, 'App\\Models\\User', 16, 'token', '21b1296341aee16d321f45cd248c27fb5c425de969fa12a0649a63170ed0b3a6', '[\"*\"]', '2026-08-15 09:12:22', NULL, '2026-08-14 03:57:23', '2026-08-15 09:12:22'),
(35, 'App\\Models\\User', 17, 'token', 'd0e9a41f0cbfdaf4a0cf7862d0c9030d03562b3f0eecd241a0900069992ef425', '[\"*\"]', '2026-08-15 09:14:59', NULL, '2026-08-15 09:14:58', '2026-08-15 09:14:59'),
(36, 'App\\Models\\User', 17, 'token', '999d002c89f94b573b738fc53df02b03b005ce0f4067566bf14acc3213ca93d0', '[\"*\"]', '2026-08-15 09:15:38', NULL, '2026-08-15 09:15:38', '2026-08-15 09:15:38'),
(37, 'App\\Models\\User', 17, 'token', '973a28bcf440bb9710de446f6416dbb1124f98bc30ffa25d2a083f28a8c96287', '[\"*\"]', '2026-08-15 09:23:46', NULL, '2026-08-15 09:22:22', '2026-08-15 09:23:46'),
(38, 'App\\Models\\User', 14, 'token', '1f23b946f8dc082b7db24dd9ad5bf7f82c47a79c808d0b328dbd6a6e7427674d', '[\"*\"]', '2026-08-15 09:25:41', NULL, '2026-08-15 09:24:33', '2026-08-15 09:25:41'),
(39, 'App\\Models\\User', 14, 'token', 'f737b36a38585dd1a2dddbc1024ad9b357a9505434d4c39ca4640aaa1639a570', '[\"*\"]', '2026-08-15 09:31:24', NULL, '2026-08-15 09:26:25', '2026-08-15 09:31:24'),
(40, 'App\\Models\\User', 14, 'token', '7b2d0554a08c76ef6b642473cacb5f36d41b2d241c3320693028b0ae8591e2a6', '[\"*\"]', '2026-08-16 05:45:27', NULL, '2026-08-15 09:31:49', '2026-08-16 05:45:27'),
(41, 'App\\Models\\User', 12, 'token', 'b8028d194045dfeacf3630ac3ac1c7cf203e935e53c16486f111754c675a0f54', '[\"*\"]', '2026-08-16 06:34:43', NULL, '2026-08-15 10:28:57', '2026-08-16 06:34:43'),
(42, 'App\\Models\\User', 17, 'token', '070cf5c1f5015c1b85fb771a53e01fe6ed66985a282ad5aecb8d56fd58f8b9ef', '[\"*\"]', '2026-08-16 05:48:59', NULL, '2026-08-16 05:48:29', '2026-08-16 05:48:59'),
(43, 'App\\Models\\User', 17, 'token', 'a83a91b9a119d3422665ee0098de612d18d19b79d65157f0f8c0535db3943705', '[\"*\"]', '2026-08-16 06:18:30', NULL, '2026-08-16 05:49:54', '2026-08-16 06:18:30'),
(44, 'App\\Models\\User', 17, 'token', '10397b3ef7521f33f164d40520750c741fe170fa3a445cc1de824c88bc33800c', '[\"*\"]', '2026-08-16 06:27:18', NULL, '2026-08-16 06:19:39', '2026-08-16 06:27:18');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `category_id` bigint(20) UNSIGNED NOT NULL,
  `brand_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `sku` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `base_price` decimal(10,2) NOT NULL,
  `stock_quantity` int(11) NOT NULL DEFAULT 0,
  `weight` decimal(10,3) DEFAULT NULL,
  `is_seasonal` tinyint(1) NOT NULL DEFAULT 0,
  `seasonal_start_date` date DEFAULT NULL,
  `seasonal_end_date` date DEFAULT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `is_featured` tinyint(1) NOT NULL DEFAULT 0,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `category_id`, `brand_id`, `name`, `sku`, `description`, `base_price`, `stock_quantity`, `weight`, `is_seasonal`, `seasonal_start_date`, `seasonal_end_date`, `status`, `is_featured`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 'Royal Embroidered Georgette Salwar Suit', 'BLN-SLW-001', 'Elegantly crafted georgette suit with intricate zari embroidery and matching dupatta.', 4500.00, 31, 60.000, 1, '2025-01-01', '2025-12-31', 'active', 0, NULL, '2026-08-07 08:36:17', '2026-08-07 08:36:17'),
(2, 1, 1, 'Designer Silk Anarkali Suit', 'BLN-ANK-003', 'Floor-length premium silk Anarkali gown with embellished neckwork.', 8900.00, 29, 60.000, 1, '2025-01-01', '2025-12-31', 'active', 0, NULL, '2026-08-07 08:36:17', '2026-08-07 08:36:17'),
(3, 2, 1, 'Handloom Jamdani Cotton Saree', 'BLN-SAR-002', 'Authentic hand-woven traditional Jamdani saree with fine floral motifs.', 6800.00, 37, 60.000, 1, '2025-01-01', '2025-12-31', 'active', 0, NULL, '2026-08-07 08:36:17', '2026-08-07 08:36:17'),
(4, 2, 1, 'Kanchipuram Silk Bridal Saree', 'BLN-SAR-006', 'Rich heavy silk wedding saree with gold zari border and traditional body motifs.', 12500.00, 14, 60.000, 1, '2025-01-01', '2025-12-31', 'active', 0, NULL, '2026-08-07 08:36:17', '2026-08-09 07:42:06'),
(5, 3, 1, 'Rose Pink Evening Gown', 'BLN-WFM-009', 'Sophisticated layered chiffon gown with delicate embellishments.', 7400.00, 16, 60.000, 1, '2025-01-01', '2025-12-31', 'active', 0, NULL, '2026-08-07 08:36:17', '2026-08-07 08:36:17'),
(6, 3, 1, 'Contemporary Silk Co-Ord Set', 'BLN-WFM-010', 'Modern 2-piece silk co-ord ensemble for festive gatherings.', 5600.00, 23, 60.000, 1, '2025-01-01', '2025-12-31', 'active', 0, NULL, '2026-08-07 08:36:17', '2026-08-07 08:36:17'),
(7, 4, 1, 'Dubai Luxury Black Embroidered Abaya', 'BLN-MDF-011', 'Flowing Nidha fabric Abaya decorated with hand-stitched lace sleeve detail.', 6200.00, 17, 60.000, 1, '2025-01-01', '2025-12-31', 'active', 0, NULL, '2026-08-07 08:36:17', '2026-08-07 08:36:17'),
(8, 4, 1, 'Silk Chiffon Hijab & Kaftan Set', 'BLN-MDF-012', 'Elegant kaftan silhouette featuring matching premium chiffon hijab.', 4800.00, 36, 60.000, 1, '2025-01-01', '2025-12-31', 'active', 0, NULL, '2026-08-07 08:36:17', '2026-08-07 08:36:17'),
(9, 5, 1, 'Royal Kundan Choker Necklace Set', 'BLN-JWL-013', 'Handcrafted Kundan necklace set with pearl drops and matching earrings.', 3900.00, 44, 60.000, 1, '2025-01-01', '2025-12-31', 'active', 0, NULL, '2026-08-07 08:36:17', '2026-08-07 08:36:17'),
(10, 5, 1, 'Gold-Plated Traditional Temple Bangles Set', 'BLN-JWL-014', 'Classic antique gold finish temple jewelry bangles pair.', 2400.00, 48, 60.000, 1, '2025-01-01', '2025-12-31', 'active', 0, NULL, '2026-08-07 08:36:17', '2026-08-07 08:36:17'),
(11, 6, 1, 'Classic Cotton Block Print Kurti', 'BLN-KRT-008', 'Hand-block printed pure cotton casual tunic top.', 1850.00, 46, 60.000, 1, '2025-01-01', '2025-12-31', 'active', 0, NULL, '2026-08-07 08:36:17', '2026-08-07 08:36:17'),
(12, 6, 1, 'Velvet Touch Festive Kurti Set', 'BLN-KRT-004', 'Soft velvet kurti paired with comfortable trousers and sheer dupatta.', 3800.00, 34, 60.000, 1, '2025-01-01', '2025-12-31', 'active', 0, NULL, '2026-08-07 08:36:17', '2026-08-07 08:36:17'),
(13, 7, 1, 'Pastel Floral Chiffon Unstitched 3-Piece', 'BLN-CHF-005', 'Lightweight breathable chiffon ensemble suitable for custom tailoring.', 3200.00, 45, 60.000, 1, '2025-01-01', '2025-12-31', 'active', 1, NULL, '2026-08-07 08:36:17', '2026-08-16 06:34:42'),
(14, 7, 1, 'Embellished Partywear Pakistani Lawn Suit', 'BLN-LWN-007', 'Premium 3-piece printed lawn set with cutwork lace and digital chiffon dupatta.', 5200.00, 15, 60.000, 1, '2025-01-01', '2025-12-31', 'active', 0, NULL, '2026-08-07 08:36:17', '2026-08-07 08:36:17'),
(15, 1, 1, 'Premium Embroidered Shiffon Georgette 4-Piece AR-505', 'AR-505-PST', 'Gorgeous 4-Piece Embroidered Shiffon Georgette suit set with heavy embroidery on shirt and dupatta.', 1245000.00, 24, NULL, 0, NULL, NULL, 'active', 0, '2026-08-07 13:36:19', '2026-08-07 10:52:03', '2026-08-07 13:36:19'),
(16, 2, 1, 'Georgette Embroidered Saree for Women S-4060', 'S-4060-PEST', 'Elegant Georgette saree featuring intricate thread embroidery work with unstitched blouse piece.', 2690.00, 14, NULL, 0, NULL, NULL, 'active', 1, NULL, '2026-08-07 10:52:03', '2026-08-16 06:34:42'),
(17, 3, 1, 'Luxury Women\'s Gowns | Perfect for Every Occasion AR-826', 'AR-826-BIS', 'High-end designer gown made from premium Silk blend fabric with shimmering zardozi highlights.', 3250.00, 1, NULL, 0, NULL, NULL, 'active', 0, NULL, '2026-08-07 10:52:03', '2026-08-15 12:34:32'),
(18, 1, 1, 'Premium Soft Cotton Digital Print 3-Piece Salwar Kameez', 'CP-301-DIG', '100% breathable summer cotton 3-piece suit with vibrant digital floral printing.', 1550.00, 30, NULL, 0, NULL, NULL, 'active', 0, '2026-08-15 12:05:24', '2026-08-07 10:52:03', '2026-08-15 12:05:24'),
(19, 1, 1, 'Embroidered Georgette Sharara Suit Set AR-84', 'AR-84-BK', 'Partywear flared Sharara suit set with mirror work detailing and organza dupatta.', 2890.00, 18, NULL, 0, NULL, NULL, 'active', 0, NULL, '2026-08-07 10:52:03', '2026-08-09 01:07:04'),
(20, 4, 1, 'Casual Embroidered Kaftan Set – CEY Fabric', 'KFT-102-CEY', 'Relaxed fit embroidered kaftan dress crafted from non-iron CEY crushed fabric.', 1850.00, 20, NULL, 0, NULL, NULL, 'active', 1, NULL, '2026-08-07 10:52:03', '2026-08-16 06:34:42'),
(21, 3, 1, 'Elegant Bloom Popcorn 1 Piece Gown | LB-1101', 'LB-1101-POP', 'Stylish 1-piece gown in popcorn textured stretch fabric with belt tie.', 1450.00, 25, NULL, 0, NULL, NULL, 'active', 0, NULL, '2026-08-07 10:52:03', '2026-08-07 10:55:17'),
(22, 2, 1, 'Green Georgette Saree with Golden Embroidery Work', 'SR-502-GRN', 'Royal emerald green Georgette saree with intricate zari borders and pallu.', 2450.00, 12, NULL, 0, NULL, NULL, 'active', 1, NULL, '2026-08-07 10:52:03', '2026-08-16 06:34:42'),
(23, 3, 1, 'Premium CEY Fabric Co-Ord Set (Two Piece) | LB-201', 'LB-201-CORD', 'Modern 2-piece top & trousers co-ord set suitable for casual outings.', 1690.00, 22, NULL, 0, NULL, NULL, 'active', 0, NULL, '2026-08-07 10:52:03', '2026-08-07 10:55:17'),
(24, 1, 1, 'Georgette Semi Stitched Salwar Suit AR-503', 'AR-503-PU', 'Semi-stitched designer Georgette kameez with heavy neck work and chiffon dupatta.', 1345.00, 28, NULL, 0, NULL, NULL, 'active', 0, NULL, '2026-08-07 10:52:03', '2026-08-07 10:55:17'),
(25, 2, 1, 'Katan Silk Traditional Printed Saree ST-902', 'ST-902-KAT', 'Traditional Bangladeshi Katan silk saree with royal motif weaves.', 3100.00, 9, NULL, 0, NULL, NULL, 'active', 0, NULL, '2026-08-07 10:52:03', '2026-08-07 10:55:17'),
(26, 4, 1, 'Dubai Nida Abaya with Matching Hijab MB-301', 'MB-301-ABY', 'Imported Dubai Nida fabric front-open abaya with stone embellished sleeves and hijab.', 2950.00, 6, NULL, 0, NULL, NULL, 'active', 0, NULL, '2026-08-07 10:52:03', '2026-08-15 09:03:42'),
(27, 4, 1, 'Premium Pearl Chiffon Instant Hijab Combo Pack', 'HJB-3PK-PRL', 'Pack of 3 instant pull-on pearl chiffon hijabs in pastel color combinations.', 890.00, 40, NULL, 0, NULL, NULL, 'active', 0, NULL, '2026-08-07 10:52:03', '2026-08-07 10:55:17'),
(28, 5, 1, 'Elegant Diamond Cut Earrings | ER-2007', 'ER-2007-DMC', 'Lightweight gold-plated diamond cut drop earrings with crystal stones.', 450.00, 47, NULL, 0, NULL, NULL, 'active', 0, NULL, '2026-08-07 10:52:03', '2026-08-13 09:44:58'),
(29, 5, 1, 'Gold Plated Kundan Necklace Set with Earrings', 'NK-102-KDN', 'Bridal Kundan choker necklace set with pearl drops and matching earrings.', 1850.00, 16, NULL, 0, NULL, NULL, 'active', 0, NULL, '2026-08-07 10:52:03', '2026-08-07 10:55:17'),
(30, 5, 1, 'Handcrafted Traditional Jhumka Earrings Box', 'ER-3010-JMK', 'Traditional antique finished oxidized silver Jhumka earrings with meenakari work.', 650.00, 35, NULL, 0, NULL, NULL, 'active', 0, NULL, '2026-08-07 10:52:03', '2026-08-07 10:55:17'),
(31, 1, 1, 'Updated Silk Suit Name', 'BLN-6B4745', NULL, 3200.00, 20, NULL, 0, NULL, NULL, 'active', 0, '2026-08-07 13:36:18', '2026-08-07 13:25:55', '2026-08-07 13:36:18'),
(32, 10, 1, 'AA', 'A-1FSQJW', NULL, 12.00, 1, NULL, 0, NULL, NULL, 'active', 0, '2026-08-07 13:32:31', '2026-08-07 13:27:19', '2026-08-07 13:32:31'),
(33, 10, 1, 'AA', '2342342ERW', '{\"Category\":\"AA\",\"SKU\":\"2342342ERW\",\"Fabric / Material\":\"Pure Georgette\",\"svsv\":\"sdv\",\"dvsdvsdv\":\"32432r32\"}', 432.00, 34, NULL, 0, NULL, NULL, 'active', 0, '2026-08-07 13:36:17', '2026-08-07 13:32:50', '2026-08-07 13:36:17'),
(34, 10, 1, 'AA', 'QWA-N15Y7W', '{\"_description\":\"afsdfafsfdfdf\",\"Category\":\"AA\",\"SKU\":\"QWA-N15Y7W\",\"Stitching Type\":\"Semi-Stitched\",\"Care Instructions\":\"Dry Clean Only\",\"qeqweqw\":\"sfewf\"}', 242342.00, 312, NULL, 0, NULL, NULL, 'active', 1, NULL, '2026-08-07 13:37:00', '2026-08-16 06:34:42'),
(37, 12, 1, 'CCCCCCCCC', 'C-I4L8I2', '{\"_description\":\"Premium authentic fashion designed for comfort and style.\",\"Category\":\"AA\",\"SKU\":\"C-I4L8I2\",\"Metal\":\"100%\"}', 1000.00, 12, NULL, 0, NULL, NULL, 'active', 1, NULL, '2026-08-15 11:26:48', '2026-08-16 06:34:42');

-- --------------------------------------------------------

--
-- Table structure for table `product_chats`
--

CREATE TABLE `product_chats` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `customer_name` varchar(255) DEFAULT NULL,
  `customer_email` varchar(255) DEFAULT NULL,
  `question` text NOT NULL,
  `reply` text DEFAULT NULL,
  `replied_by` bigint(20) UNSIGNED DEFAULT NULL,
  `replied_at` timestamp NULL DEFAULT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `product_chats`
--

INSERT INTO `product_chats` (`id`, `product_id`, `user_id`, `customer_name`, `customer_email`, `question`, `reply`, `replied_by`, `replied_at`, `status`, `created_at`, `updated_at`) VALUES
(1, 28, 14, 'A Customer', 'A@g.com', 'cc d', 'YIYO', NULL, '2026-08-09 11:15:39', 'replied', '2026-08-09 11:12:42', '2026-08-09 11:15:39'),
(2, 28, 14, 'A Customer', 'A@g.com', 'adasdssad', 'cvvcvb', NULL, '2026-08-09 11:17:57', 'replied', '2026-08-09 11:17:42', '2026-08-09 11:17:57'),
(3, 34, 16, 'B Customer', 'B@g.com', 'dfbdfbdf', 'bdfbfd', NULL, '2026-08-14 03:36:39', 'replied', '2026-08-14 03:34:46', '2026-08-14 03:36:39'),
(4, 34, 14, 'A Customer', 'A@g.com', 'sdvsdvdv', 'sfvfs', NULL, '2026-08-14 03:36:33', 'replied', '2026-08-14 03:36:22', '2026-08-14 03:36:33'),
(5, 37, 12, 'Admin User', 'admin@gmail.com', 'Is this product available in red color?', NULL, NULL, NULL, 'pending', '2026-08-16 05:58:37', '2026-08-16 05:58:37'),
(6, 37, 17, 'C Customer', 'C@g.com', 'hi hi', NULL, NULL, NULL, 'pending', '2026-08-16 06:18:30', '2026-08-16 06:18:30'),
(7, 37, 17, 'C Customer', 'C@g.com', 'ggg', 'sdvfbdbdbf', NULL, '2026-08-16 06:27:06', 'replied', '2026-08-16 06:19:47', '2026-08-16 06:27:06');

-- --------------------------------------------------------

--
-- Table structure for table `product_images`
--

CREATE TABLE `product_images` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `image_url` varchar(255) NOT NULL,
  `is_primary` tinyint(1) NOT NULL DEFAULT 0,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `product_images`
--

INSERT INTO `product_images` (`id`, `product_id`, `image_url`, `is_primary`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, 1, 'https://images.unsplash.com/photo-1583391733956-3750e0ff4e8b?auto=format&fit=crop&w=800&q=80', 1, NULL, '2026-08-07 08:36:17', '2026-08-07 08:36:17'),
(2, 2, 'https://images.unsplash.com/photo-1617627143750-d86bc21e42bb?auto=format&fit=crop&w=800&q=80', 1, NULL, '2026-08-07 08:36:17', '2026-08-07 08:36:17'),
(3, 3, 'https://images.unsplash.com/photo-1610030469983-98e550d6193c?auto=format&fit=crop&w=800&q=80', 1, NULL, '2026-08-07 08:36:17', '2026-08-07 08:36:17'),
(4, 4, 'https://images.unsplash.com/photo-1617627143750-d86bc21e42bb?auto=format&fit=crop&w=800&q=80', 1, NULL, '2026-08-07 08:36:17', '2026-08-07 08:36:17'),
(5, 5, 'https://images.unsplash.com/photo-1566174053879-31528523f8ae?auto=format&fit=crop&w=800&q=80', 1, NULL, '2026-08-07 08:36:17', '2026-08-07 08:36:17'),
(6, 6, 'https://images.unsplash.com/photo-1509631179647-0177331693ae?auto=format&fit=crop&w=800&q=80', 1, NULL, '2026-08-07 08:36:17', '2026-08-07 08:36:17'),
(7, 7, 'https://images.unsplash.com/photo-1567401893414-76b7b1e5a7a5?auto=format&fit=crop&w=800&q=80', 1, NULL, '2026-08-07 08:36:17', '2026-08-07 08:36:17'),
(8, 8, 'https://images.unsplash.com/photo-1585487000160-6ebcfceb0d03?auto=format&fit=crop&w=800&q=80', 1, NULL, '2026-08-07 08:36:17', '2026-08-07 08:36:17'),
(9, 9, 'https://images.unsplash.com/photo-1535632066927-ab7c9ab60908?auto=format&fit=crop&w=800&q=80', 1, NULL, '2026-08-07 08:36:17', '2026-08-07 08:36:17'),
(10, 10, 'https://images.unsplash.com/photo-1611591475281-8d9824f2b96f?auto=format&fit=crop&w=800&q=80', 1, NULL, '2026-08-07 08:36:17', '2026-08-07 08:36:17'),
(11, 11, 'https://images.unsplash.com/photo-1515886657613-9f3515b0c78f?auto=format&fit=crop&w=800&q=80', 1, NULL, '2026-08-07 08:36:17', '2026-08-07 08:36:17'),
(12, 12, 'https://images.unsplash.com/photo-1583391733956-3750e0ff4e8b?auto=format&fit=crop&w=800&q=80', 1, NULL, '2026-08-07 08:36:17', '2026-08-07 08:36:17'),
(13, 13, 'https://images.unsplash.com/photo-1525507119028-ed4c629a60a3?auto=format&fit=crop&w=800&q=80', 1, NULL, '2026-08-07 08:36:17', '2026-08-07 08:36:17'),
(14, 14, 'https://images.unsplash.com/photo-1617627143750-d86bc21e42bb?auto=format&fit=crop&w=800&q=80', 1, NULL, '2026-08-07 08:36:17', '2026-08-07 08:36:17'),
(15, 15, 'https://images.unsplash.com/photo-1583391733956-3750e0ff4e8b?auto=format&fit=crop&w=600&q=80', 1, NULL, '2026-08-07 10:52:03', '2026-08-07 10:55:17'),
(16, 16, 'https://images.unsplash.com/photo-1610030469983-98e550d6193c?auto=format&fit=crop&w=600&q=80', 1, NULL, '2026-08-07 10:52:03', '2026-08-07 10:55:17'),
(17, 17, 'https://images.unsplash.com/photo-1567401893414-76b7b1e5a7a5?auto=format&fit=crop&w=600&q=80', 1, NULL, '2026-08-07 10:52:03', '2026-08-07 10:55:17'),
(18, 18, 'https://images.unsplash.com/photo-1583391733956-3750e0ff4e8b?auto=format&fit=crop&w=600&q=80', 1, NULL, '2026-08-07 10:52:03', '2026-08-07 10:55:17'),
(19, 19, 'https://images.unsplash.com/photo-1617627143750-d86bc21e42bb?auto=format&fit=crop&w=600&q=80', 1, NULL, '2026-08-07 10:52:03', '2026-08-07 10:55:17'),
(20, 20, 'https://images.unsplash.com/photo-1567401893414-76b7b1e5a7a5?auto=format&fit=crop&w=600&q=80', 1, NULL, '2026-08-07 10:52:03', '2026-08-07 10:55:17'),
(21, 21, 'https://images.unsplash.com/photo-1583391733956-3750e0ff4e8b?auto=format&fit=crop&w=600&q=80', 1, NULL, '2026-08-07 10:52:03', '2026-08-07 10:55:17'),
(22, 22, 'https://images.unsplash.com/photo-1610030469983-98e550d6193c?auto=format&fit=crop&w=600&q=80', 1, NULL, '2026-08-07 10:52:03', '2026-08-07 10:55:17'),
(23, 23, 'https://images.unsplash.com/photo-1617627143750-d86bc21e42bb?auto=format&fit=crop&w=600&q=80', 1, NULL, '2026-08-07 10:52:03', '2026-08-07 10:55:17'),
(24, 24, 'https://images.unsplash.com/photo-1583391733956-3750e0ff4e8b?auto=format&fit=crop&w=600&q=80', 1, NULL, '2026-08-07 10:52:03', '2026-08-07 10:55:17'),
(25, 25, 'https://images.unsplash.com/photo-1610030469983-98e550d6193c?auto=format&fit=crop&w=600&q=80', 1, NULL, '2026-08-07 10:52:03', '2026-08-07 10:55:17'),
(26, 26, 'https://images.unsplash.com/photo-1567401893414-76b7b1e5a7a5?auto=format&fit=crop&w=600&q=80', 1, NULL, '2026-08-07 10:52:03', '2026-08-07 10:55:17'),
(27, 27, 'https://images.unsplash.com/photo-1567401893414-76b7b1e5a7a5?auto=format&fit=crop&w=600&q=80', 1, NULL, '2026-08-07 10:52:03', '2026-08-07 10:55:17'),
(28, 28, 'https://images.unsplash.com/photo-1535632066927-ab7c9ab60908?auto=format&fit=crop&w=600&q=80', 1, NULL, '2026-08-07 10:52:03', '2026-08-07 10:55:17'),
(29, 29, 'https://images.unsplash.com/photo-1535632066927-ab7c9ab60908?auto=format&fit=crop&w=600&q=80', 1, NULL, '2026-08-07 10:52:03', '2026-08-07 10:55:17'),
(30, 30, 'https://images.unsplash.com/photo-1535632066927-ab7c9ab60908?auto=format&fit=crop&w=600&q=80', 1, NULL, '2026-08-07 10:52:03', '2026-08-07 10:55:17'),
(31, 32, '/storage/uploads/products/LoGoeKMdiW35y0juND3BXessCbqDH1U2CiwwWCZ6.jpg', 1, NULL, '2026-08-07 13:27:19', '2026-08-07 13:27:19'),
(32, 32, '/storage/uploads/products/sBJzxIbFm7CItvW3EYQgRl2CLuqimVsZuIzJyfKA.webp', 0, NULL, '2026-08-07 13:27:19', '2026-08-07 13:27:19'),
(33, 32, '/storage/uploads/products/7vkZ0RGwNGZsn2zxieRemMc6rKJf6cESOZABzfEh.jpg', 0, NULL, '2026-08-07 13:27:19', '2026-08-07 13:27:19'),
(34, 33, '/storage/uploads/products/eIjLNkQzyybvWPONXW4MBwBX7TZfcQBSyM0yEdve.webp', 1, NULL, '2026-08-07 13:32:50', '2026-08-07 13:32:50'),
(35, 33, '/storage/uploads/products/qft1zMHwhteFeQO64ujVnh5mFbDqKEXFsmRzYN5X.jpg', 0, NULL, '2026-08-07 13:32:50', '2026-08-07 13:32:50'),
(36, 33, '/storage/uploads/products/NWokInUkFBYjxzcQrXf5po2H4K7EtKB9kae7uzST.jpg', 0, NULL, '2026-08-07 13:32:50', '2026-08-07 13:32:50'),
(37, 34, '/storage/uploads/products/p82opC0DTDksW3ULNTJyviXBgGaWCE6QepIkisyK.webp', 1, NULL, '2026-08-07 13:37:00', '2026-08-07 13:37:00'),
(38, 34, '/storage/uploads/products/RVWmqXn4l6sRWYz4DIBExvnSiiueVEzMO9aCZQFg.jpg', 0, NULL, '2026-08-07 13:37:00', '2026-08-07 13:37:00'),
(39, 34, '/storage/uploads/products/FeSkSQDFtCoYqVwN2Eutek7PXLJ0WszBl25uu3w9.jpg', 0, NULL, '2026-08-07 13:37:00', '2026-08-07 13:37:00'),
(40, 37, '/storage/uploads/products/mZx74tAWeQN0lh8qRlBpnxKzXRVOMUxxOLhIT9AW.png', 1, NULL, '2026-08-15 11:26:48', '2026-08-15 11:26:48'),
(41, 37, '/storage/uploads/products/cejxGiCW3SLH1AH3PchkQq9e0KG2tIHg7MhFitqt.png', 0, NULL, '2026-08-15 11:26:48', '2026-08-15 11:26:48');

-- --------------------------------------------------------

--
-- Table structure for table `product_variants`
--

CREATE TABLE `product_variants` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `size_id` bigint(20) UNSIGNED DEFAULT NULL,
  `color` varchar(50) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `additional_price` decimal(10,2) NOT NULL DEFAULT 0.00,
  `stock_quantity` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `reviews`
--

CREATE TABLE `reviews` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `rating` int(11) NOT NULL,
  `comment` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `reviews`
--

INSERT INTO `reviews` (`id`, `user_id`, `product_id`, `rating`, `comment`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 14, 28, 3, 'AAAAAAdsvsdv', '2026-08-09 10:53:08', '2026-08-09 11:03:19', NULL),
(2, 14, 34, 4, 'AAA', '2026-08-14 00:30:58', '2026-08-14 00:30:58', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `shippings`
--

CREATE TABLE `shippings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `fee` decimal(10,2) NOT NULL,
  `is_free_shipping` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `shipping_methods`
--

CREATE TABLE `shipping_methods` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(150) NOT NULL,
  `description` text DEFAULT NULL,
  `fee` decimal(10,2) NOT NULL DEFAULT 0.00,
  `is_free_shipping` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `shipping_methods`
--

INSERT INTO `shipping_methods` (`id`, `name`, `description`, `fee`, `is_free_shipping`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Inside Dhaka', 'Delivery within Dhaka city (24-48 hours)', 80.00, 0, '2026-08-07 03:49:20', '2026-08-09 08:01:40', NULL),
(2, 'Outside Dhaka', 'Delivery across all Bangladesh districts (2-4 days)', 150.00, 0, '2026-08-07 03:49:20', '2026-08-09 08:01:40', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `sizes`
--

CREATE TABLE `sizes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `status` int(11) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `transactions`
--

CREATE TABLE `transactions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED DEFAULT NULL,
  `transaction_type` enum('debit','credit','refund','chargeback') NOT NULL,
  `method` enum('card','mobile_banking','COD','wallet') NOT NULL,
  `transaction_reference` varchar(150) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `currency` varchar(10) NOT NULL,
  `status` enum('pending','success','failed','refunded','cancelled') NOT NULL DEFAULT 'pending',
  `remarks` text DEFAULT NULL,
  `processed_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `transactions`
--

INSERT INTO `transactions` (`id`, `user_id`, `order_id`, `transaction_type`, `method`, `transaction_reference`, `amount`, `currency`, `status`, `remarks`, `processed_at`, `created_at`, `updated_at`, `deleted_at`) VALUES
(6, 14, 17, 'debit', 'COD', 'TRX-7249BEAD', 436732.37, 'BDT', 'pending', 'Order #17 payment via COD [N/A]', '2026-08-09 10:07:08', '2026-08-09 10:07:08', '2026-08-09 10:07:08', NULL),
(7, 14, 18, 'debit', 'COD', 'TRX-C6DAA157', 1602.29, 'BDT', 'pending', 'Order #18 payment via COD [N/A]', '2026-08-09 10:24:43', '2026-08-09 10:24:43', '2026-08-09 10:24:43', NULL),
(8, 14, 19, 'debit', 'COD', 'TRX-2BBE1470', 777.62, 'BDT', 'pending', 'Order #19 payment via COD [N/A]', '2026-08-09 10:42:03', '2026-08-09 10:42:03', '2026-08-09 10:42:03', NULL),
(9, 14, 20, 'debit', 'COD', 'TRX-84D79D87', 8877.65, 'BDT', 'pending', 'Order #20 payment via COD [N/A]', '2026-08-13 08:43:25', '2026-08-13 08:43:25', '2026-08-13 08:43:25', NULL),
(10, 14, 21, 'debit', 'COD', 'TRX-F98D5D6E', 29005.00, 'BDT', 'cancelled', 'Order #21 payment via COD [N/A]', '2026-08-13 15:45:06', '2026-08-13 09:05:54', '2026-08-13 09:45:06', NULL),
(11, 14, 22, 'debit', 'COD', 'TRX-6E970D22', 15896.00, 'BDT', 'cancelled', 'Order #22 payment via COD [N/A]', '2026-08-13 15:45:02', '2026-08-13 09:07:48', '2026-08-13 09:45:02', NULL),
(12, 14, 23, 'debit', 'COD', 'TRX-515AAAC0', 382.00, 'BDT', 'cancelled', 'Order #23 payment via COD [N/A]', '2026-08-13 15:44:58', '2026-08-13 09:24:09', '2026-08-13 09:44:58', NULL),
(13, 14, 24, 'debit', 'COD', 'TRX-4B90D0D7', 382.00, 'BDT', 'cancelled', 'Order #24 payment via COD [N/A]', '2026-08-13 15:44:54', '2026-08-13 09:24:21', '2026-08-13 09:44:54', NULL),
(14, 14, 25, 'debit', 'COD', 'TRX-6B0C572C', 382.00, 'BDT', 'cancelled', 'Order #25 payment via COD [N/A]', '2026-08-13 15:31:07', '2026-08-13 09:27:34', '2026-08-13 09:31:07', NULL),
(15, 14, 26, 'debit', 'COD', 'TRX-7CD0925C', 3330.00, 'BDT', 'pending', 'Order #26 payment via COD [N/A]', '2026-08-13 09:45:37', '2026-08-13 09:45:37', '2026-08-13 09:45:37', NULL),
(16, 14, 27, 'debit', 'COD', 'TRX-4EF313BC', 3330.00, 'BDT', 'cancelled', 'Order #27 payment via COD [N/A]', '2026-08-15 18:34:32', '2026-08-13 10:04:10', '2026-08-15 12:34:32', NULL),
(17, 14, 28, 'debit', 'COD', 'TRX-EFA05FF3', 2057.00, 'BDT', 'pending', 'Order #28 payment via COD [N/A]', '2026-08-13 10:04:21', '2026-08-13 10:04:21', '2026-08-13 10:04:21', NULL),
(18, 14, 29, 'debit', 'COD', 'TRX-911DADB7', 1009484.18, 'BDT', 'cancelled', 'Order #29 payment via COD [N/A]', '2026-08-13 17:57:07', '2026-08-13 11:30:12', '2026-08-13 11:57:07', NULL),
(19, 14, 30, 'debit', 'COD', 'TRX-CD32A7B5', 189107.00, 'BDT', 'pending', 'Order #30 payment via COD [N/A]', '2026-08-13 11:50:48', '2026-08-13 11:50:48', '2026-08-13 11:50:48', NULL),
(20, 14, 31, 'debit', 'COD', 'TRX-CC5DB01D', 189107.00, 'BDT', 'pending', 'Order #31 payment via COD [N/A]', '2026-08-13 11:55:50', '2026-08-13 11:55:50', '2026-08-13 11:55:50', NULL),
(21, 14, 32, 'debit', 'COD', 'TRX-111CEC86', 189107.00, 'BDT', 'pending', 'Order #32 payment via COD [N/A]', '2026-08-13 11:56:26', '2026-08-13 11:56:26', '2026-08-13 11:56:26', NULL),
(22, 16, 33, 'debit', 'COD', 'TRX-2EAF3848', 26080.00, 'BDT', 'pending', 'Order #33 payment via COD [N/A]', '2026-08-14 03:57:56', '2026-08-14 03:57:56', '2026-08-14 03:57:56', NULL),
(23, 16, 34, 'debit', 'COD', 'TRX-DD99F11F', 2588288.00, 'BDT', 'cancelled', 'Order #34 payment via COD [N/A]', '2026-08-14 10:21:02', '2026-08-14 04:20:31', '2026-08-14 04:21:02', NULL),
(24, 16, 35, 'debit', 'COD', 'TRX-4393B109', 215764.00, 'BDT', 'pending', 'Order #35 payment via COD [N/A]', '2026-08-14 04:21:20', '2026-08-14 04:21:20', '2026-08-14 04:21:20', NULL),
(25, 16, 36, 'debit', 'COD', 'TRX-E89C90C7', 2127.00, 'BDT', 'pending', 'Order #36 payment via COD [N/A]', '2026-08-15 09:03:42', '2026-08-15 09:03:42', '2026-08-15 09:03:42', NULL),
(26, 14, 37, 'debit', 'COD', 'TRX-273206CB', 3080.00, 'BDT', 'pending', 'Order #37 payment via COD [N/A]', '2026-08-15 14:11:13', '2026-08-15 14:11:13', '2026-08-15 14:11:13', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `role` varchar(255) NOT NULL DEFAULT 'customer',
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `phone`, `address`, `role`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(12, 'Admin User', 'admin@gmail.com', NULL, NULL, 'admin', NULL, '$2y$12$FpsJinxWbs79G2qrA.asjeRbRBSsD.xBXgd9VzqvHtDgzA/bmxB9C', NULL, '2026-08-09 08:01:39', '2026-08-09 08:01:39'),
(13, 'Customer User', 'customer@gmail.com', NULL, NULL, 'customer', NULL, '$2y$12$N5ghuNrhhWIMBtGAj2DrgOTL7Ho.VsPX23DgQb7rFB31gqZETK5Tq', NULL, '2026-08-09 08:01:39', '2026-08-09 08:01:39'),
(14, 'A Customer', 'A@g.com', '345634645645', 'sdvsvvverdv', 'customer', NULL, '$2y$12$anMF4ZqYRKpxtFz0lw.Zruw0pdjvewgaSUd3a6Kij9Zqh.oktv3ky', NULL, '2026-08-09 08:11:43', '2026-08-09 10:07:08'),
(15, 'Test User', 'testuser@gmail.com', '01711223344', NULL, 'customer', NULL, '$2y$12$zzk8IvHkcd4lyhuxv28q3uox7FRmZE7/WmMlyU0sWAqkVdFQPyXRy', NULL, '2026-08-11 03:04:37', '2026-08-11 03:04:37'),
(16, 'B Customer', 'B@g.com', '12342142343', 'BBBBBBBB', 'customer', NULL, '$2y$12$3j1ldrl/vj8GCVqr7yUxUOAZ14bBCSsoB5ys9j.q28Y0rARDGJnmO', NULL, '2026-08-14 03:34:14', '2026-08-14 03:57:56'),
(17, 'C Customer', 'C@g.com', '23423534', NULL, 'customer', NULL, '$2y$12$RklKaoEMTsXP9tKxfp5VkeRRImTGmyADI5jac7tjMZP/VBzuD//Z6', NULL, '2026-08-15 09:14:58', '2026-08-15 09:14:58');

-- --------------------------------------------------------

--
-- Table structure for table `wishlists`
--

CREATE TABLE `wishlists` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `brands`
--
ALTER TABLE `brands`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `categories_parent_id_foreign` (`parent_id`);

--
-- Indexes for table `checkouts`
--
ALTER TABLE `checkouts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `checkouts_user_id_foreign` (`user_id`),
  ADD KEY `checkouts_session_id_index` (`session_id`);

--
-- Indexes for table `coupons`
--
ALTER TABLE `coupons`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `coupons_code_unique` (`code`),
  ADD KEY `coupons_assigned_user_id_foreign` (`assigned_user_id`);

--
-- Indexes for table `coupon_usages`
--
ALTER TABLE `coupon_usages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `coupon_usages_coupon_id_foreign` (`coupon_id`),
  ADD KEY `coupon_usages_user_id_foreign` (`user_id`),
  ADD KEY `coupon_usages_order_id_foreign` (`order_id`);

--
-- Indexes for table `discounts`
--
ALTER TABLE `discounts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `discounts_product_id_foreign` (`product_id`),
  ADD KEY `discounts_category_id_foreign` (`category_id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `inventory_logs`
--
ALTER TABLE `inventory_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `inventory_logs_product_id_foreign` (`product_id`),
  ADD KEY `inventory_logs_variant_id_foreign` (`variant_id`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `notifications_user_id_foreign` (`user_id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `orders_order_code_unique` (`order_code`),
  ADD KEY `orders_user_id_foreign` (`user_id`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_items_order_id_foreign` (`order_id`),
  ADD KEY `order_items_product_id_foreign` (`product_id`),
  ADD KEY `order_items_variant_id_foreign` (`variant_id`);

--
-- Indexes for table `order_shippings`
--
ALTER TABLE `order_shippings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_shippings_order_id_foreign` (`order_id`),
  ADD KEY `order_shippings_shipping_method_id_foreign` (`shipping_method_id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `payments_order_id_foreign` (`order_id`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  ADD KEY `personal_access_tokens_expires_at_index` (`expires_at`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `products_sku_unique` (`sku`),
  ADD KEY `products_category_id_foreign` (`category_id`),
  ADD KEY `products_brand_id_foreign` (`brand_id`);

--
-- Indexes for table `product_chats`
--
ALTER TABLE `product_chats`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_chats_product_id_foreign` (`product_id`),
  ADD KEY `product_chats_user_id_foreign` (`user_id`),
  ADD KEY `product_chats_replied_by_foreign` (`replied_by`);

--
-- Indexes for table `product_images`
--
ALTER TABLE `product_images`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_images_product_id_foreign` (`product_id`);

--
-- Indexes for table `product_variants`
--
ALTER TABLE `product_variants`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_variants_product_id_foreign` (`product_id`),
  ADD KEY `product_variants_size_id_foreign` (`size_id`);

--
-- Indexes for table `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`id`),
  ADD KEY `reviews_user_id_foreign` (`user_id`),
  ADD KEY `reviews_product_id_foreign` (`product_id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `shippings`
--
ALTER TABLE `shippings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `shipping_methods`
--
ALTER TABLE `shipping_methods`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sizes`
--
ALTER TABLE `sizes`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `transactions`
--
ALTER TABLE `transactions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `transactions_user_id_foreign` (`user_id`),
  ADD KEY `transactions_order_id_foreign` (`order_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- Indexes for table `wishlists`
--
ALTER TABLE `wishlists`
  ADD PRIMARY KEY (`id`),
  ADD KEY `wishlists_user_id_foreign` (`user_id`),
  ADD KEY `wishlists_product_id_foreign` (`product_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `brands`
--
ALTER TABLE `brands`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `checkouts`
--
ALTER TABLE `checkouts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `coupons`
--
ALTER TABLE `coupons`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `coupon_usages`
--
ALTER TABLE `coupon_usages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `discounts`
--
ALTER TABLE `discounts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `inventory_logs`
--
ALTER TABLE `inventory_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=38;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT for table `order_shippings`
--
ALTER TABLE `order_shippings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=45;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=38;

--
-- AUTO_INCREMENT for table `product_chats`
--
ALTER TABLE `product_chats`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `product_images`
--
ALTER TABLE `product_images`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=42;

--
-- AUTO_INCREMENT for table `product_variants`
--
ALTER TABLE `product_variants`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `reviews`
--
ALTER TABLE `reviews`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `shippings`
--
ALTER TABLE `shippings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `shipping_methods`
--
ALTER TABLE `shipping_methods`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `sizes`
--
ALTER TABLE `sizes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `transactions`
--
ALTER TABLE `transactions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `wishlists`
--
ALTER TABLE `wishlists`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `categories`
--
ALTER TABLE `categories`
  ADD CONSTRAINT `categories_parent_id_foreign` FOREIGN KEY (`parent_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `checkouts`
--
ALTER TABLE `checkouts`
  ADD CONSTRAINT `checkouts_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `coupons`
--
ALTER TABLE `coupons`
  ADD CONSTRAINT `coupons_assigned_user_id_foreign` FOREIGN KEY (`assigned_user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `coupon_usages`
--
ALTER TABLE `coupon_usages`
  ADD CONSTRAINT `coupon_usages_coupon_id_foreign` FOREIGN KEY (`coupon_id`) REFERENCES `coupons` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `coupon_usages_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `coupon_usages_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `discounts`
--
ALTER TABLE `discounts`
  ADD CONSTRAINT `discounts_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `discounts_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `inventory_logs`
--
ALTER TABLE `inventory_logs`
  ADD CONSTRAINT `inventory_logs_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `inventory_logs_variant_id_foreign` FOREIGN KEY (`variant_id`) REFERENCES `product_variants` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `notifications_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_items_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_items_variant_id_foreign` FOREIGN KEY (`variant_id`) REFERENCES `product_variants` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `order_shippings`
--
ALTER TABLE `order_shippings`
  ADD CONSTRAINT `order_shippings_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_shippings_shipping_method_id_foreign` FOREIGN KEY (`shipping_method_id`) REFERENCES `shipping_methods` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `payments_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_brand_id_foreign` FOREIGN KEY (`brand_id`) REFERENCES `brands` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `products_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `product_chats`
--
ALTER TABLE `product_chats`
  ADD CONSTRAINT `product_chats_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `product_chats_replied_by_foreign` FOREIGN KEY (`replied_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `product_chats_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `product_images`
--
ALTER TABLE `product_images`
  ADD CONSTRAINT `product_images_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `product_variants`
--
ALTER TABLE `product_variants`
  ADD CONSTRAINT `product_variants_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `product_variants_size_id_foreign` FOREIGN KEY (`size_id`) REFERENCES `sizes` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `reviews`
--
ALTER TABLE `reviews`
  ADD CONSTRAINT `reviews_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `reviews_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `transactions`
--
ALTER TABLE `transactions`
  ADD CONSTRAINT `transactions_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `transactions_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `wishlists`
--
ALTER TABLE `wishlists`
  ADD CONSTRAINT `wishlists_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `wishlists_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
