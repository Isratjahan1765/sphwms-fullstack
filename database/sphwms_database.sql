-- MySQL dump 10.13  Distrib 26.10.0, for macos27.2 (arm64)
--
-- Host: localhost    Database: sphwms
-- ------------------------------------------------------
-- Server version	26.10.0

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
-- Table structure for table `alert`
--

DROP TABLE IF EXISTS `alert`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `alert` (
  `alert_id` bigint NOT NULL AUTO_INCREMENT,
  `type` enum('LOW_STOCK','NEAR_EXPIRY','DUE_PAYMENT','LICENSE_EXPIRY') COLLATE utf8mb4_unicode_ci NOT NULL,
  `entity_type` enum('PRODUCT','BATCH','BUYER','DRIVER') COLLATE utf8mb4_unicode_ci NOT NULL,
  `entity_id` bigint NOT NULL,
  `warehouse_id` bigint DEFAULT NULL,
  `item_name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `details` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `dedupe_key` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_read` tinyint(1) NOT NULL DEFAULT '0',
  `read_at` datetime DEFAULT NULL,
  `read_by` bigint DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `resolved_at` datetime DEFAULT NULL,
  PRIMARY KEY (`alert_id`),
  UNIQUE KEY `dedupe_key` (`dedupe_key`),
  KEY `fk_alert_wh` (`warehouse_id`),
  KEY `fk_alert_user` (`read_by`),
  KEY `idx_alert_state` (`resolved_at`,`is_read`),
  KEY `idx_alert_type` (`type`),
  CONSTRAINT `fk_alert_user` FOREIGN KEY (`read_by`) REFERENCES `app_user` (`user_id`),
  CONSTRAINT `fk_alert_wh` FOREIGN KEY (`warehouse_id`) REFERENCES `warehouse` (`warehouse_id`)
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `alert`
--

LOCK TABLES `alert` WRITE;
/*!40000 ALTER TABLE `alert` DISABLE KEYS */;
INSERT INTO `alert` VALUES (1,'LOW_STOCK','PRODUCT',6,3,'Banana','0 kg <= reorder level 50 kg in Warehouse C','LOW_STOCK:6:3',1,'2026-11-30 22:13:26',1,'2026-11-25 20:28:22',NULL),(2,'NEAR_EXPIRY','BATCH',7,1,'Banana (B-2026-107)','Expired on 2026-11-24 (60 kg left)','NEAR_EXPIRY:7',1,'2026-11-30 22:13:26',1,'2026-11-25 20:28:22',NULL),(3,'DUE_PAYMENT','BUYER',1,NULL,'Sumon Traders','Total due Tk 6000.00','DUE_PAYMENT:1',1,'2026-11-30 22:13:26',1,'2026-11-25 20:28:22',NULL),(4,'NEAR_EXPIRY','BATCH',3,2,'Tomato (B-2026-103)','Expired on 2026-11-23 (120 kg left)','NEAR_EXPIRY:3',1,'2026-11-30 22:13:25',1,'2026-11-25 20:28:22',NULL),(5,'LOW_STOCK','PRODUCT',1,3,'Rice (Miniket)','0 kg <= reorder level 500 kg in Warehouse C','LOW_STOCK:1:3',1,'2026-11-30 22:13:25',1,'2026-11-25 20:28:22',NULL),(6,'LOW_STOCK','PRODUCT',3,1,'Lentil (Masur)','20 kg <= reorder level 50 kg in Warehouse A','LOW_STOCK:3:1',1,'2026-11-30 22:13:25',1,'2026-11-25 20:28:22',NULL),(7,'LOW_STOCK','PRODUCT',1,2,'Rice (Miniket)','300 kg <= reorder level 500 kg in Warehouse B','LOW_STOCK:1:2',1,'2026-11-30 22:13:25',1,'2026-11-25 20:28:22',NULL),(8,'LOW_STOCK','PRODUCT',2,1,'Tomato','0 kg <= reorder level 100 kg in Warehouse A','LOW_STOCK:2:1',1,'2026-11-30 22:13:25',1,'2026-11-25 20:28:22',NULL),(9,'LOW_STOCK','PRODUCT',3,3,'Lentil (Masur)','0 kg <= reorder level 50 kg in Warehouse C','LOW_STOCK:3:3',1,'2026-11-30 22:13:25',1,'2026-11-25 20:28:22',NULL),(10,'LOW_STOCK','PRODUCT',4,2,'Mango','0 kg <= reorder level 50 kg in Warehouse B','LOW_STOCK:4:2',1,'2026-11-30 22:13:24',1,'2026-11-25 20:28:22',NULL),(11,'LOW_STOCK','PRODUCT',2,3,'Tomato','0 kg <= reorder level 100 kg in Warehouse C','LOW_STOCK:2:3',1,'2026-11-30 22:13:24',1,'2026-11-25 20:28:22',NULL),(12,'LOW_STOCK','PRODUCT',3,2,'Lentil (Masur)','0 kg <= reorder level 50 kg in Warehouse B','LOW_STOCK:3:2',1,'2026-11-30 22:13:24',1,'2026-11-25 20:28:22',NULL),(13,'LOW_STOCK','PRODUCT',4,1,'Mango','0 kg <= reorder level 50 kg in Warehouse A','LOW_STOCK:4:1',1,'2026-11-30 22:13:24',1,'2026-11-25 20:28:22',NULL),(14,'LOW_STOCK','PRODUCT',5,3,'Potato','0 kg <= reorder level 300 kg in Warehouse C','LOW_STOCK:5:3',1,'2026-11-30 22:13:24',1,'2026-11-25 20:28:22',NULL),(15,'LOW_STOCK','PRODUCT',6,2,'Banana','0 kg <= reorder level 50 kg in Warehouse B','LOW_STOCK:6:2',1,'2026-11-30 22:13:23',1,'2026-11-25 20:28:22',NULL),(16,'LOW_STOCK','PRODUCT',4,3,'Mango','0 kg <= reorder level 50 kg in Warehouse C','LOW_STOCK:4:3',1,'2026-11-30 22:13:23',1,'2026-11-25 20:28:22',NULL),(17,'LOW_STOCK','PRODUCT',5,2,'Potato','0 kg <= reorder level 300 kg in Warehouse B','LOW_STOCK:5:2',1,'2026-11-30 22:13:22',1,'2026-11-25 20:28:22',NULL),(18,'LICENSE_EXPIRY','DRIVER',1,NULL,'Karim Uddin','License expires today','LICENSE_EXPIRY:1',1,'2026-11-30 22:13:21',1,'2026-11-25 20:28:22',NULL),(19,'NEAR_EXPIRY','BATCH',6,1,'Potato (B-2026-106)','Expired on 2026-12-02 (1700 kg left)','NEAR_EXPIRY:6',1,'2026-11-30 22:13:18',1,'2026-11-30 22:09:42',NULL),(20,'NEAR_EXPIRY','BATCH',4,1,'Lentil (Masur) (B-2026-104)','Expired on 2026-12-01 (20 kg left)','NEAR_EXPIRY:4',1,'2026-11-30 22:13:17',1,'2026-11-30 22:09:42',NULL),(21,'NEAR_EXPIRY','BATCH',2,2,'Rice (Miniket) (B-2026-102)','Expires today (300 kg left)','NEAR_EXPIRY:2',0,NULL,NULL,'2026-12-02 15:43:44',NULL),(22,'NEAR_EXPIRY','BATCH',1,1,'Rice (Miniket) (B-2026-101)','Expired on 2026-12-03 (900 kg left)','NEAR_EXPIRY:1',0,NULL,NULL,'2026-12-02 15:43:44',NULL);
/*!40000 ALTER TABLE `alert` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `alert_setting`
--

DROP TABLE IF EXISTS `alert_setting`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `alert_setting` (
  `setting_id` int NOT NULL,
  `near_expiry_days` int NOT NULL DEFAULT '7',
  `donation_days` int NOT NULL DEFAULT '2',
  `license_expiry_days` int NOT NULL DEFAULT '30',
  `due_reminder_days` int NOT NULL DEFAULT '15',
  `low_stock_enabled` tinyint(1) NOT NULL DEFAULT '1',
  `near_expiry_enabled` tinyint(1) NOT NULL DEFAULT '1',
  `due_enabled` tinyint(1) NOT NULL DEFAULT '1',
  `license_enabled` tinyint(1) NOT NULL DEFAULT '1',
  `updated_by` bigint DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`setting_id`),
  KEY `fk_as_user` (`updated_by`),
  CONSTRAINT `fk_as_user` FOREIGN KEY (`updated_by`) REFERENCES `app_user` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `alert_setting`
--

LOCK TABLES `alert_setting` WRITE;
/*!40000 ALTER TABLE `alert_setting` DISABLE KEYS */;
INSERT INTO `alert_setting` VALUES (1,7,2,30,15,1,1,1,1,1,'2026-11-25 20:28:15');
/*!40000 ALTER TABLE `alert_setting` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `app_user`
--

DROP TABLE IF EXISTS `app_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `app_user` (
  `user_id` bigint NOT NULL AUTO_INCREMENT,
  `username` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password_hash` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `full_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `picture_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `role` enum('ADMIN','MANAGER','DRIVER') COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('ACTIVE','LOCKED','BLOCKED') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'ACTIVE',
  `failed_attempts` int NOT NULL DEFAULT '0',
  `last_login` datetime DEFAULT NULL,
  `password_changed_at` datetime DEFAULT NULL,
  `must_change_password` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `username` (`username`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `app_user`
--

LOCK TABLES `app_user` WRITE;
/*!40000 ALTER TABLE `app_user` DISABLE KEYS */;
INSERT INTO `app_user` VALUES (1,'manager','$2b$10$pQa7EAA8E9Fj2eXJrA4V9Ou1TJpbtZD4RQfDVZU.fGXG8UZKOPNHm','Rahim Uddin','rahim@sphwms.test','01700000001',NULL,'MANAGER','ACTIVE',0,'2026-12-04 12:21:48',NULL,0,'2026-11-25 20:28:15'),(2,'admin','$2b$10$dVaQn/uAweVWuXNczK05dOwhQ9m.xCfLoz/xIpKAdXGv52AK/13li','System Admin','admin@sphwms.test','01700000002',NULL,'ADMIN','ACTIVE',0,'2026-11-30 21:55:29',NULL,0,'2026-11-25 20:28:15'),(3,'driver1','$2b$10$MHy2q3YFCYGy2kY8lCKZIO0gigHLbBDh0V.nGxvH620jmwsp10B5m','Karim Uddin','karim@sphwms.test','01711000001',NULL,'DRIVER','ACTIVE',0,'2026-11-28 17:51:10',NULL,0,'2026-11-25 20:28:15');
/*!40000 ALTER TABLE `app_user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `arrival`
--

DROP TABLE IF EXISTS `arrival`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `arrival` (
  `arrival_id` bigint NOT NULL AUTO_INCREMENT,
  `batch_no` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `product_id` bigint NOT NULL,
  `warehouse_id` bigint NOT NULL,
  `quantity` decimal(12,2) NOT NULL,
  `grade` enum('A','B','C') COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiry_date` date NOT NULL,
  `purchase_price` decimal(12,2) NOT NULL,
  `total_cost` decimal(14,2) NOT NULL,
  `status` enum('PENDING','CONFIRMED','REJECTED') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'PENDING',
  `rejection_reason` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_by` bigint NOT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `confirmed_by` bigint DEFAULT NULL,
  `confirmed_at` datetime DEFAULT NULL,
  `version` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`arrival_id`),
  UNIQUE KEY `batch_no` (`batch_no`),
  KEY `fk_arr_product` (`product_id`),
  KEY `fk_arr_wh` (`warehouse_id`),
  KEY `fk_arr_created` (`created_by`),
  KEY `fk_arr_confirmed` (`confirmed_by`),
  KEY `idx_arr_status` (`status`),
  KEY `idx_arr_confirmed` (`confirmed_at`,`status`),
  CONSTRAINT `fk_arr_confirmed` FOREIGN KEY (`confirmed_by`) REFERENCES `app_user` (`user_id`),
  CONSTRAINT `fk_arr_created` FOREIGN KEY (`created_by`) REFERENCES `app_user` (`user_id`),
  CONSTRAINT `fk_arr_product` FOREIGN KEY (`product_id`) REFERENCES `product` (`product_id`),
  CONSTRAINT `fk_arr_wh` FOREIGN KEY (`warehouse_id`) REFERENCES `warehouse` (`warehouse_id`),
  CONSTRAINT `chk_arr_qty` CHECK ((`quantity` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `arrival`
--

LOCK TABLES `arrival` WRITE;
/*!40000 ALTER TABLE `arrival` DISABLE KEYS */;
INSERT INTO `arrival` VALUES (1,'B-2026-101',1,1,1050.00,'A','2027-10-28',52.00,54600.00,'CONFIRMED',NULL,1,'2026-10-02 09:00:00',1,'2026-10-02 11:00:00',0),(2,'B-2026-102',1,2,300.00,'A','2027-10-28',52.00,15600.00,'CONFIRMED',NULL,1,'2026-10-02 09:10:00',1,'2026-10-02 11:10:00',0),(3,'B-2026-103',2,2,270.00,'B','2026-11-23',18.00,4860.00,'CONFIRMED',NULL,1,'2026-11-01 08:30:00',1,'2026-11-01 10:00:00',0),(4,'B-2026-104',3,1,140.00,'A','2027-05-21',95.00,13300.00,'CONFIRMED',NULL,1,'2026-10-08 09:00:00',1,'2026-10-08 10:30:00',0),(5,'B-2026-105',4,1,70.00,'A','2026-11-19',70.00,4900.00,'CONFIRMED',NULL,1,'2026-10-23 09:00:00',1,'2026-10-23 10:00:00',0),(6,'B-2026-106',5,1,3270.00,'A','2027-02-05',22.00,71940.00,'CONFIRMED',NULL,1,'2026-10-15 09:00:00',1,'2026-10-15 12:00:00',0),(7,'B-2026-107',6,1,180.00,'B','2026-11-24',30.00,5400.00,'CONFIRMED',NULL,1,'2026-10-12 08:00:00',1,'2026-10-12 09:00:00',0),(8,'B-2026-108',1,1,500.00,'A','2027-10-27',52.00,26000.00,'PENDING',NULL,1,'2026-11-21 10:00:00',NULL,NULL,0),(9,'B-2026-109',3,1,150.00,'B','2027-05-20',95.00,14250.00,'REJECTED','Moisture and insects found',1,'2026-11-18 10:00:00',NULL,NULL,0);
/*!40000 ALTER TABLE `arrival` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `audit_log`
--

DROP TABLE IF EXISTS `audit_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `audit_log` (
  `log_id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint DEFAULT NULL,
  `action` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `entity_type` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `entity_id` bigint DEFAULT NULL,
  `details` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`log_id`),
  KEY `idx_audit_time` (`created_at`),
  KEY `idx_audit_user` (`user_id`),
  CONSTRAINT `fk_audit_user` FOREIGN KEY (`user_id`) REFERENCES `app_user` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `audit_log`
--

LOCK TABLES `audit_log` WRITE;
/*!40000 ALTER TABLE `audit_log` DISABLE KEYS */;
INSERT INTO `audit_log` VALUES (1,1,'DRIVER_STATUS','DRIVER',1,'Set driver Karim Uddin active=false','2026-11-27 11:50:56'),(2,1,'DRIVER_STATUS','DRIVER',1,'Set driver Karim Uddin active=true','2026-11-27 11:50:59'),(3,1,'DRIVER_STATUS','DRIVER',1,'Set driver Karim Uddin active=false','2026-11-27 11:51:00'),(4,1,'DRIVER_STATUS','DRIVER',1,'Set driver Karim Uddin active=true','2026-11-27 11:51:01'),(5,1,'WAREHOUSE_UPDATE','WAREHOUSE',3,'Updated warehouse WH-03','2026-11-27 11:51:38'),(6,1,'WAREHOUSE_UPDATE','WAREHOUSE',3,'Updated warehouse WH-03','2026-11-27 11:51:42'),(7,1,'WAREHOUSE_UPDATE','WAREHOUSE',3,'Updated warehouse WH-03','2026-11-27 11:51:45'),(8,1,'WAREHOUSE_UPDATE','WAREHOUSE',2,'Updated warehouse WH-02','2026-11-27 11:52:02'),(9,1,'WAREHOUSE_UPDATE','WAREHOUSE',2,'Updated warehouse WH-02','2026-11-27 11:57:11'),(10,1,'WAREHOUSE_UPDATE','WAREHOUSE',2,'Updated warehouse WH-02','2026-11-27 11:57:18'),(11,1,'WAREHOUSE_UPDATE','WAREHOUSE',3,'Updated warehouse WH-03','2026-11-27 11:58:51'),(12,1,'WAREHOUSE_STATUS','WAREHOUSE',3,'Set warehouse WH-03 active=false','2026-11-27 11:59:30'),(13,1,'WAREHOUSE_UPDATE','WAREHOUSE',3,'Updated warehouse WH-03','2026-11-27 12:00:34'),(14,1,'WAREHOUSE_UPDATE','WAREHOUSE',3,'Updated warehouse WH-03','2026-11-27 12:00:37'),(15,1,'WAREHOUSE_UPDATE','WAREHOUSE',3,'Updated warehouse WH-03','2026-11-27 12:00:37'),(16,1,'WAREHOUSE_UPDATE','WAREHOUSE',3,'Updated warehouse WH-03','2026-11-27 12:00:42'),(17,1,'WAREHOUSE_UPDATE','WAREHOUSE',3,'Updated warehouse WH-03','2026-11-27 12:00:42'),(18,1,'WAREHOUSE_UPDATE','WAREHOUSE',3,'Updated warehouse WH-03','2026-11-27 12:00:43'),(19,1,'WAREHOUSE_UPDATE','WAREHOUSE',3,'Updated warehouse WH-03','2026-11-27 12:00:43'),(20,1,'WAREHOUSE_STATUS','WAREHOUSE',3,'Set warehouse WH-03 active=true','2026-11-27 12:02:04'),(21,1,'WAREHOUSE_UPDATE','WAREHOUSE',3,'Updated warehouse WH-03','2026-11-27 12:05:18'),(22,1,'WAREHOUSE_UPDATE','WAREHOUSE',3,'Updated warehouse WH-03','2026-11-27 12:05:22'),(23,1,'WAREHOUSE_UPDATE','WAREHOUSE',3,'Updated warehouse WH-03','2026-11-27 12:05:26'),(24,1,'WAREHOUSE_UPDATE','WAREHOUSE',3,'Updated warehouse WH-03','2026-11-27 12:05:37'),(25,1,'WAREHOUSE_STATUS','WAREHOUSE',3,'Set warehouse WH-03 active=false','2026-11-27 12:09:04'),(26,1,'WAREHOUSE_STATUS','WAREHOUSE',3,'Set warehouse WH-03 active=true','2026-11-27 12:09:06'),(27,1,'DONATION_CREATE','DONATION',8,'Created donation D-0022 for Al-Amin Madrasa','2026-11-30 22:11:15'),(28,1,'DONATION_CREATE','DONATION',9,'Created donation D-0023 for Al-Amin Madrasa','2026-11-30 22:18:31'),(29,1,'REPORT_EXPORT','REPORT',NULL,'Exported financial report to XLSX','2026-11-30 22:39:05'),(30,1,'DRIVER_CREATE','DRIVER',7,'Created driver bithi (DL-1010-9990)','2026-11-30 22:41:47'),(31,1,'DUE_PAYMENT','BUYER',1,'Recorded due payment of 5000 for buyer Sumon Traders','2026-12-02 17:37:05'),(32,1,'DUE_PAYMENT','BUYER',1,'Recorded due payment of 1000 for buyer Sumon Traders','2026-12-02 17:37:36');
/*!40000 ALTER TABLE `audit_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `buyer`
--

DROP TABLE IF EXISTS `buyer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `buyer` (
  `buyer_id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `address` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `buyer_type` enum('RETAILER','WHOLESALER','HOTEL_RESTAURANT','OTHERS') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('ACTIVE','INACTIVE') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'ACTIVE',
  `created_by` bigint DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`buyer_id`),
  UNIQUE KEY `phone` (`phone`),
  KEY `fk_buyer_created` (`created_by`),
  KEY `idx_buyer_name` (`name`),
  CONSTRAINT `fk_buyer_created` FOREIGN KEY (`created_by`) REFERENCES `app_user` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `buyer`
--

LOCK TABLES `buyer` WRITE;
/*!40000 ALTER TABLE `buyer` DISABLE KEYS */;
INSERT INTO `buyer` VALUES (1,'Sumon Traders','01711123456','Kawran Bazar, Dhaka','WHOLESALER','ACTIVE',1,'2026-11-25 20:28:15'),(2,'Rahman Store','01811234567','Mirpur, Dhaka','RETAILER','ACTIVE',1,'2026-11-25 20:28:15'),(3,'Green Valley Restaurant','01911345678','Gulshan, Dhaka','HOTEL_RESTAURANT','ACTIVE',1,'2026-11-25 20:28:15');
/*!40000 ALTER TABLE `buyer` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `donation`
--

DROP TABLE IF EXISTS `donation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `donation` (
  `donation_id` bigint NOT NULL AUTO_INCREMENT,
  `donation_no` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `receiver_id` bigint NOT NULL,
  `batch_id` bigint NOT NULL,
  `product_id` bigint NOT NULL,
  `warehouse_id` bigint NOT NULL,
  `quantity` decimal(12,2) NOT NULL,
  `purchase_price` decimal(12,2) NOT NULL,
  `total_value` decimal(14,2) NOT NULL,
  `condition_note` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `safe_confirmed` tinyint(1) NOT NULL,
  `status` enum('CONFIRMED','CANCELLED') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'CONFIRMED',
  `cancel_reason` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `donation_date` date NOT NULL,
  `donated_by` bigint NOT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`donation_id`),
  UNIQUE KEY `donation_no` (`donation_no`),
  KEY `fk_don_batch` (`batch_id`),
  KEY `fk_don_product` (`product_id`),
  KEY `fk_don_wh` (`warehouse_id`),
  KEY `fk_don_user` (`donated_by`),
  KEY `idx_don_date` (`donation_date`,`status`),
  KEY `idx_don_receiver` (`receiver_id`),
  CONSTRAINT `fk_don_batch` FOREIGN KEY (`batch_id`) REFERENCES `stock_batch` (`batch_id`),
  CONSTRAINT `fk_don_product` FOREIGN KEY (`product_id`) REFERENCES `product` (`product_id`),
  CONSTRAINT `fk_don_receiver` FOREIGN KEY (`receiver_id`) REFERENCES `receiver` (`receiver_id`),
  CONSTRAINT `fk_don_user` FOREIGN KEY (`donated_by`) REFERENCES `app_user` (`user_id`),
  CONSTRAINT `fk_don_wh` FOREIGN KEY (`warehouse_id`) REFERENCES `warehouse` (`warehouse_id`),
  CONSTRAINT `chk_don_qty` CHECK ((`quantity` > 0)),
  CONSTRAINT `chk_don_safe` CHECK ((`safe_confirmed` = 1))
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `donation`
--

LOCK TABLES `donation` WRITE;
/*!40000 ALTER TABLE `donation` DISABLE KEYS */;
INSERT INTO `donation` VALUES (1,'D-0015',1,7,6,1,40.00,30.00,1200.00,'Safe to eat, packaging ok',1,'CONFIRMED',NULL,'2026-10-12',1,'2026-11-25 20:28:15'),(2,'D-0016',3,6,5,1,70.00,22.00,1540.00,'Safe to eat, packaging ok',1,'CONFIRMED',NULL,'2026-10-20',1,'2026-11-25 20:28:15'),(3,'D-0017',3,1,1,1,50.00,52.00,2600.00,'Safe to eat, packaging ok',1,'CONFIRMED',NULL,'2026-10-28',1,'2026-11-25 20:28:15'),(4,'D-0018',2,3,2,2,60.00,18.00,1080.00,'Safe to eat, packaging ok',1,'CONFIRMED',NULL,'2026-11-03',1,'2026-11-25 20:28:15'),(5,'D-0019',1,3,2,2,90.00,18.00,1620.00,'Safe to eat, packaging ok',1,'CONFIRMED',NULL,'2026-11-08',1,'2026-11-25 20:28:15'),(6,'D-0020',2,7,6,1,80.00,30.00,2400.00,'Safe to eat, packaging ok',1,'CONFIRMED',NULL,'2026-11-14',1,'2026-11-25 20:28:15'),(7,'D-0021',1,6,5,1,200.00,22.00,4400.00,'Safe to eat, packaging ok',1,'CONFIRMED',NULL,'2026-11-19',1,'2026-11-25 20:28:15'),(8,'D-0022',3,4,3,1,20.00,95.00,1900.00,'please receive it',1,'CONFIRMED',NULL,'2026-11-30',1,'2026-11-30 22:11:15'),(9,'D-0023',3,6,5,1,300.00,22.00,6600.00,'hi',1,'CONFIRMED',NULL,'2026-11-30',1,'2026-11-30 22:18:31');
/*!40000 ALTER TABLE `donation` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `driver`
--

DROP TABLE IF EXISTS `driver`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `driver` (
  `driver_id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint DEFAULT NULL,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `license_no` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `license_expiry` date DEFAULT NULL,
  `phone` varchar(11) COLLATE utf8mb4_unicode_ci NOT NULL,
  `vehicle_type` enum('TRUCK','PICKUP','VAN') COLLATE utf8mb4_unicode_ci NOT NULL,
  `vehicle_no` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `picture_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT '1',
  `created_by` bigint DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` bigint DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`driver_id`),
  UNIQUE KEY `license_no` (`license_no`),
  UNIQUE KEY `phone` (`phone`),
  UNIQUE KEY `user_id` (`user_id`),
  KEY `fk_drv_created` (`created_by`),
  KEY `fk_drv_updated` (`updated_by`),
  KEY `idx_drv_license` (`license_expiry`),
  CONSTRAINT `fk_drv_created` FOREIGN KEY (`created_by`) REFERENCES `app_user` (`user_id`),
  CONSTRAINT `fk_drv_updated` FOREIGN KEY (`updated_by`) REFERENCES `app_user` (`user_id`),
  CONSTRAINT `fk_drv_user` FOREIGN KEY (`user_id`) REFERENCES `app_user` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `driver`
--

LOCK TABLES `driver` WRITE;
/*!40000 ALTER TABLE `driver` DISABLE KEYS */;
INSERT INTO `driver` VALUES (1,3,'Karim Uddin','DL-482910','2026-12-04','01711000001','TRUCK','DH-11-2201',NULL,1,1,'2026-11-25 20:28:15',1,'2026-11-27 11:51:01'),(2,NULL,'Jamal Hossain','DL-482977','2027-03-15','01711000002','PICKUP','DH-14-5532',NULL,0,1,'2026-11-25 20:28:15',NULL,NULL),(3,NULL,'Rafiq Mia','DL-483015','2027-06-30','01711000003','TRUCK','CH-12-7710',NULL,1,1,'2026-11-25 20:28:15',NULL,NULL),(4,NULL,'Sohel Rana','DL-483120','2027-01-20','01711000004','VAN','DH-15-4408',NULL,1,1,'2026-11-25 20:28:15',NULL,NULL),(5,NULL,'Nasir Ahmed','DL-483244',NULL,'01711000005','TRUCK','DH-11-9032',NULL,0,1,'2026-11-25 20:28:15',NULL,NULL),(6,NULL,'Habib Khan','DL-483301','2027-09-10','01711000006','PICKUP','CH-13-1180',NULL,1,1,'2026-11-25 20:28:15',NULL,NULL),(7,NULL,'bithi','DL-1010-9990','2027-02-26','01730917318','TRUCK','112233',NULL,1,1,'2026-11-30 22:41:47',NULL,NULL);
/*!40000 ALTER TABLE `driver` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `due_payment`
--

DROP TABLE IF EXISTS `due_payment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `due_payment` (
  `payment_id` bigint NOT NULL AUTO_INCREMENT,
  `buyer_id` bigint NOT NULL,
  `amount` decimal(14,2) NOT NULL,
  `payment_date` date NOT NULL,
  `received_by` bigint NOT NULL,
  PRIMARY KEY (`payment_id`),
  KEY `fk_dp_buyer` (`buyer_id`),
  KEY `fk_dp_user` (`received_by`),
  CONSTRAINT `fk_dp_buyer` FOREIGN KEY (`buyer_id`) REFERENCES `buyer` (`buyer_id`),
  CONSTRAINT `fk_dp_user` FOREIGN KEY (`received_by`) REFERENCES `app_user` (`user_id`),
  CONSTRAINT `chk_dp_amount` CHECK ((`amount` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `due_payment`
--

LOCK TABLES `due_payment` WRITE;
/*!40000 ALTER TABLE `due_payment` DISABLE KEYS */;
INSERT INTO `due_payment` VALUES (1,1,5000.00,'2026-11-12',1),(2,1,5000.00,'2026-12-02',1),(3,1,1000.00,'2026-12-02',1);
/*!40000 ALTER TABLE `due_payment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `id_sequence`
--

DROP TABLE IF EXISTS `id_sequence`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `id_sequence` (
  `seq_name` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `next_val` bigint NOT NULL,
  PRIMARY KEY (`seq_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `id_sequence`
--

LOCK TABLES `id_sequence` WRITE;
/*!40000 ALTER TABLE `id_sequence` DISABLE KEYS */;
INSERT INTO `id_sequence` VALUES ('BATCH_NO',110),('DONATION_NO',24),('PRODUCT_CODE',7),('SALE_NO',421),('TRIP_NO',34),('WAREHOUSE_CODE',4);
/*!40000 ALTER TABLE `id_sequence` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `password_reset_token`
--

DROP TABLE IF EXISTS `password_reset_token`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `password_reset_token` (
  `token_id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `token_hash` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expires_at` datetime NOT NULL,
  `used` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`token_id`),
  KEY `fk_prt_user` (`user_id`),
  CONSTRAINT `fk_prt_user` FOREIGN KEY (`user_id`) REFERENCES `app_user` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `password_reset_token`
--

LOCK TABLES `password_reset_token` WRITE;
/*!40000 ALTER TABLE `password_reset_token` DISABLE KEYS */;
/*!40000 ALTER TABLE `password_reset_token` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payment_allocation`
--

DROP TABLE IF EXISTS `payment_allocation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payment_allocation` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `payment_id` bigint NOT NULL,
  `sale_id` bigint NOT NULL,
  `amount` decimal(14,2) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_pa_payment` (`payment_id`),
  KEY `fk_pa_sale` (`sale_id`),
  CONSTRAINT `fk_pa_payment` FOREIGN KEY (`payment_id`) REFERENCES `due_payment` (`payment_id`),
  CONSTRAINT `fk_pa_sale` FOREIGN KEY (`sale_id`) REFERENCES `sale` (`sale_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payment_allocation`
--

LOCK TABLES `payment_allocation` WRITE;
/*!40000 ALTER TABLE `payment_allocation` DISABLE KEYS */;
INSERT INTO `payment_allocation` VALUES (1,1,1,5000.00),(2,2,1,5000.00),(3,3,1,1000.00);
/*!40000 ALTER TABLE `payment_allocation` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product`
--

DROP TABLE IF EXISTS `product`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product` (
  `product_id` bigint NOT NULL AUTO_INCREMENT,
  `code` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `category` enum('GRAIN','VEGETABLE','FRUIT','PULSE','OTHERS') COLLATE utf8mb4_unicode_ci NOT NULL,
  `unit` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'kg',
  `purchase_price` decimal(12,2) NOT NULL,
  `selling_price` decimal(12,2) NOT NULL,
  `reorder_level` decimal(12,2) NOT NULL DEFAULT '0.00',
  `active` tinyint(1) NOT NULL DEFAULT '1',
  `created_by` bigint DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`product_id`),
  UNIQUE KEY `code` (`code`),
  KEY `fk_prod_created` (`created_by`),
  KEY `idx_prod_category` (`category`),
  KEY `idx_prod_active` (`active`),
  CONSTRAINT `fk_prod_created` FOREIGN KEY (`created_by`) REFERENCES `app_user` (`user_id`),
  CONSTRAINT `chk_prod_price` CHECK (((`purchase_price` > 0) and (`selling_price` > 0)))
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product`
--

LOCK TABLES `product` WRITE;
/*!40000 ALTER TABLE `product` DISABLE KEYS */;
INSERT INTO `product` VALUES (1,'P001','Rice (Miniket)','GRAIN','kg',52.00,60.00,500.00,1,1,'2026-11-25 20:28:15',NULL),(2,'P002','Tomato','VEGETABLE','kg',18.00,26.00,100.00,1,1,'2026-11-25 20:28:15',NULL),(3,'P003','Lentil (Masur)','PULSE','kg',95.00,110.00,50.00,1,1,'2026-11-25 20:28:15',NULL),(4,'P004','Mango','FRUIT','kg',70.00,95.00,50.00,1,1,'2026-11-25 20:28:15',NULL),(5,'P005','Potato','VEGETABLE','kg',22.00,30.00,300.00,1,1,'2026-11-25 20:28:15',NULL),(6,'P006','Banana','FRUIT','kg',30.00,45.00,50.00,1,1,'2026-11-25 20:28:15',NULL);
/*!40000 ALTER TABLE `product` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `quality_check`
--

DROP TABLE IF EXISTS `quality_check`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `quality_check` (
  `check_id` bigint NOT NULL AUTO_INCREMENT,
  `arrival_id` bigint NOT NULL,
  `packaging_ok` tinyint(1) NOT NULL,
  `no_damage` tinyint(1) NOT NULL,
  `quantity_match` tinyint(1) NOT NULL,
  `expiry_valid` tinyint(1) NOT NULL,
  `grade_match` tinyint(1) NOT NULL,
  `checked_by` bigint NOT NULL,
  `checked_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`check_id`),
  UNIQUE KEY `arrival_id` (`arrival_id`),
  KEY `fk_qc_user` (`checked_by`),
  CONSTRAINT `fk_qc_arrival` FOREIGN KEY (`arrival_id`) REFERENCES `arrival` (`arrival_id`),
  CONSTRAINT `fk_qc_user` FOREIGN KEY (`checked_by`) REFERENCES `app_user` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `quality_check`
--

LOCK TABLES `quality_check` WRITE;
/*!40000 ALTER TABLE `quality_check` DISABLE KEYS */;
INSERT INTO `quality_check` VALUES (1,1,1,1,1,1,1,1,'2026-10-02 11:00:00'),(2,2,1,1,1,1,1,1,'2026-10-02 11:10:00'),(3,3,1,1,1,1,1,1,'2026-11-01 10:00:00'),(4,4,1,1,1,1,1,1,'2026-10-08 10:30:00'),(5,5,1,1,1,1,1,1,'2026-10-23 10:00:00'),(6,6,1,1,1,1,1,1,'2026-10-15 12:00:00'),(7,7,1,1,1,1,1,1,'2026-10-12 09:00:00'),(8,9,1,0,1,1,0,1,'2026-11-18 11:00:00');
/*!40000 ALTER TABLE `quality_check` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `receiver`
--

DROP TABLE IF EXISTS `receiver`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `receiver` (
  `receiver_id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `contact_person` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `address` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` enum('NGO','ORPHANAGE','MOSQUE_MADRASA','OTHERS') COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('ACTIVE','INACTIVE') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'ACTIVE',
  `created_by` bigint DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`receiver_id`),
  KEY `fk_rec_created` (`created_by`),
  CONSTRAINT `fk_rec_created` FOREIGN KEY (`created_by`) REFERENCES `app_user` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `receiver`
--

LOCK TABLES `receiver` WRITE;
/*!40000 ALTER TABLE `receiver` DISABLE KEYS */;
INSERT INTO `receiver` VALUES (1,'Hope Orphanage','Nasrin Akter','01811000111','Uttara, Dhaka','ORPHANAGE','ACTIVE',1,'2026-11-25 20:28:15'),(2,'Care NGO','Rashed Khan','01911000222','Mirpur, Dhaka','NGO','ACTIVE',1,'2026-11-25 20:28:15'),(3,'Al-Amin Madrasa','Hafez Karim','01711000333','Tongi, Gazipur','MOSQUE_MADRASA','ACTIVE',1,'2026-11-25 20:28:15');
/*!40000 ALTER TABLE `receiver` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `report_export_log`
--

DROP TABLE IF EXISTS `report_export_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `report_export_log` (
  `export_id` bigint NOT NULL AUTO_INCREMENT,
  `report_type` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `period_from` date DEFAULT NULL,
  `period_to` date DEFAULT NULL,
  `warehouse_id` bigint DEFAULT NULL,
  `exported_by` bigint NOT NULL,
  `exported_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`export_id`),
  KEY `fk_rel_wh` (`warehouse_id`),
  KEY `fk_rel_user` (`exported_by`),
  CONSTRAINT `fk_rel_user` FOREIGN KEY (`exported_by`) REFERENCES `app_user` (`user_id`),
  CONSTRAINT `fk_rel_wh` FOREIGN KEY (`warehouse_id`) REFERENCES `warehouse` (`warehouse_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `report_export_log`
--

LOCK TABLES `report_export_log` WRITE;
/*!40000 ALTER TABLE `report_export_log` DISABLE KEYS */;
INSERT INTO `report_export_log` VALUES (1,'FINANCIAL_REPORT','2026-11-01','2026-11-30',NULL,1,'2026-11-30 22:39:05');
/*!40000 ALTER TABLE `report_export_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sale`
--

DROP TABLE IF EXISTS `sale`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sale` (
  `sale_id` bigint NOT NULL AUTO_INCREMENT,
  `sale_no` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `buyer_id` bigint NOT NULL,
  `product_id` bigint NOT NULL,
  `quantity` decimal(12,2) NOT NULL,
  `rate` decimal(12,2) NOT NULL,
  `purchase_price` decimal(12,2) NOT NULL,
  `total_amount` decimal(14,2) NOT NULL,
  `paid_amount` decimal(14,2) NOT NULL DEFAULT '0.00',
  `payment_status` enum('PAID','DUE') COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('CONFIRMED','CANCELLED') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'CONFIRMED',
  `cancel_reason` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sale_date` date NOT NULL,
  `due_date` date DEFAULT NULL,
  `created_by` bigint NOT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`sale_id`),
  UNIQUE KEY `sale_no` (`sale_no`),
  KEY `fk_sale_product` (`product_id`),
  KEY `fk_sale_user` (`created_by`),
  KEY `idx_sale_date` (`sale_date`,`status`),
  KEY `idx_sale_buyer` (`buyer_id`),
  CONSTRAINT `fk_sale_buyer` FOREIGN KEY (`buyer_id`) REFERENCES `buyer` (`buyer_id`),
  CONSTRAINT `fk_sale_product` FOREIGN KEY (`product_id`) REFERENCES `product` (`product_id`),
  CONSTRAINT `fk_sale_user` FOREIGN KEY (`created_by`) REFERENCES `app_user` (`user_id`),
  CONSTRAINT `chk_sale_paid` CHECK (((`paid_amount` >= 0) and (`paid_amount` <= `total_amount`))),
  CONSTRAINT `chk_sale_qty` CHECK ((`quantity` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sale`
--

LOCK TABLES `sale` WRITE;
/*!40000 ALTER TABLE `sale` DISABLE KEYS */;
INSERT INTO `sale` VALUES (1,'S-0377',1,3,100.00,110.00,95.00,11000.00,11000.00,'PAID','CONFIRMED',NULL,'2026-10-28','2026-11-12',1,'2026-11-25 20:28:15'),(2,'S-0390',2,4,70.00,95.00,70.00,6650.00,6650.00,'PAID','CONFIRMED',NULL,'2026-10-25',NULL,1,'2026-11-25 20:28:15'),(3,'S-0398',1,5,1000.00,30.00,22.00,30000.00,30000.00,'PAID','CONFIRMED',NULL,'2026-11-09',NULL,1,'2026-11-25 20:28:15'),(4,'S-0412',1,1,100.00,60.00,52.00,6000.00,0.00,'DUE','CONFIRMED',NULL,'2026-11-18','2026-12-03',1,'2026-11-25 20:28:15');
/*!40000 ALTER TABLE `sale` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sale_allocation`
--

DROP TABLE IF EXISTS `sale_allocation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sale_allocation` (
  `alloc_id` bigint NOT NULL AUTO_INCREMENT,
  `sale_id` bigint NOT NULL,
  `batch_id` bigint NOT NULL,
  `warehouse_id` bigint NOT NULL,
  `quantity` decimal(12,2) NOT NULL,
  PRIMARY KEY (`alloc_id`),
  KEY `fk_sa_sale` (`sale_id`),
  KEY `fk_sa_batch` (`batch_id`),
  KEY `idx_sa_wh` (`warehouse_id`),
  CONSTRAINT `fk_sa_batch` FOREIGN KEY (`batch_id`) REFERENCES `stock_batch` (`batch_id`),
  CONSTRAINT `fk_sa_sale` FOREIGN KEY (`sale_id`) REFERENCES `sale` (`sale_id`),
  CONSTRAINT `fk_sa_wh` FOREIGN KEY (`warehouse_id`) REFERENCES `warehouse` (`warehouse_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sale_allocation`
--

LOCK TABLES `sale_allocation` WRITE;
/*!40000 ALTER TABLE `sale_allocation` DISABLE KEYS */;
INSERT INTO `sale_allocation` VALUES (1,1,4,1,100.00),(2,2,5,1,70.00),(3,3,6,1,1000.00),(4,4,1,1,100.00);
/*!40000 ALTER TABLE `sale_allocation` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stock_batch`
--

DROP TABLE IF EXISTS `stock_batch`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `stock_batch` (
  `batch_id` bigint NOT NULL AUTO_INCREMENT,
  `arrival_id` bigint NOT NULL,
  `product_id` bigint NOT NULL,
  `warehouse_id` bigint NOT NULL,
  `initial_quantity` decimal(12,2) NOT NULL,
  `remaining_quantity` decimal(12,2) NOT NULL,
  `unit_cost` decimal(12,2) NOT NULL,
  `entry_date` date NOT NULL,
  `expiry_date` date NOT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`batch_id`),
  UNIQUE KEY `arrival_id` (`arrival_id`),
  KEY `idx_sb_product_rem` (`product_id`,`remaining_quantity`),
  KEY `idx_sb_wh_rem` (`warehouse_id`,`remaining_quantity`),
  KEY `idx_sb_expiry` (`expiry_date`),
  CONSTRAINT `fk_sb_arrival` FOREIGN KEY (`arrival_id`) REFERENCES `arrival` (`arrival_id`),
  CONSTRAINT `fk_sb_product` FOREIGN KEY (`product_id`) REFERENCES `product` (`product_id`),
  CONSTRAINT `fk_sb_wh` FOREIGN KEY (`warehouse_id`) REFERENCES `warehouse` (`warehouse_id`),
  CONSTRAINT `chk_sb_remaining` CHECK ((`remaining_quantity` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stock_batch`
--

LOCK TABLES `stock_batch` WRITE;
/*!40000 ALTER TABLE `stock_batch` DISABLE KEYS */;
INSERT INTO `stock_batch` VALUES (1,1,1,1,1050.00,900.00,52.00,'2026-10-02','2026-12-03','2026-11-25 20:28:15'),(2,2,1,2,300.00,300.00,52.00,'2026-10-02','2026-12-04','2026-11-25 20:28:15'),(3,3,2,2,270.00,120.00,18.00,'2026-11-01','2026-11-23','2026-11-25 20:28:15'),(4,4,3,1,140.00,20.00,95.00,'2026-10-08','2026-12-01','2026-11-25 20:28:15'),(5,5,4,1,70.00,0.00,70.00,'2026-10-23','2026-11-19','2026-11-25 20:28:15'),(6,6,5,1,3270.00,1700.00,22.00,'2026-10-15','2026-12-02','2026-11-25 20:28:15'),(7,7,6,1,180.00,60.00,30.00,'2026-10-12','2026-11-24','2026-11-25 20:28:15');
/*!40000 ALTER TABLE `stock_batch` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stock_transaction`
--

DROP TABLE IF EXISTS `stock_transaction`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `stock_transaction` (
  `txn_id` bigint NOT NULL AUTO_INCREMENT,
  `product_id` bigint NOT NULL,
  `batch_id` bigint NOT NULL,
  `warehouse_id` bigint NOT NULL,
  `txn_type` enum('ARRIVAL','SALE','SALE_CANCEL','DONATION','DONATION_CANCEL') COLLATE utf8mb4_unicode_ci NOT NULL,
  `quantity` decimal(12,2) NOT NULL,
  `ref_type` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ref_id` bigint DEFAULT NULL,
  `txn_date` datetime NOT NULL,
  `user_id` bigint DEFAULT NULL,
  PRIMARY KEY (`txn_id`),
  KEY `fk_st_product` (`product_id`),
  KEY `fk_st_batch` (`batch_id`),
  KEY `fk_st_wh` (`warehouse_id`),
  KEY `fk_st_user` (`user_id`),
  KEY `idx_st_date` (`txn_date`),
  CONSTRAINT `fk_st_batch` FOREIGN KEY (`batch_id`) REFERENCES `stock_batch` (`batch_id`),
  CONSTRAINT `fk_st_product` FOREIGN KEY (`product_id`) REFERENCES `product` (`product_id`),
  CONSTRAINT `fk_st_user` FOREIGN KEY (`user_id`) REFERENCES `app_user` (`user_id`),
  CONSTRAINT `fk_st_wh` FOREIGN KEY (`warehouse_id`) REFERENCES `warehouse` (`warehouse_id`)
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stock_transaction`
--

LOCK TABLES `stock_transaction` WRITE;
/*!40000 ALTER TABLE `stock_transaction` DISABLE KEYS */;
INSERT INTO `stock_transaction` VALUES (1,1,1,1,'ARRIVAL',1050.00,'ARRIVAL',1,'2026-10-02 11:00:00',1),(2,1,2,2,'ARRIVAL',300.00,'ARRIVAL',2,'2026-10-02 11:10:00',1),(3,2,3,2,'ARRIVAL',270.00,'ARRIVAL',3,'2026-11-01 10:00:00',1),(4,3,4,1,'ARRIVAL',140.00,'ARRIVAL',4,'2026-10-08 10:30:00',1),(5,4,5,1,'ARRIVAL',70.00,'ARRIVAL',5,'2026-10-23 10:00:00',1),(6,5,6,1,'ARRIVAL',3270.00,'ARRIVAL',6,'2026-10-15 12:00:00',1),(7,6,7,1,'ARRIVAL',180.00,'ARRIVAL',7,'2026-10-12 09:00:00',1),(8,3,4,1,'SALE',100.00,'SALE',1,'2026-10-28 00:00:00',1),(9,4,5,1,'SALE',70.00,'SALE',2,'2026-10-25 00:00:00',1),(10,5,6,1,'SALE',1000.00,'SALE',3,'2026-11-09 00:00:00',1),(11,1,1,1,'SALE',100.00,'SALE',4,'2026-11-18 00:00:00',1),(15,6,7,1,'DONATION',40.00,'DONATION',1,'2026-10-12 00:00:00',1),(16,5,6,1,'DONATION',70.00,'DONATION',2,'2026-10-20 00:00:00',1),(17,1,1,1,'DONATION',50.00,'DONATION',3,'2026-10-28 00:00:00',1),(18,2,3,2,'DONATION',60.00,'DONATION',4,'2026-11-03 00:00:00',1),(19,2,3,2,'DONATION',90.00,'DONATION',5,'2026-11-08 00:00:00',1),(20,6,7,1,'DONATION',80.00,'DONATION',6,'2026-11-14 00:00:00',1),(21,5,6,1,'DONATION',200.00,'DONATION',7,'2026-11-19 00:00:00',1),(22,3,4,1,'DONATION',20.00,'DONATION',8,'2026-11-30 22:11:15',1),(23,5,6,1,'DONATION',300.00,'DONATION',9,'2026-11-30 22:18:31',1);
/*!40000 ALTER TABLE `stock_transaction` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `trip`
--

DROP TABLE IF EXISTS `trip`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `trip` (
  `trip_id` bigint NOT NULL AUTO_INCREMENT,
  `trip_no` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `driver_id` bigint NOT NULL,
  `origin` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `destination` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `trip_date` date NOT NULL,
  `status` enum('PLANNED','ONGOING','DELIVERED','CANCELLED') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'PLANNED',
  `warehouse_id` bigint DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`trip_id`),
  UNIQUE KEY `trip_no` (`trip_no`),
  KEY `fk_trip_driver` (`driver_id`),
  KEY `fk_trip_wh` (`warehouse_id`),
  KEY `idx_trip_status` (`status`,`trip_date`),
  CONSTRAINT `fk_trip_driver` FOREIGN KEY (`driver_id`) REFERENCES `driver` (`driver_id`),
  CONSTRAINT `fk_trip_wh` FOREIGN KEY (`warehouse_id`) REFERENCES `warehouse` (`warehouse_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `trip`
--

LOCK TABLES `trip` WRITE;
/*!40000 ALTER TABLE `trip` DISABLE KEYS */;
INSERT INTO `trip` VALUES (1,'T-029',6,'Narayanganj','Dhaka','2026-11-05','DELIVERED',2,'2026-11-25 20:28:15'),(2,'T-030',3,'Savar','Dhaka','2026-11-11','DELIVERED',3,'2026-11-25 20:28:15'),(3,'T-031',1,'Dhaka','Gazipur','2026-11-15','DELIVERED',1,'2026-11-25 20:28:15'),(4,'T-032',4,'Gazipur','Dhaka','2026-11-20','DELIVERED',1,'2026-11-25 20:28:15'),(5,'T-033',5,'Dhaka','Savar','2026-11-22','ONGOING',3,'2026-11-25 20:28:15');
/*!40000 ALTER TABLE `trip` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `trip_cost`
--

DROP TABLE IF EXISTS `trip_cost`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `trip_cost` (
  `trip_cost_id` bigint NOT NULL AUTO_INCREMENT,
  `trip_id` bigint NOT NULL,
  `fuel_cost` decimal(12,2) NOT NULL DEFAULT '0.00',
  `driver_cost` decimal(12,2) NOT NULL DEFAULT '0.00',
  `other_cost` decimal(12,2) NOT NULL DEFAULT '0.00',
  `total_cost` decimal(14,2) NOT NULL,
  `note` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_by` bigint NOT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` bigint DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`trip_cost_id`),
  UNIQUE KEY `trip_id` (`trip_id`),
  KEY `fk_tc_created` (`created_by`),
  KEY `fk_tc_updated` (`updated_by`),
  CONSTRAINT `fk_tc_created` FOREIGN KEY (`created_by`) REFERENCES `app_user` (`user_id`),
  CONSTRAINT `fk_tc_trip` FOREIGN KEY (`trip_id`) REFERENCES `trip` (`trip_id`),
  CONSTRAINT `fk_tc_updated` FOREIGN KEY (`updated_by`) REFERENCES `app_user` (`user_id`),
  CONSTRAINT `chk_tc_costs` CHECK (((`fuel_cost` >= 0) and (`driver_cost` >= 0) and (`other_cost` >= 0)))
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `trip_cost`
--

LOCK TABLES `trip_cost` WRITE;
/*!40000 ALTER TABLE `trip_cost` DISABLE KEYS */;
INSERT INTO `trip_cost` VALUES (1,2,2100.00,1200.00,0.00,3300.00,NULL,1,'2026-11-25 20:28:15',NULL,NULL),(2,3,3200.00,1500.00,300.00,5000.00,'Toll included',1,'2026-11-25 20:28:15',NULL,NULL);
/*!40000 ALTER TABLE `trip_cost` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `v_buyer_summary`
--

DROP TABLE IF EXISTS `v_buyer_summary`;
/*!50001 DROP VIEW IF EXISTS `v_buyer_summary`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_buyer_summary` AS SELECT 
 1 AS `buyer_id`,
 1 AS `name`,
 1 AS `total_purchase`,
 1 AS `total_paid`,
 1 AS `total_due`,
 1 AS `last_purchase`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_stock_by_warehouse`
--

DROP TABLE IF EXISTS `v_stock_by_warehouse`;
/*!50001 DROP VIEW IF EXISTS `v_stock_by_warehouse`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_stock_by_warehouse` AS SELECT 
 1 AS `warehouse`,
 1 AS `code`,
 1 AS `product`,
 1 AS `stock_kg`,
 1 AS `stock_value`,
 1 AS `nearest_expiry`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `warehouse`
--

DROP TABLE IF EXISTS `warehouse`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `warehouse` (
  `warehouse_id` bigint NOT NULL AUTO_INCREMENT,
  `code_number` int NOT NULL,
  `code` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `location` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `in_charge` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `capacity_kg` decimal(12,2) NOT NULL,
  `active` tinyint(1) NOT NULL DEFAULT '1',
  `created_by` bigint DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` bigint DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`warehouse_id`),
  UNIQUE KEY `code_number` (`code_number`),
  UNIQUE KEY `code` (`code`),
  UNIQUE KEY `name` (`name`),
  KEY `fk_wh_created` (`created_by`),
  KEY `fk_wh_updated` (`updated_by`),
  KEY `idx_wh_active` (`active`),
  CONSTRAINT `fk_wh_created` FOREIGN KEY (`created_by`) REFERENCES `app_user` (`user_id`),
  CONSTRAINT `fk_wh_updated` FOREIGN KEY (`updated_by`) REFERENCES `app_user` (`user_id`),
  CONSTRAINT `chk_wh_capacity` CHECK ((`capacity_kg` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `warehouse`
--

LOCK TABLES `warehouse` WRITE;
/*!40000 ALTER TABLE `warehouse` DISABLE KEYS */;
INSERT INTO `warehouse` VALUES (1,1,'WH-01','Warehouse A','Gazipur','Abdul Karim',12000.00,1,1,'2026-11-25 20:28:15',NULL,NULL),(2,2,'WH-02','Warehouse B','Narayanganj','Salma Begum',9000.00,1,1,'2026-11-25 20:28:15',1,'2026-11-27 11:57:18'),(3,3,'WH-03','Warehouse C','Savar','Mizan Rahman',5000.00,1,1,'2026-11-25 20:28:15',1,'2026-11-27 12:09:06');
/*!40000 ALTER TABLE `warehouse` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Final view structure for view `v_buyer_summary`
--

/*!50001 DROP VIEW IF EXISTS `v_buyer_summary`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_buyer_summary` AS select `b`.`buyer_id` AS `buyer_id`,`b`.`name` AS `name`,coalesce(sum(`s`.`total_amount`),0) AS `total_purchase`,coalesce(sum(`s`.`paid_amount`),0) AS `total_paid`,coalesce(sum((`s`.`total_amount` - `s`.`paid_amount`)),0) AS `total_due`,max(`s`.`sale_date`) AS `last_purchase` from (`buyer` `b` left join `sale` `s` on(((`s`.`buyer_id` = `b`.`buyer_id`) and (`s`.`status` = 'CONFIRMED')))) group by `b`.`buyer_id`,`b`.`name` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_stock_by_warehouse`
--

/*!50001 DROP VIEW IF EXISTS `v_stock_by_warehouse`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_stock_by_warehouse` AS select `w`.`name` AS `warehouse`,`p`.`code` AS `code`,`p`.`name` AS `product`,sum(`b`.`remaining_quantity`) AS `stock_kg`,sum((`b`.`remaining_quantity` * `b`.`unit_cost`)) AS `stock_value`,min((case when (`b`.`remaining_quantity` > 0) then `b`.`expiry_date` end)) AS `nearest_expiry` from ((`stock_batch` `b` join `product` `p` on((`p`.`product_id` = `b`.`product_id`))) join `warehouse` `w` on((`w`.`warehouse_id` = `b`.`warehouse_id`))) group by `w`.`name`,`p`.`code`,`p`.`name` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-23 16:50:58
