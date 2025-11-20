-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 02, 2025 at 07:10 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `necn`
--

-- --------------------------------------------------------

--
-- Table structure for table `activities`
--

CREATE TABLE `activities` (
  `activity_id` int(11) NOT NULL,
  `activity_name` varchar(255) NOT NULL,
  `status` varchar(50) DEFAULT NULL,
  `activity_code` varchar(20) DEFAULT NULL,
  `institutional_id` int(11) DEFAULT NULL,
  `faculty_id` int(6) UNSIGNED DEFAULT NULL,
  `decline_reason` text DEFAULT NULL,
  `withdrawal_reason` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `activities`
--

INSERT INTO `activities` (`activity_id`, `activity_name`, `status`, `activity_code`, `institutional_id`, `faculty_id`, `decline_reason`, `withdrawal_reason`) VALUES
(77, 'N -Vibes', 'Approved', 'Q2025040101', 69, 36, NULL, NULL),
(79, 'Diwali', 'Approved', 'Q2025031702', 71, 36, NULL, NULL),
(80, 'Farewell', 'Approved', 'Q2025031703', 72, 36, NULL, NULL),
(81, 'Ramzan', 'Approved', 'Q2025032401', 73, 36, NULL, 'status withdrawl'),
(82, 'Youth Utsav', 'Pending', NULL, 74, 36, 'Change the targeted audience', NULL),
(83, 'Yuvan', 'Approved', 'Q2025032402', 75, 37, NULL, NULL),
(84, 'Ugadi', 'Decline with changes', NULL, 76, 37, 'Change year', NULL),
(90, 'Hackedemia', 'Approved', 'Q2025040202', 83, 36, NULL, NULL),
(91, 'FestivVibes', 'Approved', 'Q2025040102', 84, 47, NULL, NULL),
(92, 'Hack2k25media', 'Approved', 'Q2025040201', 85, 49, NULL, NULL),
(93, 'SuccessMeet2k25', 'Approved', 'Q2025040203', 86, 36, NULL, NULL),
(94, 'Technicalsymposim', 'Approved', 'Q2025040204', 87, 50, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `faculty_registration`
--

CREATE TABLE `faculty_registration` (
  `id` int(6) UNSIGNED NOT NULL,
  `bioid` varchar(30) NOT NULL,
  `faculty_name` varchar(50) NOT NULL,
  `department_id` int(6) NOT NULL,
  `designation` varchar(50) NOT NULL,
  `email` varchar(50) NOT NULL,
  `phone` varchar(15) NOT NULL,
  `incharge` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `reg_date` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `status` enum('active','inactive') NOT NULL DEFAULT 'inactive'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `faculty_registration`
--

INSERT INTO `faculty_registration` (`id`, `bioid`, `faculty_name`, `department_id`, `designation`, `email`, `phone`, `incharge`, `password`, `reg_date`, `status`) VALUES
(36, '40601296', 'Ayesha', 1, 'Faculty', 'ayeshashaik2411@gmail.com', '9121607657', 'Naac', '$2y$10$e2J7KqLanKmnBhORCU706OM7UgivMaIdtJMEKcFjMbZoKu2Lybe7W', '2025-03-17 06:52:06', 'active'),
(37, '40678945', 'Kiran', 1, 'Faculty', 'kiran246@gmail.com', '9121607657', 'Iac', '$2y$10$ShteM2PDkd0vRQlVj5wR3.jT3eR0NM37RXbBcvqMvMQhpbUmyOrxS', '2025-03-15 07:57:57', 'active'),
(38, '40611223', 'Mehtaj', 1, 'Faculty', 'kiran246@gmail.com', '9121607657', 'Iac', '$2y$10$cvB9.bbRF0dyhSeP3Sz/H.QaYBnenz5oQJkNR4s4KacfgEi.rgU3y', '2025-03-10 05:30:37', 'inactive'),
(39, '40678957', 'Shaik', 1, 'Faculty', 'ayeshashaik2411@gmail.com', '9121607657', 'Iac', '$2y$10$hjEGd91HrjnZpkPFhBbdsO133bkq7j512lAPJGz7Xj4ITC61kQ0nm', '2025-03-10 05:30:42', 'inactive'),
(41, '40677777', 'Surya', 2, 'Faculty', 'kiran246@gmail.com', '9121607657', 'Iac', '$2y$10$7gLOIkeyjd3mZuCvNMAySe.ZNhpGnD1ErhkmqDi2b5xHs1yCgOHRO', '2025-03-10 05:30:47', 'inactive'),
(46, '40688994', 'Usha', 1, 'Faculty', 'usha@gmail.com', '9876543135', 'Naac', '$2y$10$5B3DprW2VJeZz4QaQ5b/0e9fywFnxA4sY6Xy4R5xnntOUC1Q95jEu', '2025-03-24 06:41:00', 'inactive'),
(47, '40655700', 'John', 3, 'Faculty', 'kiran246@gmail.com', '9121651655', 'Iac', '$2y$10$.PhSHB9VNwNM60qzH4vlQepkbf/kkklxRxljEkfdBpxFygyFOrP4a', '2025-04-01 12:47:37', 'active'),
(48, '40641542', 'Sunil Kumar', 2, 'Faculty', 'sunilkumar@gmail.com', '9548671564', 'Iac', '$2y$10$eHFx6objzDg1DegTObgSY.fBtWXV1MXjRd6e3kBlHnEUoCIyNf8r.', '2025-04-02 04:20:06', 'inactive'),
(49, '40605458', 'A.Sunil Kumar', 2, 'Faculty', 'sunilkumar@gmail.com', '9874561465', 'Iac', '$2y$10$o3m5tRGEOZK5ljRKKW6zROosiBcB7PYZCXqapylGaAHlcYt17b.TS', '2025-04-02 04:23:58', 'active'),
(50, '40678940', 'Ram', 3, 'Faculty', 'ram@gmail.com', '9121651655', 'Iac', '$2y$10$i5MXUrNNZX1SzZkbOkjK5.VaF3KaU5OeddIKX6Pvq9rJkZ2wm6eaK', '2025-04-02 04:40:46', 'active');

-- --------------------------------------------------------

--
-- Table structure for table `institutional_activity`
--

CREATE TABLE `institutional_activity` (
  `id` int(11) NOT NULL,
  `org_option` varchar(255) DEFAULT NULL,
  `org_type` varchar(255) DEFAULT NULL,
  `coordinator` varchar(255) DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL,
  `type_1` varchar(255) DEFAULT NULL,
  `type_2` varchar(255) DEFAULT NULL,
  `type_3` varchar(255) DEFAULT NULL,
  `level` varchar(255) DEFAULT NULL,
  `from_date` date DEFAULT NULL,
  `to_date` date DEFAULT NULL,
  `resource_name` varchar(255) DEFAULT NULL,
  `resource_affiliation` varchar(255) DEFAULT NULL,
  `target_audience` varchar(255) DEFAULT NULL,
  `estimated_audience` int(11) DEFAULT NULL,
  `faculty_coordinators` varchar(255) DEFAULT NULL,
  `certificate_required` tinyint(1) DEFAULT NULL,
  `details` text DEFAULT NULL,
  `username` varchar(255) DEFAULT NULL,
  `status` enum('accept','declain') DEFAULT 'declain',
  `activity_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `institutional_activity`
--

INSERT INTO `institutional_activity` (`id`, `org_option`, `org_type`, `coordinator`, `title`, `type_1`, `type_2`, `type_3`, `level`, `from_date`, `to_date`, `resource_name`, `resource_affiliation`, `target_audience`, `estimated_audience`, `faculty_coordinators`, `certificate_required`, `details`, `username`, `status`, `activity_id`) VALUES
(69, 'department', 'CSE', 'Shaik', 'N -Vibes', 'AWARENESS', 'CAPACITY DEVELOPMENT', 'ACADEMIA', 'DEPARTMENTAL', '2025-03-12', '2025-03-14', 'Penchalaih', 'Ph.D', '1st years', 605, 'Ponnuru', 1, '', ' 40601296', '', 77),
(71, 'cell', 'Innovation & Incubation', 'I .V. S Yeswanth', 'Diwali', 'CELEBRATIONS', 'IIIC', 'COLLABORATIVE ACTIVITIES', 'DEPARTMENTAL', '2025-03-13', '2025-03-14', 'Mr .S .Gopi Krishna', ' Executive , innovation & Incubation , IIT Patna', 'allBtech', 502, 'Sunil kumar, Vijayalaxmi', 0, '', ' 40601296', 'declain', 79),
(72, 'department', 'CSE', 'Kamal', 'Farewell', 'AWARENESS', 'CAPACITY DEVELOPMENT', 'ACADEMIA', 'DEPARTMENTAL', '2025-03-12', '2025-03-13', 'Penchalaiah', 'NAAC', 'allBtech', 500, 'Sunil kumar, Vijayalaxmi', 0, '', ' 40601296', 'declain', 80),
(73, 'department', 'EEE', 'Ram Mohan', 'Ramzan', 'AWARENESS', 'CAPACITY DEVELOPMENT', 'ACADEMIA', 'DEPARTMENTAL', '2025-03-25', '2025-03-26', 'Mr .S .Gopi Krishna', 'NAAC', 'allBtech', 500, 'Sunil kumar, Vijayalaxmi', 0, '', ' 40601296', 'declain', 81),
(74, 'cell', 'IQAC', 'Tejasree', 'Youth Utsav', 'AWARENESS', 'CAPACITY DEVELOPMENT', 'ACADEMIA', 'DEPARTMENTAL', '2025-03-26', '2025-03-27', 'Mr .S .Gopi Krishna', 'NAAC', 'allGraduates', 309, 'Sunil kumar, Vijayalaxmi', 0, '', ' 40601296', 'declain', 82),
(75, 'department', 'CSE', 'Ram Mohan', 'Yuvan', 'AWARENESS', 'CAPACITY DEVELOPMENT', 'ACADEMIA', 'DEPARTMENTAL', '2025-03-25', '2025-03-26', 'Mr .S .Gopi Krishna', 'NAAC', 'allBtech', 230, 'Sunil kumar, Vijayalaxmi', 0, '', ' 40678945', 'declain', 83),
(76, 'department', 'CSE', 'Kamal', 'Ugadi', 'AWARENESS', 'CAPACITY DEVELOPMENT', 'ACADEMIA', 'DEPARTMENTAL', '2025-03-27', '2025-03-28', 'Penchalaiah', 'K.L', 'allBtech', 300, 'Jahanavi, Shaik', 0, 'details changed', ' 40678945', 'declain', 84),
(79, 'cell', 'IQAC', 'Shaik', 'Placement', 'AWARENESS', 'CAPACITY DEVELOPMENT', 'ACADEMIA', 'DEPARTMENTAL', '2025-04-29', '2025-04-30', 'Rajendra', 'Ph.D', 'allGraduates', 510, 'Mahendra', 0, '', ' 40601296', 'declain', NULL),
(83, 'department', 'CSE', 'Shanti', 'Hackedemia', 'AWARENESS', 'CAPACITY DEVELOPMENT', 'ACADEMIA', 'DEPARTMENTAL', '2025-04-28', '2025-04-29', 'Dr.Rajendra', 'Ph.D', 'allBtech', 510, 'Mahendra', 0, '', ' 40601296', 'declain', NULL),
(84, 'cell', 'Exam', 'Shaik', 'FestivVibes', 'CELEBRATIONS', 'CAPACITY DEVELOPMENT', 'ACADEMIA', 'DEPARTMENTAL', '2025-04-03', '2025-04-04', 'Penchalaih', 'Ph.D', '4th year', 509, 'Mahendra', 0, '', ' 40655700', 'declain', NULL),
(85, 'department', 'ECE', 'Sunil', 'Hack2k25media', 'TECHNICAL SYMPOSIUM', 'IIC', 'STUDENT CHAPTER', 'DEPARTMENTAL', '2025-04-22', '2025-04-23', 'Penchalaih', 'Ph.D', '4th year', 511, 'Ponnuru', 0, 'This is a technical event', ' 40605458', 'declain', NULL),
(86, 'department', 'ECE', 'Poojitha', 'SuccessMeet2k25', 'CELEBRATIONS', 'IIC', 'ACADEMIA', 'DEPARTMENTAL', '2025-04-15', '2025-04-16', 'Dr.Rajendra', 'Ph.D', 'allBtech', 500, 'Ponnuru', 0, 'To conduct more like these', ' 40601296', 'declain', NULL),
(87, 'department', 'CSE', 'Ram', 'Technicalsymposim', 'AWARENESS', 'CODING CLUB', 'ACADEMIA', 'INSTITUTIONAL', '2025-04-09', '2025-04-10', 'Dr.Rajendra', 'Ph.D', 'allBtech', 500, 'Ponnuru', 0, '', ' 40678940', 'declain', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `necn_cell`
--

CREATE TABLE `necn_cell` (
  `cell_id` int(12) NOT NULL,
  `cell_name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `necn_cell`
--

INSERT INTO `necn_cell` (`cell_id`, `cell_name`) VALUES
(1, 'Placement'),
(2, 'Exam'),
(3, 'Accdemics'),
(4, 'Department'),
(5, 'IQAC'),
(6, 'Innovation & Incubation'),
(9, 'GDG');

-- --------------------------------------------------------

--
-- Table structure for table `necn_dept`
--

CREATE TABLE `necn_dept` (
  `dept_id` int(12) NOT NULL,
  `dept_name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `necn_dept`
--

INSERT INTO `necn_dept` (`dept_id`, `dept_name`) VALUES
(2, 'CSE'),
(3, 'ECE'),
(4, 'EEE'),
(5, 'Mech'),
(7, 'CSE_Ml');

-- --------------------------------------------------------

--
-- Table structure for table `necn_pto_reference`
--

CREATE TABLE `necn_pto_reference` (
  `pto_reference` varchar(255) NOT NULL,
  `pto_type` varchar(255) NOT NULL,
  `pto_ref_update` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `necn_pto_reference`
--

INSERT INTO `necn_pto_reference` (`pto_reference`, `pto_type`, `pto_ref_update`) VALUES
('ACADEMIA', 'Type-3', '2025-02-14 05:24:08'),
('AWARENESS', 'Type-1', '2025-01-25 18:31:36'),
('CAPACITY DEVELOPMENT', 'Type-2', '2025-01-25 18:38:09'),
('CAREER COUNSELLING', 'Type-2', '2025-01-25 18:38:17'),
('CAREER GUIDANCE PROGRAM', 'Type-2', '2025-01-25 18:38:27'),
('CEA', 'Type-2', '2025-01-25 18:38:34'),
('CELEBRATIONS', 'Type-1', '2025-01-25 18:31:53'),
('CIRCUIT CLUB', 'Type-2', '2025-01-25 18:38:41'),
('CODING CLUB', 'Type-2', '2025-01-25 18:38:49'),
('COLLABORATIVE ACTIVITIES', 'Type-3', '2025-01-25 18:45:40'),
('College', 'Level', '2025-04-02 01:01:57'),
('COMMEMORATIVE', 'Type-1', '2025-01-25 18:33:56'),
('COMPETITIONS', 'Type-1', '2025-01-25 18:34:07'),
('CU', 'Type-1', '2025-01-25 18:34:13'),
('CULTURAL', 'Type-1', '2025-01-25 18:34:24'),
('DEPARTMENTAL', 'Level', '2025-01-25 18:46:43'),
('DISTRICT', 'Level', '2025-01-25 18:47:15'),
('EDC', 'Type-2', '2025-01-25 18:38:57'),
('EXPERT TALK', 'Type-1', '2025-01-25 18:34:34'),
('EXTENSION ACTIVITY', 'Type-1', '2025-01-25 18:34:43'),
('FACULTY DEVELOPMENT PROGRAM', 'Type-1', '2025-01-25 18:34:51'),
('FACULTY EXCHANGE ', 'Type-2', '2025-01-25 18:39:05'),
('FARADAY\'S CLUB', 'Type-2', '2025-01-25 18:39:14'),
('GENDER SANSITIZATION', 'Type-2', '2025-01-25 18:39:22'),
('Global', 'Level', '2025-02-04 11:04:52'),
('Gnanasree', 'Type-4', '2025-02-04 11:16:44'),
('GUEST LECTURE', 'Type-1', '2025-01-25 18:35:00'),
('HACKATHON', 'Type-1', '2025-01-25 18:35:09'),
('HEALTH AND HYGIENIC', 'Type-2', '2025-01-25 18:39:29'),
('HOBBY CLUBS', 'Type-2', '2025-01-25 18:39:39'),
('HVPE', 'Type-2', '2025-01-25 18:39:53'),
('IEEE', 'Type-2', '2025-01-25 18:40:04'),
('IIC', 'Type-2', '2025-01-25 18:40:12'),
('IIIC', 'Type-2', '2025-01-25 18:40:21'),
('INAUGURAL', 'Type-1', '2025-01-25 18:35:17'),
('INDUSTRIAL VISIT', 'Type-1', '2025-01-25 18:35:36'),
('INDUSTRY', 'Type-3', '2025-01-25 18:45:48'),
('INDUSTRY ORIENTED COURSE', 'Type-1', '2025-01-25 18:35:45'),
('INSTITUTIONAL', 'Level', '2025-01-25 18:46:55'),
('INTELLECTUAL PROPERTY RIGHTS', 'Type-2', '2025-01-25 18:40:43'),
('IQAC', 'Type-2', '2025-01-25 18:40:51'),
('LATEST TRENDS IN TECHNOLOGY', 'Type-2', '2025-01-25 18:41:09'),
('LEADERSHIP', 'Type-1', '2025-01-25 18:35:52'),
('LIFE SKILLS', 'Type-2', '2025-01-25 18:41:20'),
('LINKAGES', 'Type-3', '2025-01-25 18:45:58'),
('LOCAL SOCIETY', 'Level', '2025-01-25 18:47:07'),
('MoU', 'Type-2', '2025-01-25 18:41:30'),
('NATIONAL INTERNATIONAL', 'Level', '2025-01-25 18:47:47'),
('NCC', 'Type-2', '2025-01-25 18:41:37'),
('NEW MoU', 'Type-2', '2025-01-25 18:41:47'),
('NSS', 'Type-2', '2025-01-25 18:41:55'),
('ORIENTATION', 'Type-1', '2025-01-25 18:35:59'),
('PHYSICAL FITNESS', 'Type-1', '2025-01-25 18:36:07'),
('PLACEMENT TRAINING PROGRAM', 'Type-2', '2025-01-25 18:42:16'),
('Pro', 'Type-1', '2025-03-05 02:15:31'),
('PROFESSIONAL SOCIETY ACTIVITIES', 'Type-2', '2025-01-25 18:42:38'),
('RESEARCH', 'Type-2', '2025-01-25 18:42:48'),
('ROBOTICS CLUB', 'Type-2', '2025-01-25 18:43:02'),
('SEMINARS', 'Type-1', '2025-01-25 18:36:15'),
('SKILL DEVELOPMENT', 'Type-2', '2025-01-25 18:43:14'),
('SKILL DEVELOPMENT TRAINING', 'Type-2', '2025-01-25 18:43:34'),
('SKILL ENHANCEMENT', 'Type-2', '2025-01-25 18:43:48'),
('SOFT SKILLS', 'Type-1', '2025-01-25 18:36:24'),
('SPORTS', 'Type-2', '2025-01-25 18:43:57'),
('STATE', 'Level', '2025-01-25 18:47:31'),
('STRESS MANAGEMENT', 'Type-1', '2025-01-25 18:36:31'),
('STUDENT ASSOCIATION ACTIVITIES', 'Type-2', '2025-01-25 18:44:20'),
('STUDENT CHAPTER', 'Type-3', '2025-01-25 18:46:07'),
('STUDENT EXCHANGE', 'Type-2', '2025-01-25 18:44:36'),
('TECHNICAL SYMPOSIUM', 'Type-1', '2025-01-25 18:36:39'),
('TECHNICAL TALK', 'Type-1', '2025-01-25 18:36:47'),
('TRAINING PROGRAM', 'Type-1', '2025-01-25 18:36:54'),
('UNIVERSITY', 'Level', '2025-01-25 18:47:24'),
('VALUE ADDED COURSE', 'Type-1', '2025-01-25 18:37:09'),
('WEBINARS', 'Type-1', '2025-01-25 18:37:17'),
('WOMEN\'S FORUM', 'Type-2', '2025-01-25 18:45:06'),
('WORKSHOP', 'Type-1', '2025-01-25 18:37:24'),
('YOGA', 'Type-1', '2025-01-25 18:37:32'),
('YUVAN', 'Type-1', '2025-03-06 05:26:24');

-- --------------------------------------------------------

--
-- Table structure for table `necn_pto_type`
--

CREATE TABLE `necn_pto_type` (
  `pto_id` int(11) NOT NULL,
  `pto_type` varchar(255) NOT NULL,
  `pto_update` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `necn_pto_type`
--

INSERT INTO `necn_pto_type` (`pto_id`, `pto_type`, `pto_update`) VALUES
(24, 'Type-1', '2025-01-25 18:13:04'),
(25, 'Type-2', '2025-01-25 18:13:10'),
(26, 'Type-3', '2025-01-25 18:13:14'),
(27, 'Level', '2025-01-25 18:13:21'),
(30, 'Type-4', '2025-02-04 11:16:28');

-- --------------------------------------------------------

--
-- Table structure for table `necn_user`
--

CREATE TABLE `necn_user` (
  `user_id` int(11) NOT NULL,
  `user_name` varchar(50) NOT NULL,
  `user_pass` varchar(255) NOT NULL,
  `user_role` enum('admin','principal') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `necn_user`
--

INSERT INTO `necn_user` (`user_id`, `user_name`, `user_pass`, `user_role`) VALUES
(3, 'shaik', '$2y$10$wK5B6gcfb.IO5.3a8LWT8OC6MIVw.pcap9Nn3KQHJ9ql6h1e.1lQe', 'admin'),
(19, 'principal', '$2y$10$kjaiBXdOrszHJzMsRVebrOpkJI2qiNEVik.vhSFdgnJckTB1oTdw6', 'principal');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `activities`
--
ALTER TABLE `activities`
  ADD PRIMARY KEY (`activity_id`),
  ADD KEY `fk_institutional_activity` (`institutional_id`),
  ADD KEY `faculty_id` (`faculty_id`);

--
-- Indexes for table `faculty_registration`
--
ALTER TABLE `faculty_registration`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_bioid` (`bioid`);

--
-- Indexes for table `institutional_activity`
--
ALTER TABLE `institutional_activity`
  ADD PRIMARY KEY (`id`),
  ADD KEY `institutional_activity_ibfk_1` (`activity_id`);

--
-- Indexes for table `necn_cell`
--
ALTER TABLE `necn_cell`
  ADD PRIMARY KEY (`cell_id`);

--
-- Indexes for table `necn_dept`
--
ALTER TABLE `necn_dept`
  ADD PRIMARY KEY (`dept_id`);

--
-- Indexes for table `necn_pto_reference`
--
ALTER TABLE `necn_pto_reference`
  ADD PRIMARY KEY (`pto_reference`);

--
-- Indexes for table `necn_pto_type`
--
ALTER TABLE `necn_pto_type`
  ADD PRIMARY KEY (`pto_id`),
  ADD UNIQUE KEY `pto_type` (`pto_type`);

--
-- Indexes for table `necn_user`
--
ALTER TABLE `necn_user`
  ADD PRIMARY KEY (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `activities`
--
ALTER TABLE `activities`
  MODIFY `activity_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=95;

--
-- AUTO_INCREMENT for table `faculty_registration`
--
ALTER TABLE `faculty_registration`
  MODIFY `id` int(6) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=51;

--
-- AUTO_INCREMENT for table `institutional_activity`
--
ALTER TABLE `institutional_activity`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=88;

--
-- AUTO_INCREMENT for table `necn_cell`
--
ALTER TABLE `necn_cell`
  MODIFY `cell_id` int(12) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `necn_dept`
--
ALTER TABLE `necn_dept`
  MODIFY `dept_id` int(12) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `necn_pto_type`
--
ALTER TABLE `necn_pto_type`
  MODIFY `pto_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=38;

--
-- AUTO_INCREMENT for table `necn_user`
--
ALTER TABLE `necn_user`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `activities`
--
ALTER TABLE `activities`
  ADD CONSTRAINT `activities_ibfk_1` FOREIGN KEY (`faculty_id`) REFERENCES `faculty_registration` (`id`),
  ADD CONSTRAINT `fk_institutional_activity` FOREIGN KEY (`institutional_id`) REFERENCES `institutional_activity` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `institutional_activity`
--
ALTER TABLE `institutional_activity`
  ADD CONSTRAINT `institutional_activity_ibfk_1` FOREIGN KEY (`activity_id`) REFERENCES `activities` (`activity_id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
