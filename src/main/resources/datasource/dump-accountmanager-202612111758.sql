-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: accountmanager
-- ------------------------------------------------------
-- Server version	8.0.46-0ubuntu0.24.04.6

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
-- Table structure for table `account_groups`
--

DROP TABLE IF EXISTS `account_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `account_groups` (
  `account_id` bigint NOT NULL,
  `group_id` bigint NOT NULL,
  PRIMARY KEY (`account_id`,`group_id`),
  KEY `fk_ag_group` (`group_id`),
  CONSTRAINT `fk_ag_account` FOREIGN KEY (`account_id`) REFERENCES `accounts` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_ag_group` FOREIGN KEY (`group_id`) REFERENCES `groups` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `account_groups`
--

LOCK TABLES `account_groups` WRITE;
/*!40000 ALTER TABLE `account_groups` DISABLE KEYS */;
INSERT INTO `account_groups` VALUES (2,1),(4,1),(13,1),(14,1),(25,1),(37,1),(41,1),(2,2),(12,2),(16,2),(19,2),(24,2),(25,2),(27,2),(29,2),(34,2),(42,2),(45,2),(3,3),(15,3),(19,3),(30,3),(31,3),(38,3),(13,4),(15,4),(16,4),(22,4),(24,4),(34,4),(35,4),(42,4),(43,4),(46,4),(47,4),(8,5),(17,5),(19,5),(21,5),(24,5),(32,5),(33,5),(40,5),(41,5),(47,5),(5,6),(7,6),(11,6),(17,6),(27,6),(39,6),(40,6),(47,6),(50,6),(1,7),(3,7),(5,7),(7,7),(8,7),(22,7),(26,7),(28,7),(29,7),(33,7),(36,7),(43,7),(46,7),(49,7),(3,8),(6,8),(9,8),(30,8),(32,8),(35,8),(37,8),(38,8),(43,8),(44,8),(50,8),(10,9),(26,9),(31,9),(32,9),(41,9),(44,9),(48,9),(49,9),(2,10),(13,10),(15,10),(18,10),(20,10),(22,10),(23,10),(25,10),(27,10),(36,10),(42,10),(44,10),(48,10);
/*!40000 ALTER TABLE `account_groups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `accounts`
--

DROP TABLE IF EXISTS `accounts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `accounts` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `username` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'Tên tài khoản (3-20 ký tự)',
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'Mật khẩu đã mã hóa',
  `email` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'Email liên hệ',
  `full_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'Họ và tên',
  `phone_number` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'Số điện thoại (10 chữ số bắt đầu bằng 0)',
  `date_of_birth` date DEFAULT NULL COMMENT 'Ngày sinh',
  `address` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Địa chỉ',
  `is_agreed_policy` tinyint(1) NOT NULL DEFAULT '1' COMMENT 'Đồng ý điều khoản (1: Yes, 0: No)',
  `gender` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'OTHER' COMMENT 'Giới tính (MALE, FEMALE, OTHER)',
  `security_question` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Câu hỏi bảo mật',
  `security_answer` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Câu trả lời bảo mật',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'Thời gian tạo',
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`),
  UNIQUE KEY `email` (`email`),
  KEY `idx_accounts_email` (`email`),
  KEY `idx_accounts_phone` (`phone_number`)
) ENGINE=InnoDB AUTO_INCREMENT=51 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `accounts`
--

LOCK TABLES `accounts` WRITE;
/*!40000 ALTER TABLE `accounts` DISABLE KEYS */;
INSERT INTO `accounts` VALUES (1,'trần_tuấn_1','$2a$10$e73RzX1oXb41p2wH3qUo7.N3C/y5q7gXzW6q2V0W9P9lK1mN2o3pQ','user1.tuấn@test.vn','Trần Văn Tuấn','0974744854','1993-02-17','Số 189 Đường Lê Lợi, Thừa Thiên Huế',1,'OTHER','Tên con vật nuôi đầu tiên của bạn là gì?','Đáp án 1','2026-10-17 16:20:05'),(2,'nguyễn_hùng_2','$2a$10$e73RzX1oXb41p2wH3qUo7.N3C/y5q7gXzW6q2V0W9P9lK1mN2o3pQ','user2.hùng@test.vn','Nguyễn Hữu Hùng','0979478454','1990-08-06','Số 144 Đường Hoàng Hoa Thám, Thừa Thiên Huế',1,'MALE','Thành phố nơi cha mẹ bạn gặp nhau?','Đáp án 2','2026-09-24 17:20:05'),(3,'hoàng_minh_3','$2a$10$e73RzX1oXb41p2wH3qUo7.N3C/y5q7gXzW6q2V0W9P9lK1mN2o3pQ','user3.minh@test.vn','Hoàng Văn Minh','0966708456','1996-03-26','Số 40 Đường Hoàng Hoa Thám, Bình Dương',1,'OTHER','Tên con vật nuôi đầu tiên của bạn là gì?','Đáp án 3','2026-09-15 15:20:05'),(4,'huỳnh_vũ_4','$2a$10$e73RzX1oXb41p2wH3qUo7.N3C/y5q7gXzW6q2V0W9P9lK1mN2o3pQ','user4.vũ@test.vn','Huỳnh Đình Vũ','0931728977','2000-04-21','Số 138 Đường Lê Lợi, Đồng Nai',1,'MALE','Tên con vật nuôi đầu tiên của bạn là gì?','Đáp án 4','2026-10-15 12:20:05'),(5,'bùi_van_5','$2a$10$e73RzX1oXb41p2wH3qUo7.N3C/y5q7gXzW6q2V0W9P9lK1mN2o3pQ','user5.van@test.vn','Bùi Ngọc Vân','0972166941','1991-01-11','Số 170 Đường Hoàng Hoa Thám, Cần Thơ',1,'OTHER','Tên con vật nuôi đầu tiên của bạn là gì?','Đáp án 5','2026-09-24 06:20:05'),(6,'hoàng_nhi_6','$2a$10$e73RzX1oXb41p2wH3qUo7.N3C/y5q7gXzW6q2V0W9P9lK1mN2o3pQ','user6.nhi@test.vn','Hoàng Thảo Nhi','0987210606','1997-12-20','Số 54 Đường Phạm Văn Đồng, TP. Hồ Chí Minh',1,'FEMALE','Trường tiểu học bạn đã học tên là gì?','Đáp án 6','2026-10-15 02:20:05'),(7,'lê_phong_7','$2a$10$e73RzX1oXb41p2wH3qUo7.N3C/y5q7gXzW6q2V0W9P9lK1mN2o3pQ','user7.phong@test.vn','Lê Tuấn Phong','0934684531','1997-04-10','Số 216 Đường Nguyễn Trãi, Hải Phòng',1,'MALE','Tên con vật nuôi đầu tiên của bạn là gì?','Đáp án 7','2026-09-30 15:20:05'),(8,'trần_nga_8','$2a$10$e73RzX1oXb41p2wH3qUo7.N3C/y5q7gXzW6q2V0W9P9lK1mN2o3pQ','user8.nga@test.vn','Trần Thùy Nga','0979375710','1998-11-16','Số 227 Đường Cộng Hòa, Đà Nẵng',1,'FEMALE','Món ăn bạn yêu thích nhất là gì?','Đáp án 8','2026-09-18 10:20:05'),(9,'dặng_trung_9','$2a$10$e73RzX1oXb41p2wH3qUo7.N3C/y5q7gXzW6q2V0W9P9lK1mN2o3pQ','user9.trung@test.vn','Đặng Thảo Trung','0778187926','1998-12-16','Số 93 Đường Hoàng Hoa Thám, Đà Nẵng',1,'OTHER','Thành phố nơi cha mẹ bạn gặp nhau?','Đáp án 9','2026-09-15 04:20:05'),(10,'lê_quan_10','$2a$10$e73RzX1oXb41p2wH3qUo7.N3C/y5q7gXzW6q2V0W9P9lK1mN2o3pQ','user10.quan@test.vn','Lê Đức Quân','0772065818','1998-08-19','Số 98 Đường Cộng Hòa, Thừa Thiên Huế',1,'MALE','Món ăn bạn yêu thích nhất là gì?','Đáp án 10','2026-10-15 03:20:05'),(11,'hồ_trang_11','$2a$10$e73RzX1oXb41p2wH3qUo7.N3C/y5q7gXzW6q2V0W9P9lK1mN2o3pQ','user11.trang@test.vn','Hồ Minh Trang','0936707197','1992-07-02','Số 76 Đường Cầu Giấy, Đà Nẵng',1,'OTHER','Thành phố nơi cha mẹ bạn gặp nhau?','Đáp án 11','2026-09-11 02:20:05'),(12,'hoàng_nam_12','$2a$10$e73RzX1oXb41p2wH3qUo7.N3C/y5q7gXzW6q2V0W9P9lK1mN2o3pQ','user12.nam@test.vn','Hoàng Thu Nam','0392785277','1996-09-10','Số 216 Đường Nguyễn Văn Linh, Bắc Ninh',1,'OTHER','Trường tiểu học bạn đã học tên là gì?','Đáp án 12','2026-09-19 14:20:05'),(13,'dặng_anh_13','$2a$10$e73RzX1oXb41p2wH3qUo7.N3C/y5q7gXzW6q2V0W9P9lK1mN2o3pQ','user13.anh@test.vn','Đặng Công Anh','0776438436','2000-12-16','Số 5 Đường Lê Lợi, Bình Dương',1,'MALE','Món ăn bạn yêu thích nhất là gì?','Đáp án 13','2026-09-25 04:20:05'),(14,'lý_cường_14','$2a$10$e73RzX1oXb41p2wH3qUo7.N3C/y5q7gXzW6q2V0W9P9lK1mN2o3pQ','user14.cường@test.vn','Lý Hoàng Cường','0919153566','1991-07-21','Số 195 Đường Nguyễn Văn Linh, Đà Nẵng',1,'MALE','Trường tiểu học bạn đã học tên là gì?','Đáp án 14','2026-10-22 18:20:05'),(15,'lê_quynh_15','$2a$10$e73RzX1oXb41p2wH3qUo7.N3C/y5q7gXzW6q2V0W9P9lK1mN2o3pQ','user15.quynh@test.vn','Lê Công Quỳnh','0778099076','1994-10-02','Số 238 Đường Nguyễn Văn Linh, Hải Phòng',1,'OTHER','Món ăn bạn yêu thích nhất là gì?','Đáp án 15','2026-10-06 00:20:05'),(16,'huỳnh_quynh_16','$2a$10$e73RzX1oXb41p2wH3qUo7.N3C/y5q7gXzW6q2V0W9P9lK1mN2o3pQ','user16.quynh@test.vn','Huỳnh Khánh Quỳnh','0383030113','1995-07-24','Số 58 Đường Lê Lợi, Bình Dương',1,'OTHER','Tên con vật nuôi đầu tiên của bạn là gì?','Đáp án 16','2026-10-17 20:20:05'),(17,'bùi_anh_17','$2a$10$e73RzX1oXb41p2wH3qUo7.N3C/y5q7gXzW6q2V0W9P9lK1mN2o3pQ','user17.anh@test.vn','Bùi Minh Anh','0911987737','1995-02-19','Số 18 Đường Nguyễn Trãi, Bình Dương',1,'MALE','Tên con vật nuôi đầu tiên của bạn là gì?','Đáp án 17','2026-10-12 10:20:05'),(18,'dỗ_hoa_18','$2a$10$e73RzX1oXb41p2wH3qUo7.N3C/y5q7gXzW6q2V0W9P9lK1mN2o3pQ','user18.hoa@test.vn','Đỗ Thảo Hoa','0393219824','2000-08-08','Số 63 Đường Cộng Hòa, Đồng Nai',1,'FEMALE','Trường tiểu học bạn đã học tên là gì?','Đáp án 18','2026-09-16 06:20:05'),(19,'vũ_huong_19','$2a$10$e73RzX1oXb41p2wH3qUo7.N3C/y5q7gXzW6q2V0W9P9lK1mN2o3pQ','user19.huong@test.vn','Vũ Ngọc Hương','0968835373','1991-03-20','Số 173 Đường Lê Lợi, Hà Nội',1,'OTHER','Thành phố nơi cha mẹ bạn gặp nhau?','Đáp án 19','2026-10-26 13:20:05'),(20,'phạm_hùng_20','$2a$10$e73RzX1oXb41p2wH3qUo7.N3C/y5q7gXzW6q2V0W9P9lK1mN2o3pQ','user20.hùng@test.vn','Phạm Minh Hùng','0398526486','1993-02-22','Số 109 Đường Trần Hưng Đạo, Cần Thơ',1,'MALE','Thành phố nơi cha mẹ bạn gặp nhau?','Đáp án 20','2026-09-25 05:20:05'),(21,'ngô_dung_21','$2a$10$e73RzX1oXb41p2wH3qUo7.N3C/y5q7gXzW6q2V0W9P9lK1mN2o3pQ','user21.dung@test.vn','Ngô Thanh Dung','0901247595','1992-02-04','Số 238 Đường Hoàng Hoa Thám, Đà Nẵng',1,'FEMALE','Thành phố nơi cha mẹ bạn gặp nhau?','Đáp án 21','2026-10-11 18:20:05'),(22,'dương_bình_22','$2a$10$e73RzX1oXb41p2wH3qUo7.N3C/y5q7gXzW6q2V0W9P9lK1mN2o3pQ','user22.bình@test.vn','Dương Thành Bình','0987358113','1990-01-18','Số 100 Đường Phạm Văn Đồng, Quảng Ninh',1,'MALE','Món ăn bạn yêu thích nhất là gì?','Đáp án 22','2026-10-08 01:20:05'),(23,'ngô_nhi_23','$2a$10$e73RzX1oXb41p2wH3qUo7.N3C/y5q7gXzW6q2V0W9P9lK1mN2o3pQ','user23.nhi@test.vn','Ngô Thảo Nhi','0984185957','1996-08-27','Số 56 Đường Nguyễn Trãi, Bắc Ninh',1,'OTHER','Tên con vật nuôi đầu tiên của bạn là gì?','Đáp án 23','2026-10-27 13:20:05'),(24,'nguyễn_thành_24','$2a$10$e73RzX1oXb41p2wH3qUo7.N3C/y5q7gXzW6q2V0W9P9lK1mN2o3pQ','user24.thành@test.vn','Nguyễn Hoàng Thành','0399910817','1993-07-13','Số 15 Đường Nguyễn Văn Linh, TP. Hồ Chí Minh',1,'MALE','Trường tiểu học bạn đã học tên là gì?','Đáp án 24','2026-09-14 22:20:05'),(25,'dỗ_phong_25','$2a$10$e73RzX1oXb41p2wH3qUo7.N3C/y5q7gXzW6q2V0W9P9lK1mN2o3pQ','user25.phong@test.vn','Đỗ Minh Phong','0915130808','1990-11-22','Số 159 Đường Lê Lợi, Đồng Nai',1,'MALE','Món ăn bạn yêu thích nhất là gì?','Đáp án 25','2026-09-26 09:20:05'),(26,'hồ_thành_26','$2a$10$e73RzX1oXb41p2wH3qUo7.N3C/y5q7gXzW6q2V0W9P9lK1mN2o3pQ','user26.thành@test.vn','Hồ Thị Thành','0937640184','1992-12-08','Số 172 Đường Phạm Văn Đồng, Quảng Ninh',1,'OTHER','Món ăn bạn yêu thích nhất là gì?','Đáp án 26','2026-10-28 05:20:05'),(27,'võ_vinh_27','$2a$10$e73RzX1oXb41p2wH3qUo7.N3C/y5q7gXzW6q2V0W9P9lK1mN2o3pQ','user27.vinh@test.vn','Võ Hoàng Vinh','0912229110','2002-01-22','Số 55 Đường Nguyễn Văn Linh, Cần Thơ',1,'MALE','Trường tiểu học bạn đã học tên là gì?','Đáp án 27','2026-10-02 05:20:05'),(28,'huỳnh_hải_28','$2a$10$e73RzX1oXb41p2wH3qUo7.N3C/y5q7gXzW6q2V0W9P9lK1mN2o3pQ','user28.hải@test.vn','Huỳnh Quang Hải','0386075395','2001-11-12','Số 3 Đường Nguyễn Văn Linh, Cần Thơ',1,'MALE','Tên con vật nuôi đầu tiên của bạn là gì?','Đáp án 28','2026-09-18 11:20:05'),(29,'lý_tuấn_29','$2a$10$e73RzX1oXb41p2wH3qUo7.N3C/y5q7gXzW6q2V0W9P9lK1mN2o3pQ','user29.tuấn@test.vn','Lý Hữu Tuấn','0985569244','1996-04-27','Số 155 Đường Hoàng Hoa Thám, Bình Dương',1,'MALE','Trường tiểu học bạn đã học tên là gì?','Đáp án 29','2026-10-23 23:20:05'),(30,'dặng_linh_30','$2a$10$e73RzX1oXb41p2wH3qUo7.N3C/y5q7gXzW6q2V0W9P9lK1mN2o3pQ','user30.linh@test.vn','Đặng Thảo Linh','0902548511','1999-07-02','Số 213 Đường Phạm Văn Đồng, Hà Nội',1,'FEMALE','Tên con vật nuôi đầu tiên của bạn là gì?','Đáp án 30','2026-10-01 07:20:05'),(31,'hoàng_linh_31','$2a$10$e73RzX1oXb41p2wH3qUo7.N3C/y5q7gXzW6q2V0W9P9lK1mN2o3pQ','user31.linh@test.vn','Hoàng Đình Linh','0398175395','1990-03-21','Số 29 Đường Lê Lợi, Đà Nẵng',1,'OTHER','Tên con vật nuôi đầu tiên của bạn là gì?','Đáp án 31','2026-10-03 21:20:05'),(32,'lê_khoa_32','$2a$10$e73RzX1oXb41p2wH3qUo7.N3C/y5q7gXzW6q2V0W9P9lK1mN2o3pQ','user32.khoa@test.vn','Lê Thùy Khoa','0906171716','1998-03-07','Số 231 Đường Nguyễn Trãi, Bình Dương',1,'OTHER','Trường tiểu học bạn đã học tên là gì?','Đáp án 32','2026-10-23 10:20:05'),(33,'trần_tuyết_33','$2a$10$e73RzX1oXb41p2wH3qUo7.N3C/y5q7gXzW6q2V0W9P9lK1mN2o3pQ','user33.tuyết@test.vn','Trần Ngọc Tuyết','0963592974','1995-04-24','Số 222 Đường Trần Hưng Đạo, Đà Nẵng',1,'OTHER','Thành phố nơi cha mẹ bạn gặp nhau?','Đáp án 33','2026-09-11 08:20:05'),(34,'lý_hoa_34','$2a$10$e73RzX1oXb41p2wH3qUo7.N3C/y5q7gXzW6q2V0W9P9lK1mN2o3pQ','user34.hoa@test.vn','Lý Thị Hoa','0975476257','1993-07-28','Số 202 Đường Lê Lợi, Đồng Nai',1,'OTHER','Tên con vật nuôi đầu tiên của bạn là gì?','Đáp án 34','2026-10-10 10:20:05'),(35,'dương_nam_35','$2a$10$e73RzX1oXb41p2wH3qUo7.N3C/y5q7gXzW6q2V0W9P9lK1mN2o3pQ','user35.nam@test.vn','Dương Tuấn Nam','0934818418','1995-01-01','Số 7 Đường Hoàng Hoa Thám, Đồng Nai',1,'MALE','Món ăn bạn yêu thích nhất là gì?','Đáp án 35','2026-09-27 05:20:05'),(36,'huỳnh_phuong_36','$2a$10$e73RzX1oXb41p2wH3qUo7.N3C/y5q7gXzW6q2V0W9P9lK1mN2o3pQ','user36.phuong@test.vn','Huỳnh Thanh Phương','0396555772','1990-08-15','Số 30 Đường Phạm Văn Đồng, Đà Nẵng',1,'FEMALE','Món ăn bạn yêu thích nhất là gì?','Đáp án 36','2026-09-12 06:20:05'),(37,'vũ_an_37','$2a$10$e73RzX1oXb41p2wH3qUo7.N3C/y5q7gXzW6q2V0W9P9lK1mN2o3pQ','user37.an@test.vn','Vũ Ngọc An','0969580255','1992-08-05','Số 99 Đường Hoàng Hoa Thám, Cần Thơ',1,'OTHER','Tên con vật nuôi đầu tiên của bạn là gì?','Đáp án 37','2026-10-25 16:20:05'),(38,'dặng_hùng_38','$2a$10$e73RzX1oXb41p2wH3qUo7.N3C/y5q7gXzW6q2V0W9P9lK1mN2o3pQ','user38.hùng@test.vn','Đặng Công Hùng','0868235969','1991-07-28','Số 243 Đường Giải Phóng, Bắc Ninh',1,'MALE','Món ăn bạn yêu thích nhất là gì?','Đáp án 38','2026-10-22 06:20:05'),(39,'lý_phuong_39','$2a$10$e73RzX1oXb41p2wH3qUo7.N3C/y5q7gXzW6q2V0W9P9lK1mN2o3pQ','user39.phuong@test.vn','Lý Hoàng Phương','0937851696','1997-04-26','Số 104 Đường Phạm Văn Đồng, Thừa Thiên Huế',1,'OTHER','Trường tiểu học bạn đã học tên là gì?','Đáp án 39','2026-09-22 16:20:05'),(40,'vũ_van_40','$2a$10$e73RzX1oXb41p2wH3qUo7.N3C/y5q7gXzW6q2V0W9P9lK1mN2o3pQ','user40.van@test.vn','Vũ Đình Vân','0937812810','2002-04-16','Số 214 Đường Nguyễn Trãi, Cần Thơ',1,'OTHER','Món ăn bạn yêu thích nhất là gì?','Đáp án 40','2026-09-23 16:20:05'),(41,'bùi_mai_41','$2a$10$e73RzX1oXb41p2wH3qUo7.N3C/y5q7gXzW6q2V0W9P9lK1mN2o3pQ','user41.mai@test.vn','Bùi Thị Mai','0388418210','1994-10-17','Số 131 Đường Cộng Hòa, Đà Nẵng',1,'OTHER','Tên con vật nuôi đầu tiên của bạn là gì?','Đáp án 41','2026-09-28 19:20:05'),(42,'dỗ_anh_42','$2a$10$e73RzX1oXb41p2wH3qUo7.N3C/y5q7gXzW6q2V0W9P9lK1mN2o3pQ','user42.anh@test.vn','Đỗ Hồng Anh','0914940441','1996-12-17','Số 58 Đường Hoàng Hoa Thám, Đà Nẵng',1,'OTHER','Tên con vật nuôi đầu tiên của bạn là gì?','Đáp án 42','2026-09-12 10:20:05'),(43,'bùi_trang_43','$2a$10$e73RzX1oXb41p2wH3qUo7.N3C/y5q7gXzW6q2V0W9P9lK1mN2o3pQ','user43.trang@test.vn','Bùi Ngọc Trang','0964262081','1998-08-12','Số 127 Đường Cầu Giấy, Hải Phòng',1,'FEMALE','Trường tiểu học bạn đã học tên là gì?','Đáp án 43','2026-10-22 01:20:05'),(44,'lý_quan_44','$2a$10$e73RzX1oXb41p2wH3qUo7.N3C/y5q7gXzW6q2V0W9P9lK1mN2o3pQ','user44.quan@test.vn','Lý Hữu Quân','0973950888','2001-08-14','Số 119 Đường Nguyễn Trãi, Thừa Thiên Huế',1,'MALE','Trường tiểu học bạn đã học tên là gì?','Đáp án 44','2026-09-17 17:20:05'),(45,'ngô_trung_45','$2a$10$e73RzX1oXb41p2wH3qUo7.N3C/y5q7gXzW6q2V0W9P9lK1mN2o3pQ','user45.trung@test.vn','Ngô Tuấn Trung','0396323376','1999-12-05','Số 157 Đường Nguyễn Văn Linh, Đồng Nai',1,'MALE','Thành phố nơi cha mẹ bạn gặp nhau?','Đáp án 45','2026-09-21 02:20:05'),(46,'võ_huong_46','$2a$10$e73RzX1oXb41p2wH3qUo7.N3C/y5q7gXzW6q2V0W9P9lK1mN2o3pQ','user46.huong@test.vn','Võ Khánh Hương','0939745959','2000-11-13','Số 161 Đường Hoàng Hoa Thám, Cần Thơ',1,'FEMALE','Thành phố nơi cha mẹ bạn gặp nhau?','Đáp án 46','2026-09-15 01:20:05'),(47,'phạm_nga_47','$2a$10$e73RzX1oXb41p2wH3qUo7.N3C/y5q7gXzW6q2V0W9P9lK1mN2o3pQ','user47.nga@test.vn','Phạm Khánh Nga','0862351868','1993-02-07','Số 39 Đường Hoàng Hoa Thám, Đồng Nai',1,'FEMALE','Trường tiểu học bạn đã học tên là gì?','Đáp án 47','2026-10-25 09:20:05'),(48,'vũ_minh_48','$2a$10$e73RzX1oXb41p2wH3qUo7.N3C/y5q7gXzW6q2V0W9P9lK1mN2o3pQ','user48.minh@test.vn','Vũ Thành Minh','0398816912','1999-04-30','Số 16 Đường Hoàng Hoa Thám, Đồng Nai',1,'MALE','Thành phố nơi cha mẹ bạn gặp nhau?','Đáp án 48','2026-10-29 21:20:05'),(49,'nguyễn_giang_49','$2a$10$e73RzX1oXb41p2wH3qUo7.N3C/y5q7gXzW6q2V0W9P9lK1mN2o3pQ','user49.giang@test.vn','Nguyễn Thanh Giang','0381098919','1997-11-21','Số 77 Đường Cầu Giấy, Đồng Nai',1,'OTHER','Trường tiểu học bạn đã học tên là gì?','Đáp án 49','2026-10-11 10:20:05'),(50,'vũ_an_50','$2a$10$e73RzX1oXb41p2wH3qUo7.N3C/y5q7gXzW6q2V0W9P9lK1mN2o3pQ','user50.an@test.vn','Vũ Thảo An','0966639317','1999-01-26','Số 186 Đường Trần Hưng Đạo, Quảng Ninh',1,'FEMALE','Trường tiểu học bạn đã học tên là gì?','Đáp án 50','2026-10-19 20:20:05');
/*!40000 ALTER TABLE `accounts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `groups`
--

DROP TABLE IF EXISTS `groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `groups` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `group_name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'Tên nhóm (3-50 ký tự)',
  `creator` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'Người tạo nhóm',
  `member_count` int NOT NULL DEFAULT '0' COMMENT 'Số lượng thành viên',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'Thời gian tạo',
  PRIMARY KEY (`id`),
  KEY `idx_groups_name` (`group_name`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `groups`
--

LOCK TABLES `groups` WRITE;
/*!40000 ALTER TABLE `groups` DISABLE KEYS */;
INSERT INTO `groups` VALUES (1,'Java Spring Boot Master','admin',7,'2026-09-11 06:20:05'),(2,'ReactJS & Frontend Dev','admin',11,'2026-09-13 09:20:05'),(3,'DevOps & Cloud AWS','sysadmin',6,'2026-09-15 12:20:05'),(4,'Python Data Science','lead_dev',11,'2026-09-17 15:20:05'),(5,'Mobile Flutter App','lead_dev',10,'2026-09-19 18:20:05'),(6,'Database & MySQL Optimization','admin',9,'2026-09-21 21:20:05'),(7,'Software Architecture & Microservices','architect',14,'2026-09-24 00:20:05'),(8,'QA & Automated Testing','qa_lead',11,'2026-09-26 03:20:05'),(9,'UI/UX Design Standard','designer',8,'2026-09-28 06:20:05'),(10,'Cyber Security Fundamentals','sec_admin',13,'2026-09-30 09:20:05');
/*!40000 ALTER TABLE `groups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'accountmanager'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-11 17:58:54
