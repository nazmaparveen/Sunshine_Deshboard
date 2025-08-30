-- MySQL dump 10.13  Distrib 8.0.41, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: rwa
-- ------------------------------------------------------
-- Server version	9.2.0

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `cart_items`
--

DROP TABLE IF EXISTS `cart_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cart_items` (
  `cartItem_id` int NOT NULL AUTO_INCREMENT,
  `cart_id` int NOT NULL,
  `product_id` int NOT NULL,
  `quantity` int DEFAULT '1',
  `total_price` float DEFAULT '0',
  `is_active` tinyint(1) DEFAULT '1',
  `is_deleted` tinyint(1) DEFAULT '0',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `created_by` int DEFAULT NULL,
  `updated_by` int DEFAULT NULL,
  PRIMARY KEY (`cartItem_id`),
  KEY `cart_id` (`cart_id`),
  KEY `product_id` (`product_id`),
  CONSTRAINT `cart_items_ibfk_1` FOREIGN KEY (`cart_id`) REFERENCES `carts` (`cart_id`) ON DELETE CASCADE,
  CONSTRAINT `cart_items_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cart_items`
--

LOCK TABLES `cart_items` WRITE;
/*!40000 ALTER TABLE `cart_items` DISABLE KEYS */;
INSERT INTO `cart_items` VALUES (8,1,6,4,0,1,0,'2025-04-11 17:46:24','2025-05-11 17:05:08',7,NULL),(9,1,2,4,0,1,0,'2025-04-13 14:51:02','2025-04-27 18:30:45',7,NULL),(10,1,3,3,0,1,0,'2025-04-13 14:51:09','2025-05-11 17:05:08',7,NULL),(11,1,5,53,0,1,0,'2025-04-21 10:38:35','2025-04-27 18:30:45',7,NULL),(14,1,8,4,0,1,0,'2025-04-27 18:29:01','2025-05-11 17:05:08',7,NULL),(15,1,9,1,0,1,0,'2025-05-01 06:20:33','2025-05-11 17:05:08',7,NULL),(16,1,11,1,0,1,0,'2025-05-06 15:55:15','2025-05-11 17:05:08',7,NULL),(17,1,18,1,0,1,0,'2025-05-11 17:06:24','2025-05-17 07:24:49',7,NULL),(18,1,20,1,0,1,0,'2025-05-11 17:23:32','2025-05-17 07:24:49',7,NULL),(19,1,35,1,0,1,0,'2025-05-17 07:10:17','2025-05-17 07:24:49',7,NULL),(20,1,17,1,0,1,0,'2025-05-17 13:52:12','2025-05-18 09:43:39',7,NULL),(21,1,34,1,0,1,0,'2025-05-17 14:48:46','2025-05-18 09:43:39',7,NULL),(22,1,37,1,5,1,0,'2025-05-17 14:57:23','2025-05-17 15:35:41',7,NULL),(23,1,38,1,0,1,0,'2025-05-17 15:24:50','2025-06-27 15:21:02',7,NULL),(25,1,39,1,0,1,0,'2025-05-18 09:40:45','2025-06-24 10:02:40',7,NULL);
/*!40000 ALTER TABLE `cart_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `carts`
--

DROP TABLE IF EXISTS `carts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `carts` (
  `cart_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `is_active` tinyint(1) DEFAULT '1',
  `is_deleted` tinyint(1) DEFAULT '0',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `created_by` int DEFAULT NULL,
  `updated_by` int DEFAULT NULL,
  PRIMARY KEY (`cart_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `carts`
--

LOCK TABLES `carts` WRITE;
/*!40000 ALTER TABLE `carts` DISABLE KEYS */;
INSERT INTO `carts` VALUES (1,7,1,0,'2025-04-11 13:12:55','2025-04-11 13:12:55',7,NULL),(2,10,0,0,'2025-04-23 19:22:10','2025-04-23 19:22:10',7,NULL),(3,10,0,0,'2025-04-23 19:25:39','2025-04-23 19:25:39',7,NULL);
/*!40000 ALTER TABLE `carts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products` (
  `product_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `price` float NOT NULL,
  `image_url` varchar(255) DEFAULT NULL,
  `stock` int DEFAULT '0',
  `is_active` tinyint(1) DEFAULT '1',
  `is_deleted` tinyint(1) DEFAULT '0',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `created_by` int DEFAULT NULL,
  `updated_by` int DEFAULT NULL,
  PRIMARY KEY (`product_id`)
) ENGINE=InnoDB AUTO_INCREMENT=50 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES (1,'n','string',5000,'https://rb.gy/9vftuy',0,0,1,'2025-04-11 13:11:48','2025-04-20 15:47:02',7,7),(2,'mobile','string',440,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTuPHpSdfNeDZNgHvzwLobDXioZU0qoPJDSsA&s',50,0,1,'2025-04-11 16:54:54','2025-04-20 15:44:49',7,NULL),(3,'laptop','string',440,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRw7p2GSN6YX1Pt-SgBbxQ1bwFNkP3jyBsnOA&s',50,0,1,'2025-04-11 16:57:27','2025-05-11 16:27:38',7,NULL),(4,'ipad','string',800000,'https://images.hindustantimes.com/img/2024/07/23/550x309/iPad_Air_2024_What_is_new_and_8_key_features_1721744262819_1721744270847.jpeg',10,0,1,'2025-04-11 17:40:25','2025-04-20 15:54:34',7,NULL),(5,'Macbook','string',1200000,'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8bWFjYm9vayUyMHByb3xlbnwwfHwwfHx8MA%3D%3D',80,0,1,'2025-04-11 17:43:02','2025-04-20 17:46:07',7,NULL),(6,'Samsung Galaxy','string',1500000,'https://ke.jumia.is/unsafe/fit-in/500x500/filters:fill(white)/product/81/4152712/1.jpg?9163',10,0,1,'2025-04-11 17:46:12','2025-05-11 15:56:52',7,NULL),(7,'hello','naz',10000,'https://rb.gy/9vftuy',0,0,1,'2025-04-20 15:50:43','2025-04-20 15:55:45',7,NULL),(8,'sh','sp',880,'https://rb.gy/9vftuy',80,0,1,'2025-04-27 18:20:10','2025-05-11 15:57:22',7,NULL),(9,'NAZMA PARVEEN','hfh',500,'gdhdhhgf',5000,0,1,'2025-05-01 06:19:24','2025-05-11 15:58:22',7,NULL),(10,'NAZMA PARVEEN','hfh',500,'ggg',5000,0,1,'2025-05-01 06:21:27','2025-05-11 15:57:40',7,NULL),(11,'NAZMA PARVEEN','hfh',500,'https://shorturl.at/cdPLk',10,0,1,'2025-05-06 15:24:40','2025-05-11 16:26:55',7,NULL),(12,'NAZMA PARVEEN','hgr',1000,'https://shorturl.at/cdPLk',26,0,1,'2025-05-06 15:26:28','2025-05-11 16:29:24',7,NULL),(13,'sony','hi',200000,'https://shorturl.at/cdPLk',500,0,1,'2025-05-06 15:27:17','2025-05-11 16:28:03',7,NULL),(14,'Samsung Galaxy','string',1500000,'https://ke.jumia.is/unsafe/fit-in/500x500/filters:fill(white)/product/81/4152712/1.jpg?9163',10,0,1,'2025-05-06 15:54:35','2025-05-11 15:57:58',7,NULL),(15,'nazma parveen','string',5,'https://ke.jumia.is/unsafe/fit-in/500x500/filters:fill(white)/product/81/4152712/1.jpg?9163',7,0,1,'2025-05-11 16:28:34','2025-05-11 17:02:57',7,NULL),(16,'nazma parveen','string',5,'https://ke.jumia.is/unsafe/fit-in/500x500/filters:fill(white)/product/81/4152712/1.jpg?9163',7,0,1,'2025-05-11 16:29:58','2025-05-11 17:02:38',7,NULL),(17,'Nazma Parveen','string',5,'https://ke.jumia.is/unsafe/fit-in/500x500/filters:fill(white)/product/81/4152712/1.jpg?9163',2,0,1,'2025-05-11 17:04:14','2025-05-18 09:27:40',7,NULL),(18,'Nazma parveen','t3f',4,'https://ke.jumia.is/unsafe/fit-in/500x500/filters:fill(white)/product/81/4152712/1.jpg?9163',5,0,1,'2025-05-11 17:04:52','2025-05-11 17:13:44',7,NULL),(19,'Nazma parveen','t3f',4,'https://ke.jumia.is/unsafe/fit-in/500x500/filters:fill(white)/product/81/4152712/1.jpg?9163',5,0,1,'2025-05-11 17:06:31','2025-05-11 17:10:17',7,NULL),(20,'sony','string',45,'https://ke.jumia.is/unsafe/fit-in/500x500/filters:fill(white)/product/81/4152712/1.jpg?9163',5,0,1,'2025-05-11 17:14:17','2025-05-11 18:21:11',7,NULL),(21,'sony','string',45,'https://ke.jumia.is/unsafe/fit-in/500x500/filters:fill(white)/product/81/4152712/1.jpg?9163',5,0,1,'2025-05-11 17:23:51','2025-05-11 17:26:49',7,NULL),(22,'sony','string',45,'https://ke.jumia.is/unsafe/fit-in/500x500/filters:fill(white)/product/81/4152712/1.jpg?9163',5,0,1,'2025-05-11 17:26:27','2025-05-11 18:12:34',7,NULL),(23,'Nazma Parveen','string',5,'https://ke.jumia.is/unsafe/fit-in/500x500/filters:fill(white)/product/81/4152712/1.jpg?9163',2,0,1,'2025-05-11 18:19:00','2025-05-11 18:20:56',7,NULL),(24,'Nazma Parveen','string',5,'https://ke.jumia.is/unsafe/fit-in/500x500/filters:fill(white)/product/81/4152712/1.jpg?9163',2,0,1,'2025-05-11 18:25:53','2025-05-15 14:22:08',7,NULL),(25,'s Parveen','string',5,'https://ke.jumia.is/unsafe/fit-in/500x500/filters:fill(white)/product/81/4152712/1.jpg?9163',2,0,1,'2025-05-11 18:27:22','2025-05-11 18:35:30',7,NULL),(26,'Nazma Parveen','string',5,'https://ke.jumia.is/unsafe/fit-in/500x500/filters:fill(white)/product/81/4152712/1.jpg?9163',2,0,1,'2025-05-11 18:58:39','2025-05-14 03:38:51',7,NULL),(27,'sony Parveen','string',5,'https://ke.jumia.is/unsafe/fit-in/500x500/filters:fill(white)/product/81/4152712/1.jpg?9163',2,0,1,'2025-05-14 03:38:20','2025-05-14 03:45:06',7,NULL),(28,'Nazma Parveen','string',5,'https://ke.jumia.is/unsafe/fit-in/500x500/filters:fill(white)/product/81/4152712/1.jpg?9163',2,0,1,'2025-05-14 04:01:37','2025-05-14 18:20:44',7,NULL),(29,'Nazma Parveen','string',5,'https://ke.jumia.is/unsafe/fit-in/500x500/filters:fill(white)/product/81/4152712/1.jpg?9163',2,0,1,'2025-05-14 18:20:56','2025-05-15 14:21:54',7,NULL),(30,'Nazma Parveen','string',5,'https://ke.jumia.is/unsafe/fit-in/500x500/filters:fill(white)/product/81/4152712/1.jpg?9163',2,0,1,'2025-05-15 14:22:19','2025-05-15 14:36:48',7,NULL),(31,'ss','t3f',45,'https://ke.jumia.is/unsafe/fit-in/500x500/filters:fill(white)/product/81/4152712/1.jpg?9163',6,0,1,'2025-05-15 14:22:49','2025-05-15 14:23:09',7,NULL),(32,'Nazma Parveen','string',5,'https://ke.jumia.is/unsafe/fit-in/500x500/filters:fill(white)/product/81/4152712/1.jpg?9163',2,0,1,'2025-05-15 14:37:02','2025-05-15 14:38:31',7,NULL),(33,'Nazma parveen','string',9,'https://ke.jumia.is/unsafe/fit-in/500x500/filters:fill(white)/product/81/4152712/1.jpg?9163',9,0,1,'2025-05-15 15:01:11','2025-05-17 05:51:56',7,NULL),(34,'Nazma parveen','76',7,'https://ke.jumia.is/unsafe/fit-in/500x500/filters:fill(white)/product/81/4152712/1.jpg?9163',6,0,1,'2025-05-15 15:03:49','2025-05-18 09:21:02',7,NULL),(35,'Nazma parveen','string',55,'https://ke.jumia.is/unsafe/fit-in/500x500/filters:fill(white)/product/81/4152712/1.jpg?9163',5,0,1,'2025-05-15 15:07:06','2025-05-17 07:13:49',7,NULL),(36,'Nazma parveen','string',55,'https://ke.jumia.is/unsafe/fit-in/500x500/filters:fill(white)/product/81/4152712/1.jpg?9163',5,0,1,'2025-05-17 07:13:54','2025-05-17 15:02:41',7,NULL),(37,'Nazma Parveen','string',5,'https://ke.jumia.is/unsafe/fit-in/500x500/filters:fill(white)/product/81/4152712/1.jpg?9163',2,0,0,'2025-05-17 13:39:22','2025-05-17 13:39:22',7,NULL),(38,'Naz','string',55,'https://ke.jumia.is/unsafe/fit-in/500x500/filters:fill(white)/product/81/4152712/1.jpg?9163',5,0,1,'2025-05-17 15:02:21','2025-06-26 15:29:07',7,NULL),(39,'Nazma parveen','76',7,'https://ke.jumia.is/unsafe/fit-in/500x500/filters:fill(white)/product/81/4152712/1.jpg?9163',6,0,1,'2025-05-18 09:20:48','2025-06-24 08:00:05',7,NULL),(40,'test','t3f',21,'https://ke.jumia.is/unsafe/fit-in/500x500/filters:fill(white)/product/81/4152712/1.jpg?9163',20,0,1,'2025-06-24 07:58:44','2025-06-24 10:04:17',7,NULL),(41,'test','t3f',21,'https://ke.jumia.is/unsafe/fit-in/500x500/filters:fill(white)/product/81/4152712/1.jpg?9163',20,0,1,'2025-06-24 10:04:13','2025-06-24 10:18:40',7,NULL),(42,'test','t3f',21,'https://ke.jumia.is/unsafe/fit-in/500x500/filters:fill(white)/product/81/4152712/1.jpg?9163',20,0,1,'2025-06-24 10:04:21','2025-06-25 17:57:39',7,NULL),(43,'Nazma Parveen','t3f',55,'https://ke.jumia.is/unsafe/fit-in/500x500/filters:fill(white)/product/81/4152712/1.jpg?9163',8,0,1,'2025-06-25 17:47:01','2025-06-25 18:51:53',7,NULL),(44,'Naz','string',55,'https://ke.jumia.is/unsafe/fit-in/500x500/filters:fill(white)/product/81/4152712/1.jpg?9163',5,0,1,'2025-06-26 14:50:33','2025-06-26 15:26:03',7,NULL),(45,'Parveen','string',5,'https://ke.jumia.is/unsafe/fit-in/500x500/filters:fill(white)/product/81/4152712/1.jpg?9163',2,0,1,'2025-06-26 15:29:22','2025-06-26 15:30:16',7,NULL),(46,'Naz','string',5,'https://ke.jumia.is/unsafe/fit-in/500x500/filters:fill(white)/product/81/4152712/1.jpg?9163',2,0,0,'2025-06-26 15:29:39','2025-06-26 15:29:39',7,NULL),(47,'sony','string',5,'https://ke.jumia.is/unsafe/fit-in/500x500/filters:fill(white)/product/81/4152712/1.jpg?9163',2,0,1,'2025-06-26 15:29:55','2025-06-26 18:15:02',7,NULL),(48,'Naz','string',5,'https://ke.jumia.is/unsafe/fit-in/500x500/filters:fill(white)/product/81/4152712/1.jpg?9163',2,0,1,'2025-06-26 18:15:11','2025-06-26 18:49:06',7,NULL),(49,'Naz','string',5,'https://ke.jumia.is/unsafe/fit-in/500x500/filters:fill(white)/product/81/4152712/1.jpg?9163',2,0,0,'2025-06-26 18:49:11','2025-06-26 18:49:11',7,NULL);
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `roles`
--

DROP TABLE IF EXISTS `roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `roles` (
  `role_id` int NOT NULL AUTO_INCREMENT,
  `role_name` varchar(255) NOT NULL,
  `is_active` tinyint(1) DEFAULT '1',
  `is_deleted` tinyint(1) DEFAULT '0',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `created_by` int DEFAULT NULL,
  `updated_by` int DEFAULT NULL,
  PRIMARY KEY (`role_id`),
  UNIQUE KEY `role_name` (`role_name`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `roles`
--

LOCK TABLES `roles` WRITE;
/*!40000 ALTER TABLE `roles` DISABLE KEYS */;
INSERT INTO `roles` VALUES (1,'superadmin',1,0,'2025-03-19 22:02:49','2025-03-19 22:10:50',NULL,NULL),(4,'admin',1,0,'2025-03-19 22:02:49','2025-03-19 22:02:49',NULL,NULL),(9,'customer',1,0,'2025-03-19 16:49:37','2025-03-19 16:49:37',7,NULL);
/*!40000 ALTER TABLE `roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sunshine`
--

DROP TABLE IF EXISTS `sunshine`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sunshine` (
  `id` int NOT NULL AUTO_INCREMENT,
  `timestamp` datetime DEFAULT CURRENT_TIMESTAMP,
  `sunshine_duration` int DEFAULT NULL,
  `source` varchar(255) DEFAULT 'WeatherStation-X',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='sunshine';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sunshine`
--

LOCK TABLES `sunshine` WRITE;
/*!40000 ALTER TABLE `sunshine` DISABLE KEYS */;
INSERT INTO `sunshine` VALUES (1,'2025-08-30 17:55:31',120,'WeatherStation-Y'),(2,'2025-08-30 17:56:27',150,'WeatherStation-x'),(3,'2025-08-30 17:57:11',90,'WeatherStation-X'),(4,'2025-08-30 17:57:11',120,'WeatherStation-Y'),(5,'2025-08-30 17:57:11',45,'WeatherStation-Z');
/*!40000 ALTER TABLE `sunshine` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `user_id` int NOT NULL AUTO_INCREMENT,
  `email` varchar(255) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `user_name` varchar(255) NOT NULL,
  `phone_number` varchar(20) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT '1',
  `is_deleted` tinyint(1) DEFAULT '0',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `created_by` int DEFAULT NULL,
  `updated_by` int DEFAULT NULL,
  `role_id` int DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `email` (`email`),
  KEY `role_id` (`role_id`),
  CONSTRAINT `users_ibfk_1` FOREIGN KEY (`role_id`) REFERENCES `roles` (`role_id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=142 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (7,'nazabc2020@gmail.com','$2b$12$5kmeNg18YmkkegTGa/1MgumAfSvxRe9d5xSoqybpPYraHvHr0YLdO','superadmin',NULL,0,0,'2025-03-19 16:41:38','2025-03-19 16:41:38',NULL,NULL,1,NULL),(9,'sony@gmail.com','$2b$12$hxWrMXbwaoNlUCU5iNFD8OemyJpO9bBVxQZDSaQxWantg3qL.E9YO','sony','1111',0,1,'2025-06-22 15:21:07','2025-06-24 15:40:47',7,NULL,4,NULL),(10,'ram@gmail.com','$2b$12$de1lsRgPPnPaRoIOstUy7elnZj1d3l79aKdhX6LZOu/1tdcVua9vS','ram','9999',1,0,'2025-06-22 18:19:45','2025-06-22 18:19:45',7,NULL,9,NULL),(11,'string','$2b$12$NEtCd1roih45x32iHZXYV.s9EGSgswIbWUsOWe/EwsRnuS361iV2G','helo','0',0,1,'2025-06-24 07:55:16','2025-06-24 08:13:31',7,NULL,4,NULL),(12,'123@gmail.com','$2b$12$xlgBWN3kqrZ1ap8nJtJwIOYXI785EYh.ZHdSUu.t4BY5EgVgUpOga','helo','98',0,1,'2025-06-24 07:56:47','2025-06-27 16:21:12',7,NULL,9,NULL),(15,'naz@gmail.com','$2b$12$ecLiZMzOuiYDxzLBPK5kY.3q.VEcP4GML1H19/jnz4Y6YpMXdPRFi','nazya','987654321',0,1,'2025-06-24 10:26:47','2025-06-27 16:20:16',7,NULL,4,NULL),(16,'faiz@gmail.com','$2b$12$u94gkICFJISxahdnW.ZXguX7SLl18Pu0xgyG0GhmihlMjrN1BE7JG','faiz','987654321',0,0,'2025-06-24 15:46:57','2025-06-24 15:46:57',7,NULL,4,NULL),(17,'n@gmail.com','$2b$12$Aa41tSYlwvlACIEIOecXCOZxVlAz52aCcV5rLqUYSzXmbgnJZDdYa','np','987654321',0,1,'2025-06-25 13:28:23','2025-06-27 16:25:51',7,NULL,9,NULL),(25,'one@gmail.com','$2b$12$NNS7QG2EhvO6MF6TAmJQtuNMJri5GQQ45549POoFfAnjd7vWXfbYK','sony parveen','9749176698',0,1,'2025-06-25 14:28:55','2025-06-27 16:20:40',7,NULL,4,NULL),(26,'sonyparveen1706@gmail.com','$2b$12$wux7nAWJCSw.aBwycdgI2u1DHVmwFRhCqzVy1GO60oAMJJcq4hBU.','shwz','9749176698',0,1,'2025-06-25 15:59:24','2025-06-27 16:20:22',7,NULL,4,NULL),(53,'123naz@gmail.com','$2b$12$re.uPqZ23I3hC8BuJNiejO6Psu50ei6UcQD3ejEpBePR6ChvCdd7a','hello','9876543210',0,1,'2025-06-26 15:17:18','2025-06-27 16:20:28',7,NULL,9,NULL),(97,'sujata@gmail.com','$2b$12$6IdbQ.oX7ohxQRnGhtQKFucUjQ4qZC7hpd5Tbn.SDk1EJHBSVpOVy','sujata','9999345514',0,1,'2025-06-26 17:12:34','2025-06-27 16:20:25',7,NULL,9,NULL),(98,'am 123@gmail.com','$2b$12$TYz2e1dkaDvLV5LRaZ9M2eqqZ0xVnZA54dsIVl.A8I3PLF1hbAWzm','amrita','9876543210',0,1,'2025-06-26 17:13:45','2025-06-27 16:20:30',7,NULL,9,NULL),(136,'hi@gmail.com','$2b$12$tQSdlncBLtvRRiSbg638ieRNvfsrYr66D1t7cBpXMZwFaN0515uCy','hi','9876543210',0,1,'2025-06-27 16:27:38','2025-06-27 16:28:28',7,NULL,9,NULL),(141,'dhriti@ovntech.com','$2b$12$tXuFoN.pL6gmPustyuJ8je6oR586KCcK1Dq9wYWZPe3iXSIeMgqnG','superadmin',NULL,0,0,'2025-08-28 14:05:04','2025-08-28 14:05:04',NULL,NULL,1,NULL);
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-08-30 18:05:21
