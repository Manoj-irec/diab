/*
SQLyog Community v13.3.0 (64 bit)
MySQL - 9.4.0 : Database - medicaldatabase
*********************************************************************
*/

/*!40101 SET NAMES utf8 */;

/*!40101 SET SQL_MODE=''*/;

/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
CREATE DATABASE /*!32312 IF NOT EXISTS*/`medicaldatabase` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `medicaldatabase`;

/*Table structure for table `tblpatients` */

DROP TABLE IF EXISTS `tblpatients`;

CREATE TABLE `tblpatients` (
  `patientid` int NOT NULL AUTO_INCREMENT,
  `password` varchar(50) DEFAULT NULL,
  `name` varchar(50) DEFAULT NULL,
  `address` varchar(1000) DEFAULT NULL,
  `mobile` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`patientid`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `tblpatients` */

insert  into `tblpatients`(`patientid`,`password`,`name`,`address`,`mobile`) values 
(1,'123','suraj','mysure','8909897867'),
(2,'123','ajay kumar','mandya','7878909089'),
(3,'123','Madan','mandya','7890890989');

/*Table structure for table `tbltreatment` */

DROP TABLE IF EXISTS `tbltreatment`;

CREATE TABLE `tbltreatment` (
  `treatmentid` int NOT NULL AUTO_INCREMENT,
  `treatment` varchar(1000) DEFAULT NULL,
  `datetime` datetime DEFAULT NULL,
  `patientid` int DEFAULT NULL,
  PRIMARY KEY (`treatmentid`),
  KEY `patientid` (`patientid`),
  CONSTRAINT `tbltreatment_ibfk_1` FOREIGN KEY (`patientid`) REFERENCES `tblpatients` (`patientid`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `tbltreatment` */

insert  into `tbltreatment`(`treatmentid`,`treatment`,`datetime`,`patientid`) values 
(1,'take proper medicines','2025-09-12 12:21:26',1),
(4,'take tables correctly.','2025-09-16 18:37:54',2),
(5,'tablets  and syrup ','2025-09-16 19:55:21',1);

/*Table structure for table `tblusers` */

DROP TABLE IF EXISTS `tblusers`;

CREATE TABLE `tblusers` (
  `userid` varchar(50) NOT NULL,
  `password` varchar(50) DEFAULT NULL,
  `name` varchar(50) DEFAULT NULL,
  `mobile` varchar(50) DEFAULT NULL,
  `emailid` varchar(50) DEFAULT NULL,
  `usertype` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`userid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `tblusers` */

insert  into `tblusers`(`userid`,`password`,`name`,`mobile`,`emailid`,`usertype`) values 
('1','123','anil','9890897889','anil@gmail.com','doctor'),
('2','123','suma','8990786756','suma@gmail.com','receptionist'),
('3','123','AJAY kumar','8899008899','ajay@gmail.com','doctor'),
('admin','123','admin','7899900294','admin@gmail.com','admin');

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;
