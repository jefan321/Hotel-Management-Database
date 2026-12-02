-- Hotel Management Database System
-- Database: hotel_management  (tables, sample data, constraints, triggers, users table for the web app)
-- Import with phpMyAdmin or: mysql -u root < hotel_management.sql



/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `hotel_management` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci */;

USE `hotel_management`;
DROP TABLE IF EXISTS `bills`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `bills` (
  `bill_id` int(11) NOT NULL AUTO_INCREMENT,
  `reservation_id` int(11) NOT NULL,
  `total_amount` decimal(12,2) NOT NULL,
  `tax_amount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `discount_amount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `final_amount` decimal(12,2) NOT NULL,
  `payment_method` enum('Cash','Credit Card','Debit Card','Mobile Banking','Online Payment') NOT NULL,
  `payment_status` enum('Paid','Pending','Refunded','Failed') NOT NULL DEFAULT 'Pending',
  PRIMARY KEY (`bill_id`),
  UNIQUE KEY `reservation_id` (`reservation_id`),
  CONSTRAINT `bills_ibfk_1` FOREIGN KEY (`reservation_id`) REFERENCES `reservations` (`reservation_id`) ON UPDATE CASCADE,
  CONSTRAINT `CONSTRAINT_1` CHECK (`total_amount` >= 0),
  CONSTRAINT `CONSTRAINT_2` CHECK (`tax_amount` >= 0),
  CONSTRAINT `CONSTRAINT_3` CHECK (`discount_amount` >= 0)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `bills` WRITE;
/*!40000 ALTER TABLE `bills` DISABLE KEYS */;
INSERT INTO `bills` VALUES
(1,1,25050.00,3757.50,0.00,28807.50,'Credit Card','Paid'),
(2,2,21200.00,3180.00,500.00,23880.00,'Mobile Banking','Paid'),
(3,3,20200.00,3030.00,0.00,23230.00,'Cash','Pending'),
(4,4,57000.00,8550.00,1000.00,64550.00,'Debit Card','Pending'),
(5,5,28600.00,4290.00,0.00,32890.00,'Online Payment','Pending'),
(6,6,39600.00,5940.00,800.00,44740.00,'Credit Card','Pending'),
(7,7,9100.00,1365.00,0.00,10465.00,'Mobile Banking','Pending'),
(8,8,8200.00,1230.00,0.00,9430.00,'Cash','Pending'),
(9,10,7800.00,1170.00,0.00,8970.00,'Debit Card','Refunded');
/*!40000 ALTER TABLE `bills` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = latin1 */ ;
/*!50003 SET character_set_results = latin1 */ ;
/*!50003 SET collation_connection  = latin1_swedish_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_bill_final_amount_insert
BEFORE INSERT ON bills
FOR EACH ROW
BEGIN
  SET NEW.final_amount = NEW.total_amount + NEW.tax_amount - NEW.discount_amount;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = latin1 */ ;
/*!50003 SET character_set_results = latin1 */ ;
/*!50003 SET collation_connection  = latin1_swedish_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_bill_final_amount_update
BEFORE UPDATE ON bills
FOR EACH ROW
BEGIN
  SET NEW.final_amount = NEW.total_amount + NEW.tax_amount - NEW.discount_amount;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
DROP TABLE IF EXISTS `employees`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `employees` (
  `employee_id` int(11) NOT NULL AUTO_INCREMENT,
  `hotel_id` int(11) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `designation` varchar(50) NOT NULL,
  `salary` decimal(10,2) NOT NULL,
  `joining_date` date NOT NULL,
  `employment_status` enum('Active','On Leave','Suspended','Resigned') NOT NULL DEFAULT 'Active',
  PRIMARY KEY (`employee_id`),
  KEY `hotel_id` (`hotel_id`),
  CONSTRAINT `employees_ibfk_1` FOREIGN KEY (`hotel_id`) REFERENCES `hotels` (`hotel_id`) ON UPDATE CASCADE,
  CONSTRAINT `CONSTRAINT_1` CHECK (`salary` >= 0)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `employees` WRITE;
/*!40000 ALTER TABLE `employees` DISABLE KEYS */;
INSERT INTO `employees` VALUES
(1,1,'Abdul Karim','General Manager',85000.00,'2018-03-01','Active'),
(2,1,'Sumaiya Rahman','Receptionist',28000.00,'2021-06-15','Active'),
(3,2,'Mahbub Alam','Hotel Manager',70000.00,'2019-01-10','Active'),
(4,2,'Rokeya Begum','Housekeeping Supervisor',32000.00,'2020-09-05','Active'),
(5,3,'Jahid Hasan','Hotel Manager',72000.00,'2017-11-20','Active'),
(6,3,'Sadia Afrin','Receptionist',26000.00,'2022-02-14','On Leave'),
(7,4,'Faruk Ahmed','Chef',45000.00,'2019-08-01','Active'),
(8,4,'Mitu Akter','Receptionist',24000.00,'2023-04-10','Active'),
(9,5,'Nasir Uddin','Hotel Manager',65000.00,'2018-07-25','Active'),
(10,5,'Lipi Khatun','Housekeeping Staff',18000.00,'2024-01-08','Resigned');
/*!40000 ALTER TABLE `employees` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `guests`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `guests` (
  `guest_id` int(11) NOT NULL AUTO_INCREMENT,
  `full_name` varchar(100) NOT NULL,
  `phone_number` varchar(20) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `address` varchar(200) DEFAULT NULL,
  `nationality` varchar(50) NOT NULL,
  `identification_number` varchar(30) NOT NULL,
  PRIMARY KEY (`guest_id`),
  UNIQUE KEY `identification_number` (`identification_number`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `guests` WRITE;
/*!40000 ALTER TABLE `guests` DISABLE KEYS */;
INSERT INTO `guests` VALUES
(1,'Shahriar Rana','01711200001','shahriar.rana@gmail.com','Dhanmondi, Dhaka','Bangladeshi','BD-NID-1990001'),
(2,'Nadia Islam','01711200002','nadia.islam@gmail.com','Uttara, Dhaka','Bangladeshi','BD-NID-1990002'),
(3,'Md. Tanvir Hasan','01711200003','tanvir.hasan@gmail.com','Khulshi, Chattogram','Bangladeshi','BD-NID-1990003'),
(4,'Rana Ahmed','01711200004','rana.ahmed@gmail.com','Mirpur, Dhaka','Bangladeshi','BD-NID-1990004'),
(5,'Farhana Akter','01711200005','farhana.akter@gmail.com','Zindabazar, Sylhet','Bangladeshi','BD-NID-1990005'),
(6,'Imran Hossain','01711200006','imran.hossain@gmail.com','Rajshahi City','Bangladeshi','BD-NID-1990006'),
(7,'John Peterson','+447700900107','john.peterson@outlook.com','London, UK','British','GB-PP-5500107'),
(8,'Ayesha Siddiqui','+923001234508','ayesha.siddiqui@yahoo.com','Lahore, Pakistan','Pakistani','PK-PP-7700108'),
(9,'Kazi Rana Mahmud','01711200009','kazi.mahmud@gmail.com','Bogura','Bangladeshi','BD-NID-1990009'),
(10,'Priya Sharma','+919800000110','priya.sharma@yahoo.com','Kolkata, India','Indian','IN-PP-8800110');
/*!40000 ALTER TABLE `guests` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `hotels`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `hotels` (
  `hotel_id` int(11) NOT NULL AUTO_INCREMENT,
  `hotel_name` varchar(100) NOT NULL,
  `address` varchar(200) DEFAULT NULL,
  `city` varchar(100) NOT NULL,
  `contact_number` varchar(20) DEFAULT NULL,
  `star_rating` tinyint(4) NOT NULL DEFAULT 3,
  PRIMARY KEY (`hotel_id`),
  UNIQUE KEY `contact_number` (`contact_number`),
  CONSTRAINT `CONSTRAINT_1` CHECK (`star_rating` between 1 and 5)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `hotels` WRITE;
/*!40000 ALTER TABLE `hotels` DISABLE KEYS */;
INSERT INTO `hotels` VALUES
(1,'Grand Dhaka Hotel','Gulshan Avenue, Dhaka','Dhaka','0255501011',5),
(2,'Chattogram Bay Resort','Agrabad C/A, Chattogram','Chattogram','0315501022',4),
(3,'Cox\'s Bazar Sea Pearl','Kolatoli Road, Cox\'s Bazar','Cox\'s Bazar','0341501033',5),
(4,'Sylhet Tea Valley Inn','Zindabazar, Sylhet','Sylhet','0821501044',3),
(5,'Rajshahi Padma Residency','Shaheb Bazar, Rajshahi','Rajshahi','0721501055',3);
/*!40000 ALTER TABLE `hotels` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `reservation_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `reservation_log` (
  `log_id` int(11) NOT NULL AUTO_INCREMENT,
  `reservation_id` int(11) NOT NULL,
  `guest_id` int(11) NOT NULL,
  `room_id` int(11) NOT NULL,
  `booking_date` date NOT NULL,
  `check_in_date` date NOT NULL,
  `check_out_date` date NOT NULL,
  `reservation_status` varchar(20) NOT NULL,
  `number_of_guests` int(11) NOT NULL,
  `deleted_at` datetime NOT NULL DEFAULT current_timestamp(),
  `deleted_by` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`log_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `reservation_log` WRITE;
/*!40000 ALTER TABLE `reservation_log` DISABLE KEYS */;
/*!40000 ALTER TABLE `reservation_log` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `reservations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `reservations` (
  `reservation_id` int(11) NOT NULL AUTO_INCREMENT,
  `guest_id` int(11) NOT NULL,
  `room_id` int(11) NOT NULL,
  `booking_date` date NOT NULL,
  `check_in_date` date NOT NULL,
  `check_out_date` date NOT NULL,
  `reservation_status` enum('Pending','Confirmed','Checked-In','Checked-Out','Cancelled') NOT NULL DEFAULT 'Pending',
  `number_of_guests` int(11) NOT NULL DEFAULT 1,
  PRIMARY KEY (`reservation_id`),
  KEY `guest_id` (`guest_id`),
  KEY `room_id` (`room_id`),
  CONSTRAINT `reservations_ibfk_1` FOREIGN KEY (`guest_id`) REFERENCES `guests` (`guest_id`) ON UPDATE CASCADE,
  CONSTRAINT `reservations_ibfk_2` FOREIGN KEY (`room_id`) REFERENCES `rooms` (`room_id`) ON UPDATE CASCADE,
  CONSTRAINT `CONSTRAINT_1` CHECK (`check_out_date` > `check_in_date`),
  CONSTRAINT `CONSTRAINT_2` CHECK (`number_of_guests` > 0)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `reservations` WRITE;
/*!40000 ALTER TABLE `reservations` DISABLE KEYS */;
INSERT INTO `reservations` VALUES
(1,1,3,'2026-10-20','2026-10-28','2026-10-31','Checked-Out',2),
(2,2,2,'2026-10-22','2026-11-02','2026-11-05','Checked-Out',2),
(3,3,6,'2026-10-25','2026-11-04','2026-11-08','Checked-In',2),
(4,4,8,'2026-10-26','2026-11-05','2026-11-09','Checked-In',4),
(5,5,11,'2026-10-30','2026-11-10','2026-11-14','Confirmed',3),
(6,6,12,'2026-11-01','2026-11-12','2026-11-15','Confirmed',4),
(7,7,15,'2026-11-02','2026-11-08','2026-11-10','Confirmed',2),
(8,8,1,'2026-11-03','2026-11-06','2026-11-08','Checked-In',1),
(9,9,18,'2026-11-03','2026-11-15','2026-11-17','Pending',2),
(10,10,19,'2026-10-28','2026-11-01','2026-11-03','Cancelled',2),
(11,1,4,'2026-11-04','2026-11-20','2026-11-23','Confirmed',3),
(12,3,10,'2026-11-05','2026-11-18','2026-11-20','Pending',2);
/*!40000 ALTER TABLE `reservations` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = latin1 */ ;
/*!50003 SET character_set_results = latin1 */ ;
/*!50003 SET collation_connection  = latin1_swedish_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_check_room_availability
BEFORE INSERT ON reservations
FOR EACH ROW
BEGIN
  DECLARE v_status VARCHAR(20);

  SELECT availability_status INTO v_status
  FROM rooms
  WHERE room_id = NEW.room_id;

  IF v_status IS NULL THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Reservation failed: the room does not exist.';
  ELSEIF v_status <> 'Available' THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Reservation failed: the room is currently unavailable.';
  END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = latin1 */ ;
/*!50003 SET character_set_results = latin1 */ ;
/*!50003 SET collation_connection  = latin1_swedish_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_log_deleted_reservation
AFTER DELETE ON reservations
FOR EACH ROW
BEGIN
  INSERT INTO reservation_log
    (reservation_id, guest_id, room_id, booking_date, check_in_date, check_out_date,
     reservation_status, number_of_guests, deleted_at, deleted_by)
  VALUES
    (OLD.reservation_id, OLD.guest_id, OLD.room_id, OLD.booking_date, OLD.check_in_date, OLD.check_out_date,
     OLD.reservation_status, OLD.number_of_guests, NOW(), CURRENT_USER());
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
DROP TABLE IF EXISTS `rooms`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `rooms` (
  `room_id` int(11) NOT NULL AUTO_INCREMENT,
  `hotel_id` int(11) NOT NULL,
  `room_number` varchar(10) NOT NULL,
  `room_type` enum('Single','Double','Deluxe','Suite') NOT NULL,
  `floor_number` int(11) NOT NULL,
  `capacity` int(11) NOT NULL,
  `nightly_rate` decimal(10,2) NOT NULL,
  `availability_status` enum('Available','Occupied','Under Maintenance') NOT NULL DEFAULT 'Available',
  PRIMARY KEY (`room_id`),
  UNIQUE KEY `hotel_id` (`hotel_id`,`room_number`),
  CONSTRAINT `rooms_ibfk_1` FOREIGN KEY (`hotel_id`) REFERENCES `hotels` (`hotel_id`) ON UPDATE CASCADE,
  CONSTRAINT `CONSTRAINT_1` CHECK (`capacity` > 0),
  CONSTRAINT `CONSTRAINT_2` CHECK (`nightly_rate` >= 0)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `rooms` WRITE;
/*!40000 ALTER TABLE `rooms` DISABLE KEYS */;
INSERT INTO `rooms` VALUES
(1,1,'101','Single',1,1,3600.00,'Occupied'),
(2,1,'102','Double',1,2,5400.00,'Available'),
(3,1,'203','Deluxe',2,3,7800.00,'Available'),
(4,1,'304','Suite',3,4,14400.00,'Available'),
(5,2,'101','Single',1,1,3000.00,'Available'),
(6,2,'102','Double',1,2,4500.00,'Occupied'),
(7,2,'203','Deluxe',2,3,6500.00,'Available'),
(8,2,'304','Suite',3,4,12000.00,'Occupied'),
(9,3,'101','Single',1,1,3300.00,'Available'),
(10,3,'102','Double',1,2,4950.00,'Available'),
(11,3,'203','Deluxe',2,3,7150.00,'Available'),
(12,3,'304','Suite',3,4,13200.00,'Available'),
(13,4,'101','Single',1,1,2100.00,'Available'),
(14,4,'102','Double',1,2,3150.00,'Under Maintenance'),
(15,4,'203','Deluxe',2,3,4550.00,'Available'),
(16,4,'304','Suite',3,4,8400.00,'Available'),
(17,5,'101','Single',1,1,1800.00,'Available'),
(18,5,'102','Double',1,2,2700.00,'Available'),
(19,5,'203','Deluxe',2,3,3900.00,'Available'),
(20,5,'304','Suite',3,4,7200.00,'Under Maintenance');
/*!40000 ALTER TABLE `rooms` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `service_records`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `service_records` (
  `service_id` int(11) NOT NULL AUTO_INCREMENT,
  `reservation_id` int(11) NOT NULL,
  `service_type` enum('Laundry','Transportation','Spa','Room Service') NOT NULL,
  `service_date` date NOT NULL,
  `quantity` int(11) NOT NULL DEFAULT 1,
  `charge` decimal(10,2) NOT NULL,
  PRIMARY KEY (`service_id`),
  KEY `reservation_id` (`reservation_id`),
  CONSTRAINT `service_records_ibfk_1` FOREIGN KEY (`reservation_id`) REFERENCES `reservations` (`reservation_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `CONSTRAINT_1` CHECK (`quantity` > 0),
  CONSTRAINT `CONSTRAINT_2` CHECK (`charge` >= 0)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `service_records` WRITE;
/*!40000 ALTER TABLE `service_records` DISABLE KEYS */;
INSERT INTO `service_records` VALUES
(1,1,'Laundry','2026-10-29',3,450.00),
(2,1,'Room Service','2026-10-30',2,1200.00),
(3,2,'Spa','2026-11-03',1,3500.00),
(4,2,'Transportation','2026-11-02',1,1500.00),
(5,3,'Room Service','2026-11-05',2,1600.00),
(6,3,'Laundry','2026-11-06',4,600.00),
(7,4,'Spa','2026-11-06',2,7000.00),
(8,4,'Transportation','2026-11-05',1,2000.00),
(9,8,'Laundry','2026-11-06',2,300.00),
(10,8,'Room Service','2026-11-06',1,700.00);
/*!40000 ALTER TABLE `service_records` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `user_id` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `username` (`username`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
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

