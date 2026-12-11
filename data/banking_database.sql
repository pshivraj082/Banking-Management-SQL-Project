CREATE DATABASE  IF NOT EXISTS `banking_project` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `banking_project`;
-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: banking_project
-- ------------------------------------------------------
-- Server version	8.0.46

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
-- Table structure for table `account_type`
--

DROP TABLE IF EXISTS `account_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `account_type` (
  `account_type_id` int NOT NULL AUTO_INCREMENT,
  `account_type` varchar(50) DEFAULT NULL,
  `minimum_balance` decimal(12,2) DEFAULT NULL,
  PRIMARY KEY (`account_type_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `account_type`
--

LOCK TABLES `account_type` WRITE;
/*!40000 ALTER TABLE `account_type` DISABLE KEYS */;
INSERT INTO `account_type` VALUES (1,'Savings Account',1000.00),(2,'Current Account',5000.00),(3,'Salary Account',0.00),(4,'Fixed Deposit Account',10000.00);
/*!40000 ALTER TABLE `account_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `accounts`
--

DROP TABLE IF EXISTS `accounts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `accounts` (
  `account_id` int NOT NULL AUTO_INCREMENT,
  `account_number` varchar(20) DEFAULT NULL,
  `customer_id` int DEFAULT NULL,
  `branch_id` int DEFAULT NULL,
  `account_type_id` int DEFAULT NULL,
  `opening_date` date DEFAULT NULL,
  `balance` decimal(12,2) DEFAULT NULL,
  `account_status` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`account_id`),
  UNIQUE KEY `account_number` (`account_number`),
  KEY `customer_id` (`customer_id`),
  KEY `branch_id` (`branch_id`),
  KEY `account_type_id` (`account_type_id`),
  CONSTRAINT `accounts_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_id`),
  CONSTRAINT `accounts_ibfk_2` FOREIGN KEY (`branch_id`) REFERENCES `branches` (`branch_id`),
  CONSTRAINT `accounts_ibfk_3` FOREIGN KEY (`account_type_id`) REFERENCES `account_type` (`account_type_id`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `accounts`
--

LOCK TABLES `accounts` WRITE;
/*!40000 ALTER TABLE `accounts` DISABLE KEYS */;
INSERT INTO `accounts` VALUES (1,'ACC100001',1,1,1,'2023-01-20',45000.00,'Active'),(2,'ACC100002',2,2,1,'2023-02-15',78500.50,'Active'),(3,'ACC100003',3,3,2,'2022-07-10',250000.00,'Active'),(4,'ACC100004',4,1,1,'2023-04-20',12500.75,'Active'),(5,'ACC100005',5,4,2,'2022-09-15',350000.00,'Active'),(6,'ACC100006',6,5,3,'2023-05-20',5000.00,'Active'),(7,'ACC100007',7,5,1,'2021-12-01',92000.00,'Active'),(8,'ACC100008',8,1,1,'2022-12-10',18500.00,'Active'),(9,'ACC100009',9,4,2,'2023-07-15',175000.00,'Active'),(10,'ACC100010',10,6,1,'2023-08-25',67000.00,'Active'),(11,'ACC100011',11,7,2,'2021-05-20',425000.00,'Active'),(12,'ACC100012',12,10,1,'2022-04-01',32000.00,'Active'),(13,'ACC100013',13,3,1,'2022-07-20',56000.00,'Active'),(14,'ACC100014',14,1,3,'2023-09-30',8000.00,'Active'),(15,'ACC100015',15,8,2,'2021-09-01',520000.00,'Active'),(16,'ACC100016',16,2,1,'2023-10-10',23000.00,'Active'),(17,'ACC100017',17,1,1,'2022-11-05',145000.00,'Active'),(18,'ACC100018',18,9,3,'2023-11-20',12000.00,'Active'),(19,'ACC100019',19,4,4,'2021-12-15',600000.00,'Active'),(20,'ACC100020',20,10,1,'2022-05-25',89000.00,'Active'),(21,'ACC100021',1,1,4,'2024-01-10',250000.00,'Active'),(22,'ACC100022',2,2,3,'2024-02-15',15000.00,'Active'),(23,'ACC100023',5,4,1,'2024-03-20',45000.00,'Active'),(24,'ACC100024',8,1,2,'2024-04-05',310000.00,'Active'),(25,'ACC100025',11,7,1,'2024-05-12',72000.00,'Active'),(26,'ACC100026',13,3,2,'2024-06-18',195000.00,'Active'),(27,'ACC100027',15,8,1,'2024-07-22',38000.00,'Active'),(28,'ACC100028',17,1,3,'2024-08-14',9500.00,'Active'),(29,'ACC100029',19,4,1,'2024-09-10',110000.00,'Active'),(30,'ACC100030',20,10,2,'2024-10-25',275000.00,'Active');
/*!40000 ALTER TABLE `accounts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `branches`
--

DROP TABLE IF EXISTS `branches`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `branches` (
  `branch_id` int NOT NULL AUTO_INCREMENT,
  `branch_name` varchar(100) DEFAULT NULL,
  `city` varchar(50) DEFAULT NULL,
  `state` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`branch_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `branches`
--

LOCK TABLES `branches` WRITE;
/*!40000 ALTER TABLE `branches` DISABLE KEYS */;
INSERT INTO `branches` VALUES (1,'Shivaji Nagar Branch','Pune','Maharashtra'),(2,'Andheri Branch','Mumbai','Maharashtra'),(3,'Connaught Place Branch','Delhi','Delhi'),(4,'Satellite Branch','Ahmedabad','Gujarat'),(5,'MI Road Branch','Jaipur','Rajasthan'),(6,'T Nagar Branch','Chennai','Tamil Nadu'),(7,'Koramangala Branch','Bangalore','Karnataka'),(8,'Banjara Hills Branch','Hyderabad','Telangana'),(9,'Park Street Branch','Kolkata','West Bengal'),(10,'Marine Drive Branch','Kochi','Kerala');
/*!40000 ALTER TABLE `branches` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `customers`
--

DROP TABLE IF EXISTS `customers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customers` (
  `customer_id` int NOT NULL AUTO_INCREMENT,
  `customer_name` varchar(100) DEFAULT NULL,
  `date_of_birth` date DEFAULT NULL,
  `city` varchar(50) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `gender` varchar(10) DEFAULT NULL,
  `registration_date` date DEFAULT NULL,
  PRIMARY KEY (`customer_id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customers`
--

LOCK TABLES `customers` WRITE;
/*!40000 ALTER TABLE `customers` DISABLE KEYS */;
INSERT INTO `customers` VALUES (1,'Aarav Sharma','1995-04-12','Pune','aarav.sharma@gmail.com','Male','2023-01-15'),(2,'Priya Patel','1998-08-22','Mumbai','priya.patel@gmail.com','Female','2023-02-10'),(3,'Rahul Verma','1990-11-05','Delhi','rahul.verma@gmail.com','Male','2022-06-20'),(4,'Sneha Deshmukh','1997-03-18','Pune','sneha.deshmukh@gmail.com','Female','2023-04-12'),(5,'Rohan Mehta','1988-07-30','Ahmedabad','rohan.mehta@gmail.com','Male','2022-09-05'),(6,'Ananya Joshi','2000-01-25','Nagpur','ananya.joshi@gmail.com','Female','2023-05-17'),(7,'Vikram Singh','1985-12-14','Jaipur','vikram.singh@gmail.com','Male','2021-11-22'),(8,'Neha Kulkarni','1996-06-09','Pune','neha.kulkarni@gmail.com','Female','2022-12-01'),(9,'Amit Shah','1992-09-17','Surat','amit.shah@gmail.com','Male','2023-07-08'),(10,'Kavya Iyer','1999-02-11','Chennai','kavya.iyer@gmail.com','Female','2023-08-19'),(11,'Siddharth Rao','1987-05-26','Bangalore','siddharth.rao@gmail.com','Male','2021-04-14'),(12,'Pooja Nair','1994-10-03','Kochi','pooja.nair@gmail.com','Female','2022-03-27'),(13,'Karan Malhotra','1991-01-19','Delhi','karan.malhotra@gmail.com','Male','2022-07-11'),(14,'Meera Chavan','1998-12-07','Nashik','meera.chavan@gmail.com','Female','2023-09-23'),(15,'Arjun Reddy','1989-04-29','Hyderabad','arjun.reddy@gmail.com','Male','2021-08-16'),(16,'Isha Gupta','2001-07-13','Mumbai','isha.gupta@gmail.com','Female','2023-10-05'),(17,'Nikhil Pawar','1993-11-21','Pune','nikhil.pawar@gmail.com','Male','2022-10-30'),(18,'Riya Banerjee','1997-05-16','Kolkata','riya.banerjee@gmail.com','Female','2023-11-12'),(19,'Aditya Desai','1986-08-08','Vadodara','aditya.desai@gmail.com','Male','2021-12-09'),(20,'Simran Kaur','1995-03-02','Chandigarh','simran.kaur@gmail.com','Female','2022-05-18');
/*!40000 ALTER TABLE `customers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `loan_payments`
--

DROP TABLE IF EXISTS `loan_payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `loan_payments` (
  `payment_id` int NOT NULL AUTO_INCREMENT,
  `loan_id` int DEFAULT NULL,
  `payment_amount` decimal(12,2) DEFAULT NULL,
  `payment_date` date DEFAULT NULL,
  `payment_status` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`payment_id`),
  KEY `loan_id` (`loan_id`),
  CONSTRAINT `loan_payments_ibfk_1` FOREIGN KEY (`loan_id`) REFERENCES `loans` (`loan_id`)
) ENGINE=InnoDB AUTO_INCREMENT=81 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `loan_payments`
--

LOCK TABLES `loan_payments` WRITE;
/*!40000 ALTER TABLE `loan_payments` DISABLE KEYS */;
INSERT INTO `loan_payments` VALUES (1,1,15000.00,'2024-02-05','Paid'),(2,1,15000.00,'2024-03-05','Paid'),(3,1,15000.00,'2024-04-05','Paid'),(4,2,8000.00,'2024-02-10','Paid'),(5,2,8000.00,'2024-03-10','Paid'),(6,3,12000.00,'2024-02-15','Paid'),(7,3,12000.00,'2024-03-15','Failed'),(8,4,10000.00,'2024-02-20','Paid'),(9,4,10000.00,'2024-03-20','Pending'),(10,5,20000.00,'2024-02-25','Paid'),(11,5,20000.00,'2024-03-25','Paid'),(12,6,7500.00,'2024-02-05','Paid'),(13,6,7500.00,'2024-03-05','Paid'),(14,7,9000.00,'2024-02-10','Failed'),(15,7,9000.00,'2024-03-10','Paid'),(16,8,11000.00,'2024-02-15','Paid'),(17,8,11000.00,'2024-03-15','Paid'),(18,9,6000.00,'2024-02-20','Pending'),(19,9,6000.00,'2024-03-20','Paid'),(20,10,18000.00,'2024-02-25','Paid'),(21,10,18000.00,'2024-03-25','Paid'),(22,11,5000.00,'2024-02-05','Paid'),(23,11,5000.00,'2024-03-05','Paid'),(24,12,14000.00,'2024-02-10','Paid'),(25,12,14000.00,'2024-03-10','Failed'),(26,13,9500.00,'2024-02-15','Paid'),(27,13,9500.00,'2024-03-15','Paid'),(28,14,13000.00,'2024-02-20','Pending'),(29,14,13000.00,'2024-03-20','Paid'),(30,15,16000.00,'2024-02-25','Paid'),(31,15,16000.00,'2024-03-25','Paid'),(32,16,7000.00,'2024-02-05','Paid'),(33,16,7000.00,'2024-03-05','Paid'),(34,17,8500.00,'2024-02-10','Failed'),(35,17,8500.00,'2024-03-10','Paid'),(36,18,10500.00,'2024-02-15','Paid'),(37,18,10500.00,'2024-03-15','Paid'),(38,19,12500.00,'2024-02-20','Paid'),(39,19,12500.00,'2024-03-20','Pending'),(40,20,17500.00,'2024-02-25','Paid');
/*!40000 ALTER TABLE `loan_payments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `loans`
--

DROP TABLE IF EXISTS `loans`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `loans` (
  `loan_id` int NOT NULL AUTO_INCREMENT,
  `customer_id` int DEFAULT NULL,
  `branch_id` int DEFAULT NULL,
  `loan_type` varchar(50) DEFAULT NULL,
  `loan_amount` decimal(12,2) DEFAULT NULL,
  `interest_rate` decimal(5,2) DEFAULT NULL,
  `loan_date` date DEFAULT NULL,
  `loan_status` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`loan_id`),
  KEY `customer_id` (`customer_id`),
  KEY `branch_id` (`branch_id`),
  CONSTRAINT `loans_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_id`),
  CONSTRAINT `loans_ibfk_2` FOREIGN KEY (`branch_id`) REFERENCES `branches` (`branch_id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `loans`
--

LOCK TABLES `loans` WRITE;
/*!40000 ALTER TABLE `loans` DISABLE KEYS */;
INSERT INTO `loans` VALUES (1,1,1,'Home Loan',3500000.00,8.50,'2022-01-15','Active'),(2,2,2,'Personal Loan',300000.00,11.50,'2022-03-20','Active'),(3,3,3,'Car Loan',850000.00,9.25,'2021-06-10','Closed'),(4,4,1,'Education Loan',600000.00,8.00,'2023-02-12','Active'),(5,5,4,'Business Loan',2500000.00,10.50,'2022-08-18','Active'),(6,6,5,'Personal Loan',150000.00,12.00,'2023-05-25','Active'),(7,7,5,'Home Loan',4500000.00,8.25,'2021-09-15','Active'),(8,8,1,'Car Loan',950000.00,9.50,'2022-11-05','Closed'),(9,9,4,'Business Loan',1800000.00,10.00,'2023-01-20','Active'),(10,10,6,'Education Loan',500000.00,8.75,'2023-07-10','Active'),(11,11,7,'Home Loan',5500000.00,8.40,'2021-04-12','Active'),(12,12,10,'Personal Loan',250000.00,11.00,'2022-05-30','Closed'),(13,13,3,'Car Loan',750000.00,9.75,'2022-09-22','Active'),(14,14,1,'Education Loan',400000.00,8.25,'2023-10-15','Active'),(15,15,8,'Business Loan',3200000.00,10.25,'2021-12-08','Active'),(16,16,2,'Personal Loan',200000.00,12.50,'2023-11-20','Active'),(17,17,1,'Home Loan',2800000.00,8.60,'2022-12-05','Closed'),(18,18,9,'Car Loan',1100000.00,9.00,'2023-08-18','Active'),(19,19,4,'Business Loan',4000000.00,10.75,'2021-10-25','Active'),(20,20,10,'Personal Loan',180000.00,11.75,'2022-06-14','Active');
/*!40000 ALTER TABLE `loans` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `transactions`
--

DROP TABLE IF EXISTS `transactions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `transactions` (
  `transaction_id` int NOT NULL AUTO_INCREMENT,
  `account_id` int DEFAULT NULL,
  `transaction_type` varchar(30) DEFAULT NULL,
  `amount` decimal(12,2) DEFAULT NULL,
  `transaction_date` datetime DEFAULT NULL,
  `description` varchar(200) DEFAULT NULL,
  `transaction_status` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`transaction_id`),
  KEY `account_id` (`account_id`),
  CONSTRAINT `transactions_ibfk_1` FOREIGN KEY (`account_id`) REFERENCES `accounts` (`account_id`)
) ENGINE=InnoDB AUTO_INCREMENT=51 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `transactions`
--

LOCK TABLES `transactions` WRITE;
/*!40000 ALTER TABLE `transactions` DISABLE KEYS */;
INSERT INTO `transactions` VALUES (1,1,'Deposit',10000.00,'2024-01-05 10:30:00','Cash deposit','Success'),(2,2,'Withdrawal',5000.00,'2024-01-06 11:15:00','ATM withdrawal','Success'),(3,3,'Deposit',25000.00,'2024-01-08 09:45:00','Salary credited','Success'),(4,4,'Transfer',3000.00,'2024-01-10 14:20:00','Fund transfer','Success'),(5,5,'Deposit',50000.00,'2024-01-12 12:00:00','Business deposit','Success'),(6,6,'Withdrawal',2000.00,'2024-01-15 16:30:00','ATM withdrawal','Success'),(7,7,'Deposit',15000.00,'2024-01-18 10:10:00','Salary credited','Success'),(8,8,'Withdrawal',3500.00,'2024-01-20 13:45:00','Shopping payment','Success'),(9,9,'Transfer',12000.00,'2024-01-22 15:30:00','Online transfer','Success'),(10,10,'Deposit',8000.00,'2024-01-25 09:20:00','Cash deposit','Success'),(11,11,'Deposit',40000.00,'2024-02-02 10:00:00','Salary credited','Success'),(12,12,'Withdrawal',6000.00,'2024-02-04 12:30:00','ATM withdrawal','Success'),(13,13,'Transfer',7500.00,'2024-02-06 14:15:00','Fund transfer','Success'),(14,14,'Deposit',5000.00,'2024-02-08 11:45:00','Cash deposit','Success'),(15,15,'Withdrawal',10000.00,'2024-02-10 16:00:00','Shopping payment','Success'),(16,16,'Deposit',18000.00,'2024-02-12 09:30:00','Salary credited','Success'),(17,17,'Transfer',9000.00,'2024-02-15 13:20:00','Online transfer','Success'),(18,18,'Withdrawal',2500.00,'2024-02-18 10:45:00','ATM withdrawal','Failed'),(19,19,'Deposit',60000.00,'2024-02-20 15:10:00','Fixed deposit funding','Success'),(20,20,'Withdrawal',4000.00,'2024-02-25 12:00:00','ATM withdrawal','Success'),(21,21,'Deposit',30000.00,'2024-03-01 09:15:00','Cash deposit','Success'),(22,22,'Withdrawal',3500.00,'2024-03-03 11:30:00','ATM withdrawal','Success'),(23,23,'Transfer',10000.00,'2024-03-05 14:00:00','Online transfer','Success'),(24,24,'Deposit',45000.00,'2024-03-07 10:20:00','Business income','Success'),(25,25,'Withdrawal',7000.00,'2024-03-09 16:45:00','Shopping payment','Success'),(26,26,'Deposit',22000.00,'2024-03-12 09:50:00','Salary credited','Success'),(27,27,'Transfer',5000.00,'2024-03-15 13:10:00','Fund transfer','Success'),(28,28,'Withdrawal',1500.00,'2024-03-18 12:40:00','ATM withdrawal','Failed'),(29,29,'Deposit',35000.00,'2024-03-21 15:30:00','Cash deposit','Success'),(30,30,'Withdrawal',8000.00,'2024-03-25 11:20:00','ATM withdrawal','Success'),(31,1,'Deposit',12000.00,'2024-04-02 10:30:00','Salary credited','Success'),(32,2,'Transfer',4500.00,'2024-04-04 12:15:00','Online transfer','Success'),(33,3,'Withdrawal',9000.00,'2024-04-06 14:45:00','ATM withdrawal','Success'),(34,4,'Deposit',7000.00,'2024-04-08 09:20:00','Cash deposit','Success'),(35,5,'Withdrawal',15000.00,'2024-04-10 16:30:00','Business expense','Success'),(36,6,'Deposit',6000.00,'2024-04-12 11:00:00','Cash deposit','Success'),(37,7,'Transfer',8500.00,'2024-04-15 13:45:00','Fund transfer','Success'),(38,8,'Withdrawal',2500.00,'2024-04-18 10:15:00','ATM withdrawal','Success'),(39,9,'Deposit',20000.00,'2024-04-21 15:00:00','Business income','Success'),(40,10,'Withdrawal',3000.00,'2024-04-25 12:30:00','Shopping payment','Success'),(41,11,'Deposit',28000.00,'2024-05-02 09:45:00','Salary credited','Success'),(42,12,'Withdrawal',4500.00,'2024-05-05 11:20:00','ATM withdrawal','Success'),(43,13,'Transfer',11000.00,'2024-05-08 14:10:00','Online transfer','Success'),(44,14,'Deposit',9000.00,'2024-05-12 10:30:00','Cash deposit','Success'),(45,15,'Withdrawal',12000.00,'2024-05-15 16:15:00','Shopping payment','Success'),(46,16,'Deposit',16000.00,'2024-05-18 09:00:00','Salary credited','Success'),(47,17,'Withdrawal',5500.00,'2024-05-21 13:30:00','ATM withdrawal','Success'),(48,18,'Transfer',4000.00,'2024-05-24 15:45:00','Fund transfer','Success'),(49,19,'Deposit',75000.00,'2024-05-27 11:10:00','Investment deposit','Success'),(50,20,'Withdrawal',6500.00,'2024-05-30 12:50:00','ATM withdrawal','Success');
/*!40000 ALTER TABLE `transactions` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-11 10:53:04
