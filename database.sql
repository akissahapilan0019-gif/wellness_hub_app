-- MySQL dump 10.13  Distrib 8.0.30, for Win64 (x86_64)
--
-- Host: localhost    Database: capstone
-- ------------------------------------------------------
-- Server version	8.0.30

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `appointment_requests`
--

DROP TABLE IF EXISTS `appointment_requests`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `appointment_requests` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `student_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Student',
  `visit_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slot_time` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slot_detail` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `concern` text COLLATE utf8mb4_unicode_ci,
  `stress_level` tinyint unsigned DEFAULT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `clinic_note` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `appointment_requests_user_id_foreign` (`user_id`),
  CONSTRAINT `appointment_requests_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `appointment_requests`
--

LOCK TABLES `appointment_requests` WRITE;
/*!40000 ALTER TABLE `appointment_requests` DISABLE KEYS */;
INSERT INTO `appointment_requests` VALUES (1,'kiss','Stress consultation','10:30 AM','Clinic consultation',NULL,3,'confirmed',NULL,'2026-05-28 05:53:46','2026-05-28 05:53:56',2),(2,'kiss','General checkup','9:00 AM','Quick triage',NULL,3,'canceled',NULL,'2026-05-28 06:18:31','2026-05-28 23:44:19',2),(3,'kiss','General checkup','2:00 PM','Wellness check-in',NULL,3,'completed','Thank you for consulting','2026-05-28 06:24:12','2026-05-28 06:26:01',2),(4,'Jaylynne Gayle Libodlibod','Stress consultation','2:00 PM','Wellness check-in','Burnout',3,'completed','Thank you for consulting','2026-05-28 07:13:49','2026-05-28 07:14:27',4),(5,'kiss','Stress consultation','10:30 AM','Clinic consultation',NULL,3,'completed','please comeback for consultation','2026-05-28 23:39:21','2026-05-28 23:45:06',2);
/*!40000 ALTER TABLE `appointment_requests` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cache`
--

DROP TABLE IF EXISTS `cache`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache`
--

LOCK TABLES `cache` WRITE;
/*!40000 ALTER TABLE `cache` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cache_locks`
--

DROP TABLE IF EXISTS `cache_locks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_locks_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache_locks`
--

LOCK TABLES `cache_locks` WRITE;
/*!40000 ALTER TABLE `cache_locks` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache_locks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `collaboration_messages`
--

DROP TABLE IF EXISTS `collaboration_messages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `collaboration_messages` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `collaboration_thread_id` bigint unsigned NOT NULL,
  `sender_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Student',
  `sender_role` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'student',
  `body` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `collaboration_messages_collaboration_thread_id_foreign` (`collaboration_thread_id`),
  CONSTRAINT `collaboration_messages_collaboration_thread_id_foreign` FOREIGN KEY (`collaboration_thread_id`) REFERENCES `collaboration_threads` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `collaboration_messages`
--

LOCK TABLES `collaboration_messages` WRITE;
/*!40000 ALTER TABLE `collaboration_messages` DISABLE KEYS */;
/*!40000 ALTER TABLE `collaboration_messages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `collaboration_threads`
--

DROP TABLE IF EXISTS `collaboration_threads`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `collaboration_threads` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `category` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'clinic',
  `priority` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'normal',
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'open',
  `created_by` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Student',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `collaboration_threads`
--

LOCK TABLES `collaboration_threads` WRITE;
/*!40000 ALTER TABLE `collaboration_threads` DISABLE KEYS */;
/*!40000 ALTER TABLE `collaboration_threads` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `emergency_reports`
--

DROP TABLE IF EXISTS `emergency_reports`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `emergency_reports` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `student_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Student',
  `incident_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `urgency` tinyint unsigned NOT NULL,
  `location` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `details` text COLLATE utf8mb4_unicode_ci,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'open',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `emergency_reports`
--

LOCK TABLES `emergency_reports` WRITE;
/*!40000 ALTER TABLE `emergency_reports` DISABLE KEYS */;
INSERT INTO `emergency_reports` VALUES (1,'Student','Safety concern',2,NULL,NULL,'resolved','2026-05-28 23:45:29','2026-05-28 23:46:06'),(2,'Student','Mental health concern',2,NULL,NULL,'open','2026-05-28 23:45:56','2026-05-28 23:45:56');
/*!40000 ALTER TABLE `emergency_reports` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `failed_jobs`
--

LOCK TABLES `failed_jobs` WRITE;
/*!40000 ALTER TABLE `failed_jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `failed_jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `job_batches`
--

DROP TABLE IF EXISTS `job_batches`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `job_batches`
--

LOCK TABLES `job_batches` WRITE;
/*!40000 ALTER TABLE `job_batches` DISABLE KEYS */;
/*!40000 ALTER TABLE `job_batches` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jobs`
--

DROP TABLE IF EXISTS `jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint unsigned NOT NULL,
  `reserved_at` int unsigned DEFAULT NULL,
  `available_at` int unsigned NOT NULL,
  `created_at` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jobs`
--

LOCK TABLES `jobs` WRITE;
/*!40000 ALTER TABLE `jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES (1,'0001_01_01_000000_create_users_table',1),(2,'0001_01_01_000001_create_cache_table',1),(3,'0001_01_01_000002_create_jobs_table',1),(4,'2026_05_24_000001_create_wellness_check_ins_table',1),(5,'2026_05_24_000002_create_appointment_requests_table',1),(6,'2026_05_24_000003_create_emergency_reports_table',1),(7,'2026_05_24_000004_create_collaboration_threads_table',1),(8,'2026_05_24_000005_create_collaboration_messages_table',1),(9,'2026_05_28_123818_create_personal_access_tokens_table',2),(10,'2026_05_28_131042_add_personal_info_to_users_table',3),(11,'2026_05_28_132605_add_is_admin_to_users_table',4),(12,'2026_05_28_134812_add_user_id_to_appointment_requests_table',5);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `password_reset_tokens`
--

DROP TABLE IF EXISTS `password_reset_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `password_reset_tokens`
--

LOCK TABLES `password_reset_tokens` WRITE;
/*!40000 ALTER TABLE `password_reset_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `password_reset_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `personal_access_tokens`
--

DROP TABLE IF EXISTS `personal_access_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `personal_access_tokens` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint unsigned NOT NULL,
  `name` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  KEY `personal_access_tokens_expires_at_index` (`expires_at`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `personal_access_tokens`
--

LOCK TABLES `personal_access_tokens` WRITE;
/*!40000 ALTER TABLE `personal_access_tokens` DISABLE KEYS */;
INSERT INTO `personal_access_tokens` VALUES (1,'App\\Models\\User',1,'auth_token','edd83f6ac6aa628a885067f5286a11de6f7a844ec3c71be8eadde038336bc243','[\"*\"]',NULL,NULL,'2026-05-28 04:40:47','2026-05-28 04:40:47'),(2,'App\\Models\\User',1,'auth_token','780c6bc1d681293dbfab66302c3f889a275c147d3ee1a9128ee4c4918abbdb4a','[\"*\"]',NULL,NULL,'2026-05-28 04:54:33','2026-05-28 04:54:33'),(3,'App\\Models\\User',1,'auth_token','2219e028ec75af63e05c36ea0dec80e2142cfa3aa1969ec5f4622fa8ab76733f','[\"*\"]',NULL,NULL,'2026-05-28 04:55:22','2026-05-28 04:55:22'),(4,'App\\Models\\User',1,'auth_token','d75c52d34c71d26062451f8bbddfc4f2128774bd14f8d084dcc0ba5fec28c172','[\"*\"]',NULL,NULL,'2026-05-28 04:58:12','2026-05-28 04:58:12'),(5,'App\\Models\\User',1,'auth_token','773c1ef7ce81bdb85453255b7d327aa64cc165b83df12bd4b50247ca4dd8754e','[\"*\"]',NULL,NULL,'2026-05-28 05:01:11','2026-05-28 05:01:11'),(6,'App\\Models\\User',1,'auth_token','bf2774590373368bd3f5c72a32c894a893a8c34817c03cf7d8f6dd40a71e733b','[\"*\"]',NULL,NULL,'2026-05-28 05:03:31','2026-05-28 05:03:31'),(7,'App\\Models\\User',1,'auth_token','12431550151e95c7b75742bb2a85d989ffd677dfd1ef08e63a8334fddd99d110','[\"*\"]','2026-05-28 05:05:38',NULL,'2026-05-28 05:05:37','2026-05-28 05:05:38'),(8,'App\\Models\\User',2,'auth_token','b0b902e92bb8767a5335b4aa2a03cce5e158db4b0c178472e188cde96e1778ad','[\"*\"]','2026-05-28 05:17:22',NULL,'2026-05-28 05:17:21','2026-05-28 05:17:22'),(9,'App\\Models\\User',2,'auth_token','2f8b8975bb851de78c692ef067431623f6283b5d79312c170d5c8bf0e2a0d4cb','[\"*\"]','2026-05-28 05:53:46',NULL,'2026-05-28 05:53:29','2026-05-28 05:53:46'),(10,'App\\Models\\User',2,'auth_token','dbabc0a053b88eff83943da729d3589263b688732963894722925d53b6beed4c','[\"*\"]','2026-05-28 05:54:27',NULL,'2026-05-28 05:54:25','2026-05-28 05:54:27'),(11,'App\\Models\\User',2,'auth_token','37d50f7ec265691b98b10ef70310a08ccf2550475fea68d9231569b54f9ad7ff','[\"*\"]','2026-05-28 06:18:30',NULL,'2026-05-28 06:18:14','2026-05-28 06:18:30'),(12,'App\\Models\\User',2,'auth_token','6a194ce94077e5e05912e4dbcfea64e98311f1aaa6485307d6e06dfde3e1e013','[\"*\"]','2026-05-28 06:26:04',NULL,'2026-05-28 06:23:58','2026-05-28 06:26:04'),(13,'App\\Models\\User',2,'auth_token','2ff92743cedee85356d41183f3908fcbb72a062aa9714283895b67832e00aa36','[\"*\"]','2026-05-28 07:12:10',NULL,'2026-05-28 07:12:09','2026-05-28 07:12:10'),(14,'App\\Models\\User',4,'auth_token','535f150c9ed8a934e6e637299118f5cf5c69694889f20d5985eb6bfe5eda43f8','[\"*\"]','2026-05-28 07:14:30',NULL,'2026-05-28 07:13:20','2026-05-28 07:14:30'),(15,'App\\Models\\User',2,'auth_token','70e72d9b4cd5f5cac6c318d0baa5c4c899b4300e573c4de2474217a6d22cf396','[\"*\"]','2026-05-28 07:30:22',NULL,'2026-05-28 07:28:20','2026-05-28 07:30:22'),(16,'App\\Models\\User',2,'auth_token','7a3a0a5584649a50d8770c24e25f90f6773a0e0f784f78579a3f2ea39c79ee79','[\"*\"]',NULL,NULL,'2026-05-28 23:28:36','2026-05-28 23:28:36'),(17,'App\\Models\\User',2,'auth_token','db042fb375d086e36a44d63b8f8d8421ff3350d4743b269865d62eb8b31d64a3','[\"*\"]','2026-05-28 23:48:12',NULL,'2026-05-28 23:39:03','2026-05-28 23:48:12');
/*!40000 ALTER TABLE `personal_access_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sessions`
--

LOCK TABLES `sessions` WRITE;
/*!40000 ALTER TABLE `sessions` DISABLE KEYS */;
INSERT INTO `sessions` VALUES ('HiKugKQvvQcEooDRr5PKlzBaMwby71TR83UnJ7eM',3,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36','YTo1OntzOjY6Il90b2tlbiI7czo0MDoiaGlUYWtUREhoTGQyOTVwSUxJVW9nbEFhSUZmaXlOVWxyRkRiZ1ZzQiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hZG1pbi9hcHBvaW50bWVudHMiO3M6NToicm91dGUiO3M6MTg6ImFkbWluLmFwcG9pbnRtZW50cyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fXM6MzoidXJsIjthOjE6e3M6ODoiaW50ZW5kZWQiO3M6Mjc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hZG1pbiI7fXM6NTA6ImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjtpOjM7fQ==',1779981843),('KjGT4fh4RefwjWikZZHF2QsrEJuOdCNmcYADzXt6',5,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36','YTo1OntzOjY6Il90b2tlbiI7czo0MDoiRXF4OTlVZ2E0clF3QW15dmowM3BydUJ0cVp5em9CbWY5WVBXU0NOciI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hZG1pbiI7czo1OiJyb3V0ZSI7czoxNToiYWRtaW4uZGFzaGJvYXJkIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoyNzoiaHR0cDovLzEyNy4wLjAuMTo4MDAwL2FkbWluIjt9czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6NTt9',1780040894);
/*!40000 ALTER TABLE `sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_admin` tinyint(1) NOT NULL DEFAULT '0',
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `student_id` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `course` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `year_level` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `contact_number` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` text COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Aki','aki@gmail.com',NULL,'$2y$12$DMGvUsD4bmJ/2x07wGW5LuU.ge9AmaVUWM3wXAHZbFAPaA4dx75vy',0,NULL,'2026-05-28 04:40:47','2026-05-28 04:40:47',NULL,NULL,NULL,NULL,NULL),(2,'kiss','kissy@gmail.com',NULL,'$2y$12$voaBSmBQ2eq8UxAqX3tbZuAtZqXiA0Hy0q9J7QrjHH3uXggYuIRyG',0,NULL,'2026-05-28 05:17:21','2026-05-28 05:17:21','2310000-0','BSIT','3rd Year','09123456789','Brgy. Hometown, city'),(3,'Nurse Aki','aki@slsu.edu.ph',NULL,'$2y$12$OnOowMt0Pyj42yrC102FC.wfBOLONVj0X/GTWAFe15KrXB2cnEZd6',1,NULL,'2026-05-28 05:35:58','2026-05-28 05:35:58',NULL,NULL,NULL,NULL,NULL),(4,'Jaylynne Gayle Libodlibod','jaylynne@gmail.com',NULL,'$2y$12$cfqegr/WQq.cfRIcod8x.OtLmriEslJp9zXuf/0YZTM6w9TsLFk62',0,NULL,'2026-05-28 07:13:20','2026-05-28 07:13:20','2310000-2','BSIT','3rd year','11111111111','sanramon'),(5,'Nurse A','nursea@slsu.edu.ph',NULL,'$2y$12$SxRAWDgs7goa1/xbyBLwFeNxjC1ZbGVJNTndq0LM0uzDSHJYbrbFm',1,NULL,'2026-05-28 23:43:34','2026-05-28 23:43:34',NULL,NULL,NULL,NULL,NULL);
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wellness_check_ins`
--

DROP TABLE IF EXISTS `wellness_check_ins`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wellness_check_ins` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `student_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Student',
  `stress_level` tinyint unsigned NOT NULL,
  `note` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wellness_check_ins`
--

LOCK TABLES `wellness_check_ins` WRITE;
/*!40000 ALTER TABLE `wellness_check_ins` DISABLE KEYS */;
INSERT INTO `wellness_check_ins` VALUES (1,'Student',3,'Moderate stress logged. Take short pauses between classes.','2026-05-28 05:53:35','2026-05-28 05:53:35'),(2,'Student',3,'Moderate stress logged. Take short pauses between classes.','2026-05-28 07:28:47','2026-05-28 07:28:47'),(3,'Student',3,'Moderate stress logged. Take short pauses between classes.','2026-05-28 23:48:04','2026-05-28 23:48:04'),(4,'Student',5,'High stress logged. Consider booking support or talking to the clinic.','2026-05-28 23:48:12','2026-05-28 23:48:12');
/*!40000 ALTER TABLE `wellness_check_ins` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-05-29 19:08:50
