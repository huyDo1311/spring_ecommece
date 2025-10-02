-- MySQL dump 10.13  Distrib 8.0.38, for Win64 (x86_64)
--
-- Host: localhost    Database: springcommerce
-- ------------------------------------------------------
-- Server version	9.1.0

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
-- Table structure for table `address`
--


CREATE DATABASE IF NOT EXISTS `springcommerce`;

use `springcommerce`;

DROP TABLE IF EXISTS `address`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `address` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `full_name` varchar(255) DEFAULT NULL,
  `is_default` bit(1) DEFAULT NULL,
  `phone_number` varchar(255) DEFAULT NULL,
  `province` varchar(255) DEFAULT NULL,
  `specify` varchar(255) DEFAULT NULL,
  `ward` varchar(255) DEFAULT NULL,
  `user_id` bigint DEFAULT NULL,
  `district` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FKda8tuywtf0gb6sedwk7la1pgi` (`user_id`),
  CONSTRAINT `FKda8tuywtf0gb6sedwk7la1pgi` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `address`
--

LOCK TABLES `address` WRITE;
/*!40000 ALTER TABLE `address` DISABLE KEYS */;
INSERT INTO `address` VALUES (8,'Huỳnh Khang Vỹ',_binary '\0','0825680887','253-Bạc Liêu','Gan Dai Hoc TDT','Phường Nhà Mát',3,'1655-Thành phố Bạc Liêu'),(9,'Nguyen Van A',_binary '\0','8256798','213-Bến Tre','Nha Be','Xã Tiên Thủy',3,'1742-Huyện Châu Thành'),(10,'Huynh Truc Quynh',_binary '','145646','214-Trà Vinh','V123','Phường 1',3,'1560-Thành phố Trà Vinh'),(17,'Nguyen Van A',_binary '','0825680887','262-Bình Định','Khu 1','Xã Hoài Phú',8,'1771-Thị xã Hoài Nhơn'),(18,'Huỳnh Khang Vỹ',_binary '\0','0999999','213-Bến Tre','Gần chợ','Xã Phong Nẫm',8,'1937-Huyện Giồng Trôm'),(22,'Vo Minh Tu',_binary '','0825680887','263-Yên Bái','123','Xã Khao Mang',2,'1977-Huyện Mù Cang Chải'),(23,'Huỳnh Khang Vỹ',_binary '','0825680887','206-Bà Rịa - Vũng Tàu','123','Xã Tân Hoà',10,'1701-Thị Xã Phú Mỹ'),(24,'Huỳnh Khang Vỹ',_binary '\0','0825680887','220-Cần Thơ','D15','Phường Xuân Khánh',11,'1572-Quận Ninh Kiều'),(25,'Huỳnh Khang Vỹ',_binary '','0825680887','202-Hồ Chí Minh','D15','Phường Tân Phong',11,'1449-Quận 7');
/*!40000 ALTER TABLE `address` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `brand`
--

DROP TABLE IF EXISTS `brand`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `brand` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `brand`
--

LOCK TABLES `brand` WRITE;
/*!40000 ALTER TABLE `brand` DISABLE KEYS */;
INSERT INTO `brand` VALUES (1,'Nike'),(2,'Bitis'),(3,'Adidas'),(5,'Jordan'),(7,'Vans');
/*!40000 ALTER TABLE `brand` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `customer_order`
--

DROP TABLE IF EXISTS `customer_order`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customer_order` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) DEFAULT NULL,
  `shipping_fee` double DEFAULT NULL,
  `status` enum('Cancelled','Confirmed','Delivered','Pending','Shipped') NOT NULL,
  `total` double DEFAULT NULL,
  `address_id` bigint DEFAULT NULL,
  `user_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FK83an1a9jt6ho0ibawhd5nrsle` (`address_id`),
  KEY `FKf0hyuyamjo7t2121k1hw1psy0` (`user_id`),
  CONSTRAINT `FK83an1a9jt6ho0ibawhd5nrsle` FOREIGN KEY (`address_id`) REFERENCES `address` (`id`),
  CONSTRAINT `FKf0hyuyamjo7t2121k1hw1psy0` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customer_order`
--

LOCK TABLES `customer_order` WRITE;
/*!40000 ALTER TABLE `customer_order` DISABLE KEYS */;
INSERT INTO `customer_order` VALUES (14,'2024-11-01 20:57:37.157000',5,'Delivered',1955,8,3),(18,'2024-11-11 16:39:55.919000',5,'Delivered',755,23,10),(19,'2024-11-12 21:11:42.793000',5,'Confirmed',1335,24,11),(20,'2024-11-14 16:56:09.708000',5,'Confirmed',2305,8,3),(22,'2024-11-14 17:17:09.799000',5,'Shipped',2085,9,3),(23,'2024-11-14 17:36:57.070000',5,'Shipped',1485,10,3),(24,'2024-11-14 17:46:23.373000',5,'Confirmed',2315,10,3),(25,'2024-11-14 18:09:06.182000',5,'Shipped',1635,8,3),(26,'2024-11-21 17:56:48.984000',5,'Pending',5324,10,3);
/*!40000 ALTER TABLE `customer_order` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_details`
--

DROP TABLE IF EXISTS `order_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_details` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `quantity` int NOT NULL,
  `order_id` bigint NOT NULL,
  `product_item_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FKd1r7a6yi07yvtfsrjdupgnnd` (`order_id`),
  KEY `FKg890roe25kbit0kswljb1k45` (`product_item_id`),
  CONSTRAINT `FKd1r7a6yi07yvtfsrjdupgnnd` FOREIGN KEY (`order_id`) REFERENCES `customer_order` (`id`),
  CONSTRAINT `FKg890roe25kbit0kswljb1k45` FOREIGN KEY (`product_item_id`) REFERENCES `product_item` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=39 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_details`
--

LOCK TABLES `order_details` WRITE;
/*!40000 ALTER TABLE `order_details` DISABLE KEYS */;
INSERT INTO `order_details` VALUES (18,1,14,63),(19,2,14,55),(24,1,18,55),(25,1,19,75),(26,1,19,63),(27,2,20,48),(28,2,20,62),(30,2,22,52),(31,1,22,73),(32,1,23,73),(33,1,23,48),(34,2,24,73),(35,1,24,66),(36,1,25,55),(37,1,25,73);
/*!40000 ALTER TABLE `order_details` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `password_reset`
--

DROP TABLE IF EXISTS `password_reset`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `password_reset` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `expiry_date` datetime(6) DEFAULT NULL,
  `otp` varchar(255) DEFAULT NULL,
  `token` varchar(255) DEFAULT NULL,
  `user_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKa8wdbuprq1bigxs2mkb1ag367` (`user_id`),
  CONSTRAINT `FK3rcc5avyc21uriav34cjrqc91` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `password_reset`
--

LOCK TABLES `password_reset` WRITE;
/*!40000 ALTER TABLE `password_reset` DISABLE KEYS */;
/*!40000 ALTER TABLE `password_reset` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product`
--

DROP TABLE IF EXISTS `product`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `description` longtext,
  `name` varchar(255) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `category_id` bigint DEFAULT NULL,
  `brand_id` bigint DEFAULT NULL,
  `price` double DEFAULT NULL,
  `avatar` varchar(255) DEFAULT NULL,
  `color_id` bigint DEFAULT NULL,
  `created_at` datetime(6) DEFAULT NULL,
  `is_show_homepage` bit(1) DEFAULT NULL,
  `show_home_page` bit(1) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FK5cypb0k23bovo3rn1a5jqs6j4` (`category_id`),
  KEY `FKs6cydsualtsrprvlf2bb3lcam` (`brand_id`),
  KEY `FK9lofvyxkec7srxl0u95v3qh4c` (`color_id`),
  CONSTRAINT `FK5cypb0k23bovo3rn1a5jqs6j4` FOREIGN KEY (`category_id`) REFERENCES `product_category` (`id`),
  CONSTRAINT `FK9lofvyxkec7srxl0u95v3qh4c` FOREIGN KEY (`color_id`) REFERENCES `product_colors` (`id`),
  CONSTRAINT `FKs6cydsualtsrprvlf2bb3lcam` FOREIGN KEY (`brand_id`) REFERENCES `brand` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=38 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product`
--

LOCK TABLES `product` WRITE;
/*!40000 ALTER TABLE `product` DISABLE KEYS */;
INSERT INTO `product` VALUES (19,'<div>\n<div>&lt;RenderFormUpload</div>\n<div>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; name=\"avatar\"</div>\n<div>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; control={form.control}</div>\n<div>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; title=\"Display Avatar\"</div>\n<div>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; type=\"input\"</div>\n<div>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; isMultible={false}</div>\n<div>&nbsp; &nbsp; &nbsp; &nbsp; /&gt;</div>\n</div>','Biti\'s Hunter X HSM008000',NULL,2,2,263362,'https://springcomecre.s3.ap-southeast-2.amazonaws.com/1729098186165-avatar.webp',7,NULL,NULL,_binary '\0'),(22,'<p><span style=\"font-family: \'times new roman\', times, serif;\"><em><strong>Air Jordan 4</strong></em> l&agrave; thế hệ thứ tư của d&ograve;ng gi&agrave;y b&oacute;ng rổ Air Jordan. Được sinh ra v&agrave;o năm <span style=\"text-decoration: underline;\">1988 </span>v&agrave; được c&ocirc;ng nhận l&agrave; một trong những mẫu gi&agrave;y classic của Jordan. V&agrave;o cuối thập ni&ecirc;n 1980, c&aacute;c thiết kế v&agrave; quy tr&igrave;nh sản xuất tương đối lạc hậu, n&ecirc;n ba thế hệ đầu ti&ecirc;n của Air Jordan kh&ocirc;ng l&agrave;m cho người ti&ecirc;u d&ugrave;ng cảm thấy h&agrave;i l&ograve;ng với mức gi&aacute; v&agrave; độ thoải m&aacute;i. Sự xuất hiện của Jordan 4 đ&atilde; được nghi&ecirc;n cứu kĩ lưỡng v&agrave; ph&ugrave; hợp hơn với c&aacute;c vận động vi&ecirc;n b&oacute;ng rổ. C&oacute; thể n&oacute;i rằng, đ&ocirc;i Air Jordan thế hệ thứ tư n&agrave;y v&agrave; một sự t&aacute;i sinh của d&ograve;ng <strong>Air Jordan.</strong></span></p>','Air Jordan 4 Retro ‘Military Black’',NULL,3,5,600,'https://springcomecre.s3.ap-southeast-2.amazonaws.com/1729098493690-air-jordan-4-military-black-3.webp',2,'2024-09-28 00:00:00.000000',NULL,_binary ''),(23,'<h2>L&yacute; do lựa chọn&nbsp;Air Jordan 11 Retro &lsquo;Concord&rsquo; 2018?</h2>\n<p class=\"tw-data-text tw-text-large XcVN5d tw-ta\">Phi&ecirc;n bản năm 2018 của <em>Air Jordan 11 Retro &lsquo;Concord&rsquo;</em> c&oacute; dấu &lsquo;<span style=\"font-size: 14pt;\"><strong>45&rsquo;</strong></span> được đ&oacute;ng tr&ecirc;n tab g&oacute;t đen &mdash; một c&aacute;i gật đầu với số &aacute;o m&agrave; Michael&nbsp;<a href=\"https://authentic-shoes.com/collections/air-jordan\">Jordan</a> mặc khi trở lại b&oacute;ng rổ sau lần đầu giải nghệ. Phần c&ograve;n lại của bản dựng giữ nguy&ecirc;n vẹn c&aacute;c chi tiết đặc trưng của gi&agrave;y, bao gồm phần tr&ecirc;n bằng lưới đạn đạo m&agrave;u trắng, lớp phủ bằng da b&oacute;ng s&aacute;ng chế m&agrave;u đen v&agrave; phần đế ngo&agrave;i trong mờ băng gi&aacute; dưới b&agrave;n ch&acirc;n.</p>','Jordan 11 Retro ‘Concord’ ',NULL,3,5,750,'https://springcomecre.s3.ap-southeast-2.amazonaws.com/1729098290030-11-1.jpg',2,'2024-10-01 22:44:54.741000',NULL,_binary ''),(25,'<p><em><strong>Adidas UltraBoost 22</strong></em> c&oacute; một số n&acirc;ng cấp về thiết kế v&agrave; cải tiến về chất lượng so với phi&ecirc;n bản trước. Một trong những điểm mới l&agrave; sử dụng c&ocirc;ng nghệ Primeknit 360 để tạo ra một cổ điển với độ bền tốt hơn. Đế cao su<span style=\"text-decoration: underline;\"> Boost của UltraBoost </span>được cải tiến để cung cấp độ đ&agrave;n hồi tốt hơn v&agrave; tăng cường độ bền. Thiết kế g&oacute;t ch&acirc;n được cải tiến để tăng cường độ bảo vệ v&agrave; tối ưu h&oacute;a sự tự do cho người chạy. <em>Tổng thể, Adidas UltraBoost 22 l&agrave; một lựa chọn tốt hơn cho những ai t&igrave;m kiếm một gi&agrave;y chạy đường với chất lượn<span style=\"text-decoration: underline;\"><strong>g tốt hơn v&agrave; thiết kế độc đ&aacute;o.</strong></span></em></p>\n<p>&nbsp;</p>','ADIDAS ULTRABOOST LIGHT BLACK YELLOW',NULL,1,3,550,'https://springcomecre.s3.ap-southeast-2.amazonaws.com/1729235133218-ultra-1.jpg',4,'2024-10-01 23:07:12.012000',NULL,_binary '\0'),(27,'<h1 class=\"product-title product_title entry-title\">Gi&agrave;y Adidas Ultraboost 4.0 &lsquo;Pure White&rsquo; BB6168</h1>\n<div class=\"price-wrapper\">\n<p>Adidas Ultraboost 4.0 &lsquo;Pure White&rsquo; &ndash; một thiết kế thể thao nhưng vẫn rất thời trang</p>\n<p>Nổi bật trong rất nhiều bản collab kh&aacute;c nhau của UltraBoost, đ&acirc;y thật sự l&agrave; mẫu gi&agrave;y đ&aacute;ng chọn. D&ugrave; phối hợp với cả những nền văn h&oacute;a Kpop, Hiphop, streetwear,&hellip; Tuy nhi&ecirc;n, trong đ&ocirc;i gi&agrave;y vẫn giữ một số điểm nhất qu&aacute;n như đế ngo&agrave;i cao su v&agrave; đệm Boost nổi tiếng dưới ch&acirc;n.</p>\n</div>','Giày Adidas Ultraboost 4.0 ‘Pure White’ BB6168',NULL,2,3,550,'https://springcomecre.s3.ap-southeast-2.amazonaws.com/1729235550723-adidas-Ultraboost-4-0-Pure-White-BB6168.jpg',2,'2024-10-01 23:13:01.514000',NULL,_binary ''),(28,'<h1 class=\"product-title product_title entry-title\">&nbsp;Nike ReactX Infinity 4</h1>',' Nike ReactX Infinity 4',NULL,1,1,550,'https://springcomecre.s3.ap-southeast-2.amazonaws.com/1729098546738-nike2.png',2,'2024-10-01 23:17:54.477000',NULL,_binary ''),(29,'<p><strong>Adidas Yeezy Boost 350 V2 Cream White</strong>&nbsp;l&agrave; một trong những si&ecirc;u phẩm được chờ đ&oacute;n nhất trong năm 2017. Ra mắt ch&iacute;nh thức v&agrave;o ng&agrave;y 29/04/2017 v&agrave; được b&aacute;n với mức gi&aacute;&nbsp;<strong>$220</strong>&nbsp;đối với size người lớn v&agrave;&nbsp;<strong>$140</strong>&nbsp;cho size trẻ em. Điểm th&uacute; vị ở d&ograve;ng sản phẩm n&agrave;y ch&iacute;nh l&agrave; gam&nbsp;<strong>m&agrave;u trắng</strong> tinh kh&ocirc;i xuy&ecirc;n suốt thiết kế</p>','Yeezy 350 Cream White',NULL,2,1,550,'https://springcomecre.s3.ap-southeast-2.amazonaws.com/1729847321333-adidas_yeezy_boost_350_v2_triple_white_01_fd88d6b0a48d42ed87ac5ae8bed01c45.jpg',2,'2024-10-25 16:08:45.599000',NULL,_binary '\0'),(32,'<p><span style=\"font-family: arial, helvetica, sans-serif;\"><span style=\"font-size: 18pt;\"><strong>Sẵn s&agrave;ng</strong></span> với<strong>&nbsp;<a href=\"https://authentic-shoes.com/collections/adidas-ultraboost\">adidas Ultra Boost</a>&nbsp;&lsquo;Orca</strong>&rsquo; ho&agrave;n to&agrave;n mới!&nbsp;Một thiết kế của&nbsp;<a href=\"https://authentic-shoes.com/collections/adidas\">adidas</a> đ&atilde; được ra mắt c&aacute;ch đ&acirc;y 4 năm v&agrave;o th&aacute;ng 2 năm 2015, Ultra Boost được nhiều sneakerhead coi l&agrave; một trong những đ&ocirc;i gi&agrave;y thể thao mang t&iacute;nh biểu tượng nhất mọi thời đại v&agrave; được nhiều vận động vi&ecirc;n đ&aacute;nh gi&aacute; l&agrave; đ&ocirc;i gi&agrave;y chạy bộ tốt nhất từng được sản xuất v&agrave; m&agrave;u sắc cổ điển n&agrave;y l&agrave; hiện th&acirc;n ho&agrave;n hảo tất cả mọi thứ l&agrave;m <em><strong>cho <span style=\"text-decoration: underline;\">crep trở n&ecirc;n huyền thoại.</span></strong></em></span></p>',' Adidas UltraBoost 4.0 ‘Orca’ ',NULL,1,3,777,'https://springcomecre.s3.ap-southeast-2.amazonaws.com/1731334815291-main-square_6c323596-1951-4815-a.jpg',3,'2024-11-11 21:20:20.194000',NULL,_binary '\0'),(33,'<p><span style=\"text-decoration: underline;\"><em><strong>Nike Air Jordan 3 Retro &lsquo;Katrina&rsquo; </strong></em></span>l&agrave; biểu tượng của sự kết hợp giữa phong c&aacute;ch v&agrave; hiệu suất. Với thiết kế kinh điển từ năm 1988, đ&ocirc;i gi&agrave;y n&agrave;y mang lại sự thoải m&aacute;i v&agrave; phong c&aacute;ch vượt thời gian. Bản t&aacute;i ph&aacute;t h&agrave;nh n&agrave;y mang lại sự mới mẻ với m&agrave;u sắc trắng s&aacute;ng, đ&ocirc;i gi&agrave;y độc đ&aacute;o với đế ngo&agrave;i vu&ocirc;ng g&oacute;c v&agrave; đặc điểm kỹ thuật ti&ecirc;n tiến. Nike Air Jordan 3 Retro &lsquo;Katrina&rsquo; l&agrave; sự kết hợp ho&agrave;n hảo giữa d&ograve;ng sản phẩm kinh điển v&agrave; phong c&aacute;ch đương đại của nh&agrave;&nbsp;<a href=\"https://authentic-shoes.com/\"><strong>Authentic Shoes</strong></a>.</p>','Giày Nike Air Jordan 3 Retro ‘Katrina’ 136064-116',NULL,3,1,880,'https://springcomecre.s3.ap-southeast-2.amazonaws.com/1731420477332-123834_01.jpg_3eb4b970055a4ce0b4_cb6ba8397d3e4590ac709b41eccdaf14-768x449.png',1,'2024-11-12 21:08:00.163000',NULL,_binary '\0'),(36,'<p><span style=\"text-decoration: underline; font-size: 18pt; font-family: \'arial black\', sans-serif;\"><em><strong>AdidasAlpha Bounce</strong></em></span></p>','Adidas Alpha Bounce',NULL,1,3,550,'https://springcomecre.s3.ap-southeast-2.amazonaws.com/1731583068053-alphabounce-beyond-black.jpg',3,'2024-11-14 18:17:50.025000',NULL,_binary '\0');
/*!40000 ALTER TABLE `product` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_category`
--

DROP TABLE IF EXISTS `product_category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_category` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `image` varchar(255) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_category`
--

LOCK TABLES `product_category` WRITE;
/*!40000 ALTER TABLE `product_category` DISABLE KEYS */;
INSERT INTO `product_category` VALUES (1,'https://product.hstatic.net/1000312752/product/arht005-99-1_a0ebe1cbfc4544efb873debc84626840.jpg','GIày thể thao'),(2,'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSksHqFxvrdUXxFGKiLay2iOUpfwRm_DH5oNw&s','GIày Sneaker'),(3,'https://springcomecre.s3.ap-southeast-2.amazonaws.com/1729233760070-11-1.jpg','Giày bóng rổ');
/*!40000 ALTER TABLE `product_category` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_colors`
--

DROP TABLE IF EXISTS `product_colors`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_colors` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `value` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK48kxlbwlb8g1vygpjy7pj8ckq` (`value`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_colors`
--

LOCK TABLES `product_colors` WRITE;
/*!40000 ALTER TABLE `product_colors` DISABLE KEYS */;
INSERT INTO `product_colors` VALUES (3,'Black'),(5,'Blue'),(7,'Brown'),(10,'Green'),(1,'Red'),(2,'White'),(4,'Yellow');
/*!40000 ALTER TABLE `product_colors` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_image`
--

DROP TABLE IF EXISTS `product_image`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_image` (
  `product_id` bigint NOT NULL,
  `images` varchar(255) DEFAULT NULL,
  KEY `FK6oo0cvcdtb6qmwsga468uuukk` (`product_id`),
  CONSTRAINT `FK6oo0cvcdtb6qmwsga468uuukk` FOREIGN KEY (`product_id`) REFERENCES `product` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_image`
--

LOCK TABLES `product_image` WRITE;
/*!40000 ALTER TABLE `product_image` DISABLE KEYS */;
INSERT INTO `product_image` VALUES (27,'https://springcomecre.s3.ap-southeast-2.amazonaws.com/1729235082940-adidas-Ultraboost-4-0-Pure-White-BB6168.jpg'),(27,'https://springcomecre.s3.ap-southeast-2.amazonaws.com/1729235085514-BB-6168.jpg'),(27,'https://springcomecre.s3.ap-southeast-2.amazonaws.com/1729235086586-d2dc1842-89a1-4a6a-a335-00afadf8_1e5138d55f05442a961f8350655c51cb.png'),(29,'https://springcomecre.s3.ap-southeast-2.amazonaws.com/1729847323882-adidas-yeezy-350-cream-white-replica-800x650.jpg'),(29,'https://springcomecre.s3.ap-southeast-2.amazonaws.com/1729847324414-asdasd.jpg'),(29,'https://springcomecre.s3.ap-southeast-2.amazonaws.com/1729847324889-s-l400.jpg'),(23,'https://springcomecre.s3.ap-southeast-2.amazonaws.com/1731317875509-11-1.jpg'),(23,'https://springcomecre.s3.ap-southeast-2.amazonaws.com/1731317876253-1005_04-550x360w_2cda940f0e304a289ef89534859d17a8.jpg'),(23,'https://springcomecre.s3.ap-southeast-2.amazonaws.com/1731317876832-ec66f13c3a8e3e32d495b4bd631db922_befdbf0637194b079f6867db7b235657.png'),(23,'https://springcomecre.s3.ap-southeast-2.amazonaws.com/1731317877868-ps___hypebeast.com_image_2018_11_air-jordan-11-concord-closer-look-000_9b3bd19a32074302a3b638983ebacaf6.jpg'),(22,'https://springcomecre.s3.ap-southeast-2.amazonaws.com/1731334420818-1005_04-550x360w_2cda940f0e304a289ef89534859d17a8.jpg'),(22,'https://springcomecre.s3.ap-southeast-2.amazonaws.com/1731334421917-images.jpg'),(22,'https://springcomecre.s3.ap-southeast-2.amazonaws.com/1731334422207-ps___hypebeast.com_image_2018_11_air-jordan-11-concord-closer-look-000_9b3bd19a32074302a3b638983ebacaf6.jpg'),(33,'https://springcomecre.s3.ap-southeast-2.amazonaws.com/1731420479067-eng_pm_mens-shoes-sneakers-air-jordan-3-retro-136064-116-15355_1.jpg'),(33,'https://springcomecre.s3.ap-southeast-2.amazonaws.com/1731420479375-eng_pm_mens-shoes-sneakers-air-jordan-3-retro-136064-116-15355_2.jpg'),(33,'https://springcomecre.s3.ap-southeast-2.amazonaws.com/1731420479786-nike-air-jordan-3-retro-katrina-136064-116-mood-1-768x461.jpg'),(28,'https://springcomecre.s3.ap-southeast-2.amazonaws.com/1731479689956-giay-nike-reactx-infinity-4-white-black-1.jpg'),(28,'https://springcomecre.s3.ap-southeast-2.amazonaws.com/1731479695166-giay-nike-reactx-infinity-4-white-black-10.jpg'),(28,'https://springcomecre.s3.ap-southeast-2.amazonaws.com/1731479695981-giay-nike-reactx-infinity-4-white-black-light-crimson-dr2665-100.jpg'),(25,'https://springcomecre.s3.ap-southeast-2.amazonaws.com/1729235135142-adidas-ultraboost-light-black-yellow-hq6346.jpg'),(25,'https://springcomecre.s3.ap-southeast-2.amazonaws.com/1729235135831-jd_HQ6346_b.webp'),(25,'https://springcomecre.s3.ap-southeast-2.amazonaws.com/1731581578919-3-1.jpg'),(36,'https://springcomecre.s3.ap-southeast-2.amazonaws.com/1731583069031-1.jpg'),(36,'https://springcomecre.s3.ap-southeast-2.amazonaws.com/1731583069333-2.jpg'),(36,'https://springcomecre.s3.ap-southeast-2.amazonaws.com/1731583069683-3-1.jpg'),(32,'https://springcomecre.s3.ap-southeast-2.amazonaws.com/1731334817452-g289653_ec5d2352212948c7a1c602bc48874d08.jpg'),(32,'https://springcomecre.s3.ap-southeast-2.amazonaws.com/1731579990998-3-1.jpg'),(32,'https://springcomecre.s3.ap-southeast-2.amazonaws.com/1731583135398-alphabounce-beyond-black.jpg'),(19,'https://springcomecre.s3.ap-southeast-2.amazonaws.com/1731316933106-hsm008000kem__4__4f54623951b44b319680be49d4295da0_large.webp'),(19,'https://springcomecre.s3.ap-southeast-2.amazonaws.com/1731316934565-hsm008000kem__5__f47b9bd21e534b78ae2f072b2b42d3b5_large.webp'),(19,'https://springcomecre.s3.ap-southeast-2.amazonaws.com/1731316935166-hsm008000kem__9__a19f7587600541d0b1a7df89a405c55f_large.jpg');
/*!40000 ALTER TABLE `product_image` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_item`
--

DROP TABLE IF EXISTS `product_item`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_item` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `quantity` bigint DEFAULT NULL,
  `sku` varchar(255) DEFAULT NULL,
  `product_id` bigint DEFAULT NULL,
  `size_id` bigint DEFAULT NULL,
  `created_at` date DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FKa9mjpi98ark8eovbtnnreygbb` (`product_id`),
  KEY `FKkkes8g1lahgu0o6f7pbafk0ey` (`size_id`),
  CONSTRAINT `FKa9mjpi98ark8eovbtnnreygbb` FOREIGN KEY (`product_id`) REFERENCES `product` (`id`),
  CONSTRAINT `FKkkes8g1lahgu0o6f7pbafk0ey` FOREIGN KEY (`size_id`) REFERENCES `product_sizes` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=88 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_item`
--

LOCK TABLES `product_item` WRITE;
/*!40000 ALTER TABLE `product_item` DISABLE KEYS */;
INSERT INTO `product_item` VALUES (36,20,NULL,19,11,NULL),(48,31,NULL,22,11,'2024-09-28'),(49,35,NULL,22,12,'2024-09-28'),(50,11,NULL,22,13,'2024-09-28'),(51,13,NULL,22,14,'2024-09-28'),(52,19,NULL,22,10,'2024-09-28'),(53,22,NULL,22,9,'2024-09-28'),(54,4,NULL,23,10,'2024-10-01'),(55,10,NULL,23,11,'2024-10-01'),(56,7,NULL,23,12,'2024-10-01'),(57,40,NULL,27,11,'2024-10-01'),(58,33,NULL,27,10,'2024-10-01'),(60,28,NULL,28,11,'2024-10-01'),(61,12,NULL,28,12,'2024-10-01'),(62,17,NULL,28,10,'2024-10-01'),(63,28,NULL,25,11,'2024-10-18'),(64,45,NULL,25,15,'2024-10-18'),(65,15,NULL,29,11,'2024-10-25'),(66,7,NULL,29,10,'2024-10-25'),(67,4,NULL,29,8,'2024-10-25'),(69,10,NULL,32,11,'2024-11-11'),(70,11,NULL,32,13,'2024-11-11'),(71,8,NULL,32,10,'2024-11-11'),(73,16,NULL,33,11,'2024-11-12'),(74,20,NULL,33,13,'2024-11-12'),(75,2,NULL,33,10,'2024-11-12'),(83,16,NULL,25,14,'2024-11-14'),(84,5,NULL,36,12,'2024-11-14'),(85,45,NULL,36,13,'2024-11-14'),(86,13,NULL,36,9,'2024-11-14'),(87,13,NULL,19,12,'2024-11-21');
/*!40000 ALTER TABLE `product_item` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_sizes`
--

DROP TABLE IF EXISTS `product_sizes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_sizes` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `value` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK7kwriqnob52y7a550tw4vw3q8` (`value`)
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_sizes`
--

LOCK TABLES `product_sizes` WRITE;
/*!40000 ALTER TABLE `product_sizes` DISABLE KEYS */;
INSERT INTO `product_sizes` VALUES (8,'37'),(9,'38'),(10,'39'),(11,'40'),(12,'41'),(13,'42'),(14,'43'),(15,'44');
/*!40000 ALTER TABLE `product_sizes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `shopping_cart`
--

DROP TABLE IF EXISTS `shopping_cart`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `shopping_cart` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `shopping_cart`
--

LOCK TABLES `shopping_cart` WRITE;
/*!40000 ALTER TABLE `shopping_cart` DISABLE KEYS */;
INSERT INTO `shopping_cart` VALUES (1,NULL),(2,NULL),(3,NULL),(4,NULL),(5,'2024-10-25 16:13:51.931000'),(7,'2024-11-11 16:33:56.131000'),(8,'2024-11-11 16:35:11.982000'),(9,'2024-11-11 20:55:39.765000'),(11,'2024-11-14 17:18:31.241000'),(12,'2024-11-14 17:38:25.678000');
/*!40000 ALTER TABLE `shopping_cart` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `shopping_cart_item`
--

DROP TABLE IF EXISTS `shopping_cart_item`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `shopping_cart_item` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `cart_id` bigint DEFAULT NULL,
  `quantity` bigint DEFAULT NULL,
  `product_item_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FKaca5wd2ofy5e0dipn1tiay9ru` (`cart_id`),
  KEY `FK29bxsxunlcpg5lrfg38ps4ecw` (`product_item_id`),
  CONSTRAINT `FK29bxsxunlcpg5lrfg38ps4ecw` FOREIGN KEY (`product_item_id`) REFERENCES `product_item` (`id`),
  CONSTRAINT `FKaca5wd2ofy5e0dipn1tiay9ru` FOREIGN KEY (`cart_id`) REFERENCES `shopping_cart` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=70 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `shopping_cart_item`
--

LOCK TABLES `shopping_cart_item` WRITE;
/*!40000 ALTER TABLE `shopping_cart_item` DISABLE KEYS */;
INSERT INTO `shopping_cart_item` VALUES (14,1,2,53),(20,3,2,55),(21,1,1,60),(22,3,2,60),(49,7,1,56),(50,8,1,55),(52,9,1,75),(53,9,1,63),(67,4,1,55),(69,4,2,36);
/*!40000 ALTER TABLE `shopping_cart_item` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user`
--

DROP TABLE IF EXISTS `user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `email` varchar(255) DEFAULT NULL,
  `first_name` varchar(255) DEFAULT NULL,
  `last_name` varchar(255) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `photo_url` varchar(255) DEFAULT NULL,
  `refresh_token` varchar(255) DEFAULT NULL,
  `role` varchar(255) DEFAULT NULL,
  `dob` varchar(255) DEFAULT NULL,
  `gender` enum('Female','Male','Other') NOT NULL,
  `cart_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKob8kqyqqgmefl0aco34akdtpe` (`email`),
  UNIQUE KEY `UK47dq8urpj337d3o65l3fsjph3` (`cart_id`),
  CONSTRAINT `FK8twq3nmi1sjnkj3ypdsw5pl15` FOREIGN KEY (`cart_id`) REFERENCES `shopping_cart` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user`
--

LOCK TABLES `user` WRITE;
/*!40000 ALTER TABLE `user` DISABLE KEYS */;
INSERT INTO `user` VALUES (2,'dale@gmail.com','Dale','Burger','$2a$10$0E6qMz5kCQbqT6sWkV7fIune1CAmcQe7hcQCgsrGlt1oB8cjh7ieq',NULL,NULL,'ROLE_USER',NULL,'Female',7),(3,'vykhanghuynh@gmail.com','Vy','Huynh ','$2a$10$mG6EXn09SbOkeJVcENnuluvH6jHs87EgQKq3y2xCgxw3XHzL1JeN2','https://springcomecre.s3.ap-southeast-2.amazonaws.com/1731582809695-316296692_3604346256453511_136182826198899024_n.jpg','eyJhbGciOiJIUzI1NiJ9.eyJzdWIiOiJ2eWtoYW5naHV5bmhAZ21haWwuY29tIiwiaWF0IjoxNzMyMTg3MTA3LCJleHAiOjE3MzIyNzExMDd9.LGAq2f7TFHoCEvXksgujLAHHO9OTYzOH0dgVpKPDKrM','ROLE_USER','1994-04-18T17:00:00.000Z','Male',4),(7,'admin@vy.com','Vy','Huynh','$2a$10$61Zq9R9ZUp8NWc1R7HwCD.wOmTNsk5PhyMr65FXwGjWxgpjyeHrui','https://springcomecre.s3.ap-southeast-2.amazonaws.com/1730469389415-316296692_3604346256453511_136182826198899024_n.jpg','eyJhbGciOiJIUzI1NiJ9.eyJzdWIiOiJhZG1pbkB2eS5jb20iLCJpYXQiOjE3MzIxODcyNzgsImV4cCI6MTczMjI3MTI3OH0.CaSVWBh1oMKVTFLJutLR-kBYrz1cVx939fY0DbXble0','ROLE_ADMIN',NULL,'Male',NULL),(8,'ellen@gmail.com','Ellen','Dale','$2a$10$/k8jD7Xag7/JDhkdU5OHSeKdAhqeh1vVhD5Li4p/XoAy5/FYKLHme','https://springcomecre.s3.ap-southeast-2.amazonaws.com/1729847677527-316296692_3604346256453511_136182826198899024_n.jpg','eyJhbGciOiJIUzI1NiJ9.eyJzdWIiOiJlbGxlbkBnbWFpbC5jb20iLCJpYXQiOjE3MzEzMDk1MDMsImV4cCI6MTczMTM5MzUwM30.HFMjefPZKET1uFly9vZ1jU1hX64Q-DtU4DcvaAzk8V8','ROLE_USER','2024-03-05T17:00:00.000Z','Male',5),(10,'vy123@gmail.com','Vỹ','Huỳnh Khang','$2a$10$lhuSOFmsIplxBPMxYcJBaOx4.gds4SiRjo1cjArg3sB05vOiuBaMO','https://springcomecre.s3.ap-southeast-2.amazonaws.com/1731317739310-IMG_20221026_193350.jpg','eyJhbGciOiJIUzI1NiJ9.eyJzdWIiOiJ2eTEyM0BnbWFpbC5jb20iLCJpYXQiOjE3MzEzMTc5NDMsImV4cCI6MTczMTQwMTk0M30.YV-5rDxHqmYzATfMJZnZDiECew4x6hchzE0FngG1T80','ROLE_USER',NULL,'Male',8),(11,'Minhgptplus4@gmail.com','Khanh','Minh','$2a$10$TrIAxrV8KvVVYvhRG2C0E.ZpaLWh7UIzSIT9h8l5jpLFfqVLd1XRG','https://springcomecre.s3.ap-southeast-2.amazonaws.com/1731420774249-adidas-Ultraboost-4-0-Pure-White-BB6168.jpg',NULL,'ROLE_USER',NULL,'Male',9),(13,'vykhanghuynh456@gmail.com','John','Snow','$2a$10$kKEKo.Tfu1/fB7wdRVNlpeEpuC1rhWBWeDxscFN1IsGLHJcRArHmq',NULL,NULL,'ROLE_USER',NULL,'Male',11),(14,'vykhanghuynh44@gmail.com','John','Snow','$2a$10$q98LM3zr9sLX6w3KTCTQDOP6pzVleeU3yxHEUphCmc3yIxPeGJqfi',NULL,NULL,'ROLE_USER',NULL,'Male',12);
/*!40000 ALTER TABLE `user` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2024-11-23 16:02:18

