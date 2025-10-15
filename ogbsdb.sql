-- phpMyAdmin SQL Dump
-- version 4.1.14
-- http://www.phpmyadmin.net
--
-- Host: 127.0.0.1
-- Generation Time: Dec 20, 2024 at 07:11 AM
-- Server version: 5.6.17
-- PHP Version: 5.5.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;

--
-- Database: `ogbsdb`
--

-- --------------------------------------------------------

--
-- Table structure for table `tbladmin`
--

CREATE TABLE IF NOT EXISTS `tbladmin` (
  `ID` int(10) NOT NULL AUTO_INCREMENT,
  `AdminName` varchar(200) DEFAULT NULL,
  `UserName` varchar(200) DEFAULT NULL,
  `MobileNumber` bigint(10) DEFAULT NULL,
  `Email` varchar(200) DEFAULT NULL,
  `Password` varchar(200) DEFAULT NULL,
  `AdminRegdate` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB  DEFAULT CHARSET=utf8mb4 AUTO_INCREMENT=2 ;

--
-- Dumping data for table `tbladmin`
--

INSERT INTO `tbladmin` (`ID`, `AdminName`, `UserName`, `MobileNumber`, `Email`, `Password`, `AdminRegdate`) VALUES
(1, 'Admin', 'admin', 8248440907, 'admin@gmail.com', 'f925916e2754e5e03f75dd58a5733251', '2024-02-03 12:05:19');

-- --------------------------------------------------------

--
-- Table structure for table `tblbooking`
--

CREATE TABLE IF NOT EXISTS `tblbooking` (
  `ID` int(10) NOT NULL AUTO_INCREMENT,
  `UserID` int(5) NOT NULL,
  `ConnectionNumber` varchar(200) DEFAULT NULL,
  `BookingNumber` varchar(200) DEFAULT NULL,
  `RefillCylinder` varchar(120) DEFAULT NULL,
  `BookingDate` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `Remark` varchar(50) DEFAULT NULL,
  `Status` varchar(50) DEFAULT NULL,
  `RefflingCost` int(10) NOT NULL,
  `DeliveryBoy` varchar(200) NOT NULL,
  `UpdationDate` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`ID`),
  KEY `BookingNumber` (`BookingNumber`(191))
) ENGINE=InnoDB  DEFAULT CHARSET=utf8mb4 AUTO_INCREMENT=4 ;

--
-- Dumping data for table `tblbooking`
--

INSERT INTO `tblbooking` (`ID`, `UserID`, `ConnectionNumber`, `BookingNumber`, `RefillCylinder`, `BookingDate`, `Remark`, `Status`, `RefflingCost`, `DeliveryBoy`, `UpdationDate`) VALUES
(1, 1, '513074293', '492496082', '14.2 Kg', '2024-03-08 01:16:31', 'Cylinder delivered ', 'Delivered', 842, 'Ramesh', '2024-03-18 01:31:39'),
(2, 1, '513074293', '826400363', '5 Kg', '2024-03-08 01:33:49', 'delivered', 'Delivered', 420, 'Gokul Kannan', '2024-03-09 01:35:56'),
(3, 2, '642813617', '407081117', '14.2 Kg', '2024-03-10 01:43:33', 'Delivered', 'Delivered', 842, 'Ramesh', '2024-03-11 01:44:55');

-- --------------------------------------------------------

--
-- Table structure for table `tblconnection`
--

CREATE TABLE IF NOT EXISTS `tblconnection` (
  `ID` int(10) NOT NULL AUTO_INCREMENT,
  `UserID` int(10) DEFAULT NULL,
  `ConnectionNumber` varchar(50) DEFAULT NULL,
  `Name` varchar(200) DEFAULT NULL,
  `Email` varchar(200) DEFAULT NULL,
  `MobileNumber` bigint(10) DEFAULT NULL,
  `Gender` varchar(50) DEFAULT NULL,
  `DOB` varchar(120) DEFAULT NULL,
  `Nationality` varchar(100) DEFAULT NULL,
  `MaritalStatus` varchar(120) DEFAULT NULL,
  `Address` mediumtext,
  `SelectRelated` varchar(100) DEFAULT NULL,
  `FirstName` varchar(100) DEFAULT NULL,
  `LastName` varchar(100) DEFAULT NULL,
  `SORFAddress` mediumtext,
  `Citytownvillage` varchar(200) DEFAULT NULL,
  `ZipCode` int(10) DEFAULT NULL,
  `Documents` varchar(200) DEFAULT NULL,
  `AppliedDate` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `Remark` varchar(200) DEFAULT NULL,
  `Status` varchar(120) DEFAULT NULL,
  `ConnectionCharge` int(10) NOT NULL,
  `UpdationDate` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`ID`),
  KEY `ConnectionNumber` (`ConnectionNumber`)
) ENGINE=InnoDB  DEFAULT CHARSET=utf8mb4 AUTO_INCREMENT=4 ;

--
-- Dumping data for table `tblconnection`
--

INSERT INTO `tblconnection` (`ID`, `UserID`, `ConnectionNumber`, `Name`, `Email`, `MobileNumber`, `Gender`, `DOB`, `Nationality`, `MaritalStatus`, `Address`, `SelectRelated`, `FirstName`, `LastName`, `SORFAddress`, `Citytownvillage`, `ZipCode`, `Documents`, `AppliedDate`, `Remark`, `Status`, `ConnectionCharge`, `UpdationDate`) VALUES
(1, 1, '513074293', 'Dhanalakshmi', 'dhanalakshmi0@gmail.com', 9932145620, 'Female', '1998-01-08', 'Indian', 'Married', 'A 12/1, AGS Colony, Arumbakkam, Chennai', 'Father', 'Dhanalakshmi', 'Dhana', 'A 12/1, AGS Colony, Arumbakkam, Chennai', 'Chennai', 600056, '2c86e2aa7eb4cb4db70379e28fab9b521686186380.pdf', '2024-02-08 01:06:20', 'The connection is approved. Make your first booking', 'Approved', 1200, '2024-03-08 01:14:51'),
(2, 2, '642813617', 'Harini', 'harinigajendran157@gmail.com', 9940626791, 'Female', '1994-06-09', 'India', 'Married', 'No.19, Sri Lakshmi Nagar, Alapakkam, Chennai', 'Spouse', 'Anandraj', 'Kanniyappan', 'No.19, Sri Lakshmi Nagar, Alapakkam, Chennai', 'Chennai', 600116, '2c86e2aa7eb4cb4db70379e28fab9b521686188519.pdf', '2024-03-15 01:41:59', 'Connection approved', 'Approved', 1650, '2024-03-15 01:43:03'),
(3, 5, '589578827', 'chandrasekaran m', 'chandrasekar@gmail.com', 9940587744, 'Male', '1990-10-12', 'indian', 'Married', 'No.19, 1st Floor, 9th Cross Street, Sri Lakshmi Nagar, Alapakkam, Porur,', 'Father', 'Gajendran', 'A', 'No.19, 1st Floor, 9th Cross Street, Sri Lakshmi Nagar, Alapakkam, Porur,', 'Chennai', 600116, '135007e7085979a7d5b41ce54c0e54d71734674584.jpg', '2024-12-20 06:03:04', NULL, NULL, 0, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tblhistory`
--

CREATE TABLE IF NOT EXISTS `tblhistory` (
  `ID` int(10) NOT NULL AUTO_INCREMENT,
  `RequestNumber` varchar(50) DEFAULT NULL,
  `Remark` varchar(200) DEFAULT NULL,
  `Status` varchar(200) DEFAULT NULL,
  `UpdationDate` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB  DEFAULT CHARSET=utf8mb4 AUTO_INCREMENT=3 ;

--
-- Dumping data for table `tblhistory`
--

INSERT INTO `tblhistory` (`ID`, `RequestNumber`, `Remark`, `Status`, `UpdationDate`) VALUES
(1, '513074293', 'The connection is approved. Make your first booking', 'Approved', '2024-03-10 01:14:51'),
(2, '642813617', 'Connection approved', 'Approved', '2024-03-15 01:43:03');

-- --------------------------------------------------------

--
-- Table structure for table `tblstaff`
--

CREATE TABLE IF NOT EXISTS `tblstaff` (
  `ID` int(10) NOT NULL AUTO_INCREMENT,
  `StaffID` varchar(120) DEFAULT NULL,
  `Name` varchar(200) DEFAULT NULL,
  `MobileNumber` bigint(10) DEFAULT NULL,
  `Email` varchar(200) DEFAULT NULL,
  `Address` mediumtext,
  `JoiningDate` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB  DEFAULT CHARSET=utf8mb4 AUTO_INCREMENT=3 ;

--
-- Dumping data for table `tblstaff`
--

INSERT INTO `tblstaff` (`ID`, `StaffID`, `Name`, `MobileNumber`, `Email`, `Address`, `JoiningDate`) VALUES
(1, '10806121', 'Shivakumar', 8248958584, 'shivakumar01@gmail.com', 'Alapakkam, chennai', '2024-03-15 01:17:56'),
(2, '1023644', 'Harini', 8249587485, 'harinigajendran@gmail.com', 'Porur, chennai', '2024-03-15 01:46:22');

-- --------------------------------------------------------

--
-- Table structure for table `tbltracking`
--

CREATE TABLE IF NOT EXISTS `tbltracking` (
  `ID` int(10) NOT NULL AUTO_INCREMENT,
  `BookingNumber` varchar(200) DEFAULT NULL,
  `Remark` varchar(120) DEFAULT NULL,
  `Status` varchar(120) DEFAULT NULL,
  `UpdationDate` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB  DEFAULT CHARSET=utf8mb4 AUTO_INCREMENT=10 ;

--
-- Dumping data for table `tbltracking`
--

INSERT INTO `tbltracking` (`ID`, `BookingNumber`, `Remark`, `Status`, `UpdationDate`) VALUES
(1, '492496082', 'Booking confirmed', 'Confirmed', '2024-03-08 01:26:27'),
(2, '492496082', 'Deliver boy on the way', 'On The Way', '2024-03-18 01:31:01'),
(3, '492496082', 'Cylinder delivered ', 'Delivered', '2024-03-18 01:31:39'),
(4, '826400363', 'Booking confirmed ', 'Confirmed', '2024-03-18 01:35:08'),
(5, '826400363', 'On the way', 'On The Way', '2024-03-18 01:35:30'),
(6, '826400363', 'delivered', 'Delivered', '2024-03-18 01:35:56'),
(7, '407081117', 'Booking confirmed', 'Confirmed', '2024-03-18 01:44:03'),
(8, '407081117', 'Delivery is on the way', 'On The Way', '2024-03-18 01:44:40'),
(9, '407081117', 'Delivered', 'Delivered', '2024-03-18 01:44:55');

-- --------------------------------------------------------

--
-- Table structure for table `tbluser`
--

CREATE TABLE IF NOT EXISTS `tbluser` (
  `ID` int(10) NOT NULL AUTO_INCREMENT,
  `FullName` varchar(200) DEFAULT NULL,
  `MobileNumber` bigint(10) DEFAULT NULL,
  `Email` varchar(200) DEFAULT NULL,
  `Password` varchar(200) DEFAULT NULL,
  `RegDate` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB  DEFAULT CHARSET=utf8mb4 AUTO_INCREMENT=6 ;

--
-- Dumping data for table `tbluser`
--

INSERT INTO `tbluser` (`ID`, `FullName`, `MobileNumber`, `Email`, `Password`, `RegDate`) VALUES
(1, 'Dhanalakshmi', 9932145620, 'dhanalakshmi0@gmail.com', '81dc9bdb52d04dc20036dbd8313ed055', '2024-03-01 01:04:17'),
(2, 'Harini', 9940587744, 'harinigajendran157@gmail.com', 'f925916e2754e5e03f75dd58a5733251', '2024-02-28 01:40:22'),
(3, 'Raghavi', 9985968585, 'ragavi@gmail.com', '202cb962ac59075b964b07152d234b70', '2024-03-02 08:12:54'),
(4, 'Anandraj K', 8248440907, 'anandrajkanniyappan@gmail.com', '827ccb0eea8a706c4c34a16891f84e7b', '2024-03-28 04:03:51'),
(5, 'chandrasekaran m', 9940587744, 'chandrasekar@gmail.com', '81dc9bdb52d04dc20036dbd8313ed055', '2024-12-20 06:01:56');

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
