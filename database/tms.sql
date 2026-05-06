-- ============================================================
-- Tours & Travels Management System (TMS) - Full Database
-- Fixed & Complete SQL for MySQL Workbench
-- Run this entire file in MySQL Workbench on your local server
-- ============================================================

CREATE DATABASE IF NOT EXISTS `tms` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `tms`;

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET time_zone = "+00:00";

-- --------------------------------------------------------
-- Table: admin
-- --------------------------------------------------------
DROP TABLE IF EXISTS `admin`;
CREATE TABLE `admin` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `UserName` varchar(100) NOT NULL,
  `Password` varchar(100) NOT NULL,
  `updationDate` timestamp NOT NULL DEFAULT '0000-00-00 00:00:00' ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Default admin login: username=admin  password=admin
INSERT INTO `admin` (`id`, `UserName`, `Password`, `updationDate`) VALUES
(1, 'admin', '21232f297a57a5a743894a0e4a801fc3', '2017-11-10 01:38:32');

-- --------------------------------------------------------
-- Table: tblusers
-- --------------------------------------------------------
DROP TABLE IF EXISTS `tblusers`;
CREATE TABLE `tblusers` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `FullName` varchar(100) NOT NULL,
  `MobileNumber` char(10) NOT NULL,
  `EmailId` varchar(100) NOT NULL,
  `Password` varchar(100) NOT NULL,
  `RegDate` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `UpdationDate` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `EmailId` (`EmailId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table: tbltourpackages
-- --------------------------------------------------------
DROP TABLE IF EXISTS `tbltourpackages`;
CREATE TABLE `tbltourpackages` (
  `PackageId` int(11) NOT NULL AUTO_INCREMENT,
  `PackageName` varchar(200) NOT NULL,
  `PackageType` varchar(100) NOT NULL,
  `PackageLocation` varchar(200) NOT NULL,
  `PackagePrice` varchar(50) NOT NULL,
  `PackageFetures` mediumtext NOT NULL,
  `PackageDetails` mediumtext NOT NULL,
  `PackageImage` varchar(200) NOT NULL,
  `Creationdate` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `UpdationDate` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`PackageId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Sample packages
INSERT INTO `tbltourpackages` (`PackageName`,`PackageType`,`PackageLocation`,`PackagePrice`,`PackageFetures`,`PackageDetails`,`PackageImage`) VALUES
('Goa Beach Holiday','Family Package','Goa, India','15000','Free Pickup-Drop, Hotel Stay, Sightseeing','Enjoy 5 nights and 6 days in beautiful Goa. Includes beach visits, water sports, and local cuisine tours.','banner1.png'),
('Kerala Backwaters','Couple Package','Kerala, India','20000','Houseboat Stay, Ayurvedic Spa, Meals Included','Romantic 4 nights in Kerala. Houseboat cruise through the famous backwaters of Alleppey.','coorg-hill-station1.jpg');

-- --------------------------------------------------------
-- Table: tblbooking
-- --------------------------------------------------------
DROP TABLE IF EXISTS `tblbooking`;
CREATE TABLE `tblbooking` (
  `BookingId` int(11) NOT NULL AUTO_INCREMENT,
  `PackageId` int(11) NOT NULL,
  `UserEmail` varchar(100) NOT NULL,
  `FromDate` varchar(100) NOT NULL,
  `ToDate` varchar(100) NOT NULL,
  `Comment` mediumtext NOT NULL,
  `RegDate` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `status` int(11) NOT NULL DEFAULT 0,
  `CancelledBy` varchar(5) DEFAULT NULL,
  `UpdationDate` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`BookingId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table: tblenquiry
-- --------------------------------------------------------
DROP TABLE IF EXISTS `tblenquiry`;
CREATE TABLE `tblenquiry` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `FullName` varchar(100) NOT NULL,
  `EmailId` varchar(100) NOT NULL,
  `MobileNumber` char(10) NOT NULL,
  `Subject` varchar(100) NOT NULL,
  `Description` mediumtext NOT NULL,
  `PostingDate` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `Status` int(1) DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table: tblissues  (was MISSING from original SQL!)
-- --------------------------------------------------------
DROP TABLE IF EXISTS `tblissues`;
CREATE TABLE `tblissues` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `UserEmail` varchar(100) NOT NULL,
  `Issue` varchar(200) NOT NULL,
  `Description` mediumtext NOT NULL,
  `AdminRemark` mediumtext DEFAULT NULL,
  `PostingDate` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `AdminremarkDate` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table: tblpages  (was MISSING from original SQL!)
-- --------------------------------------------------------
DROP TABLE IF EXISTS `tblpages`;
CREATE TABLE `tblpages` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `type` varchar(100) NOT NULL,
  `detail` mediumtext NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `type` (`type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `tblpages` (`type`, `detail`) VALUES
('aboutus', 'Welcome to TMS - Tourism Management System. We provide the best travel packages across India and abroad.'),
('terms', 'Terms and Conditions: By using this website you agree to our terms of service. All bookings are subject to availability.'),
('privacy', 'Privacy Policy: We respect your privacy. Your personal information will not be shared with third parties without your consent.'),
('contact', 'Contact Us: Email: info@tms.com | Phone: +91-9999999999 | Address: 123, Travel Street, India');

