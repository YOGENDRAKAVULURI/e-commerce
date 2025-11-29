-- MySQL dump 10.13  Distrib 8.0.43, for Win64 (x86_64)
--
-- Host: localhost    Database: ecommit
-- ------------------------------------------------------
-- Server version	8.0.43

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
-- Table structure for table `admindata`
--

DROP TABLE IF EXISTS `admindata`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admindata` (
  `adminid` int NOT NULL AUTO_INCREMENT,
  `admin_username` varchar(50) NOT NULL,
  `admin_email` varchar(50) NOT NULL,
  `admin_address` text,
  `admin_password` varbinary(255) DEFAULT NULL,
  `admin_agree` enum('on','off') DEFAULT NULL,
  `admin_phone` varchar(10) DEFAULT NULL,
  `profile_pic` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`adminid`),
  UNIQUE KEY `admin_email` (`admin_email`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admindata`
--

LOCK TABLES `admindata` WRITE;
/*!40000 ALTER TABLE `admindata` DISABLE KEYS */;
INSERT INTO `admindata` VALUES (2,'charan','yogendrakavuluri8@gmail.com','vijayawada',_binary '$2b$12$ioGNiFBV1Qj5eP8/m4SVu.XXma7k5ekuF9ixzyE5AES0k3rCQpHr.','on',NULL,NULL),(3,'charan','saicharanthota3@gmail.com','vijayawada',_binary '$2b$12$QVNdNZ8lyMJK5WUn/zhVGettr1VWw1UTrlEeFMJwyM42RT0.yqPau','on','None','Z2dM5e.jpg');
/*!40000 ALTER TABLE `admindata` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `items`
--

DROP TABLE IF EXISTS `items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `items` (
  `item_id` binary(16) NOT NULL,
  `item_name` varchar(250) NOT NULL,
  `item_description` text NOT NULL,
  `price` bigint DEFAULT NULL,
  `quantity` varchar(50) DEFAULT NULL,
  `item_category` enum('home_appliances','electronics','fashion','grocery','sports','toys') DEFAULT NULL,
  `item_imgname` varchar(20) NOT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `added_by` int DEFAULT NULL,
  PRIMARY KEY (`item_id`),
  UNIQUE KEY `item_imgname` (`item_imgname`),
  KEY `added_by` (`added_by`),
  CONSTRAINT `items_ibfk_1` FOREIGN KEY (`added_by`) REFERENCES `admindata` (`adminid`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `items`
--

LOCK TABLES `items` WRITE;
/*!40000 ALTER TABLE `items` DISABLE KEYS */;
INSERT INTO `items` VALUES (_binary ':€¿XÀ\ğ´\\\0	ª\0','YDL Fireplace Flame Diffuser, Aromatherapy Essential Ultrasonic Humidifier, Himalayan Salt Lamp Diffuser, Cool Mist Ultrasonic Humidifier for Bedroom,Office,Home, Auto Shut-Off, Night Light (Black)','About this item\r\nã€Aromatherapy & Humidification & Himalayan Salt Therapyã€‘-This 3-in-1 multi-function essential oil diffuser combines the therapeutic features of a pure Himalayan salt lamp with the aromatherapy and humidification of an essential oil diffuser. The functionality of three different machines can be achieved in one machine at the same time.\r\nã€Fireplace Shape & Flame Lightã€‘-Using a minimalist, upscale fireplace design, and with the ambient flame lighting so that the mist is like a real flame, the whole diffuser is like a burning fireplace.It is not only a diffuser, can also be an ornament or night light.\r\nã€Fixed Light Color & Automatic Color Changeã€‘-The light can be fixed a color (yellow, red, blue, green) can also be seven colors automatically rotating change. Lights can be turned on individually. Its cool lights can create a good atmosphere for you.\r\nã€Himalayan Salt Therapy & Timing Functionã€‘-Natural crystal salt from the Himalayas. Himalayan salt releases negative ions to adsorb dust particles in the air and improve air quality. It can also improve sleep, relieve stress, refresh the mind and enhance immunity. In addition, this diffuser also has a timing function that supports timer 1hour, 3hours and 6hours.\r\nã€Ultrasonic Atomization & Super Quiet Designã€‘-Ultrasonic atomization is more delicate, it can quickly spread the molecules into the air, so that it fills the whole room.It has a good humidification and aromatherapy effect. Built-in atomization noise reduction mechanism, operating sound does not exceed 35 decibels. It will not disturb your rest and sleep.',1200,'500','home_appliances','J1oB0q.jpg','2025-11-13 18:12:34',3),(_binary 'fG¶¨À\ğ´\\\0	ª\0','Plantex Ladder for Home - Premium Steel Foldable 5-Step Ladder - Anti Skid Strong Steps with 5 Years Manufacturer Warranty (Blue & Black)','About this item\r\nğ— ğ—®ğ˜ğ—²ğ—¿ğ—¶ğ—®ğ—¹: Plantex 5 step ladder is made from high strength durable steel pipe which is coated 7 times with processed powder. Ladder for home is super secure and stable. Our steel ladder wonâ€™t be out of shape even under huge stresses which is a major drawback of aluminium ladders and, could be used for a long term.\r\nğŸ±-ğ˜†ğ—²ğ—®ğ—¿ğ˜€ ğ˜„ğ—®ğ—¿ğ—¿ğ—®ğ—»ğ˜ğ˜†:- Extra thick steel alloy structure is strong enough to support upto ğŸ­ğŸ±ğŸ¬ ğ—¸ğ—´. Plantex premium steel folding 5 step ladder is made in India.\r\nğ—¦ğ—½ğ—®ğ—°ğ—²-ğ—¦ğ—®ğ˜ƒğ—¶ğ—»ğ—´:- Closed size:- (L) 6 cm x (b) 53 cm x 182 (h) cm , Opening size:- (L) 106 cm x (b) 53 cm x 170 (h) cm\r\n(ğ——ğ˜‚ğ—®ğ—¹-ğ˜ğ—¼ğ—»ğ—² ğ—°ğ—¼ğ—¹ğ—¼ğ˜‚ğ—¿:- ğ—•ğ—¹ğ˜‚ğ—² & ğ—•ğ—¹ğ—®ğ—°ğ—¸):- Plantex step ladder Ideal for every house hold, office, warehouse, godown or shop. Top platformâ€™s height from ground:- 117 cm, Size of wide steps:- 30 x 20 cm. Distance between steps:- 23 cm, steel ladder has a stable structure while standing and tilt up for folding.\r\nğ—¨ğ—Ÿğ—§ğ—œğ— ğ—”ğ—§ğ—˜ ğ—¦ğ—§ğ—”ğ—•ğ—œğ—Ÿğ—œğ—§ğ—¬: Frame of a ladder is made of a ğ——-ğ—¦ğ—²ğ—°ğ˜ğ—¶ğ—¼ğ—» steel pipe(high strength & wide gauge) which is 0.6 mm thick, and, has a 38.1 mm thick outer diameter. Ordinary steel ladders are made from 31mm â€˜round section pipeâ€™(low strength & narrow gauge). Foldable ladder has slip-resistant PPCP feet, all feet have thick anti-skid PPCP step cover tread, which provides firm footing and scratch-proofing on the floor.',4500,'100','home_appliances','A8yL0y.jpg','2025-11-13 18:13:48',3),(_binary '{£K\à»\Ú\ğ ı\0	ª\0','anil Gupta ','cheap',20,'1','toys','M8vJ8c.jpg','2025-11-07 18:35:50',3),(_binary 'BP…À\ğ´\\\0	ª\0','Everyday - Nestle - Dairy Whitener - 400g, Powder','About this item\r\nBLENDS PERFECTLY: EveryDay Dairy Whitener blends perfectly with tea.\r\nTHICK & CREAMY: EveryDay gives you a thick & creamy perfect cup of tea.\r\nMORE APPLICATIONS: Also ideal for various other food & beverage preparations such as coffee, desserts, and bakery items.\r\nNESTLEâ€™S QUALITY ASSUARANCE: EveryDay Dairy Whitener comes to you after 136 quality checks (Raw Milk and finished.\r\nTEAâ€™S PERFECT PARTNER: EveryDay is crafted to be â€œTeaâ€™s Perfect Partnerâ€ - thick, tasty, and made for chai lovers',250,'123','grocery','X1lT0u.jpg','2025-11-13 18:14:56',3),(_binary '\Ãp4À\ğ´\\\0	ª\0','Lymio Jackets || Jacket for men || Lightweight Outwear Jacket (J-04-06)','About this item\r\nmen jackets || bomber jacket for men || Lightweight Outwear Sportswear Bomber Jacket\r\nType:Bomber\r\nSleeve Length:Long Sleeve\r\nFit Type:Regular Fit\r\nPlease Noted - Only upper part of Only shirt is given Not inner t shirt and No any Accessories given\r\n',1500,'500','fashion','I0pL4r.jpg','2025-11-13 18:16:24',3),(_binary '\÷\òÀ\ğ´\\\0	ª\0','Ceptics Universal Charger Adapter, 35W 6 in 1 International Travel Adapter, Universal Plug Socket with 10 Years Warranty, PD/QC 3.0, 1x USB-C, 3 USB Fast Charging, Worldwide Travel Adapters., Black Visit the Ceptics Store','About this item\r\nUniversal Travel Adapter - safest desgined in the USA Makes our travel adapter international all in one. The most reliable and no 1 adapters in the market Complete all in one Adaptor package - use anywhere in Europe without having to worry about the correct Plug adapter Type\r\nCharge 6 devices at once - equipped with 1 universal input, 3 x USB, 1 x PD/QC 3.0 & 1 x Type C USB, W/3.1A Max - Perfect for travel - perfect for charging Fast use with cell phones iPhones max tablets iPads laptops & other devices anywhere in the world\r\nType A I C G output - Type A can be used for Japan United States Canada Mexico Type I international travel power adapter for China Australia new Zealand/Type C European adapter plugs for Europe South America Asia Type G universal power adapter for United Kingdom Ireland Singapore Hong Kong\r\nSafety CERTIFIED - built with a 8A fuse extra included Fcc CE RoHS certified safety system Surge protection children\'s electric shock protection plug Lock and built-in safety shutters to protect you and your devices from external shock and short circuit when charging\r\nImportant note This adapter is not a voltage converter It will not convert voltage make sure your item Supports worldwide 100-240V for use in overseas such as Europe It will not work with items such as 110V hair dryer curling iron or straightener Full Ceptics Support Contact us for any questions',1699,'400','electronics','C9oQ1d.jpg','2025-11-13 18:17:51',3);
/*!40000 ALTER TABLE `items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_items`
--

DROP TABLE IF EXISTS `order_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_items` (
  `id` int NOT NULL AUTO_INCREMENT,
  `orders_id` int NOT NULL,
  `itemid` binary(16) DEFAULT NULL,
  `item_name` longtext NOT NULL,
  `item_price` decimal(20,4) NOT NULL,
  `quantity` int unsigned NOT NULL,
  `subtotal` decimal(10,2) NOT NULL,
  `category` enum('home_appliances','electronics','fashion','grocery','sports','toys') DEFAULT NULL,
  `img_name` varchar(15) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `orders_id` (`orders_id`),
  KEY `itemid` (`itemid`),
  CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`orders_id`) REFERENCES `orders` (`id`) ON UPDATE CASCADE,
  CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`itemid`) REFERENCES `items` (`item_id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_items`
--

LOCK TABLES `order_items` WRITE;
/*!40000 ALTER TABLE `order_items` DISABLE KEYS */;
INSERT INTO `order_items` VALUES (1,2,_binary 'fG¶¨À\ğ´\\\0	ª\0','Plantex Ladder for Home - Premium Steel Foldable 5-Step Ladder - Anti Skid Strong Steps with 5 Years Manufacturer Warranty (Blue & Black)',4500.0000,1,4500.00,'home_appliances',NULL),(2,3,_binary 'BP…À\ğ´\\\0	ª\0','Everyday - Nestle - Dairy Whitener - 400g, Powder',250.0000,1,250.00,'grocery',NULL),(3,4,_binary 'BP…À\ğ´\\\0	ª\0','Everyday - Nestle - Dairy Whitener - 400g, Powder',250.0000,1,250.00,'grocery',NULL);
/*!40000 ALTER TABLE `order_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `id` int NOT NULL AUTO_INCREMENT,
  `order_id` varchar(100) NOT NULL,
  `payment_id` varchar(100) NOT NULL,
  `user` varchar(6) DEFAULT NULL,
  `total_amount` decimal(10,2) DEFAULT NULL,
  `delivery` decimal(10,2) DEFAULT NULL,
  `tax` decimal(10,2) DEFAULT NULL,
  `grand_total` decimal(10,2) DEFAULT NULL,
  `status` varchar(50) DEFAULT 'paid',
  `create_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `user` (`user`),
  CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`user`) REFERENCES `userdata` (`userid`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (1,'order_RlAGOLJGHdleqT','pay_RlAGblbLYiwEo7','Y2tN0x',4500.00,40.00,225.00,4765.00,'paid','2025-11-28 18:14:55'),(2,'order_RlAIpmazmpQ7oI','pay_RlAJ551w9vHMDx','Y2tN0x',4500.00,40.00,225.00,4765.00,'paid','2025-11-28 18:17:16'),(3,'order_RlAUM51DxbuO2C','pay_RlAUblrGwlTr3a','Y2tN0x',250.00,40.00,12.50,302.50,'paid','2025-11-28 18:28:11'),(4,'order_RlAeU3DNkRwPpg','pay_RlAefA9w7QG7am','Y2tN0x',250.00,40.00,12.50,302.50,'paid','2025-11-28 18:37:42');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `userdata`
--

DROP TABLE IF EXISTS `userdata`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `userdata` (
  `userid` varchar(6) NOT NULL,
  `username` varchar(50) NOT NULL,
  `usermail` varchar(50) NOT NULL,
  `user_phno` varchar(10) NOT NULL,
  `usergender` enum('male','female','other') DEFAULT NULL,
  `useraddress` text NOT NULL,
  `userpassword` varbinary(255) NOT NULL,
  PRIMARY KEY (`userid`),
  UNIQUE KEY `usermail` (`usermail`),
  UNIQUE KEY `user_phno` (`user_phno`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `userdata`
--

LOCK TABLES `userdata` WRITE;
/*!40000 ALTER TABLE `userdata` DISABLE KEYS */;
INSERT INTO `userdata` VALUES ('L2cG6x','Kavuluri Yogendra','aihustlenation3@gmail.com','1234567893','male','mahadasu ramarao vedhi',_binary '$2b$12$QU3GHeSzuo7/JLJoIJ0ao.o4ZIqggzjd8IKyGxGFFNpBHvV/IJUOu'),('U4wN8d','yogendra','yogendrakavuluri8@gmail.com','6302886712','male','mahadasu ramarao vedhi',_binary '890'),('Y2tN0x','Thota Sai Charan','saicharanthota3@gmail.com','1234567890','male','mahadasu ramarao vedhi',_binary '$2b$12$GyEqRXneD08.Ai59Y0bHtuyoYMbSf82S.1dL/G0lSv/fMtwSXgz/C');
/*!40000 ALTER TABLE `userdata` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-11-29 18:23:07
