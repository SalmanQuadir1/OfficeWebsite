-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Server version:               8.4.6 - MySQL Community Server - GPL
-- Server OS:                    Win64
-- HeidiSQL Version:             12.11.0.7118
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Dumping database structure for ats_db
CREATE DATABASE IF NOT EXISTS `ats_db` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `ats_db`;

-- Dumping structure for table ats_db.audit_logs
CREATE TABLE IF NOT EXISTS `audit_logs` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `action` varchar(255) DEFAULT NULL,
  `details` text,
  `new_value` text,
  `performed_by` varchar(255) DEFAULT NULL,
  `previous_value` text,
  `target_entity` varchar(255) DEFAULT NULL,
  `target_id` bigint DEFAULT NULL,
  `timestamp` datetime(6) DEFAULT NULL,
  `tenant_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FKqquet9030xtkk7jyvqwuy1byu` (`tenant_id`),
  CONSTRAINT `FKqquet9030xtkk7jyvqwuy1byu` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=161 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table ats_db.audit_logs: ~132 rows (approximately)
INSERT INTO `audit_logs` (`id`, `action`, `details`, `new_value`, `performed_by`, `previous_value`, `target_entity`, `target_id`, `timestamp`, `tenant_id`) VALUES
	(1, 'USER_CREATE', 'Created user \'StieAdmin\' with role ID: 2 for site: STIE', NULL, 'admin', NULL, 'User', NULL, '2026-07-08 11:47:07.628241', NULL),
	(2, 'USER_CREATE', 'Created user \'StieHR\' with role ID: 4 for site: STIE', NULL, 'admin', NULL, 'User', NULL, '2026-07-08 11:47:56.996407', NULL),
	(3, 'USER_CREATE', 'Created user \'StieManager\' with role ID: 5 for site: STIE', NULL, 'admin', NULL, 'User', NULL, '2026-07-08 11:49:52.899558', NULL),
	(4, 'USER_CREATE', 'Created user \'StieInterviewer\' with role ID: 6 for site: STIE', NULL, 'admin', NULL, 'User', NULL, '2026-07-08 11:50:09.172050', NULL),
	(5, 'DEPARTMENT_CREATE', 'Name: IT', NULL, 'StieAdmin', NULL, 'Department', 1, '2026-07-09 04:21:41.867621', NULL),
	(6, 'LOCATION_CREATE', 'Name: Marina Bay', NULL, 'StieAdmin', NULL, 'Location', 1, '2026-07-09 04:22:06.031182', NULL),
	(7, 'CATEGORY_CREATE', 'Name: Software Developer ', NULL, 'StieAdmin', NULL, 'JobCategory', 1, '2026-07-09 04:24:52.936330', NULL),
	(8, 'CATEGORY_UPDATE', 'Updated to: Software Developer Java', NULL, 'StieAdmin', NULL, 'JobCategory', 1, '2026-07-09 04:25:03.175966', NULL),
	(9, 'CATEGORY_UPDATE', 'Updated to: Java Developer', NULL, 'StieAdmin', NULL, 'JobCategory', 1, '2026-07-09 04:25:18.244660', NULL),
	(10, 'JOB_CREATE', 'Title: Jr Java Developer', NULL, 'StieManager', NULL, 'JobVacancy', 1, '2026-07-09 04:29:01.626873', NULL),
	(11, 'JOB_APPROVED', 'Approved job: Jr Java Developer - Note: Approved By Hr', NULL, 'StieHR', NULL, 'JobVacancy', 1, '2026-07-09 05:24:43.862496', NULL),
	(12, 'CANDIDATE_APPLIED', 'New application: Salman Quadir', NULL, 'Public/Walk-in', NULL, 'Candidate', 1, '2026-07-09 05:30:34.118837', NULL),
	(13, 'APPLICATION_CREATED', 'Application created for candidate: Salman Quadir | Job: Jr Java Developer', NULL, 'Public Portal', NULL, 'CandidateApplication', 1, '2026-07-09 05:30:34.166358', NULL),
	(14, 'CANDIDATE_STATUS_UPDATED', 'Status changed to: SHORTLISTED', NULL, 'StieHR', NULL, 'Candidate', 1, '2026-07-09 05:30:45.523979', NULL),
	(15, 'CANDIDATE_STATUS_UPDATED', 'Status changed to: INTERVIEW', NULL, 'StieAdmin', NULL, 'Candidate', 1, '2026-07-09 05:32:49.396391', NULL),
	(16, 'INTERVIEW_SCHEDULED', 'Candidate: 1, Job: 1, Time: 2026-07-09T00:06', NULL, 'StieAdmin', NULL, 'Interview', 1, '2026-07-09 05:32:49.412985', NULL),
	(17, 'CANDIDATE_STATUS_UPDATED', 'Status changed to: OFFERED', NULL, 'StieInterviewer', NULL, 'Candidate', 1, '2026-07-09 06:27:26.538496', NULL),
	(18, 'INTERVIEW_SCORECARD_SUBMIT', 'Scorecard by StieInterviewer, avg: 3.7777777777777777', NULL, 'StieInterviewer', NULL, 'Interview', 1, '2026-07-09 06:27:26.564143', NULL),
	(19, 'JOB_UPDATE', 'Title: Jr Java Developer', NULL, 'StieManager', NULL, 'JobVacancy', 1, '2026-07-09 06:39:29.978097', NULL),
	(20, 'CANDIDATE_APPLIED', 'New application: Junaid Qazi', NULL, 'Public/Walk-in', NULL, 'Candidate', 2, '2026-07-09 06:40:56.719529', NULL),
	(21, 'CANDIDATE_STATUS_UPDATED', 'Status changed to: SHORTLISTED', NULL, 'StieHR', NULL, 'Candidate', 2, '2026-07-09 06:41:54.205497', NULL),
	(22, 'CANDIDATE_STATUS_UPDATED', 'Status changed to: INTERVIEW', NULL, 'StieHR', NULL, 'Candidate', 2, '2026-07-09 06:42:18.145806', NULL),
	(23, 'INTERVIEW_SCHEDULED', 'Candidate: 2, Job: 1, Time: 2026-08-29T15:11', NULL, 'StieHR', NULL, 'Interview', 2, '2026-07-09 06:42:18.163710', NULL),
	(24, 'CANDIDATE_STATUS_UPDATED', 'Status changed to: OFFERED', NULL, 'StieInterviewer', NULL, 'Candidate', 2, '2026-07-09 07:26:25.220836', NULL),
	(25, 'INTERVIEW_SCORECARD_SUBMIT', 'Scorecard by StieInterviewer, avg: 4.0', NULL, 'StieInterviewer', NULL, 'Interview', 2, '2026-07-09 07:26:25.241005', NULL),
	(26, 'CANDIDATE_APPLIED', 'New application: Jhon well', NULL, 'Public/Walk-in', NULL, 'Candidate', 3, '2026-07-09 08:51:48.121725', NULL),
	(27, 'APPLICATION_CREATED', 'Application created for candidate: Jhon well | Job: Jr Java Developer', NULL, 'Public Portal', NULL, 'CandidateApplication', 3, '2026-07-09 08:51:48.145140', NULL),
	(28, 'CANDIDATE_STATUS_UPDATED', 'Status changed to: SHORTLISTED', NULL, 'StieHR', NULL, 'Candidate', 3, '2026-07-09 08:52:50.769697', NULL),
	(29, 'CANDIDATE_STATUS_UPDATED', 'Status changed to: INTERVIEW', NULL, 'StieHR', NULL, 'Candidate', 3, '2026-07-09 08:53:03.082957', NULL),
	(30, 'INTERVIEW_SCHEDULED', 'Candidate: 3, Job: 1, Time: 2026-07-09T14:22', NULL, 'StieHR', NULL, 'Interview', 3, '2026-07-09 08:53:03.093499', NULL),
	(31, 'CANDIDATE_STATUS_UPDATED', 'Status changed to: OFFERED', NULL, 'StieInterviewer', NULL, 'Candidate', 3, '2026-07-09 09:12:41.789907', NULL),
	(32, 'INTERVIEW_SCORECARD_SUBMIT', 'Scorecard by StieInterviewer, avg: 4.111111111111111', NULL, 'StieInterviewer', NULL, 'Interview', 3, '2026-07-09 09:12:41.803775', NULL),
	(33, 'CANDIDATE_APPLIED', 'New application: Rahul sharma', NULL, 'Public/Walk-in', NULL, 'Candidate', 4, '2026-07-09 09:20:52.141577', NULL),
	(34, 'APPLICATION_CREATED', 'Application created for candidate: Rahul sharma | Job: Jr Java Developer', NULL, 'Public Portal', NULL, 'CandidateApplication', 4, '2026-07-09 09:20:52.224701', NULL),
	(35, 'CANDIDATE_STATUS_UPDATED', 'Status changed to: SHORTLISTED', NULL, 'StieHR', NULL, 'Candidate', 4, '2026-07-09 09:22:08.309306', NULL),
	(36, 'CANDIDATE_STATUS_UPDATED', 'Status changed to: INTERVIEW', NULL, 'StieHR', NULL, 'Candidate', 4, '2026-07-09 09:22:21.352953', NULL),
	(37, 'INTERVIEW_SCHEDULED', 'Candidate: 4, Job: 1, Time: 2026-07-09T05:54', NULL, 'StieHR', NULL, 'Interview', 4, '2026-07-09 09:22:21.372534', NULL),
	(38, 'INTERVIEW_SCORECARD_SUBMIT', 'Scorecard by StieInterviewer, avg: 3.2222222222222223', NULL, 'StieInterviewer', NULL, 'Interview', 4, '2026-07-09 09:23:08.015138', NULL),
	(39, 'SCORECARD_HR_UPDATE', 'HR fields updated', NULL, 'StieHR', NULL, 'InterviewScorecard', 4, '2026-07-09 09:54:57.887129', NULL),
	(40, 'SCORECARD_HR_UPDATE', 'HR fields updated', NULL, 'StieHR', NULL, 'InterviewScorecard', 4, '2026-07-09 10:24:54.429562', NULL),
	(41, 'CANDIDATE_APPLIED', 'New application: Danish Gulzar', NULL, 'Public/Walk-in', NULL, 'Candidate', 5, '2026-07-09 11:24:33.687199', NULL),
	(42, 'APPLICATION_CREATED', 'Application created for candidate: Danish Gulzar | Job: Jr Java Developer', NULL, 'Public Portal', NULL, 'CandidateApplication', 5, '2026-07-09 11:24:33.715021', NULL),
	(43, 'CANDIDATE_STATUS_UPDATED', 'Status changed to: SHORTLISTED', NULL, 'StieHR', NULL, 'Candidate', 5, '2026-07-09 11:25:04.357733', NULL),
	(44, 'CANDIDATE_STATUS_UPDATED', 'Status changed to: KIV', NULL, 'StieAdmin', NULL, 'Candidate', 5, '2026-07-10 04:05:18.924802', NULL),
	(45, 'CANDIDATE_STATUS_UPDATED', 'Status changed to: SHORTLISTED', NULL, 'StieAdmin', NULL, 'Candidate', 5, '2026-07-10 04:05:27.218382', NULL),
	(46, 'CANDIDATE_STATUS_UPDATED', 'Status changed to: INTERVIEW', NULL, 'StieAdmin', NULL, 'Candidate', 5, '2026-07-10 04:13:00.378561', NULL),
	(47, 'INTERVIEW_SCHEDULED', 'Candidate: 5, Job: 1, Time: 2026-07-23T12:00', NULL, 'StieAdmin', NULL, 'Interview', 5, '2026-07-10 04:13:00.401678', NULL),
	(48, 'INTERVIEW_SCORECARD_SUBMIT', 'Scorecard by StieInterviewer, avg: 5.0', NULL, 'StieInterviewer', NULL, 'Interview', 5, '2026-07-10 04:32:44.515875', NULL),
	(49, 'SCORECARD_HR_UPDATE', 'HR fields updated', NULL, 'StieHR', NULL, 'InterviewScorecard', 5, '2026-07-10 05:04:40.730581', NULL),
	(50, 'CANDIDATE_APPLIED', 'New application: Danish Gulzar', NULL, 'Public/Walk-in', NULL, 'Candidate', 5, '2026-07-10 05:30:39.423879', NULL),
	(51, 'OFFER_LETTER_GENERATED', 'Generated offer of S$5500.0/mo for Jr Java Developer and dispatched auto-offer email.', NULL, 'StieHR', NULL, 'Candidate', 5, '2026-07-10 05:30:39.655916', NULL),
	(52, 'CANDIDATE_APPLIED', 'New application: Danish Gulzar', NULL, 'Public/Walk-in', NULL, 'Candidate', 5, '2026-07-10 05:33:48.291020', NULL),
	(53, 'OFFER_LETTER_GENERATED', 'Generated offer of S$5500.0/mo for Jr Java Developer and dispatched auto-offer email.', NULL, 'StieHR', NULL, 'Candidate', 5, '2026-07-10 05:33:48.358215', NULL),
	(54, 'CANDIDATE_APPLIED', 'New application: Rahul sharma', NULL, 'Public/Walk-in', NULL, 'Candidate', 4, '2026-07-10 05:37:13.255837', NULL),
	(55, 'OFFER_LETTER_GENERATED', 'Generated offer of S$7000.0/mo for Jr Java Developer and dispatched auto-offer email.', NULL, 'StieHR', NULL, 'Candidate', 4, '2026-07-10 05:37:13.541793', NULL),
	(56, 'CANDIDATE_STATUS_UPDATED', 'Status changed to: KIV', NULL, 'StieHR', NULL, 'Candidate', 4, '2026-07-10 06:24:00.404709', NULL),
	(57, 'CANDIDATE_STATUS_UPDATED', 'Status changed to: INTERVIEW', NULL, 'StieHR', NULL, 'Candidate', 4, '2026-07-10 06:24:17.865166', NULL),
	(58, 'INTERVIEW_SCHEDULED', 'Candidate: 4, Job: 1, Time: 2026-07-10T11:54', NULL, 'StieHR', NULL, 'Interview', 6, '2026-07-10 06:24:17.877759', NULL),
	(59, 'INTERVIEW_SCORECARD_SUBMIT', 'Scorecard by StieInterviewer, avg: 3.5555555555555554', NULL, 'StieInterviewer', NULL, 'Interview', 6, '2026-07-10 06:25:15.277728', NULL),
	(60, 'SCORECARD_HR_UPDATE', 'HR fields updated', NULL, 'StieHR', NULL, 'InterviewScorecard', 6, '2026-07-10 06:25:49.705845', NULL),
	(61, 'CANDIDATE_APPLIED', 'New application: Rahul sharma', NULL, 'Public/Walk-in', NULL, 'Candidate', 4, '2026-07-10 06:26:07.999687', NULL),
	(62, 'OFFER_LETTER_GENERATED', 'Generated offer of S$3500.0/mo for Jr Java Developer and dispatched auto-offer email.', NULL, 'StieHR', NULL, 'Candidate', 4, '2026-07-10 06:26:08.012764', NULL),
	(63, 'CANDIDATE_APPLIED', 'New application: Rambow Khan', NULL, 'Public/Walk-in', NULL, 'Candidate', 6, '2026-07-10 06:34:49.772599', NULL),
	(64, 'APPLICATION_CREATED', 'Application created for candidate: Rambow Khan | Job: Jr Java Developer', NULL, 'Public Portal', NULL, 'CandidateApplication', 6, '2026-07-10 06:34:49.815790', NULL),
	(65, 'CANDIDATE_STATUS_UPDATED', 'Status changed to: SHORTLISTED', NULL, 'StieHR', NULL, 'Candidate', 6, '2026-07-10 06:34:58.857300', NULL),
	(66, 'CANDIDATE_STATUS_UPDATED', 'Status changed to: INTERVIEW', NULL, 'StieHR', NULL, 'Candidate', 6, '2026-07-10 06:35:11.960969', NULL),
	(67, 'INTERVIEW_SCHEDULED', 'Candidate: 6, Job: 1, Time: 2026-07-10T14:05', NULL, 'StieHR', NULL, 'Interview', 7, '2026-07-10 06:35:11.975212', NULL),
	(68, 'INTERVIEW_SCORECARD_SUBMIT', 'Scorecard by StieInterviewer, avg: 4.555555555555555', NULL, 'StieInterviewer', NULL, 'Interview', 7, '2026-07-10 06:40:27.889928', NULL),
	(69, 'SCORECARD_HR_UPDATE', 'HR fields updated', NULL, 'StieHR', NULL, 'InterviewScorecard', 7, '2026-07-10 06:43:05.112419', NULL),
	(70, 'CANDIDATE_APPLIED', 'New application: Rambow Khan', NULL, 'Public/Walk-in', NULL, 'Candidate', 6, '2026-07-10 06:43:46.947209', NULL),
	(71, 'OFFER_LETTER_GENERATED', 'Generated offer of S$7200.0/mo for Jr Java Developer and dispatched auto-offer email.', NULL, 'StieHR', NULL, 'Candidate', 6, '2026-07-10 06:43:47.020673', NULL),
	(72, 'CANDIDATE_APPLIED', 'New application: Rambow Khan', NULL, 'Public/Walk-in', NULL, 'Candidate', 6, '2026-07-10 07:17:11.243872', NULL),
	(73, 'CANDIDATE_HIRED', 'Candidate hired with final salary $60000.0, joining 2026-07-10', NULL, 'StieHR', NULL, 'Candidate', 6, '2026-07-10 07:17:11.270700', NULL),
	(74, 'CANDIDATE_APPLIED', 'New application: Rambow Khan', NULL, 'Public/Walk-in', NULL, 'Candidate', 6, '2026-07-10 07:21:26.908797', NULL),
	(75, 'CANDIDATE_UPDATE', 'Updated profile fields manually.', NULL, 'StieHR', NULL, 'Candidate', 6, '2026-07-10 07:21:26.917119', NULL),
	(76, 'CANDIDATE_APPLIED', 'New application: Danish Gulzar', NULL, 'Public/Walk-in', NULL, 'Candidate', 5, '2026-07-10 07:21:50.589400', NULL),
	(77, 'CANDIDATE_UPDATE', 'Updated profile fields manually.', NULL, 'StieHR', NULL, 'Candidate', 5, '2026-07-10 07:21:50.599744', NULL),
	(78, 'CANDIDATE_APPLIED', 'New application: Danish Gulzar', NULL, 'Public/Walk-in', NULL, 'Candidate', 5, '2026-07-10 07:22:16.358730', NULL),
	(79, 'CANDIDATE_HIRED', 'Candidate hired with final salary $3333.0, joining 2026-07-10', NULL, 'StieHR', NULL, 'Candidate', 5, '2026-07-10 07:22:16.366073', NULL),
	(80, 'CANDIDATE_APPLIED', 'New application: Danish Gulzar', NULL, 'Public/Walk-in', NULL, 'Candidate', 5, '2026-07-10 08:53:02.451514', NULL),
	(81, 'CANDIDATE_UPDATE', 'Updated profile fields manually.', NULL, 'StieHR', NULL, 'Candidate', 5, '2026-07-10 08:53:02.501189', NULL),
	(82, 'CANDIDATE_APPLIED', 'New application: Rahul sharma', NULL, 'Public/Walk-in', NULL, 'Candidate', 4, '2026-07-10 08:53:28.381217', NULL),
	(83, 'CANDIDATE_UPDATE', 'Updated profile fields manually.', NULL, 'StieHR', NULL, 'Candidate', 4, '2026-07-10 08:53:28.391128', NULL),
	(84, 'CANDIDATE_APPLIED', 'New application: Rahul sharma', NULL, 'Public/Walk-in', NULL, 'Candidate', 4, '2026-07-10 08:53:48.224138', NULL),
	(85, 'CANDIDATE_HIRED', 'Candidate hired with final salary $3600.0, joining 2026-07-10', NULL, 'StieHR', NULL, 'Candidate', 4, '2026-07-10 08:53:48.229967', NULL),
	(86, 'CANDIDATE_APPLIED', 'New application: Rahul sharma', NULL, 'Public/Walk-in', NULL, 'Candidate', 4, '2026-07-10 09:17:24.882440', NULL),
	(87, 'CANDIDATE_UPDATE', 'Updated profile fields manually.', NULL, 'StieHR', NULL, 'Candidate', 4, '2026-07-10 09:17:24.918192', NULL),
	(88, 'CANDIDATE_APPLIED', 'New application: Junaid Qazi', NULL, 'Public/Walk-in', NULL, 'Candidate', 2, '2026-07-10 09:28:58.626163', NULL),
	(89, 'CANDIDATE_UPDATE', 'Updated profile fields manually.', NULL, 'StieHR', NULL, 'Candidate', 2, '2026-07-10 09:28:58.669494', NULL),
	(90, 'CANDIDATE_APPLIED', 'New application: Junaid Qazi', NULL, 'Public/Walk-in', NULL, 'Candidate', 2, '2026-07-10 09:29:20.272230', NULL),
	(91, 'CANDIDATE_HIRED', 'Candidate hired with final salary $22222.0, joining 2026-07-10', NULL, 'StieHR', NULL, 'Candidate', 2, '2026-07-10 09:29:20.284343', NULL),
	(92, 'CANDIDATE_APPLIED', 'New application: Junaid Qazi', NULL, 'Public/Walk-in', NULL, 'Candidate', 2, '2026-07-10 09:38:25.818531', NULL),
	(93, 'CANDIDATE_UPDATE', 'Updated profile fields manually.', NULL, 'StieHR', NULL, 'Candidate', 2, '2026-07-10 09:38:25.828061', NULL),
	(94, 'CANDIDATE_APPLIED', 'New application: Jhon well', NULL, 'Public/Walk-in', NULL, 'Candidate', 3, '2026-07-10 09:39:08.357975', NULL),
	(95, 'CANDIDATE_UPDATE', 'Updated profile fields manually.', NULL, 'StieHR', NULL, 'Candidate', 3, '2026-07-10 09:39:08.367962', NULL),
	(96, 'CANDIDATE_APPLIED', 'New application: Jhon well', NULL, 'Public/Walk-in', NULL, 'Candidate', 3, '2026-07-10 09:39:25.416604', NULL),
	(97, 'CANDIDATE_HIRED', 'Candidate hired with final salary $1000.0, joining 2026-07-10', NULL, 'StieHR', NULL, 'Candidate', 3, '2026-07-10 09:39:25.425265', NULL),
	(98, 'CANDIDATE_APPLIED', 'New application: Jhon well', NULL, 'Public/Walk-in', NULL, 'Candidate', 3, '2026-07-10 09:43:23.633274', NULL),
	(99, 'CANDIDATE_UPDATE', 'Updated profile fields manually.', NULL, 'StieHR', NULL, 'Candidate', 3, '2026-07-10 09:43:23.659967', NULL),
	(100, 'CANDIDATE_APPLIED', 'New application: Salman Quadir', NULL, 'Public/Walk-in', NULL, 'Candidate', 1, '2026-07-10 09:43:54.708325', NULL),
	(101, 'CANDIDATE_HIRED', 'Candidate hired with final salary $600.0, joining 2026-07-10', NULL, 'StieHR', NULL, 'Candidate', 1, '2026-07-10 09:43:54.715147', NULL),
	(102, 'CANDIDATE_APPLIED', 'New application: suhail', NULL, 'Public/Walk-in', NULL, 'Candidate', 7, '2026-07-10 09:48:13.560915', NULL),
	(103, 'CANDIDATE_APPLIED', 'New application: suhail', NULL, 'Public/Walk-in', NULL, 'Candidate', 7, '2026-07-10 09:48:58.564853', NULL),
	(104, 'CANDIDATE_UPDATE', 'Updated profile fields manually.', NULL, 'StieHR', NULL, 'Candidate', 7, '2026-07-10 09:48:58.649845', NULL),
	(105, 'CANDIDATE_STATUS_UPDATED', 'Status changed to: SHORTLISTED', NULL, 'StieHR', NULL, 'Candidate', 7, '2026-07-10 09:49:01.547895', NULL),
	(106, 'CANDIDATE_STATUS_UPDATED', 'Status changed to: INTERVIEW', NULL, 'StieHR', NULL, 'Candidate', 7, '2026-07-10 09:50:29.898281', NULL),
	(107, 'INTERVIEW_SCHEDULED', 'Candidate: 7, Job: 1, Time: 2026-07-10T15:20', NULL, 'StieHR', NULL, 'Interview', 8, '2026-07-10 09:50:29.907901', NULL),
	(108, 'CANDIDATE_STATUS_UPDATED', 'Status changed to: INTERVIEW', NULL, 'StieHR', NULL, 'Candidate', 7, '2026-07-10 09:53:24.284009', NULL),
	(109, 'INTERVIEW_SCHEDULED', 'Candidate: 7, Job: 1, Time: 2026-07-10T17:24', NULL, 'StieHR', NULL, 'Interview', 9, '2026-07-10 09:53:24.292505', NULL),
	(110, 'INTERVIEW_SCORECARD_SUBMIT', 'Scorecard by StieInterviewer, avg: 4.555555555555555', NULL, 'StieInterviewer', NULL, 'Interview', 9, '2026-07-10 09:55:52.222028', NULL),
	(111, 'SCORECARD_HR_UPDATE', 'HR fields updated', NULL, 'StieHR', NULL, 'InterviewScorecard', 8, '2026-07-10 09:56:34.346383', NULL),
	(112, 'CANDIDATE_APPLIED', 'New application: suhail', NULL, 'Public/Walk-in', NULL, 'Candidate', 7, '2026-07-10 09:56:57.578948', NULL),
	(113, 'OFFER_LETTER_GENERATED', 'Generated offer of S$1000.0/mo for Jr Java Developer and dispatched auto-offer email.', NULL, 'StieHR', NULL, 'Candidate', 7, '2026-07-10 09:57:02.287913', NULL),
	(114, 'CANDIDATE_APPLIED', 'New application: suhail', NULL, 'Public/Walk-in', NULL, 'Candidate', 7, '2026-07-10 10:11:21.694783', NULL),
	(115, 'CANDIDATE_HIRED', 'Candidate hired with final salary $4345.0, joining 2026-07-10', NULL, 'StieHR', NULL, 'Candidate', 7, '2026-07-10 10:11:21.703482', NULL),
	(116, 'CANDIDATE_APPLIED', 'New application: Rahul sharma', NULL, 'Public/Walk-in', NULL, 'Candidate', 4, '2026-07-13 05:08:32.610426', NULL),
	(117, 'CANDIDATE_APPLIED', 'New application: suhail', NULL, 'Public/Walk-in', NULL, 'Candidate', 7, '2026-07-13 05:08:50.266981', NULL),
	(118, 'CANDIDATE_APPLIED', 'New application: Sameer ', NULL, 'Public/Walk-in', NULL, 'Candidate', 8, '2026-07-13 05:27:08.395617', NULL),
	(119, 'APPLICATION_CREATED', 'Application created for candidate: Sameer  | Job: Jr Java Developer', NULL, 'Public Portal', NULL, 'CandidateApplication', 8, '2026-07-13 05:27:08.437098', NULL),
	(120, 'CANDIDATE_STATUS_UPDATED', 'Status changed to: SHORTLISTED', NULL, 'StieHR', NULL, 'Candidate', 8, '2026-07-13 05:31:43.997469', NULL),
	(121, 'CANDIDATE_STATUS_UPDATED', 'Status changed to: INTERVIEW', NULL, 'StieHR', NULL, 'Candidate', 8, '2026-07-13 05:31:55.136803', NULL),
	(122, 'INTERVIEW_SCHEDULED', 'Candidate: 8, Job: 1, Time: 2026-07-15T02:05', NULL, 'StieHR', NULL, 'Interview', 10, '2026-07-13 05:31:55.145756', NULL),
	(123, 'INTERVIEW_SCORECARD_SUBMIT', 'Scorecard by StieInterviewer, avg: 1.8888888888888888', NULL, 'StieInterviewer', NULL, 'Interview', 10, '2026-07-13 05:32:47.907601', NULL),
	(124, 'SCORECARD_HR_UPDATE', 'HR fields updated', NULL, 'StieHR', NULL, 'InterviewScorecard', 9, '2026-07-13 05:36:12.579378', NULL),
	(125, 'CANDIDATE_APPLIED', 'New application: Sameer ', NULL, 'Public/Walk-in', NULL, 'Candidate', 8, '2026-07-13 05:37:19.012013', NULL),
	(126, 'OFFER_LETTER_GENERATED', 'Generated offer of S$8000.0/mo for Jr Java Developer and dispatched auto-offer email.', NULL, 'StieHR', NULL, 'Candidate', 8, '2026-07-13 05:37:19.102930', NULL),
	(127, 'CANDIDATE_APPLIED', 'New application: suhail', NULL, 'Public/Walk-in', NULL, 'Candidate', 7, '2026-07-13 07:10:43.009245', NULL),
	(128, 'CANDIDATE_APPLIED', 'New application: suhail', NULL, 'Public/Walk-in', NULL, 'Candidate', 7, '2026-07-13 07:11:00.342999', NULL),
	(129, 'CANDIDATE_APPLIED', 'New application: suhail', NULL, 'Public/Walk-in', NULL, 'Candidate', 7, '2026-07-13 07:11:14.600274', NULL),
	(130, 'SITE_CREATE', 'Created site: SKH-01', NULL, 'admin', NULL, 'Site', NULL, '2026-07-14 05:23:58.685070', NULL),
	(131, 'USER_REGISTER', 'Registered user with role ID: 4: skhHr', NULL, 'skh-01', NULL, 'User', NULL, '2026-07-14 05:25:08.512493', NULL),
	(132, 'SITE_DELETE', 'Deleted', NULL, 'admin', NULL, 'Site', 2, '2026-07-14 05:27:27.360237', NULL),
	(133, 'SITE_CREATE', 'Created site: SKH', NULL, 'admin', NULL, 'Site', NULL, '2026-07-14 05:28:55.971291', NULL),
	(134, 'USER_REGISTER', 'Registered user with role ID: 6: skh-inv', NULL, 'skh-01', NULL, 'User', NULL, '2026-07-14 05:29:32.461994', NULL),
	(135, 'USER_REGISTER', 'Registered user with role ID: 4: skh-hr', NULL, 'skh-01', NULL, 'User', NULL, '2026-07-14 05:29:58.547883', NULL),
	(136, 'USER_REGISTER', 'Registered user with role ID: 5: skh-hm', NULL, 'skh-01', NULL, 'User', NULL, '2026-07-14 05:30:22.348799', NULL),
	(137, 'DEPARTMENT_CREATE', 'Name: IT', NULL, 'skh-01', NULL, 'Department', 2, '2026-07-14 06:08:58.588273', NULL),
	(138, 'DEPARTMENT_CREATE', 'Name: HR', NULL, 'skh-01', NULL, 'Department', 3, '2026-07-14 06:09:04.779639', NULL),
	(139, 'CATEGORY_CREATE', 'Name:  Java Backend Developer', NULL, 'skh-01', NULL, 'JobCategory', 2, '2026-07-14 06:10:00.238647', NULL),
	(140, 'LOCATION_CREATE', 'Name: Rangreth', NULL, 'skh-01', NULL, 'Location', 2, '2026-07-14 06:13:27.933575', NULL),
	(141, 'JOB_CREATE', 'Title: Jr Backend developer', NULL, 'skh-hm', NULL, 'JobVacancy', 2, '2026-07-14 06:17:49.856319', NULL),
	(142, 'JOB_UPDATE', 'Title: Jr Backend developer', NULL, 'skh-hm', NULL, 'JobVacancy', 2, '2026-07-14 06:18:01.528584', NULL),
	(143, 'JOB_APPROVED', 'Approved job: Jr Backend developer - Note: Hr Approved', NULL, 'skh-hr', NULL, 'JobVacancy', 2, '2026-07-14 06:25:50.511058', NULL),
	(144, 'CANDIDATE_APPLIED', 'New application: Salman Quadir', NULL, 'Public/Walk-in', NULL, 'Candidate', 9, '2026-07-14 06:34:30.954426', NULL),
	(145, 'APPLICATION_CREATED', 'Application created for candidate: Salman Quadir | Job: Jr Backend developer', NULL, 'Public Portal', NULL, 'CandidateApplication', 9, '2026-07-14 06:34:31.021540', NULL),
	(146, 'CANDIDATE_STATUS_UPDATED', 'Status changed to: SHORTLISTED', NULL, 'skh-hr', NULL, 'Candidate', 9, '2026-07-14 06:34:44.114397', NULL),
	(147, 'CANDIDATE_STATUS_UPDATED', 'Status changed to: INTERVIEW', NULL, 'skh-hr', NULL, 'Candidate', 9, '2026-07-14 06:38:37.412138', NULL),
	(148, 'INTERVIEW_SCHEDULED', 'Candidate: 9, Job: 2, Time: 2026-07-23T15:11', NULL, 'skh-hr', NULL, 'Interview', 11, '2026-07-14 06:38:37.430147', NULL),
	(149, 'INTERVIEW_SCORECARD_SUBMIT', 'Scorecard by skh-inv, avg: 3.888888888888889', NULL, 'skh-inv', NULL, 'Interview', 11, '2026-07-14 06:39:36.281843', NULL),
	(150, 'SCORECARD_HR_UPDATE', 'HR fields updated', NULL, 'skh-hr', NULL, 'InterviewScorecard', 10, '2026-07-14 06:41:12.518652', NULL),
	(151, 'CANDIDATE_APPLIED', 'New application: Salman Quadir', NULL, 'Public/Walk-in', NULL, 'Candidate', 9, '2026-07-14 06:41:39.295304', NULL),
	(152, 'OFFER_LETTER_GENERATED', 'Generated offer of S$400.0/mo for Jr Backend developer and dispatched auto-offer email.', NULL, 'skh-hr', NULL, 'Candidate', 9, '2026-07-14 06:41:39.315031', NULL),
	(153, 'CANDIDATE_APPLIED', 'New application: Salman Quadir', NULL, 'Public/Walk-in', NULL, 'Candidate', 9, '2026-07-14 06:44:56.603797', NULL),
	(154, 'CANDIDATE_HIRED', 'Candidate hired with final salary $2500.0, joining 2026-07-14', NULL, 'skh-hr', NULL, 'Candidate', 9, '2026-07-14 06:44:56.611117', NULL),
	(155, 'CANDIDATE_APPLIED', 'New application: Salman Quadir', NULL, 'Public/Walk-in', NULL, 'Candidate', 9, '2026-07-14 06:50:44.438467', NULL),
	(156, 'JOB_CREATE', 'Title: Sr Java Developer', NULL, 'skh-hm', NULL, 'JobVacancy', 3, '2026-07-14 09:11:19.618333', NULL),
	(157, 'JOB_APPROVED', 'Approved job: Sr Java Developer - Note: Approved By Hr', NULL, 'skh-hr', NULL, 'JobVacancy', 3, '2026-07-14 09:12:00.486818', NULL),
	(158, 'CANDIDATE_APPLIED', 'New application: Salman Quadir', NULL, 'Public/Walk-in', NULL, 'Candidate', 10, '2026-07-14 11:34:09.489560', NULL),
	(159, 'APPLICATION_CREATED', 'Application created for candidate: Salman Quadir | Job: Sr Java Developer', NULL, 'Public Portal', NULL, 'CandidateApplication', 10, '2026-07-14 11:34:09.554626', NULL),
	(160, 'CANDIDATE_STATUS_UPDATED', 'Status changed to: SHORTLISTED', NULL, 'skh-hr', NULL, 'Candidate', 10, '2026-07-14 11:36:02.229275', NULL);

-- Dumping structure for table ats_db.branding_config
CREATE TABLE IF NOT EXISTS `branding_config` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `company_name` varchar(255) NOT NULL,
  `portal_headline` varchar(255) NOT NULL,
  `theme_color` varchar(255) NOT NULL,
  `welcome_message` text,
  `tenant_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FKaevel0h1tnabj1cmnxxnp91dn` (`tenant_id`),
  CONSTRAINT `FKaevel0h1tnabj1cmnxxnp91dn` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table ats_db.branding_config: ~2 rows (approximately)
INSERT INTO `branding_config` (`id`, `company_name`, `portal_headline`, `theme_color`, `welcome_message`, `tenant_id`) VALUES
	(1, 'STIE Recruiting', 'Start Your Next Great Adventure With Us', 'indigo', 'We are constantly searching for bold developers, creative engineers, and operations champions. Explore our vacant roles below.', NULL),
	(2, 'STIE', 'Start Your Next Great Adventure With Us', 'indigo', 'We are constantly searching for bold developers, creative engineers, and operations champions.', 1),
	(4, 'SKH', 'Start Your Next Great Adventure With Us', 'indigo', 'We are constantly searching for bold developers, creative engineers, and operations champions.', 3);

-- Dumping structure for table ats_db.candidates
CREATE TABLE IF NOT EXISTS `candidates` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `academic_cert_path` varchar(255) DEFAULT NULL,
  `application_id` varchar(255) DEFAULT NULL,
  `applied_at` datetime(6) DEFAULT NULL,
  `email` varchar(255) NOT NULL,
  `expected_salary` int DEFAULT NULL,
  `experience_years` int DEFAULT NULL,
  `final_salary` double DEFAULT NULL,
  `full_name` varchar(255) NOT NULL,
  `hire_notes` varchar(1000) DEFAULT NULL,
  `joining_date` date DEFAULT NULL,
  `nationality` varchar(255) DEFAULT NULL,
  `offer_letter_path` varchar(255) DEFAULT NULL,
  `other_doc_path` varchar(255) DEFAULT NULL,
  `passport_number` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `photo_path` varchar(255) DEFAULT NULL,
  `project_url` varchar(255) DEFAULT NULL,
  `projects` varchar(2000) DEFAULT NULL,
  `rejection_remarks` varchar(1000) DEFAULT NULL,
  `resume_path` varchar(255) DEFAULT NULL,
  `security_license` varchar(255) DEFAULT NULL,
  `shared_withhm` bit(1) NOT NULL,
  `signed_offer_letter_path` varchar(255) DEFAULT NULL,
  `skills` varchar(255) DEFAULT NULL,
  `status` varchar(255) DEFAULT NULL,
  `tagged_roles` varchar(255) DEFAULT NULL,
  `transfer_source` varchar(255) DEFAULT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `work_permit_eligible` bit(1) NOT NULL,
  `assigned_interviewer_id` bigint DEFAULT NULL,
  `user_id` bigint DEFAULT NULL,
  `job_vacancy_id` bigint DEFAULT NULL,
  `tenant_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK_ga6yeucb6sslx6jhbu93htp7r` (`application_id`),
  KEY `FKqi07nbvsxypwdt4yaes99q710` (`assigned_interviewer_id`),
  KEY `FKme4fkelukmx2s63tlcrft6hio` (`user_id`),
  KEY `FKssylwcl8ly0eqshklf5eow5xf` (`job_vacancy_id`),
  KEY `FKbgw0d6ob6p9mi21x28gtdu3d0` (`tenant_id`),
  CONSTRAINT `FKbgw0d6ob6p9mi21x28gtdu3d0` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`),
  CONSTRAINT `FKme4fkelukmx2s63tlcrft6hio` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  CONSTRAINT `FKqi07nbvsxypwdt4yaes99q710` FOREIGN KEY (`assigned_interviewer_id`) REFERENCES `users` (`id`),
  CONSTRAINT `FKssylwcl8ly0eqshklf5eow5xf` FOREIGN KEY (`job_vacancy_id`) REFERENCES `job_vacancies` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table ats_db.candidates: ~8 rows (approximately)
INSERT INTO `candidates` (`id`, `academic_cert_path`, `application_id`, `applied_at`, `email`, `expected_salary`, `experience_years`, `final_salary`, `full_name`, `hire_notes`, `joining_date`, `nationality`, `offer_letter_path`, `other_doc_path`, `passport_number`, `phone`, `photo_path`, `project_url`, `projects`, `rejection_remarks`, `resume_path`, `security_license`, `shared_withhm`, `signed_offer_letter_path`, `skills`, `status`, `tagged_roles`, `transfer_source`, `updated_at`, `work_permit_eligible`, `assigned_interviewer_id`, `user_id`, `job_vacancy_id`, `tenant_id`) VALUES
	(1, '1a357b7c-83db-494a-83af-7bf4c8036628_8bd57b9c-b9aa-4c02-867a-542997367d59_FLOW OF TRAFFIC MANAGEMENT Web And Mobile.pdf', 'APP-2026-8914C3E5', '2026-07-09 05:30:33.953834', 'najarsalman4@gmail.com', 600, 5, 600, 'Salman Quadir', 'HR', '2026-07-10', 'PR', NULL, 'fa1da330-1a58-4f25-8de7-a0d681fd50c1_4bff91d7-929f-4f71-9e21-10db3b57b0b6_cc4ddb51-c0ef-4813-ac7a-714619711e28_Rahul_Sharma_Junior_Java_Developer_Resume.pdf', '', '+917298166034', '801a59ff-001f-4496-b04c-bf5cfa69b99d_dev.jpg', '', '', NULL, 'cf050497-670c-450a-9b97-4807541e13ba_41e29b5f-b2dc-42cc-95cc-6c430a563298_8bd57b9c-b9aa-4c02-867a-542997367d59_FLOW OF TRAFFIC MANAGEMENT Web And Mobile.pdf', '', b'0', 'offers/signed/48d58e4a-234f-4e7f-848c-f6006898211f_4bff91d7-929f-4f71-9e21-10db3b57b0b6_cc4ddb51-c0ef-4813-ac7a-714619711e28_Rahul_Sharma_Junior_Java_Developer_Resume.pdf', 'Java, SpringBoot, Microservices', 'HIRED', NULL, NULL, '2026-07-10 09:43:54.694615', b'0', NULL, NULL, 1, 1),
	(2, '750839a1-9bef-47a8-bc3d-09cb72787158_8bd57b9c-b9aa-4c02-867a-542997367d59_FLOW OF TRAFFIC MANAGEMENT Web And Mobile.pdf', 'APP-2026-9F6F1220', '2026-07-09 06:40:56.628235', 'salmanquad222ir7@gmail.com', 22222, 2, 22222, 'Junaid Qazi', 'Ask', '2026-07-10', 'Singaporean', NULL, '3f8eba7a-bbac-4a49-8c32-adb1143cfabb_0ae1b584-e590-4217-acc6-88ed85a8412f_4bff91d7-929f-4f71-9e21-10db3b57b0b6_cc4ddb51-c0ef-4813-ac7a-714619711e28_Rahul_Sharma_Junior_Java_Developer_Resume.pdf', '4562525', '+917298166034', 'a224f352-e7e8-46f5-89a4-a5a2c792e0af_errorimg.png', '', '', NULL, '7c822ae5-f1a1-455d-af3f-fff2b3acbe0a_8bd57b9c-b9aa-4c02-867a-542997367d59_FLOW OF TRAFFIC MANAGEMENT Web And Mobile.pdf', '', b'0', 'offers/signed/e9c78849-6e7d-4f3f-8b3f-53d35c3cc6b4_4bff91d7-929f-4f71-9e21-10db3b57b0b6_cc4ddb51-c0ef-4813-ac7a-714619711e28_Rahul_Sharma_Junior_Java_Developer_Resume.pdf', 'Java', 'HIRED', '', NULL, '2026-07-10 09:38:25.803960', b'0', NULL, NULL, 1, 1),
	(3, 'a98f05c0-2330-478d-8265-f54f40dcf859_8bd57b9c-b9aa-4c02-867a-542997367d59_FLOW OF TRAFFIC MANAGEMENT Web And Mobile.pdf', 'APP-2026-F0C773E7', '2026-07-09 08:51:48.040526', 'salmanqu3adir@outlook.com', 1000, 4, 1000, 'Jhon well', 'ols', '2026-07-10', 'Singaporean', NULL, 'd6bd3c3a-f7d5-4c2e-a51c-e32c5f55c4da_8bd57b9c-b9aa-4c02-867a-542997367d59_FLOW OF TRAFFIC MANAGEMENT Web And Mobile.pdf', '', '+917298166034', '8e6384f4-66bb-405f-8560-a2c6fbb2a5b3_errorimg.png', '', '', NULL, 'f16bd8b7-1dce-485d-bc75-43c4eb7e2e28_8bd57b9c-b9aa-4c02-867a-542997367d59_FLOW OF TRAFFIC MANAGEMENT Web And Mobile.pdf', '', b'0', 'offers/signed/538c3f63-5a7f-407e-9957-f50d648c1b3d_Transfers_Report.pdf', 'Java', 'HIRED', '', NULL, '2026-07-10 09:43:23.570561', b'0', NULL, NULL, 1, 1),
	(4, 'c5085132-9393-4876-9802-6b59a62d32bc_4bff91d7-929f-4f71-9e21-10db3b57b0b6_cc4ddb51-c0ef-4813-ac7a-714619711e28_Rahul_Sharma_Junior_Java_Developer_Resume.pdf', 'APP-2026-86ACF3CD', '2026-07-09 09:20:51.909583', 'salmanquadcdzir7@gmail.com', 3600, 5, 3500, 'Rahul sharma', 'poll', '2026-07-10', 'Singaporean', '44d3d4e0-2227-4a2b-a95c-e9b8bb12ec3d_Offer_Rahul_sharma.pdf', '0e60edb8-800f-4dee-8a0d-5acbfb8211f4_41e29b5f-b2dc-42cc-95cc-6c430a563298_8bd57b9c-b9aa-4c02-867a-542997367d59_FLOW OF TRAFFIC MANAGEMENT Web And Mobile.pdf', '', '+917298166034', '753c6948-c31c-4382-ae9d-f2daf243cf6f_dev.jpg', '', '', NULL, '163adb29-1b2b-4d24-b608-4850e99cdd09_41e29b5f-b2dc-42cc-95cc-6c430a563298_8bd57b9c-b9aa-4c02-867a-542997367d59_FLOW OF TRAFFIC MANAGEMENT Web And Mobile.pdf', '', b'0', 'offers/signed/1f3d8be6-2a64-46ae-bccc-9d6d15d84cb7_4bff91d7-929f-4f71-9e21-10db3b57b0b6_cc4ddb51-c0ef-4813-ac7a-714619711e28_Rahul_Sharma_Junior_Java_Developer_Resume.pdf', 'JAva', 'HIRED', '', NULL, '2026-07-13 05:08:32.554545', b'0', NULL, NULL, 1, 1),
	(5, '8d68f013-86cc-42df-bd4d-da9bd7b0ff0e_8bd57b9c-b9aa-4c02-867a-542997367d59_FLOW OF TRAFFIC MANAGEMENT Web And Mobile.pdf', 'APP-2026-7F57872F', '2026-07-09 11:24:33.607698', 'salmanquasdir@outlook.com', 3333, 3, 3333, 'Danish Gulzar', 'Good', '2026-07-10', 'Singaporean', 'bff93adc-ad9e-418c-a326-ebb48442b692_Offer_Danish_Gulzar.pdf', '27e215d0-53be-40ea-bb35-3efba85c1e30_8bd57b9c-b9aa-4c02-867a-542997367d59_FLOW OF TRAFFIC MANAGEMENT Web And Mobile.pdf', '', '273828333', '0d46696f-2bc6-4c57-87a5-99385fff837a_errorimg.png', '', '', NULL, '203c73e4-2d95-4657-ab7d-926b6f84d993_8bd57b9c-b9aa-4c02-867a-542997367d59_FLOW OF TRAFFIC MANAGEMENT Web And Mobile.pdf', '', b'0', 'offers/signed/b7538a61-cca1-494e-9a38-7dd0cfc4f79b_8bd57b9c-b9aa-4c02-867a-542997367d59_FLOW OF TRAFFIC MANAGEMENT Web And Mobile.pdf', 'SpringBoot, Java, Docker', 'HIRED', '', NULL, '2026-07-10 08:53:02.389028', b'0', NULL, NULL, 1, 1),
	(6, '7310cc87-362b-40f3-b4b2-edc51f1453fb_4bff91d7-929f-4f71-9e21-10db3b57b0b6_cc4ddb51-c0ef-4813-ac7a-714619711e28_Rahul_Sharma_Junior_Java_Developer_Resume.pdf', 'APP-2026-13301AFF', '2026-07-10 06:34:49.663528', 'salmanquadxdir7@gmail.com', 60000, 4, 60000, 'Rambow Khan', 'Any', '2026-07-10', 'Singaporean', '365e120d-13c5-49e9-84ae-53084b236e24_Offer_Rambow_Khan.pdf', 'ca783fe6-ddb3-43a4-81d2-1fc4d91d3123_8bd57b9c-b9aa-4c02-867a-542997367d59_FLOW OF TRAFFIC MANAGEMENT Web And Mobile.pdf', '', '+917298166034', 'f749d705-c85e-41a2-803e-f985a35d3d4f_errorimg.png', '', '', NULL, '7f6e95b3-35fc-4222-9aad-a85d68d96c59_8bd57b9c-b9aa-4c02-867a-542997367d59_FLOW OF TRAFFIC MANAGEMENT Web And Mobile.pdf', '', b'0', 'offers/signed/2d337f64-2214-4e11-9c03-7624b1f67dd5_Offer Letter (Email).pdf', 'Java, Springboot, Microservices', 'HIRED', '', NULL, '2026-07-10 07:21:26.885314', b'0', NULL, NULL, 1, 1),
	(7, 'e87dc1d3-0da0-4e6f-8627-b96bce878af7_4bff91d7-929f-4f71-9e21-10db3b57b0b6_cc4ddb51-c0ef-4813-ac7a-714619711e28_Rahul_Sharma_Junior_Java_Developer_Resume.pdf', 'APP-2026-40BE2F29', '2026-07-10 09:48:13.428239', 'salmanquadir7@gmail.com', 4345, 4, 4500, 'suhail', 'dc', '2026-07-10', 'Singaporean', '4d8ddfe3-f7ff-4516-97b6-276b366ac512_Offer_suhail.pdf', '3222fd17-935b-44e0-9595-704d0534824a_8bd57b9c-b9aa-4c02-867a-542997367d59_FLOW OF TRAFFIC MANAGEMENT Web And Mobile.pdf', '4562525', '+917298166034', '66642244-2792-4c33-a4e3-c252ac55a51d_traffic-control.png', '', '', NULL, '365dff13-4b30-4985-9eff-c9fa120a3b14_4bff91d7-929f-4f71-9e21-10db3b57b0b6_cc4ddb51-c0ef-4813-ac7a-714619711e28_Rahul_Sharma_Junior_Java_Developer_Resume.pdf', '', b'0', 'offers/signed/3bb11e5f-c73b-4348-8fd7-7be56f5e6727_871992e1-5df4-48e7-9aa2-e71d9887bf7c_Candidates_Report.pdf', 'java', 'HIRED', '', NULL, '2026-07-13 07:11:14.579369', b'0', NULL, NULL, 1, 1),
	(8, '32f4a5b3-be4b-4917-b25e-970b8d0a2044_Credit Note_145.pdf', 'APP-2026-A7131EDD', '2026-07-13 05:27:08.305528', 'sameer@88.co', 4000, 4, NULL, 'Sameer ', 'OFFER_PARAMS::HR|2026-07-14|Pampore Rd |2026-07-31|8000.0', NULL, 'Singaporean', '83e6a29b-7b25-441f-8936-41e80e328622_Offer_Sameer_.pdf', '95aafd98-bf54-457c-be06-7d9e651f7040_871992e1-5df4-48e7-9aa2-e71d9887bf7c_Candidates_Report.pdf', '', '+9172981662034', '52d974ed-918d-46ba-95cd-1dbeaa9c7cc3_errorimg.png', '', '', NULL, 'a114d1bc-63b5-46c6-b2a5-c3e9dd5e578c_293e7594-ffde-4473-8519-3c0339d31786_871992e1-5df4-48e7-9aa2-e71d9887bf7c_Candidates_Report.pdf', '', b'0', NULL, 'Java, Springboot', 'OFFERED', NULL, NULL, '2026-07-13 05:37:19.002415', b'0', NULL, NULL, 1, 1),
	(9, '826f9cb3-5780-4a7f-9db4-37378d5f4210_8bd57b9c-b9aa-4c02-867a-542997367d59_FLOW OF TRAFFIC MANAGEMENT Web And Mobile.pdf', 'APP-2026-D25BF18C', '2026-07-14 06:34:30.709083', 'salmanquadir7@gmail.com', 2500, 14, 3100, 'Salman Quadir', 'Hr', '2026-07-14', 'Singaporean', '5cb70c0f-7568-4ed7-b326-9de6ef438f1e_Offer_Salman_Quadir.pdf', 'a9f4d7c1-cab9-4f83-b508-e44904e8598e_0ae1b584-e590-4217-acc6-88ed85a8412f_4bff91d7-929f-4f71-9e21-10db3b57b0b6_cc4ddb51-c0ef-4813-ac7a-714619711e28_Rahul_Sharma_Junior_Java_Developer_Resume.pdf', '', '+917298166034', '95c0f022-5c48-44ad-8db5-26c45367ae57_WhatsApp Image 2026-07-13 at 11.48.21 AM.jpeg', '', '', NULL, '60148357-910d-4327-b4cf-21b2b121e68f_contactcenterchat.axis.bank.in_ChatApp_chat.aspx.pdf', '', b'0', 'offers/signed/5f25017b-81fd-4ad0-98d9-a075d9548aab_41e29b5f-b2dc-42cc-95cc-6c430a563298_8bd57b9c-b9aa-4c02-867a-542997367d59_FLOW OF TRAFFIC MANAGEMENT Web And Mobile.pdf', 'Java', 'HIRED', NULL, NULL, '2026-07-14 06:50:44.421781', b'0', NULL, NULL, 2, 3),
	(10, NULL, 'APP-2026-D552F155', '2026-07-14 11:34:09.152325', 'najarsalman4@gmail.com', NULL, 3, NULL, 'Salman Quadir', NULL, NULL, 'Singaporean', NULL, NULL, '', '+917298166034', NULL, '', '', NULL, 'e8eb4bf1-a3bc-49d6-8939-9f215949fc7e_contactcenterchat.axis.bank.in_ChatApp_chat.aspx.pdf', '', b'0', NULL, '', 'SHORTLISTED', NULL, NULL, '2026-07-14 11:36:02.198815', b'0', NULL, NULL, 3, 3);

-- Dumping structure for table ats_db.candidate_applications
CREATE TABLE IF NOT EXISTS `candidate_applications` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `application_id` varchar(255) DEFAULT NULL,
  `applied_at` datetime(6) NOT NULL,
  `location` varchar(255) DEFAULT NULL,
  `notes` varchar(2000) DEFAULT NULL,
  `source` varchar(255) NOT NULL,
  `status` varchar(255) NOT NULL,
  `candidate_id` bigint NOT NULL,
  `job_vacancy_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKj3dvxqpj2au935bfuqmo772hn` (`candidate_id`,`job_vacancy_id`),
  UNIQUE KEY `UK_ktx7lqefpa11ypa614lg4nqc7` (`application_id`),
  KEY `FKk7ivlcupkpxhn64167coivh6x` (`job_vacancy_id`),
  CONSTRAINT `FK4r5wewlde99bark4iglci1qvk` FOREIGN KEY (`candidate_id`) REFERENCES `candidates` (`id`),
  CONSTRAINT `FKk7ivlcupkpxhn64167coivh6x` FOREIGN KEY (`job_vacancy_id`) REFERENCES `job_vacancies` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table ats_db.candidate_applications: ~8 rows (approximately)
INSERT INTO `candidate_applications` (`id`, `application_id`, `applied_at`, `location`, `notes`, `source`, `status`, `candidate_id`, `job_vacancy_id`) VALUES
	(1, 'APP-2026-DAC8FB4F', '2026-07-09 05:30:34.151478', NULL, NULL, 'ONLINE', 'APPLIED', 1, 1),
	(2, NULL, '2026-07-09 06:40:56.628235', NULL, NULL, 'ONLINE', 'INTERVIEW', 2, 1),
	(3, 'APP-2026-C7A47842', '2026-07-09 08:51:48.136245', NULL, NULL, 'ONLINE', 'APPLIED', 3, 1),
	(4, 'APP-2026-8A14A7FF', '2026-07-09 09:20:52.188415', NULL, NULL, 'ONLINE', 'APPLIED', 4, 1),
	(5, 'APP-2026-96E0072C', '2026-07-09 11:24:33.699434', NULL, NULL, 'ONLINE', 'APPLIED', 5, 1),
	(6, 'APP-2026-8808B427', '2026-07-10 06:34:49.791894', NULL, NULL, 'ONLINE', 'APPLIED', 6, 1),
	(7, NULL, '2026-07-10 09:48:13.428239', NULL, NULL, 'ONLINE', 'APPLIED', 7, 1),
	(8, 'APP-2026-873758FE', '2026-07-13 05:27:08.414793', NULL, NULL, 'ONLINE', 'APPLIED', 8, 1),
	(9, 'APP-2026-51062E31', '2026-07-14 06:34:30.997297', NULL, NULL, 'ONLINE', 'APPLIED', 9, 2),
	(10, 'APP-2026-DF78E1BB', '2026-07-14 11:34:09.535175', NULL, NULL, 'ONLINE', 'APPLIED', 10, 3);

-- Dumping structure for table ats_db.candidate_certifications
CREATE TABLE IF NOT EXISTS `candidate_certifications` (
  `candidate_id` bigint NOT NULL,
  `certification` varchar(255) DEFAULT NULL,
  KEY `FKbrwu71h7m6kb23d4t1pdnv5uf` (`candidate_id`),
  CONSTRAINT `FKbrwu71h7m6kb23d4t1pdnv5uf` FOREIGN KEY (`candidate_id`) REFERENCES `candidates` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table ats_db.candidate_certifications: ~0 rows (approximately)

-- Dumping structure for table ats_db.candidate_educations
CREATE TABLE IF NOT EXISTS `candidate_educations` (
  `candidate_id` bigint NOT NULL,
  `cgpa` double DEFAULT NULL,
  `degree` varchar(255) DEFAULT NULL,
  `end_year` varchar(255) DEFAULT NULL,
  `institution` varchar(255) DEFAULT NULL,
  `start_year` varchar(255) DEFAULT NULL,
  KEY `FKtcn9clk5xj1ciiwcxquwmqi34` (`candidate_id`),
  CONSTRAINT `FKtcn9clk5xj1ciiwcxquwmqi34` FOREIGN KEY (`candidate_id`) REFERENCES `candidates` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table ats_db.candidate_educations: ~4 rows (approximately)
INSERT INTO `candidate_educations` (`candidate_id`, `cgpa`, `degree`, `end_year`, `institution`, `start_year`) VALUES
	(1, 9, 'MBA', '2024', 'Govt College Of Engineering', '2015'),
	(6, NULL, NULL, NULL, 'MCA', NULL),
	(7, NULL, NULL, NULL, 'BCA', NULL),
	(8, 9.6, 'BCA', '2018', 'Govt College Of Engineering', '2016'),
	(9, 9, 'MBA', '2016', 'Govt College Of Engineering', '2010'),
	(10, 9, 'MBA', '2024', 'Govt College Of Engineering', '2015');

-- Dumping structure for table ats_db.candidate_transfers
CREATE TABLE IF NOT EXISTS `candidate_transfers` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `admin_remarks` text,
  `created_at` datetime(6) DEFAULT NULL,
  `destination_admin_remarks` text,
  `destination_reviewed_at` datetime(6) DEFAULT NULL,
  `destination_reviewed_by` varchar(255) DEFAULT NULL,
  `request_notes` text,
  `requested_by` varchar(255) DEFAULT NULL,
  `reviewed_at` datetime(6) DEFAULT NULL,
  `reviewed_by` varchar(255) DEFAULT NULL,
  `status` varchar(255) NOT NULL,
  `candidate_id` bigint NOT NULL,
  `from_job_vacancy_id` bigint DEFAULT NULL,
  `target_tenant_id` bigint DEFAULT NULL,
  `tenant_id` bigint DEFAULT NULL,
  `to_job_vacancy_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FKaj4ofwr806yi4prp9hlx7uurc` (`candidate_id`),
  KEY `FK9j2nkaax7wq2ex8528xmerdji` (`from_job_vacancy_id`),
  KEY `FKoa2mk6927p2bcv5n27bde5c6v` (`target_tenant_id`),
  KEY `FKb0s0r0b5y9sp9a3nnxy8mrcl` (`tenant_id`),
  KEY `FKcxn6vbb6wig0ld8a3nq11x2oj` (`to_job_vacancy_id`),
  CONSTRAINT `FK9j2nkaax7wq2ex8528xmerdji` FOREIGN KEY (`from_job_vacancy_id`) REFERENCES `job_vacancies` (`id`),
  CONSTRAINT `FKaj4ofwr806yi4prp9hlx7uurc` FOREIGN KEY (`candidate_id`) REFERENCES `candidates` (`id`),
  CONSTRAINT `FKb0s0r0b5y9sp9a3nnxy8mrcl` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`),
  CONSTRAINT `FKcxn6vbb6wig0ld8a3nq11x2oj` FOREIGN KEY (`to_job_vacancy_id`) REFERENCES `job_vacancies` (`id`),
  CONSTRAINT `FKoa2mk6927p2bcv5n27bde5c6v` FOREIGN KEY (`target_tenant_id`) REFERENCES `tenants` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table ats_db.candidate_transfers: ~0 rows (approximately)

-- Dumping structure for table ats_db.departments
CREATE TABLE IF NOT EXISTS `departments` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `tenant_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FKebkllkea003bro3eewvkei6u6` (`tenant_id`),
  CONSTRAINT `FKebkllkea003bro3eewvkei6u6` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table ats_db.departments: ~1 rows (approximately)
INSERT INTO `departments` (`id`, `name`, `tenant_id`) VALUES
	(1, 'IT', 1),
	(2, 'IT', 3),
	(3, 'HR', 3);

-- Dumping structure for table ats_db.email_templates
CREATE TABLE IF NOT EXISTS `email_templates` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `body` text NOT NULL,
  `subject` varchar(255) NOT NULL,
  `template_code` varchar(255) NOT NULL,
  `template_name` varchar(255) NOT NULL,
  `tenant_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FKfhs70yuuk2b6588ppov2s0l24` (`tenant_id`),
  CONSTRAINT `FKfhs70yuuk2b6588ppov2s0l24` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table ats_db.email_templates: ~8 rows (approximately)
INSERT INTO `email_templates` (`id`, `body`, `subject`, `template_code`, `template_name`, `tenant_id`) VALUES
	(1, '<div style=\'font-family: sans-serif; padding: 20px; color: #334155;\'><h2>Dear {{candidate_name}},</h2><p>Thank you for applying for the <strong>{{job_title}}</strong> position at {{company_name}}!</p><p>We have successfully received your credentials and our recruitment panel is currently evaluating your profile. If your skills match our target requirements, we will contact you for an interview round.</p><br/><p>Warm regards,<br/>Recruitment Team<br/>{{company_name}}</p></div>', 'Application Received: {{job_title}} at {{company_name}}', 'APPLICATION_ACK', 'Application Acknowledgment', NULL),
	(2, '<div style=\'font-family: sans-serif; padding: 20px; color: #334155;\'><h2>Dear {{candidate_name}},</h2><p>Great news! We are pleased to invite you for an interview regarding the <strong>{{job_title}}</strong> opening.</p><p><strong>Location:</strong> {{interview_location}}</p><p>Our interviewers are eager to review your background and discuss how your skills align with our goals.</p><br/><p>Best regards,<br/>Talent Acquisition<br/>{{company_name}}</p></div>', 'Interview Scheduled: {{job_title}} at {{company_name}}', 'INTERVIEW_INVITE', 'Interview Invitation', NULL),
	(3, '<div style=\'font-family: sans-serif; padding: 20px; color: #334155;\'><h2>Dear {{candidate_name}},</h2><p>Congratulations! On behalf of {{company_name}}, we are thrilled to offer you the position of <strong>{{job_title}}</strong>.</p><p>We are confident that your expertise and experience will make you a vital contributor to our engineering success.</p><p>Your formal offer letter has been generated with a target salary of <strong>S${{salary}}/month</strong>. Please review, sign, and return it at your earliest convenience.</p><br/><p>Welcome aboard!<br/>Executive Director<br/>{{company_name}}</p></div>', 'Official Job Offer: {{job_title}} at {{company_name}}', 'JOB_OFFER', 'Job Offer Extended', NULL),
	(4, '<div style=\'font-family: sans-serif; padding: 20px; color: #334155;\'><h2>Dear {{candidate_name}},</h2><p>Thank you for taking the time to apply and discuss the <strong>{{job_title}}</strong> opening with {{company_name}}.</p><p>While your skills are impressive, we have decided to move forward with another applicant whose technical profiles align more closely with our direct current needs.</p><p>We will keep your resume in our talent pool for future vacancies. We wish you the absolute best in your professional search.</p><br/><p>Sincerely,<br/>Human Resources<br/>{{company_name}}</p></div>', 'Status Update: {{job_title}} at {{company_name}}', 'REJECTION', 'Application Status Update', NULL),
	(5, '<div style=\'font-family: sans-serif; padding: 20px; color: #334155;\'><h2>Dear {{candidate_name}},</h2><p>Thank you for applying for the <strong>{{job_title}}</strong> position at {{company_name}}!</p><p>We have successfully received your credentials and our recruitment panel is currently evaluating your profile. If your skills match our target requirements, we will contact you for an interview round.</p><br/><p>Warm regards,<br/>Recruitment Team<br/>{{company_name}}</p></div>', 'Application Received: {{job_title}} at {{company_name}}', 'APPLICATION_ACK', 'Application Acknowledgment', 1),
	(6, '<div style=\'font-family: sans-serif; padding: 20px; color: #334155;\'><h2>Dear {{candidate_name}},</h2><p>Great news! We are pleased to invite you for an interview regarding the <strong>{{job_title}}</strong> opening.</p><p><strong>Location:</strong> {{interview_location}}</p><p>Our interviewers are eager to review your background and discuss how your skills align with our goals.</p><br/><p>Best regards,<br/>Talent Acquisition<br/>{{company_name}}</p></div>', 'Interview Scheduled: {{job_title}} at {{company_name}}', 'INTERVIEW_INVITE', 'Interview Invitation', 1),
	(7, '<div style=\'font-family: sans-serif; padding: 20px; color: #334155;\'><h2>Dear {{candidate_name}},</h2><p>Congratulations! On behalf of {{company_name}}, we are thrilled to offer you the position of <strong>{{job_title}}</strong>.</p><p>We are confident that your expertise and experience will make you a vital contributor to our engineering success.</p><p>Your formal offer letter has been generated with a target salary of <strong>S${{salary}}/month</strong>. Please review, sign, and return it at your earliest convenience.</p><br/><p>Welcome aboard!<br/>Executive Director<br/>{{company_name}}</p></div>', 'Official Job Offer: {{job_title}} at {{company_name}}', 'JOB_OFFER', 'Job Offer Extended', 1),
	(8, '<div style=\'font-family: sans-serif; padding: 20px; color: #334155;\'><h2>Dear {{candidate_name}},</h2><p>Thank you for taking the time to apply and discuss the <strong>{{job_title}}</strong> opening with {{company_name}}.</p><p>While your skills are impressive, we have decided to move forward with another applicant whose technical profiles align more closely with our direct current needs.</p><p>We will keep your resume in our talent pool for future vacancies. We wish you the absolute best in your professional search.</p><br/><p>Sincerely,<br/>Human Resources<br/>{{company_name}}</p></div>', 'Status Update: {{job_title}} at {{company_name}}', 'REJECTION', 'Application Status Update', 1),
	(13, '<div style=\'font-family: sans-serif; padding: 20px; color: #334155;\'><h2>Dear {{candidate_name}},</h2><p>Thank you for applying for the <strong>{{job_title}}</strong> position at {{company_name}}!</p><p>We have successfully received your credentials and our recruitment panel is currently evaluating your profile. If your skills match our target requirements, we will contact you for an interview round.</p><br/><p>Warm regards,<br/>Recruitment Team<br/>{{company_name}}</p></div>', 'Application Received: {{job_title}} at {{company_name}}', 'APPLICATION_ACK', 'Application Acknowledgment', 3),
	(14, '<div style=\'font-family: sans-serif; padding: 20px; color: #334155;\'><h2>Dear {{candidate_name}},</h2><p>Great news! We are pleased to invite you for an interview regarding the <strong>{{job_title}}</strong> opening.</p><p><strong>Location:</strong> {{interview_location}}</p><p>Our interviewers are eager to review your background and discuss how your skills align with our goals.</p><br/><p>Best regards,<br/>Talent Acquisition<br/>{{company_name}}</p></div>', 'Interview Scheduled: {{job_title}} at {{company_name}}', 'INTERVIEW_INVITE', 'Interview Invitation', 3),
	(15, '<div style=\'font-family: sans-serif; padding: 20px; color: #334155;\'><h2>Dear {{candidate_name}},</h2><p>Congratulations! On behalf of {{company_name}}, we are thrilled to offer you the position of <strong>{{job_title}}</strong>.</p><p>We are confident that your expertise and experience will make you a vital contributor to our engineering success.</p><p>Your formal offer letter has been generated with a target salary of <strong>S${{salary}}/month</strong>. Please review, sign, and return it at your earliest convenience.</p><br/><p>Welcome aboard!<br/>Executive Director<br/>{{company_name}}</p></div>', 'Official Job Offer: {{job_title}} at {{company_name}}', 'JOB_OFFER', 'Job Offer Extended', 3),
	(16, '<div style=\'font-family: sans-serif; padding: 20px; color: #334155;\'><h2>Dear {{candidate_name}},</h2><p>Thank you for taking the time to apply and discuss the <strong>{{job_title}}</strong> opening with {{company_name}}.</p><p>While your skills are impressive, we have decided to move forward with another applicant whose technical profiles align more closely with our direct current needs.</p><p>We will keep your resume in our talent pool for future vacancies. We wish you the absolute best in your professional search.</p><br/><p>Sincerely,<br/>Human Resources<br/>{{company_name}}</p></div>', 'Status Update: {{job_title}} at {{company_name}}', 'REJECTION', 'Application Status Update', 3);

-- Dumping structure for table ats_db.interviews
CREATE TABLE IF NOT EXISTS `interviews` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `communication_score` int DEFAULT NULL,
  `culture_score` int DEFAULT NULL,
  `feedback` text,
  `interview_time` datetime(6) DEFAULT NULL,
  `invite_sent` tinyint(1) NOT NULL DEFAULT '0',
  `location` varchar(255) DEFAULT NULL,
  `reminder_sent` tinyint(1) NOT NULL DEFAULT '0',
  `status` varchar(255) DEFAULT NULL,
  `technical_score` int DEFAULT NULL,
  `candidate_id` bigint DEFAULT NULL,
  `interviewer_id` bigint DEFAULT NULL,
  `job_vacancy_id` bigint DEFAULT NULL,
  `tenant_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FK4yhqbcuvek69rr37nr6lwau77` (`candidate_id`),
  KEY `FK9xllui3e3lhrxkfmffxdc37yw` (`interviewer_id`),
  KEY `FKmujtht5uk8gpfrv0eyn2h4asm` (`job_vacancy_id`),
  KEY `FKjnmlkjt43gc92gvoy0ub0insv` (`tenant_id`),
  CONSTRAINT `FK4yhqbcuvek69rr37nr6lwau77` FOREIGN KEY (`candidate_id`) REFERENCES `candidates` (`id`),
  CONSTRAINT `FK9xllui3e3lhrxkfmffxdc37yw` FOREIGN KEY (`interviewer_id`) REFERENCES `users` (`id`),
  CONSTRAINT `FKjnmlkjt43gc92gvoy0ub0insv` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`),
  CONSTRAINT `FKmujtht5uk8gpfrv0eyn2h4asm` FOREIGN KEY (`job_vacancy_id`) REFERENCES `job_vacancies` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table ats_db.interviews: ~9 rows (approximately)
INSERT INTO `interviews` (`id`, `communication_score`, `culture_score`, `feedback`, `interview_time`, `invite_sent`, `location`, `reminder_sent`, `status`, `technical_score`, `candidate_id`, `interviewer_id`, `job_vacancy_id`, `tenant_id`) VALUES
	(1, 4, 4, 'Great', '2026-07-08 18:36:00.000000', 1, '[Online] http://meetings.com/1245', 0, 'COMPLETED', 4, 1, 5, 1, 1),
	(2, 4, 4, 'Good', '2026-08-29 09:41:00.000000', 1, '[Online] http://meetings.com/1245', 0, 'COMPLETED', 4, 2, 5, 1, 1),
	(3, 4, 4, 'Good', '2026-07-09 08:52:00.000000', 1, '[Onsite] BQ-01', 0, 'COMPLETED', 4, 3, 5, 1, 1),
	(4, 3, 3, 'Panel Averages Compiled from 1 Interviewer(s):\n- [StieInterviewer]: Good\n', '2026-07-09 00:24:00.000000', 1, '[Onsite] http://meetings.com/1245', 0, 'COMPLETED', 3, 4, 5, 1, 1),
	(5, 5, 5, 'Panel Averages Compiled from 1 Interviewer(s):\n- [StieInterviewer]: Good\n', '2026-07-23 06:30:00.000000', 1, '[Online] http://meetings.com/1245', 0, 'COMPLETED', 5, 5, 5, 1, 1),
	(6, 4, 4, 'Panel Averages Compiled from 1 Interviewer(s):\n- [StieInterviewer]: rest\n', '2026-07-10 06:24:00.000000', 1, '[Online] http://meetings.com/1245', 0, 'COMPLETED', 4, 4, 5, 1, 1),
	(7, 5, 5, 'Panel Averages Compiled from 1 Interviewer(s):\n- [StieInterviewer]: rapid\n', '2026-07-10 08:35:00.000000', 1, '[Online] http://meetings.com/1245', 0, 'COMPLETED', 5, 6, 5, 1, 1),
	(9, 5, 5, 'Panel Averages Compiled from 1 Interviewer(s):\n- [StieInterviewer]: Good\n', '2026-07-10 11:54:00.000000', 1, '[Online] http://meetings.com/1245', 0, 'COMPLETED', 5, 7, 5, 1, 1),
	(10, 2, 2, 'Panel Averages Compiled from 1 Interviewer(s):\n- [StieInterviewer]: Not Perfect\n', '2026-07-14 20:35:00.000000', 1, '[Online] http://meetings.com/1245', 0, 'COMPLETED', 2, 8, 5, 1, 1),
	(11, 4, 4, 'Panel Averages Compiled from 1 Interviewer(s):\n- [skh-inv]: Good\n', '2026-07-23 09:41:00.000000', 1, '[Online] http://meetings.com/1245', 0, 'COMPLETED', 4, 9, 9, 2, 3);

-- Dumping structure for table ats_db.interview_scorecards
CREATE TABLE IF NOT EXISTS `interview_scorecards` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `comments` text,
  `communication_score` int NOT NULL,
  `created_at` datetime(6) DEFAULT NULL,
  `submitter` varchar(255) NOT NULL,
  `interview_id` bigint NOT NULL,
  `appearance_score` int NOT NULL,
  `attitude_score` int NOT NULL,
  `initiative_score` int NOT NULL,
  `job_knowledge_score` int NOT NULL,
  `leadership_score` int NOT NULL,
  `personality_score` int NOT NULL,
  `recommendation` varchar(255) NOT NULL,
  `response_score` int NOT NULL,
  `teamwork_score` int NOT NULL,
  `appearance_remarks` text,
  `attitude_remarks` text,
  `commencement_date` varchar(255) DEFAULT NULL,
  `communication_remarks` text,
  `employment_status` varchar(255) DEFAULT NULL,
  `initiative_remarks` text,
  `job_knowledge_remarks` text,
  `leadership_remarks` text,
  `personality_remarks` text,
  `position_offer` varchar(255) DEFAULT NULL,
  `project` varchar(255) DEFAULT NULL,
  `response_remarks` text,
  `salary_offer_basic` varchar(255) DEFAULT NULL,
  `salary_offer_mobile` varchar(255) DEFAULT NULL,
  `salary_offer_other` varchar(255) DEFAULT NULL,
  `salary_offer_transport` varchar(255) DEFAULT NULL,
  `teamwork_remarks` text,
  `signature1` longtext,
  `signature2` longtext,
  `signature3` longtext,
  `approver_name` varchar(255) DEFAULT NULL,
  `interviewer1name` varchar(255) DEFAULT NULL,
  `interviewer2name` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FKmnk7ybden48r4b5tavn5fikv1` (`interview_id`),
  CONSTRAINT `FKmnk7ybden48r4b5tavn5fikv1` FOREIGN KEY (`interview_id`) REFERENCES `interviews` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table ats_db.interview_scorecards: ~9 rows (approximately)
INSERT INTO `interview_scorecards` (`id`, `comments`, `communication_score`, `created_at`, `submitter`, `interview_id`, `appearance_score`, `attitude_score`, `initiative_score`, `job_knowledge_score`, `leadership_score`, `personality_score`, `recommendation`, `response_score`, `teamwork_score`, `appearance_remarks`, `attitude_remarks`, `commencement_date`, `communication_remarks`, `employment_status`, `initiative_remarks`, `job_knowledge_remarks`, `leadership_remarks`, `personality_remarks`, `position_offer`, `project`, `response_remarks`, `salary_offer_basic`, `salary_offer_mobile`, `salary_offer_other`, `salary_offer_transport`, `teamwork_remarks`, `signature1`, `signature2`, `signature3`, `approver_name`, `interviewer1name`, `interviewer2name`) VALUES
	(1, 'Great', 3, '2026-07-09 06:27:26.271043', 'StieInterviewer', 1, 4, 4, 4, 3, 4, 4, 'Yes', 4, 4, '', '', NULL, '', NULL, '', '', '', '', NULL, NULL, '', NULL, NULL, NULL, NULL, '', '', '', '', NULL, NULL, NULL),
	(2, 'Good', 5, '2026-07-09 07:26:25.080767', 'StieInterviewer', 2, 3, 5, 4, 5, 2, 4, 'Yes', 4, 4, 'Good', '', NULL, 'Good', NULL, '', 'Good', 'Best', 'Excellent', NULL, NULL, '', NULL, NULL, NULL, NULL, 'Nice', 'data:image/png;base64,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', 'data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAMgAAAA8CAYAAAAjW/WRAAAEQklEQVR4AeydTWsTQRjHn2fTWpW2MUWziiJWvCSWQhHEo+hRBD0JYv0gfh0Fj/bmwZMXTx6kagqlByl4SGPVtBWxJvs4LykNmxcC7e7MxH/YmdmZ3e7M/GZ/7Gwm0IjwAQEQGEgAggxEgwMgQARBcBeAwBACEGQIHBwCAQiCewAEhhDIUJAhteIQCARCAIIEMlBophsCEMQNd9QaCAEIEshAoZluCEAQN9xRayAEwhQkELhoZvgEIEj4Y4geZEgAgmQIF5cOnwAECX8M0YMMCUCQDOHi0uETgCCpMUQWBLoJQJBuGtgHgRQBCJICgiwIdBPwSpDp80vVYlyVYlz50t1I7IOAKwJeCcLR/n0Lgi/bFDEIuCXglSBRklgaYpMxi9GdAAl4JYhEtGsZctumiEHALQGvBHGLArWDQC8BvwTpzLCIE+5tKkpAIH8Cfgly0BqJ8BaS/72AGvsQOLgl+xxyUCTJjqmVad+kiEYkgNOyIuCXIBzNmo4KnTApIhBwTMAvQRzDQPUgkCbglyCYYqXHB3nHBPwSxDEMVA8CaQJ+CZJwyTYwmbIpYucE/vMGeCVIgQrf7Hhw4fTZygW7jxgE3BGI3FXdW3MStdepswIyORE97T0DJSCQLwGvBDFdP1hDF3li8ohAwCEB/wSxMPRC4UIxrt61WcQg4IaAX4Iwz2kMTGJ+zSsiyzqPMJ4EQuiVX4J0iInYn5ow83KpdLXYKUYCArkT8EsQke+WAG+ol/XXaj9qT53EU0SBwOaGgF+CdDEQ5uc6y0IQRINAcELAW0F26p9fEklDUbk5G1duqRQbCOROwCtBIonKhgDTvE4PnyKMNRENBGFUAsd2nleCtISWTM+Yfuk0apOZZhGTWhO5ManLEEAgTwJeCaIaY9Y9JKFnGsLPRu2DSt+qMHMm/o13EQUCW74E1D2Zb4WDapu7uHhJHbujQnKKJ16ptLPJC70jhDURzQEhXwLeCNJqtR6arrOs1OurZoql882Zv3qapfJ8u1ReWNRlCCCQFwFvBGGiB6Q+knDX00MVbGz8Ue8gWhJKogTTLIUEW34EegXJr25T03S8WC6Wq/o3vHp6JVNCK5T6JElkBFGLhxAkxQbZbAk4F8R0Tz0+TEqy2WjU9uz+Yby79emdWhN5r0riYlx5pFJsIJALAeeC7NVXt5r1GtuwdmVQr4U6K+vEeIoMgoTyYyfgXJBRe8RTBT3NEiG6N3uuem3Uv8N5IHAUAsEI0tz8+IOZzFe+UQG/zzrKoONvRyeQqyCjN6v/mZKIfoqQeoxgmtUfEUqPmUBQgjS31t6o9/maYjBfiq93/tmOymEDgYwIBCWIZqDeQcxTJMHKusaBkDGB4ASZaLWMIOpr31bGbHB5EKDgBNneXv/a+Ur4McYPBLImEJwgA4CgGAQyIQBBMsGKi44LAQgyLiOJfmRCAIJkghUXHRcC/wAAAP//1+k+jwAAAAZJREFUAwCUZbF5HltCNwAAAABJRU5ErkJggg==', 'data:image/png;base64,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', NULL, NULL, NULL),
	(3, 'Good', 2, '2026-07-09 09:12:41.626711', 'StieInterviewer', 3, 4, 4, 5, 3, 5, 5, 'Yes', 4, 5, '', '', NULL, 'Good', NULL, '', 'Good', '', '', NULL, NULL, '', NULL, NULL, NULL, NULL, '', 'data:image/png;base64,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', 'data:image/png;base64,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', 'data:image/png;base64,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', NULL, NULL, NULL),
	(4, 'Good', 1, '2026-07-09 09:23:07.878086', 'StieInterviewer', 4, 2, 4, 5, 2, 4, 5, 'Yes', 3, 3, '', '', '2026-07-09', '', 'Contract Basis', '', '', '', '', 'Jr Java Developer', 'STIE', '', '2000', '200', '210', '200', '', 'data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAMgAAAA8CAYAAAAjW/WRAAAED0lEQVR4AeybzWoUQRDHq3ZjvMSNGmVXPajgQRNBUfAoglcfwAeIN1/AqyevnvXiG3gUfAAvHhTjihAQ/MiHouD6mSBbVndaXVay7HQzO12T/zK9NZPpmqn+9f7YaZY0CC8QAIFtCUCQbdHgBAgQQRB8CkBgBAEIMgIOToEABMFnAARGEChRkBF3xSkQMEIAghiZKJRZDQEIUg133NUIAQhiZKJQZjUEIEg13HFXIwRsCmIELsq0TwCC2J9DjKBEAhCkRLi4tH0CEMT+HGIEJRKAICXCxaXtE4AgQ3OIQxAYJABBBmlgHwSGCECQISA4BIFBAhBkkAb2QWCIAAQZAoJDEBgkAEEGaZS7j6sbJABBDE7aqJJbhxbuzbbnZbYz/3JUP5wbjwAEGY+TmV7clzO+WKHDPuItiQAEScKXZfLHUNX3EBESCECQBHg5prLQiq+L6Y8o/hBvcQQgSBy3zLL+lSNMR/yR0JyPeEsiAEGS8OWYzDOuKhWl5SJaGgEIksYvu2wReu6K0ketpotoaQQgSBq/7LKZ5FEoatfezsljYR8hkgAEiQRnIq0/dc5EnRkXCUEynpzU0oTleuo1aIdfAILU+gMgR2s9vAkMDoJMAHKFt9A1yPldFd7f/K0hiPkp3G4A8kHPNGbbPy5qxBZJAIJEgjOQtupqZCYI4kBENggSCc5A2pqrUUSyFcTVl3uDILnPUGR9+ku6/wYhYhUE6xCKfEGQSHC5p7HwBpE81jqxDlEIsRsEiSVnI+9NKPNGiAgFCUCQgsAsdWfmZ6He4yEiFCQAQQoCy727rj1OhxrP9qfodtjfab+HhGGnBwiSzjCrK7DQz1DQ7t7b7iesQwKNyABBIsHlmyYPQ21b/1HI9DocYx0SQBQJEKQILQN9G9Rcd2UKUdtH4XcuatujDVtBAhCkILDcu28SeUE4CKKPXEuh5ichIhQgAEEKwLLQ9dv7JSdIX2s9QHRpSiO2BAKN/3LxB/ME9NvDSUJzcyttaf5dg7wyP7AKBgBBKoBe9i11/eEF+TXdbPdWuw8+r3dZ262y71vH60OQOs4qb61DRNgv1Os4xEmNCYJMivQE7yPE/htEJxeCJHJXholXQHp2BLgvXhAVBYIkzs5EBUmsFenjEmDZ77oKyRUX0eIJQJB4dtlmCrP/9Zz7vJBtkUYKgyBGJqpImb217k3t/5RY9rXap67qPrZIAhAkElzuacJ019XIxIsuosURgCBx3LLP6s1s3tEiv2i73OrMX9CILYJAXQSJGHrNU5aXN/RbxEmiT1p8reajLW14EKQ0tNVfuM8N/5hFJIsznRMHq6/IXgUQxN6cjV3x19WlF9r5vjZqyjTWIg5EwQZBCgKz1l1Y/GOW1i3asBUk8BsAAP//FMtPfAAAAAZJREFUAwDhyoopx0e2CAAAAABJRU5ErkJggg==', 'data:image/png;base64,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', 'data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAMgAAAA8CAYAAAAjW/WRAAAGFklEQVR4AeycW2wUVRjHvzNbbindKQgzbUFFKZSZbUGtJpUoMdEHLxFRTAgqEKPGB4wa4xMxvvhgjA9GI8YYTRAQDV4SjAk+aDQY4yWApHZnCygQCO3O0tqdLSEVOnP8ZkWyjKVKYC+n89/Mt+ecOTNzzv6++WV2ZtNqhBcIgMAFCUCQC6JBBwgQQRCcBSAwDgEIMg4cdIEABME5AALjECijIOOMii4QUIQABFEkUZhmdQhAkOpwx6iKEIAgiiQK06wOAQhSHe4YVRECagqiCFxMU30CEET9HOITlJEABCkjXBxafQIQRP0c4hOUkQAEKSNcHFp9AhAkkkM0QaCUAAQppYE6CEQIQJAIEDRBoJQABCmlgToIRAhAkAgQNEGglAAEKaVR3jqOriABCKJg0jDlyhGAIJVjjZEUJABBFEwaplw5AhCkcqwxkoIElBEkOddaoDfZTqNp9eim3a0bqX3c3qsb9u5iaVq5pGkPJo3UNt20Hms0rLVJM7VaN1IrG017ebLZvpP3u31Gs31r0rS69OZFnTPMRR0NLR2LdKPj2pkt7VfWG+1mcq49c9astgZqbZ3C+bwkPsXxm6z9epN1eLrR8SQfr0wLDlsuApd0ApRrUmMdVzutvUCSLEkixf0dJOQSbl9PgjqLJYnZgmimEHI1kXhXCvG+ILmNt/tEEu0QAe0koq+CgHYJEj9QoO0OSOvWfD9Dwv/d94OjdSLIijM0eCaRKOjDk0d00/Y5znCc4shznGg07T4uj3Ac5Hqay30cP7O43+tm6huOX3QjdUw37NPF8aVYSFLMS4jRt6ZDElLtpYwg+Vx6nZBisyTxIUPezif+ZzI88Ul+QZJ2CiKHy4Ok0Tbuf48F2UwkPyJBn/J2n3Pfl7z+aynpOy5/5PZeLn/l6OU4xHGMw+X4g2OY40+OgKOOYxqHzjGLj9XM5dUcrVy3uVzCcZMksZTHu43jOp7bXB53Egd38cz4nUhoCc1/hvBSioAygoRUQ0kKbvohz3VWednMyoLrrMi7mXu9nHN33nVSXC70+p2Huf/xQja9znMzq72s8yBvdx/33eW5zh2FnLOMy5u53cnlYg6LYz7HVRxNHFdwJDmmciQ815hUn5hWr50eaQwSo7Mn+f4cocl5QmoP8JwOk6STXJYuv0miraxFKMMqKeUjQtCjQtKWIBGsKN0Q9donoJQg1cH57Whf355TQ0OHvOG+AwMDA/v7AqndIynYzvO5hgRN59grpXhRI9nBUi1gIdewsG+wnNtZyA/yWWdTPuesHT7ee4D3waIQAQhyEclKzrZbk6a9Q0i5kaUIv3r9pGmjy1iEzkIu/dKQm+m5iMOpsWnMZwlB/ucJkGxKrRca9fBXp+W8ywkp5Vq+WnQN9R8I72l4FZaJSACC/EdWS64ab/KmU1iQrT7VtRdymS3cxjLBCUCQcRI81lWD7y3WnHS7c+Pshq4JRACCjJFM3Wifr5v2Eb7XwFVjDD5xWgVBxsq24N9PiMLfOkakpPCJFK4aY3G6xHUq7A5BIlnip1RP8499N0qiEdKCWwo5Z2tkEzRjRACClCRbb7Zu4Jvw14urJD3h9ffuKdbxFlsCEKQ09YHYWGwKehtXjiKJ2L9BkLOngN5kv8rVLo4eL5t6ikssIEAQhE+CRsNaQZKe5yoJTa4n+tgP6whlCVy2icdekIaWtjYpxD834hvy/Zldl40uDqQ8gdgLovmJTZzFeo6jnuu8zCUWEDhHINaCJA1rDZPo4q9Xo+TX3c91LCBwHoHYCtLQsrhNCHonpCE18aw30B3+AVXYRIDAOQKxFUT4o68QialSisFCNv33413CCwTOJ/BvQc7vn7AtQWJO+OH4qVVDg9G+NKwjQCBKIL6CSHKKMCRN1kSwrljHGwhECMRWkPzZfwLBV5LngrpgQ4QLmiBQJBBbQcJPH0qSd9OvDR/vHQzbCBCIEoi1IFEYaINAlEBFBYkOjjYI1DoBCFLrGcL8qkoAglQVPwavdQIQpNYzhPlVlQAEqSp+DF7rBCaKILXOGfNTlAAEUTRxmHZlCECQynDGKIoSgCCKJg7TrgyBvwAAAP//P5DiDgAAAAZJREFUAwAOEcmIsgKyDwAAAABJRU5ErkJggg==', NULL, NULL, NULL),
	(5, 'Good', 5, '2026-07-10 04:32:44.428887', 'StieInterviewer', 5, 5, 5, 5, 5, 5, 5, 'Yes', 5, 5, '', '', '2026-07-10', '', 'Full Time', '', '', '', '', 'Jr Java Developer', 'STIE', '', NULL, NULL, NULL, NULL, '', 'data:image/png;base64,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', 'data:image/png;base64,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', 'data:image/png;base64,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', 'Salman', 'StieInterviewer', 'Salman'),
	(6, 'rest', 2, '2026-07-10 06:25:15.223203', 'StieInterviewer', 6, 3, 4, 4, 3, 4, 4, 'Yes', 4, 4, '', '', '2026-07-10', '', 'Contract Basis', '', '', '', '', 'Jr Java Developer', 'STIE', '', NULL, NULL, NULL, NULL, '', 'data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAMgAAAA8CAYAAAAjW/WRAAAFGElEQVR4AeycTYgcRRTH3xtF1OjOrIftXQgxkoNMjxLBCB485GBQBD8O3nKJIIoeo6BERV0VvUTPnqKCJw9RQTCCkpw8xG92ZxRFRA/pWY2mBzESx355XdPZnZ1Mz2anq2ZS6X9T1VVd1f2q6vf6n6qpDlshHCAAArkEIJBcNKgAASIIBG8BCIwgAIGMgIMqEIBA8A6AwAgCDgUyolVUgYAnBCAQTxyFbk6HAAQyHe5o1RMCEIgnjkI3p0MAApkOd7TqCQE/BeIJXHTTfwIQiP8+xAgcEoBAHMKFaf8JQCD++xAjcEgAAnEIF6b9JwCBDPgQlyDQTwAC6aeBPAgMEIBABoDgEgT6CUAg/TSQB4EBAhDIABBcgkA/AQikn4bbPKx7SAAC8dBp6PLkCEAgk2ONljwkAIF46DR0eXIEIBDHrGcWGs9Wg1BMnG987Lg5mLdMAAKxDPQ8c4nctlomyZ5qcOMNq9fWMmuGakF4vxFjED69VorcuAQgkHHJXeBzzNzNbo2IuMJ02Uvk6ti+/UohOujKfBntQiCuvS7JtrQJEXpS066+wHtng8a9mrceqv9sScWxg4iPxu3ma4SjMAEIpDDCfAPVbTfPEvEuIko6K/Seps9ppITE+iyiS6v7iOXx1D5VkidMilNhAhBIYYQjDPzbfSqr/YWoecb8q870s5btrAb1TzS1E3pLq9czYwfiE62vsjySggQgkIIA8x6vLdSvJ+bHTD3zjybVky6x3tFEA++pzocPaqZwWFta0TEV4auFDfYbKHkeAnH0Aojwm2p6RuPhOFq+W1MTOlHzRSExSy0SOjQb1G8yFWOeavP1xbWllewf0wweyyEAgeSAKVKs26yv6Mt/l9r49X8+86im60Kn3XqZid7VwmsSqhwi2n255jcfdGmVCD9sHmQ+gqWVIWH1VLFqDcYo/TCoGA5oJJ1FHvk7+un3ND8YT7Xn9hHJFxp31YKVtwbrL+Q6XVqp0BYo3bXqm6UIhzUCEIg1lJmhROay3PHOyvKRLD8kOdpV+A/p8ui0EO3VWedz0hlhyI1Di2pBiF2roWTsFqqP7BosuzUWWsoYfJ2luclf7daS/pB/I7vh9urpq5fMi58V5CYqJBWV97tWueO7iCogkCk7Iz7RfIYqcqt245jGHfrif1CdC3+bmQ8P1ubqD8xsDa/T8nUhXVppgX4QxK6VcnAaIBDLeIX5HmOSqZeai9GnWL9b6PbsbmF529zJtFVnov1S4cPcpZO6HSyrMQhFl2XZB0HBrpUB5u4EgVhnm/0GEbp2s6Y7UWtf3L7qCn3uTmZa1F/532l+eMCu1XAulkshEMtA1dxxjWn4IT1tPn75n84mn56Kms/H7dbOOGryutjW6zRi12rzaMd4AgIZA9qoR1hoOav/JkuRTJ6AtRYhEGsoe4aEqdHL0S2Ew3sCEIj3LsQAXBKAQOzT1Y/b9o3C4nQIQCC2uTP90TPJDQrDdEeqd4mzlwQgEMtu60TNRTX5LZFsqf7JH2oewWMC5wvE48FcLF0XTt43fRG6A7OIIeHtCQJx4LpO9P0LavYzM4ucJHztVhi+BgjEkeeE5dx/JnTUAsxOggAE4ohyJ2p9FKdfvPHXRRwRnoxZCGQynNGKpwQmKhBPGaHbJSYAgZTY+Rj6xgQgkI0Z4Y4SE4BASux8DH1jAhDIxoxwR4kJXCoCKbELMXSXBCAQl3Rh23sCEIj3LsQAXBKAQFzShW3vCZwFAAD//+gasrAAAAAGSURBVAMAjIATiHJUM+0AAAAASUVORK5CYII=', 'data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAMgAAAA8CAYAAAAjW/WRAAAD4ElEQVR4Aezau2sUURQG8HOGGCuza9BsYqGCSsyk0NpCbQURsVFQLESwFMRKa7WzsBDEKoiCCIJ/gPgqxEa0yCaGlEHd+EpWUNRkj+dORhwms6tsJtnMPd8yd+6dGeZxf3c+MtnZgPCJBMqV8FCpEk5qES0T0UrMzAsgIHoLlPqGXwnRA21u0/KEAjmmNSYIkPmAlPrD88SyK74XLszWqvtn3429jJdRGRcwHxAW2efuAWa6quG44tooEPgjYDogPRuHdgjxQYfR6KJLrkaBQFJgGQOSPM3qbAdBcNJdmYiM1Keqn10bBQJJAdMB0WCcdRgalBFXo0AgLWA2IOXK8E1iWidMP2bejz5Kw2AZAk7AZEDKfTuPCMlpB0ANPhfVmEEgQ8BcQMoDQ1uEgxuxxcX69Oj1uI0KAosEihmQRd34/xUi9JiINhDzff1a97K2MUGgqYCpgPQMDB4n4a1C9LMR/DrTVAUbIBALmAoIE4+7fgfEk1/fTnx0bRQItBIIWm30dZt+vfvd176hX/kKmAxIvoQ4ms8CNgPC1NtsULEeAkkBUwGRBg0udJ4rCzXmEGgtYCogHNAbx8EiX1yNAoF/CZgKCM3xdgcipH9BwrDbtVEg0ErAVEBmP4zdFaIqsXSVPtGtVjDYBgEnYCogrsNaFn5mwnSYVvaDsxVQwFxA6rXqNSL+Rg3qXr8p3Ez4QKCFgLmAOAsheUhMND9He90yCgSaCZgMCLM8cyDMdMrVKBBoJmAyIPo+pBaD7IlrVBDIFDAZkJ7u8r1YY43W+rCl80JPuPjlEjAZkKmp5+7HipOKGvT2h6HWmCCQKWAyIE4ieh+ijXkiBEQdMGULmA2IPldVHYn+P4KAOAiUTAGzARGRKCD6TdaBTBmshIAKmA0IsejTFZE+au1WB0zNBIyvNxuQem38DukbdX3UWos36oRPEwGzAXEe0Rt1beCNuiJgyhQwHZC/b9QFPznJvD2w0nRARPhpdAsIIyARBGZpAdMBqdeqL0ToBBMfTcNgefkFinAG0wFxA1Sfrt6emR597dooEEgLmA9IGgTLEEgKICBJDbQhkBJAQFIgWIRAUgABSWqg7YtAbv1AQHKjxIF8FEBAfBxV9Ck3AQQkN0ocyEcBBMTHUUWfchNAQHKjxIF8FFgcEB97iT5BoE0BBKRNOOxmQwABsTHO6GWbAghIm3DYzYYAAmJjnNHLNgVWNCBtXiN2g0DHBBCQjtHjxEUQQECKMEq4xo4JICAdo8eJiyCAgBRhlHCNHRPwJSAdA8SJ/RZAQPweX/RuiQIIyBIBsbvfAgiI3+OL3i1R4DcAAAD//y+x4P0AAAAGSURBVAMAX8GgeTK//ZwAAAAASUVORK5CYII=', 'data:image/png;base64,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', 'Salman', 'StieInterviewer', 'Salman'),
	(7, 'rapid', 5, '2026-07-10 06:40:27.853265', 'StieInterviewer', 7, 4, 5, 4, 5, 4, 5, 'Yes', 4, 5, '', '', '2026-07-10', '', 'Contract Basis', '', '', '', '', 'Jr Java Developer', 'STIE', '', NULL, NULL, NULL, NULL, '', 'data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAMgAAAA8CAYAAAAjW/WRAAAFQklEQVR4Aeydv48bVRDHZ9ZOBEk4QxJhX4gESBBkX0BBShAdIlDQ8QcgSJdUFCCdREEoEAUFEpRJQwE0lHQ0LkCiSUBKgX0ooghC3J3vIuQLiB/H3Q4zz+vc5X5Ydhx73p6/1pudfevd92Y/s1+9fd7zOSG8QAAEdiUAgeyKBm+AABEEgqsABHoQgEB6wMFbIACB4BoAgR4ERiiQHr3iLRDICQEIJCeJQpg+BCAQH+7oNScEIJCcJAph+hCAQHy4o9ecEMinQHICF2HmnwAEkv8c4gxGSAACGSFcNJ1/AhBI/nOIMxghAQhkhHDRdP4JQCBbcuhZnZqeebdUrkmpMvO1Zxzoe4MABLLBwn2NUzmbBfFs5uGcCUAgzgm4o3uh46GeymrwWLgTgEDcU9AJ4MiRE48Q05NWY6JvzMP8CUAg/jkIEawVi+fCii4kE4quojgTgEDGl4DePTHdFkjvHfHuOAlAIOOkvUtfU5XaeyR0goj/pM7rWsdh6U0AAvHOgPUvnbkHicxbFRYPAQgkglww0T4Lg5m+Mw+Lh0ASTygTHUnNzl6IFszD4iEAgfjnQgcQCgLRechDWTinMt+nw26jIgCBjIpsn+0ertRMHAXd/WdJ6JB6K3/bAuZPAAJxzsE602sWgt5e/cdC+22dRT41D/MnAIE454DTzu2V3mf9pqHYaEJSSJu6jhIBAQjEOQkp0RMWQpLS++qDQA7yIQhEYcRQIBDHLJTKTz2uI8eMhtDmAv2uPsxF5ud/+EvX4ygTHgUE4noBFF8K3TPV16lzq6VzEYweAUocCwjENw8dgaRSl5SqFopO0OfMw+IgAIG45kFetu5TFYg+RQ/zD73lwghiUCIxCMQpEVPl6vPa9VFiuv7HzZ+u63oQCD7BUhIRFQjEKRk6UnRur4jqGoJWO3OQSfoES887+gKBuKWIOwJJub75aTo+wXJLyI4dQyA7YhntxnL5mYPaw4tqxKv76pufpts2WDwEIBCHXPzLa7OhW6Yb7fa1tghNZ/WbwWMRDQEIxCEVqdDh0K3QknmdgPxjnoi/JLyiIgCBOKSDhX7Muu1+tfYxq4us/2IeNjSBe9YABHLPUA7RkFAQSJH4BuEVFQEIJI50PGphFFMIxDjEZBCIQzaEyf5A0Xo+deBo1Sbo92tleXm52f2vJlpFiYEABOKchUIi4fZKw8DtlUKIrUAgzhlJksKrWQj3ZR4uIgLbBRJRcHs4lDDnYJLjInIgO098Dz0DEZODQDyykfD3xERCfEzdm1kIz5UqNSnZ74NsNttmZtvwuyEZqvE5CGR8rG/3dGuh8YFWPlIbqLCkTw90AHYemgAEMjTCu2tgZbE5u9Jq6jND+iq0wPSrbmPbdoct6j7MF0mHGmE+lo0w9hfA4bAhFslUZeZM6eHaBW3zcqlcvap+Te2dIdrcc4dCIN4ptdutEAPv+kWpHUacsw9WqvZPHsKRfSyS0vTJ0yqG8yqAS2pX1FZZ5IoK75Ief56ITxORfSdeHUqXwFgF0u0UfoOAXfxhxFhsvLKxdfuaji6zaqwX9Tm9qEmEL+pFvn3OYnOV7bZOaXpVj7usLV9QO6NWEKIGM33OxG9xIi/sT+kBjeVDfQ8lIwCBZCDy4tpLc59prAPPX/SYJSb6gonf7orhVqt5sr3YfKPdanzSXpj7Fg8qldKWAoFsAZKHqo4ksys6fxnQyu1W8/V2q/ExxNB/liGQ/llhzwkkAIFMYNJxyv0T2CsC6f+MsScIDEAAAhkAFnadPAIQyOTlHGc8AAEIZABY2HXyCPwPAAD//+OtM/cAAAAGSURBVAMAVnFFiGNaiSUAAAAASUVORK5CYII=', 'data:image/png;base64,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', 'data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAMgAAAA8CAYAAAAjW/WRAAAFDElEQVR4AeycT2gcVRzHf79drQeTzLbK7kajEWljdzYRbfWiR8EqIooeLILtrfWm9GS0CKJVb6JIoV7EPyAK/jmJIogHvVjFS3daNdjEEprdUNhJcyhtdn79vWHSJpvdbQIzm76Zb3i//b15b/c3733efPm9mU2SI/yAAAh0JQCBdEWDDhAggkBwFYBADwIQSA846AIBCATXAAj0IJCgQHqcFV0gYAkBCMSShcIwN4cABLI53HFWSwhAIJYsFIa5OQQgkM3hjrNaQsBOgVgCF8O0nwAEYv8aYgYJEoBAEoSL0PYTgEDsX0PMIEECEEiCcBHafgIQSNsa4hAEVhKAQFbSQB0E2ghAIBGQoZHKDqfsegPFiYNRExwI4O9Blq8BvsRvkVAlz61XltvgQQAZ5Mo1wBNRtRB5OBBABjHXwLbbxu8gkoqpM8tvxidgCGkhAWQQXbSllhxSFxYRng0reAEBJZB5gZjswSQvKwsUEFhDIPMCWZE9jq+hg4bME8i0QLaOjN+7Inv8lPmrAQDWEMi0QFoX5WhEZEof8c5EdQsdhpwUgcwKZGup+qQ+sXo4BJsL9oYeLyDQRiCzAmmRvBOxmPTPnvozqsOBwCoCmRRIoVR9k4mqSuJ3v+69qx4FBDoSyJxAnOHKLiE5HNGYjDwcCHQkkDmBUEDh1kozyIeaPX7uSAWNVwlkvJYpgThF90UifpSIZm8MCNlDQaD0JpAZgTjDE7spR+8bHCIyOT/vLZr6sjHzzaYuRCXjYSBgCGRCIIXizmcoCH7R7zq26KSnFxonP1O/uojcbxqYacx4GAgYAqkXiFNyjwjnviaSAWL+i+TSI2bi7aaZ41fTpjfw+JUTAwIWEkitQArDlVGn7P6gs3xVTYsc9udqu/zGv//pQdfCwhe6dqIjVgI2BEulQMyWSgL+Q7dUe3QRZiSgx/36ySNaRwGBDRGwXiCDt++8RbdRxwaL4w+ZmWs92lLRrbql+qbFFx9cmPdMJjHdXY1xk96VTZY7rBdIfim/TxfwQC4ffFwou2e0Hm2p6DXdUj27ODc1r23XLrhJvzajDL7DeoHoNuq+cN0CGhOhEa0vivBjft17W+vrL+YGXt+tN+vT6tZXtm+/aVvZrRaKlaeHiu7r+i3933rfM6NZ7PQA/jvK+hhe5++yXiDNRm2/3lh/ysSHWOjz4IZg90Kj9uOGuQuFQmORPUMl9zu9yI+121C58olTdj2nVD3ulNxp5/yWCy2hE8L8rW7R3qAgN0bCdxLRXXleOmriDEZbP21D6R+B2M5kvUAMCSOSZr32XrPhvXB+9tQ/pm2jZmLoZ04TcY6JniKiA+3GwvtIqKKPjB/QvlG1gJjM+b5nkg/0+Asi/lLtf7UwTo6D/YQfawmkQiBx0ffr3t0qgjAbqRAOdjLWLKWieE6fjO3Q9+f9Oe8e9U80695Lfr32vF8/sdev10ZZOIyjGW35niiuYSJOHwlAIG2wTSZpajbyG95HncxkKRXFV/pkbKrto6sOm7r1M3E0o51b1YEDqwhAIFYtFwbbbwIQSL+J43xWEVgrEKuGj8GCQLIEIJBk+SK65QQgEMsXEMNPlgAEkixfRLecAARi+QJi+MkS6KtAkp0KooNA/AQgkPiZImKKCEAgKVpMTCV+AhBI/EwRMUUEIJAULSamEj+BtAgkfjKICAJKAAJRCCgg0I0ABNKNDNpBQAlAIAoBBQS6EbgMAAD///vjlm0AAAAGSURBVAMA/+U9iE7FPHgAAAAASUVORK5CYII=', 'Salman', 'StieInterviewer', 'Salman'),
	(8, 'Good', 5, '2026-07-10 09:55:52.172120', 'StieInterviewer', 9, 4, 5, 5, 4, 4, 4, 'Yes', 5, 5, 'Good', '', '2026-07-24', '', 'Full Time', '', '', 'Good', '', 'Jr Java Developer', 'STIE', '', NULL, NULL, NULL, NULL, 'Good', 'data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAMgAAAA8CAYAAAAjW/WRAAAIZUlEQVR4Aeyce4wbxR3Hf7+NA7QJXidXn+1AU4lWSW4vJVeSPkSjVqVVQKVCQW2pWiWlUB5CICRAPKTwJoSHeEVI/BGU8AovId5vRbyEIEgkJJDs+gJBgICc1yTB6wOhJOcdvmNfhO+Se9jnXXvvftb8PDM7u7Mzn5mvZ2d2vQbJRwgIgSEJiECGRCMJQoBIBCK9QAgMQ0AEMgwcSRICIhDpA0JgGAIBCmSYs0qSEIgIARFIRBpKitkcAiKQ5nCXs0aEgAgkIg0lxWwOARFIc7jLWSNCIJoCiQhcKWb0CYhAot+GUoMACYhAAoQrWUefgAgk+m0oNQiQgAgkQLiSdfQJiEAGtaFEhUA1ARFINQ0JC4FBBEQgg4BIVAhUExCBVNOQsBAYREAEMgiIRIVANQERSDWNYMOSewQJiEAi2GhS5PAIiEDCYy1niiCBlhdIPG1daaYsZaY7X4ogXylyxAm0vECY+IwKY2VVfPkWAuERaGmBmKmO1aTUT/tx5Pp98Q4gIBuCItCSAmlrm3UELqueJOLTianyUaQqAfkWAuERaDmBmGnrlL5YbBMQLIbtJFIb4BOEkiH5CIGQCbSUQBIpayXGiUfBIAl7KtbX14WB41mEiRVPJ8s6RIfFhEBYBFpCIPFUx+/MdmsjrqHOL1dc0cWe65y8a9eHXxZz3ddi2/sQyhRzNz+DsDghEBqBpgvEzFgrmHg9LqGOwejxnq/8Y728c0s1AcX+UzrOihbKKKJJhGgT/FRNFYiZmbuAfLpYtwFE8jaEMb83371ex6sNo8jViFdGkV2qfMmFuDghEDiBpgnk8BmzfkIlfy1qGIOtKbj27+EP6RQTVrV0Mi+Kt3cer0NiQiBoAk0TiOHHHsBl1WxU8DXPdf4Pf1hXzDnXYIcVMGJWq8oC0xExIRAggaYIBEu5d5GiE1CvTyaXSkvgj8pBSMuI6WXsPNMoxVbBFycEAiUQukDMdMclEMc5ula+4qU7d27bocOjNYweZ2PfIuxkM2W9Y8785TSExUWQQBSKHKpAMHL8kxTfpMEoRUt78/ZbOlyLFXqyn+Hm4Z39x/yW9vRtw/2T0/vj4gmBhhIITSDxdOevSdEDuvSK1BXFvKMn6Dpas3lu9nKD/KOZ6HkiTuL+yWqI5LlpqY65JB8h0EACoQhET6jZV1och6Lsa4pudjn8Mbmv3e4tBdf5G0aTM2BfQSQn+sRb4u3WlWPKWA4WAlUEQhFIrStWVeUbMYjRZLWazHOwY3nSzkzXYG6yKZ609CIANosTAvUTCFwgmHfUtWJVS5WKXzi7Pdc5WynWotiMY7vYoBe1UMzMnPmIi5tYBBpW20AFYo5xxarWWhbz9ssQyq9wubV/ftNFvrHBTHU8ZGZmL6g1P9lfCAQmEIwct9APK1ZLeutYsaq3eYqus3TSJGOmIr6jkgf/m/xJ71aEMleEUoEi36MgEIhAEu0d/yVFF1XOr9YV886DlXB437t3bP286NoXHCgUX4QSXjNE/kwNF4gWh2K+T5PBTb3rPDe7SIebZSKUZpEfH+dtqEAGi6OQy7bMkutwQkmkrM8woV+eSHf+aXw0q9SiUQQOFEidObeyOKqrNFAo9LROU0Qz4S9TSr0KoXwTT1lPw86fnrY6sV3cBCbQEIFERRzV7VwRirPYO3zvYYrViYrpNqS/D5vCRCfBVpYUbYVgPjZTHatg/9I3PJEubgIRGLNAoiiOAe27ffueYi77QjHnXOS5Tpee1DPTaRDIWlgP9j2KiM8k5keMUuwrrM4piGa/bY+nrfPa2uYdQfIZlwTGJJDIi+MgTapHlkLOubeApWLYDDL8BRDHZdj1Pdhg93OI6M6+2L4vMI/ZUf6H5OA9JB5pAnULZDyK42At6fV0b/Ry9k1ezpmPEYbhs/YPo9hUpWgp5i+OPg5+hny9hGxtbqZQkklrajxp/WJa0lqI0e4feoTDiLccthr2vH45RjxlfYlwCaaFr4svNgSBugRiZqzrVdVSbmGUq1VDlCGSm133g29xf2ctLs069WUZBFKe8BPTvLJQGvwu4SlJK51IWl3o/Cck0tb/dOdGR18J/1F0+jcghm0Ie3sN6mWDPvINepMUPcaK9F8DlgGy/kvAX1G+YzDqzUC8rrbHcRPK1Qwprh9b73/RAki9OhHFgXoPcPqyDHfvF2uhoFPqZ8GIlDoeHXb/XEWhE38eT1u3YuRdHD/Smj4gA0QSmY6fJdJz/phId56qn0jGsWtgr0AEPfBVzKAeZdAmdP4XMXLdg0NuQEfXr0k6BZ3+D6RoFrbFYd/BPoGtJ+YnSPFdSjGW2/ksg/gk/LD9RpfTc9snYyS8EfuJG4aAMUzaAUl6FYcrj61PRuIaAP4zfHH9BLRQlMGP90cHekxH4tf8QqQ/yftoF37xVdn0m+thyudPlTJex1LzvVgk0P+/Pw0ZHAcRpOETE38LfwtsHTr5/ej4N2PbhYr4P8x8XMkwLN5zyDS0yY9hR8GO9XL23728fW4xb+OGrX331679bDFnv6vLSfR6H/ISNwKBmgRi1PiihRHOPS6Tiz32cnTO8jzlB/9H+o2Qf2GmazGyfHDwiiuPid6C6cdyVhDxWdh3kV/yZ3ttdGjBtad6rnM0bBE6+ano+JcWXPv2oms/XMjZr33TszVbKGwukHwaSmDUAsGvXeCPrTe0Zi2V2cZ9nuu8Usg5V3ludp7nOuzl+k2Hy5ZNYNVsIWwJ0pd5rn23l8+u693Z/SE5zt6Wqs4EKsyoBGKG/Nh6HfzlECEQCIERBRLPdF6O6939L1oI9bH1QGosmQqBGgiMKBDyVXslP7UBy5r6+rgSlW8hMAEIjCwQg16ocBhidaaSKN9CYFwS+B4AAP///kOdOgAAAAZJREFUAwAj8whW+bbY/gAAAABJRU5ErkJggg==', 'data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAMgAAAA8CAYAAAAjW/WRAAAD7klEQVR4AeycS24TQRBAqwZv+CgEUAicAGEkBByAI3CBsIILAPfgCuxYcBJWwIoglkhBgmRDIgECkm7aPYM1cWI70XS1p/GLxvPxeKrsV37qj2NXwh8EIDCVAIJMRcMJCIggCO8CCMwggCAz4HAKAgjCewACMwgYCjIj6xKfWrk2fL5ydbixxAiKeukIkrFcq9dv3lcvz1T9k4xpSdWBAIJ0gHfqS53cq6/Rt/WWdd8JIEjOCqnWgnhBkJzcO+RCkA7wTnup83UL4itakNOyW9TjyxRkUbQ65F1bG15QkVshhNv78p4WJIAoYUGQTFX6M/B190r8SI6DTGlJ05EAgnQEeOLLGaCfGFWfHogguarBAD0X6aR5ECQpzunBGKBPZ9PnMwgyUR2LQwboFlTzxESQDJwZoGeAbJQCQYzAHgrrqmYGi88/DnEp4ABBchRJmylePkHPQTtpDgRJivP4YAzQj+dSwr0IYlyl1gDdh0/Q3xinI3xiAgiSGOhkuF+VPGju+xG2LtxYCiKAIMbFqtR9jilUPsYtq6IIIIhxuZxU52IKJ9txy6ooAghiXC51WgtS+VEXyzgb4VMTQJDURCfieXFREBX9PnEq4SGhrAggiBXZJm4QIwrivdCCNExK2iCIcbVU5PwohRe6WCMOpd0QxLhiTn1sQVSUFsSYtUV4BLGg2ooZxIiChLsQJEAobUEQ44p5kSiIii9zkG7Mp+/hEcS4QkGMKIiXihbEmLVFeASxoNqK+a+L5T2D9BaWYnYRxLhUoYsVZ7EqZrGMSduERxAbrq2o9SyWo4vVYlLOLoIY18pr/a8mZzyD9EnUJRwjiHGV1NWzWG7AGMQYtUl4BDHB2gqqjSA6YBarhaWUXQSxr1Sc5h3IAYLYs06eAUGSIz0SMM5i7cs+ghxB0/87EMS8RvUs1sXqCp+km7MeJ0i2gyDJUB4bSEX0rIj4ra3XP8OWpTACCGJYsPX123H8EVLQvQoQSlwQxLBqoU8Vxx+hAUEQQ86WoRHEkO5AfzctCN8FMcRsGhpBDPHuN79oot4PDNMQ2pDAUUEMky1b6Mq7O6PX7FUvjbbcyiOAIIY102r8Y3GfDNMQ2pAAghjCHYfmF03GKErbQZAcFVO5nCMNOdITQJD0TMcRvZMb9YGu11vWpRHIKkhpcLo+X8YgXQku/noEyVEDvo+eg7JJDgQxwVoHDV2sp3GPMUjEUOIKQYyqtro2vKtSbUj8YwwSMRS4QhCjon3b2XznvTwM4V+Ic4/ClqVAAv+LIL1Ev7e9+XL36+bj3Z0Pr3r5BHlScwkgyFxEPGCZCSDIMlef1z6XAILMRcQDlpnAXwAAAP//fjWCLQAAAAZJREFUAwD90qN54JBi+AAAAABJRU5ErkJggg==', 'data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAMgAAAA8CAYAAAAjW/WRAAAGSElEQVR4AeydXYwTVRTHz5k28iC0ZWV3u7ugxhhDZwE/0AQxGB4ID2qIMfpgFN4gRnj0K/HJRxN9Ah+IxhfxxWiCGl8k0URF5cFogJ0SAkYMH9tdw7aFBARmDufeLtDd7XbbhUJn7n9yz9x7O3dmen9n/zlzZtquR1hAAARmJQCBzIoGG0CACALBXwEINCEAgTSBg00gAIHgbwAEmhDooECanPUObsoN+o9m+/2JzMDw/mzeDxb1D2+9g28Hp+5yAs4JREL+VH2S44jWklDBI3lL+ygg0JCAcwIhloiITfmSdBGiu7VCAYGGBJwSSE9/YY1GjcdIpFoZHXlJdXJSpTKwMO/7DengRecJOCWQiLx3jceF6IypVSg/mzoV0dOmhoHAdALxFMj0WbTYFxIbKby0vGN3Ef7J1iwQiAWB1XQCzggkky88q5N/QK1YPl3cqzWFHtUEQgyBGCCwGQScEQgLvVKbvXxeq4nOjwYBkZzS/hDyEKWAMoOAEwJZNPjQEiJ+mXRhj/ZoVV9sFEEeUo8E7WsEnBBIKkzZ6KHJ+TflM8UT1yZva+QhFgNWjQk4IRAVxqtm+sx0/fLK9I1Nz0PMazAQuEYg8QLJmGcfxI/rhEuV0eALracU5CFTcKAzjUDiBeIJ2eghDaJHHQvkIXUw0LxBIOkCYWG2+YcXzkjOb1BAHnKDBVpTCCRaIJm+gokeOSbaXx4P/pwy87oO8pA6GGhOIZBogWhSbgRCIk2ih+Koz0N68v6wvtSJgmPGkEBiBZIbKOjTcd6oDwLDu+YQiPUb0wFTh5FsMTUMBAyBRAok21fYIMJ7zQRF6Pj4eHDetJsZR3zBbmd+wdZYgYASSJxAMnl/BzHvI6HFTHKQKfUMtbAwR+9PDlswWaMCAUqUQHJ9hV0stNP6lemDcqn4cGXs8HHbn2M1UTpySIf8p7Ys27fSfKhRmyiuE0iEQHqGVi3N9vv79Jbu9ppDZas+FHyz1m59rU/cfzWjhcK1po6P4Z12ikDsBWLyjfDyld8U0Aa1Y15E6yql4ifabrswy36zE3v0lKlhIBBrgVzPN5iWMtF3UerKkxPjwS/zdasXso0gel8YEWS+EBO2X2wFkuv3d9blGx+WS8Fz504fNTnEvF2k4jIR5BIRr1o0tPwewuI8gdgJJDuwcrXmGyc1X9hR857NN96otW96rYcVG0XSV1KIIjeNM/4HiJVAMvnh1ymMflfsQ2rVm8k3dP9ZSu0yK5IIeYgh5LjFQiCZXv/BTL//NYt8RCxp9dmBKB09oZdE88439BgNi0wm6uIxIkhDQm692PUC0aixXe8qHdYkfJO6ZlxEtlRKwZpzp44c1f4tL97FBfYSS/MbjSDrjRhv+TlwwPgQ6EqBLB70780u8bdprvGPRo1dinOBCmRPSOkV1bHiZ9rvWCmX/yoTk/nkr5fLj6pIOnYqHDgGBLpGIJmlfo8KYrdaMQrpBKV4t/K7T+2iCG3Wu1Sbz5cOjmm/40Wjh7mbpXd7PVxmdZx2d5+gawTCl9l8SHCb4lquVhGSb4npK5LUcHUsmP5LJDqkcyWiWqKuUQsRpHOYKQ6H7hqBVEoj+vSbtwrRGs0xctVSsKkyGrxYGTv09+0GmUrJZAQhRJDbDb/Lztc1AjFcjEhUGPZ7GaZ/p2zidPCvnvu4RrDFuV7/EW2jOEqgqwTSVT5g+sO8H0mR/U67acPcIwCBzOJzjuiS3SRkciPbxMo9AhDILD6PhN6rbRJ8JqsGIk7rW/ZeIZBZUFbHg2O66TARZ3P5FesJi5MEIJAmbhem781mkWijqWHuEYBAmvk8YisQEoJAmnFK8DYIpIlzq2MjKhC5QEyrewZXLGsyFJsSSgACae5YEeYfzZAwjF4zNcwtAjMF4tb855wtC5XJLCz2H/CYJswdAhDIHL5OpdNv2yHC9/f2+gttGytnCEAgc7j67KmDJ3XID2r8P9PzhMUpAhBIC+4WIvszpsy0jrA4RQACacHd1VKwk4i3pS5favvH6AhLrAncVoHEmVSlNPLx2bPHqnGeA957+wQgkPaZYQ+HCEAgDjkbU22fAATSPjPs4RABCMQhZ2Oq7RNIikDanzn2AIEWCEAgLUDCEHcJQCDu+h4zb4EABNICJAxxl8BVAAAA//98mNk2AAAABklEQVQDADwcjohfwMi0AAAAAElFTkSuQmCC', 'Salman', 'StieInterviewer', 'Salman'),
	(9, 'Not Perfect', 4, '2026-07-13 05:32:47.865290', 'StieInterviewer', 10, 1, 2, 1, 4, 1, 1, 'No', 2, 1, '', '', '2026-07-14', '', 'Full Time', '', '', '', '', 'Jr Java Developer', 'STIE', '', NULL, NULL, NULL, NULL, '', 'data:image/png;base64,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', 'data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAMgAAAA8CAYAAAAjW/WRAAAFDUlEQVR4AeydTYgcRRTH3+v9SBCd2UyyM5sVESXI9i4iZhFU1IuIB8WDCKIBT4rgRcWbCq6IuasXQc+CB89+Xrx4iEjAkN4cQr5DdoawyQybLCQ7/fKqe+aSbPf29HbPTHX/m6p+PVNVr6p/b/5bU70z0w5hAwEQiCQAgUSiQQEIEEEgeBWAQAwBCCQGDopAAALBawAEYgjkKJCYXlEEApYQgEAsCRSGORoCEMhouKNXSwhAIEMI1P1zTy5WG4tSbbjnhtAdusiQAASSIcwoVw7fPByWObOhxd4WAnYKxBa6GKf1BCCQIYTQYd4XdCM0HVjsrCEAgQwhVCL8eNANix9Y7KwhAIEMI1Q+v2i6YaJbxiLbQwACyTlWD9QXntEuHtVMQrRhLLI9BCCQu2KV9cMJdt7u+1SB/Nw/hrWDAASSc5xUFG/1u2Ahr38MawcBCCTHOOk/Bt9U9/s139BMDgRiMFiVIZAcwyXEwdsrIZoy3XT3YAYxHGzKjk2DtWmstcahp/Wq1WtmzGqnmWSzc8lbN4+R7SEAgeQUq65MfmJc6+zRDC1vGotsFwEIJId4VevuS8TOG8a1An7fWL3Gezaw2FlFQONn1XitGCwzrZBuIrQijn9JD5EsJQCBZBy4ypz7gRA/q25Pd1rel2qRLCYAgWQYvFrtUIWFw9mD6IsMXcPViAhAIBmC35qaMuKYJaFfO03vpwxd7+AKxXkRgEAyIls96B5m4o+NO3HICIWw2U8AAskohuxTsN5gom87a96xjNzCzYgJQCAZBMB8pEQX5q+qq3XZM4HZQ0EUJUEgmUSSA1EI0Ur7wolrmbiEk7EgAIHsMgyVhvu5uljQfEwX5t+pLVYq+dlAILt4Aeyfe+wpJv7KuNCF+faXdZlrppyYHgksdlYRgEB2Ea6uOB+a5kx0rnPF+80cIxeLAASSMp7VgwvLQs4R03yL6RVjt80i4Sd4hfBZrG0BjfeTEEja+Ah/aprqwvybjTUP3xQ0MAqYIZAUQa3Ul14m4de16aZPk0fVIqUgYEMTCCRFlJikN3vI0Y3m/60ULtDEEgIQyICBqtQXjxDTC9rsYqe5itlDQRQ5QSADRpeZPguaCBlx+MFx3A6XeePojH0ZBDJAiGYa7kda3dUZ5Hi75X2vx0gFJwCBJAzw/PzyfULhlSti/jphM1QbDYHMeoVAEqK80d00C/NZIv6jfeXkL5Rw6/p7L/eq1qq4gU4PhT0GAkkQqwMHFpa1WrD2YO6atYc+TJY21o57Qo55a6YN+OFqcKcpc7epuOziTlRKaxySMw6DGPcxbE2Gv6/LROevr536e9Dx+jz154BtHhqwPqrnRAACSQBWhMxPiJKIvJug+j1VzCzSbnq8Uybi9yjY2Ek209w9C7n4mm/AL7sdBLIDy5m5pXe0yoOa/223Vv9Sm1vq8vQ/uTmH41QE7hVIKjfFbeST9P+q/5D3WSadaaJnotXgt4DzHmeZ/EMgMdHeN7v4PAs9p1Wutpsnf1SLVDICEEhMwLsT3F9zmNlDYqqiqKAEIJCIwM7Ul55gEbP+IJIJzB4RnIr+NAQSEWGW2/O9ovV268SZ3jFMyQgMVSA2sb3t7P0vHK/8Hlrsy0gAAomIuvmeR3i1CFeGIhCV4mkIpBRhxkmmJQCBpCWHdqUgAIGUIsw4ybQEiiKQtOePdiAQSwACicWDwrITgEDK/grA+ccSgEBi8aCw7ATuAAAA///MfCh8AAAABklEQVQDAGQSQYgXhQlyAAAAAElFTkSuQmCC', 'data:image/png;base64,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', 'Salman', 'StieInterviewer', 'Salman'),
	(10, 'Good', 3, '2026-07-14 06:39:36.211453', 'skh-inv', 11, 4, 3, 4, 5, 4, 4, 'KIV', 3, 5, '', '', '2026-07-14', '', 'Contract Basis', '', '', '', '', 'Jr Backend developer', 'SKH', '', NULL, NULL, NULL, NULL, '', 'data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAMgAAAA8CAYAAAAjW/WRAAAJXElEQVR4AexcfWwcRxV/b++StKW5vZTUd/lSmyht6jtTBEqrqgKhQFT+sBASEhVFbVWEolYirSpEEaXtPxTEhwhFJXxZCGiDgCAqhBQqRGhaiYqqgkIC9l3iRlUaEvtsx47vLkXgevfxm12fY+yzfefd+9jzW83bmZ2defPmN/vzm5nds0V6KAKKwKIIKEEWhUZvKAJEShB9ChSBJRBQgiwBjt5SBJQg+gwoAksg0ECCLNGq3lIEIoKAEiQiA6VmtgYBJUhrcNdWI4KAEiQiA6VmtgYBJUhrcNdWI4JANAkSEXDVzOgjoASJ/hhqDxqIgBKkgeCq6ugjoASJ/hhqDxqIgBKkgeCq6ugjoASZN4Z6qQjMRUAJMhcNTSsC8xBQgswDJOqXya7sM8n0TddHvR/tYr8SpF1GIgQ77FTmDWG5V8Q6GoI6VQEElCAAoROCnc4+h35shyDwTntL5kNIaAiIgBIkIIB1VG9c0UxmLYl8wGtA6HUiIXLoO961ngIhoAQJBF97VLbH6bOw5J2QY8z8PcSGI6e8uEEns9ZJbO2+oUHq20atEqRthmKFhhjvQR5BCOuPAyLy7xlNozNx6JG/1qF72aEjoStvM4VKkDYbkHrNmfEe16LesVIh/zxiL4AsV3iJkE92V/b3RIy1DqZxLq+lDj+UIFEe4Hnew3SFid5vYot4t4nDlES6u5dYPmzmb0QMj0V56vDD6vD+dXT3LnsPmvUeLrPnRUSoFGbnN27ctZ6Fn/Z18glDEpCx49+3KEH8EY/e2fceXzSGYzp1wMRGYuT+08SQJCS0MGXFDDl2QOELIMYzZDwI0Rnq8EMJEtEBhvf4CUxfLyRDc9ceMcd9E/kmXGdOYUgynbmPme4jommH6SFsKb+nnT2IncruW7/5xo2wN3BQggSGsDUKQIyEaZmJf2riily4cKqM9Bjkyqs2dm9CHCjYXe/agema8R7ghDx0qZDLEfPfjVIs09vOgyRTGbz/kT7LiX/F2BhUlCBBEWxNffxBJ+9NeSxm/aCKCd6DG7Mk8BqB2THkWI82DhdH899HbIgCD0LERIH1U4hHIp3ZL0T7jUrLpUMmDipKkKAItqB+oit7BxFfSUKvTQz1/4sWHh5BmGOBpll2uvsRIeoFEYYdnnqw0gyvcX/lpYVwy0u1/GR3de9lIXgPY4rsuziWe9mkgooSJCiCrahvCQiChpn+gPPCwOStQyymzMKbteUk0plbSfgbprQwYWp12kzbzCXFp6yXvATRjYgtSEvDNVtu3krEZk2GiA4UR/I/opCOlncupH6sKjUs5BGE2apOEOEtBhCsHT5u4pUI2vilqQcXcbBYyP3apCsyNpa7JEQDuLbsTT3vRdzS4ExPHyWmrUx8BLZ+LkxjlCBhotkEXYlrMzvRTA9kcrLQX/lLjsvLgdc4feYKC/kNJq5X7FTmVdTZjoduYnIkNzu1Qt5sgHf6m3fhuC0lCBbl5nOXm2BLyYm9/SnEoQYlSKhwNkFZbGZ6RVTde8CEyXMnDXHOMlHK3tRd1wNsp7p/DhW3ghxTjkuPIl09CHs7WShXl/7qylaWa/oGT9ZramMa+Fh5aPCCSYcpSpAw0WyGLmFveoWtpEUJ4pvB/n23Ut7PXersk4PvQplJ17X2XBrN9SFdPbDjexCiFROkuuI6cl36qimNPwQHS4XcQZMOW5QgYSPaWH3Y3vU9SCwW8wmwWHsslfszhFqsoJ//f+QQq7c82v9n/071c3xa5hKk6c+R3ZV5gIjvgAcZWrOUp6NgR9M7Fszc1V07sfz27ixA1n//UyHIng0bdtizN6ok6iWHUWFeSOIvdw7pWLMX6u/o6kkR+94Db/W/YDYNYEdDghKkIbA2SOly27tzmr148Y0iLl+EkKxb91ETV5OVkGOOHs+LsOvePiev4ck4u2ZqlURDvymN5kN5IQhdVYMSpCos7ZnJy23vzjeb+aLJEuEnTDxfApKDML3xfg+CuOpO1/z2wrjekMp+BHq83So35iy+iYBCYQQlSBgoNkHH5e1dKS62vTvfjDjz437ewn/iEJQcRm+M13zJxJCdmGaF/vsT6F0QHJLKpzWPlodOLfaz4gX1VpqhBFkpck2uZ3HFC/B4rU2PD/fniaw/YseLyJn5DCOTWeu/55jZrZLlF+SLtTdRODEgxN/27ruO+V28l2zEyXydi3ce/Uy0GfpHiyO5ryFueFCCNBzikBpgOk7+8Q8/qu3MJL8jrGghV+MBO5Ic9wjmvedwA5CDZo54jL/lJ/kue3NPTTtmfvnaz4l09hZrOv6yEGVRq+ySPIa4KUEJ0hSYgzciIm8ZLcJS3y8FRfz3FCLb8ID14u361ZAhV/gz5WW2ck17y4n/saTxUijpOL9NdGXuRiq0YKczd7LIn8DxXVD6Ynx6ursc4rdW0LlkUIIsCU/73MTU4n3GGia+xcS1irtWniTLHSTms6hzxmV6pDSS31IeGQjtgz7m+D7ofpOIr2CmQ5jCvZLckn03BTzsdPfnsRNwGGrWQX6MadUHx8cHzyPdtKAEaRrUARuq/EhJaLAeTaVz+deLw/ldxcLAdXjAtpcLuW/WU7+WspOF42eg+3ph3k/C06hzm0zL8UQq+9Q1m3u24brmYMon09k98BwvQdfXTUV4vCeg/9Mm3WxZSJBmW6Dt1YSAE3eeRcE+Ecv7BB3ptgulwsB3MR0yHu60MQ7rn4cdxz1rp3qOJlPZh5NdmWeRPgz5C8jzOK4PJVKZp+109jk71X0CnuctUx7TyWMk5P2nSBG6pzSS/7LR1wpRgrQC9RW0WT5/chx/Re8PY92wguZrrjI5ljsOO28gywJR5BdETETuXqx/noKHuYdI7iRyd4M8TwrT3bj7IN6Gf4yIbyaiqyAFrLNeJZZBR+iB0mjuZ8hrWVCCtAz6zm64ONz/1+JI/pMUl73gSB4P/fP+WkjOoedlkOMVk490H5F8Avd2x96esosjuU2lQv62YiG/69Jo7oe439KgBGkp/J3fePF87oViIZcpFXK9/lootw0kSOD6dpOP9P3Fkfzh4vDJ1yYmTte3Q9cE+JQgTQBZm4guAk0lSHRhUstXKwJKkNU68trvmhBQgtQEkxZarQgoQVbryGu/a0JACVITTFpotSLQKQRZreOn/W4wAkqQBgOs6qONgBIk2uOn1jcYASVIgwFW9dFG4H8AAAD//x496LsAAAAGSURBVAMAzlu5lxt1IBwAAAAASUVORK5CYII=', 'data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAMgAAAA8CAYAAAAjW/WRAAAFhElEQVR4AexdW28bRRQ+Z+2oSCR2SONLpBYKAhEnpRI38QdAIFWI8tCqLX2EpyL4AxUIELwXlRcED1BEuTyASpEQCHgAiYcKilDtBAlxkYhqhyTEDlIpjfdwZrME121T29m1PeNvMrPnbLwzc8539tPMejYTj5CAABC4KgIgyFWhwQdAgAgEwV0ABDZAAATZABx8BARAENwDQGADBGIkyAa94iMgYAkCIIglgYKZvUEABOkN7ujVEgRAEEsCBTN7gwAI0hvc0aslCNhJEEvAhZn2IwCC2B9DeBAjAiBIjOCiafsRAEHsjyE8iBEBECRGcNG0/QiAIE0xxCkQaEQABGlEAzoQaEIABGkCBKdAoBEBEKQRDehAoAkBEKQJEJwCgUYEQJBGNOLV0bqFCIAgFgYNJncPARCke1ijJwsRAEEsDBpM7h4CIEj3sLa+p1R+5+50bkr+L4VfrXfqGg6AINcAyI6P47cylZk+zL7/0VpPvCaIbxrO35oJT5wUIIiTYY3OqeHcruxobuo4e3KMWH9IfqtWiixEJ00vSRk6aKSrBQRxNbIR+JXKTh1K0OpZJcMhbe6CMD9ZrczsUF2ZIm8bKcQHjHS1gCCuRnYTfg3n78wEowbTcW0mI0QnxaedtXLxFT0PshLlXVUWtdyXnpi8W6WTGQRxMqydO5WamHwwIX9XlBTro0atUnqk9kfpp+ZWmeiE+Z2I5+w0CwQxEUYJEBjNT+5gn18lYr33ZS4YNRpGDWpKdfGDaZY+kIAgTdjg1DEExsdvHxHh94n4RmL6RKdQ2640alBDWpmf/UZPv9eSH80WHlXpXMYI4lxIO3PoYjLxHhHfQ0Snh1br+1S2mj82F+oD/FEjXSsgiGsR7cAffSB/i4Qe0qo/M/v7FhZ+XFG9pTxU9z8IL9yezt5xS6g7I0AQZ0LZmSNKjqP6QP6Y1q6SJ3uXy7NtrY4vLMx+q6PHm1qfiOuPk2MJBHEsoO24o+sczyg5ngrqiOytnpv5LtDbPCRYXgurPBHKloQNF4EgNkQpBhtT+enD+l3Vc6Zp0cW+6vzMZ0bvpPx5rvSVMH2tdcfTuWmnSAKCaFQHLady0/tZ5JjxW3R1vFYpvmP0zRSPOBxFBATZDJCo21sE0tnCA0wSLvDRs7UN1jnasXS5XHxDr5/Tcq/2cb9KJ7LnhBdwoiUEhifuKhDzp+ZiXQl8uTZfet7oURWdspnXT0j7eJ0cSSCII4FsxY0En98WXre0XCk9HeqRicRF/m+qtj2TmRqOrOH2G4qsBggSGZQWNCSyFFgp9EsgIz4sLhZPa5NfaOELTHvIgQSCOBDEfnJBiD4kTeyJE6+egCAaTOToEEgmk2sr68J7crld10fXcm9aAkF6g7uzvS7N/fC7OmemWd55WbV+FAFBNJoDk5nHAl+Zbg5kTAef6HPTNHv0kpE2l8sJYrM3sL0vEEgynQkMEcIUKwACBzsQiPlbrHUQxB8N9ZFUvrA71K0UGEGsDFt/Gy2cKIcWDrHwqXSu0NYbwmHdvhAgSF+EoUtGdOkZZLlc/LK6lbboynrwvhcRj5ClCQSxNHAdme3zaFhvLH3JDomNuyVuUs9OLaVyhSNjS3SbeBLsnRX2aaXoKkGsRMgho+u0pRi7O0w3MPELdaGzVPeClyK1TyWkndMsEESjNyj5r/KZUrVS4jiLT/7DRHyCRH9ItqpOa8nObUpBkLXo4RgRAiuV2VPVSvFgdZyu0yZfJMMTVUy2cZtSEMREDiV6BEqlf3SkOqKFlST7TQdCfMBImwoIYlO0LLW1Wpkxfydi5TalrhDE0ltncMzWYSR4YBfLtikFQQbnHu2pp7ZuUwqC9PS2GZzObd2mFAQZnHu0957y+v8UsWaz638BAAD//yWwz9sAAAAGSURBVAMAvoyHls5OiN4AAAAASUVORK5CYII=', 'data:image/png;base64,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', 'JUni', 'skh-inv', 'Salman');

-- Dumping structure for table ats_db.job_categories
CREATE TABLE IF NOT EXISTS `job_categories` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `tenant_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FKa79vr8a5i1bsvxvbg7y91qcfe` (`tenant_id`),
  CONSTRAINT `FKa79vr8a5i1bsvxvbg7y91qcfe` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table ats_db.job_categories: ~1 rows (approximately)
INSERT INTO `job_categories` (`id`, `name`, `tenant_id`) VALUES
	(1, 'Java Developer', 1),
	(2, ' Java Backend Developer', 3);

-- Dumping structure for table ats_db.job_vacancies
CREATE TABLE IF NOT EXISTS `job_vacancies` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `is_active` bit(1) DEFAULT NULL,
  `approval_note` varchar(255) DEFAULT NULL,
  `approval_status` varchar(255) DEFAULT NULL,
  `approved_by_manager` bit(1) DEFAULT NULL,
  `approved_by_user` varchar(255) DEFAULT NULL,
  `created_at` datetime(6) DEFAULT NULL,
  `department` varchar(255) DEFAULT NULL,
  `description` text,
  `experience_required` varchar(255) DEFAULT NULL,
  `expiry_date` datetime(6) DEFAULT NULL,
  `location` varchar(255) DEFAULT NULL,
  `no_of_posts` int NOT NULL,
  `status` varchar(255) DEFAULT NULL,
  `title` varchar(255) NOT NULL,
  `category_id` bigint DEFAULT NULL,
  `hiring_manager_id` bigint DEFAULT NULL,
  `tenant_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FK48jbw5brbhfab2k03d1pxg891` (`category_id`),
  KEY `FK9ccbahnhxs9s68gyjd458txcv` (`hiring_manager_id`),
  KEY `FKg0uyfnclcg8d3h1kyp8ns1e49` (`tenant_id`),
  CONSTRAINT `FK48jbw5brbhfab2k03d1pxg891` FOREIGN KEY (`category_id`) REFERENCES `job_categories` (`id`),
  CONSTRAINT `FK9ccbahnhxs9s68gyjd458txcv` FOREIGN KEY (`hiring_manager_id`) REFERENCES `users` (`id`),
  CONSTRAINT `FKg0uyfnclcg8d3h1kyp8ns1e49` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table ats_db.job_vacancies: ~1 rows (approximately)
INSERT INTO `job_vacancies` (`id`, `is_active`, `approval_note`, `approval_status`, `approved_by_manager`, `approved_by_user`, `created_at`, `department`, `description`, `experience_required`, `expiry_date`, `location`, `no_of_posts`, `status`, `title`, `category_id`, `hiring_manager_id`, `tenant_id`) VALUES
	(1, b'1', 'Approved By Hr', 'APPROVED', b'1', 'StieHR', '2026-07-09 04:29:01.547559', 'IT', 'Java Developer \r\nMust Have knowledge of Java, Springboot  and Microservices', '1 year', '2026-07-29 22:27:00.000000', 'Marina Bay', 10, 'OPEN', 'Jr Java Developer', 1, NULL, 1),
	(2, b'1', 'Hr Approved', 'APPROVED', b'1', 'skh-hr', '2026-07-14 06:17:49.792912', 'IT', 'Java Developer', '2 years', '2026-07-30 21:17:00.000000', 'Rangreth', 10, 'OPEN', 'Jr Backend developer', 2, NULL, 3),
	(3, b'1', 'Approved By Hr', 'APPROVED', b'1', 'skh-hr', '2026-07-14 09:11:19.141750', 'IT', 'Java Developer', '1 year', '2026-07-17 12:15:00.000000', 'Rangreth', 1, 'OPEN', 'Sr Java Developer', 2, NULL, 3);

-- Dumping structure for table ats_db.job_vacancy_skills
CREATE TABLE IF NOT EXISTS `job_vacancy_skills` (
  `job_vacancy_id` bigint NOT NULL,
  `skill_id` bigint NOT NULL,
  PRIMARY KEY (`job_vacancy_id`,`skill_id`),
  KEY `FKkjjm8ykfl4id02yanrrxmdfys` (`skill_id`),
  CONSTRAINT `FKhxl1vwj06b497i00gwb2k1ucs` FOREIGN KEY (`job_vacancy_id`) REFERENCES `job_vacancies` (`id`),
  CONSTRAINT `FKkjjm8ykfl4id02yanrrxmdfys` FOREIGN KEY (`skill_id`) REFERENCES `skills` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table ats_db.job_vacancy_skills: ~0 rows (approximately)

-- Dumping structure for table ats_db.locations
CREATE TABLE IF NOT EXISTS `locations` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `tenant_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FKou5j6hxx5l305pbwgq3mkuhsx` (`tenant_id`),
  CONSTRAINT `FKou5j6hxx5l305pbwgq3mkuhsx` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table ats_db.locations: ~1 rows (approximately)
INSERT INTO `locations` (`id`, `name`, `tenant_id`) VALUES
	(1, 'Marina Bay', 1),
	(2, 'Rangreth', 3);

-- Dumping structure for table ats_db.module_supported_ops
CREATE TABLE IF NOT EXISTS `module_supported_ops` (
  `module_id` bigint NOT NULL,
  `operation` varchar(255) DEFAULT NULL,
  KEY `FK9mkhkr5m27v9nb1ray8y8r4rm` (`module_id`),
  CONSTRAINT `FK9mkhkr5m27v9nb1ray8y8r4rm` FOREIGN KEY (`module_id`) REFERENCES `permission_modules` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table ats_db.module_supported_ops: ~39 rows (approximately)
INSERT INTO `module_supported_ops` (`module_id`, `operation`) VALUES
	(1, 'CREATE'),
	(1, 'VIEW'),
	(1, 'EDIT'),
	(1, 'DELETE'),
	(2, 'CREATE'),
	(2, 'APPROVE'),
	(2, 'VIEW'),
	(2, 'EDIT'),
	(2, 'DELETE'),
	(3, 'CREATE'),
	(3, 'VIEW'),
	(3, 'EDIT'),
	(3, 'DELETE'),
	(4, 'CREATE'),
	(4, 'VIEW'),
	(4, 'EDIT'),
	(4, 'DELETE'),
	(5, 'CREATE'),
	(5, 'VIEW'),
	(5, 'EDIT'),
	(5, 'DELETE'),
	(6, 'CREATE'),
	(6, 'VIEW'),
	(6, 'EDIT'),
	(6, 'DELETE'),
	(7, 'CREATE'),
	(7, 'VIEW'),
	(7, 'EDIT'),
	(7, 'DELETE'),
	(8, 'CREATE'),
	(8, 'VIEW'),
	(8, 'EDIT'),
	(8, 'DELETE'),
	(9, 'EXPORT'),
	(9, 'VIEW'),
	(10, 'EDIT'),
	(10, 'DELETE'),
	(10, 'CREATE'),
	(10, 'VIEW');

-- Dumping structure for table ats_db.permission_modules
CREATE TABLE IF NOT EXISTS `permission_modules` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `description` text,
  `is_nav_item` bit(1) DEFAULT NULL,
  `is_system_module` bit(1) DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `nav_group` varchar(255) DEFAULT NULL,
  `nav_icon` text,
  `nav_label` varchar(255) DEFAULT NULL,
  `nav_order` int DEFAULT NULL,
  `nav_url` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK_d42jefey2vk10677sl85i84u4` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table ats_db.permission_modules: ~11 rows (approximately)
INSERT INTO `permission_modules` (`id`, `description`, `is_nav_item`, `is_system_module`, `name`, `nav_group`, `nav_icon`, `nav_label`, `nav_order`, `nav_url`) VALUES
	(1, 'Overview and metrics', b'1', b'1', 'Dashboard', 'main', 'M3 12l2-2m0 0l7-7 7 7M5 10v10a1 1 0 001 1h3m10-11l2 2m-2-2v10a1 1 0 01-1 1h-3m-6 0a1 1 0 001-1v-4a1 1 0 011-1h2a1 1 0 011 1v4a1 1 0 001 1m-6 0h6', 'Dashboard', 10, '/'),
	(2, 'Manage job postings', b'1', b'1', 'Jobs', 'main', 'M21 13.255A23.931 23.931 0 0112 15c-3.183 0-6.22-.62-9-1.745M16 6V4a2 2 0 00-2-2h-4a2 2 0 00-2 2v2m4 6h.01M5 20h14a2 2 0 002-2V8a2 2 0 00-2-2H5a2 2 0 00-2 2v10a2 2 0 002 2z', 'Jobs', 20, '/jobs'),
	(3, 'Review applications', b'1', b'1', 'Job Applications', 'main', 'M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z', 'Job Applications', 30, '/candidates/applications'),
	(4, 'Visual pipeline', b'1', b'1', 'Pipeline Kanban', 'main', 'M9 17V7m0 10a2 2 0 01-2 2H5a2 2 0 01-2-2V7a2 2 0 012-2h2a2 2 0 012 2m0 10a2 2 0 002 2h2a2 2 0 002-2M9 7a2 2 0 012-2h2a2 2 0 012 2m0 10V7m0 10a2 2 0 002 2h2a2 2 0 002-2V7a2 2 0 00-2-2h-2a2 2 0 00-2 2', 'Pipeline Kanban', 40, '/candidates/kanban'),
	(5, 'Schedule and conduct interviews', b'1', b'1', 'Interviews', 'main', 'M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2-2v12a2 2 0 002 2z', 'Interviews', 50, '/interviews'),
	(6, 'All candidates', b'1', b'1', 'Candidate Database', 'main', 'M17 20h5v-2a3 3 0 00-5.356-1.857M17 20H7m10 0v-2c0-.656-.126-1.283-.356-1.857M7 20H2v-2a3 3 0 015.356-1.857M7 20v-2c0-.656.126-1.283.356-1.857m0 0a5.002 5.002 0 019.288 0M15 7a3 3 0 11-6 0 3 3 0 016 0zm6 3a2 2 0 11-4 0 2 2 0 014 0zM7 10a2 2 0 11-4 0 2 2 0 014 0z', 'Candidate Database', 60, '/candidates'),
	(7, 'Onboarding', b'1', b'1', 'Hired Records', 'main', 'M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z', 'Hired Records', 70, '/hired-records'),
	(8, 'Branch transfers', b'1', b'1', 'Transfers', 'main', 'M8 7h12m0 0l-4-4m4 4l-4 4m0 6H4m0 0l4 4m-4-4l4-4', 'Transfers', 80, '/transfers'),
	(9, 'Analytics', b'1', b'1', 'Reports', 'main', 'M9 19v-6a2 2 0 00-2-2H5a2 2 0 00-2 2v6a2 2 0 002 2h2a2 2 0 002-2zm0 0V9a2 2 0 012-2h2a2 2 0 012 2v10m-6 0a2 2 0 002 2h2a2 2 0 002-2m0 0V5a2 2 0 012-2h2a2 2 0 012 2v14a2 2 0 01-2 2h-2a2 2 0 01-2-2z', 'Reports', 90, '/reports'),
	(10, 'Configure system parameters', b'0', b'0', 'System Settings', 'main', 'M10.325 4.317c.426-1.756 2.924-1.756 3.35 0a1.724 1.724 0 002.573 1.066c1.543-.94 3.31.826 2.37 2.37a1.724 1.724 0 001.065 2.572c1.756.426 1.756 2.924 0 3.35a1.724 1.724 0 00-1.066 2.573c.94 1.543-.826 3.31-2.37 2.37a1.724 1.724 0 00-2.572 1.065c-.426 1.756-2.924 1.756-3.35 0a1.724 1.724 0 00-2.573-1.066c-1.543.94-3.31-.826-2.37-2.37a1.724 1.724 0 00-1.065-2.572c-1.756-.426-1.756-2.924 0-3.35a1.724 1.724 0 001.066-2.573c-.94-1.543.826-3.31 2.37-2.37.996.608 2.296.07 2.572-1.065z', 'System Settings', 100, '/settings'),
	(12, 'News', b'1', b'1', 'NEWS', NULL, NULL, NULL, NULL, NULL);

-- Dumping structure for table ats_db.roles
CREATE TABLE IF NOT EXISTS `roles` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `is_system_role` bit(1) NOT NULL,
  `name` varchar(255) NOT NULL,
  `tenant_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FKmvypqr2nolkxxru0qnbw8rh5m` (`tenant_id`),
  CONSTRAINT `FKmvypqr2nolkxxru0qnbw8rh5m` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table ats_db.roles: ~7 rows (approximately)
INSERT INTO `roles` (`id`, `is_system_role`, `name`, `tenant_id`) VALUES
	(1, b'1', 'ROLE_SUPER_ADMIN', NULL),
	(2, b'1', 'ROLE_ADMIN', NULL),
	(3, b'1', 'ROLE_TENANT_ADMIN', NULL),
	(4, b'1', 'ROLE_HR', NULL),
	(5, b'1', 'ROLE_MANAGER', NULL),
	(6, b'1', 'ROLE_INTERVIEWER', NULL),
	(7, b'1', 'ROLE_CANDIDATE', NULL);

-- Dumping structure for table ats_db.role_module_operations
CREATE TABLE IF NOT EXISTS `role_module_operations` (
  `role_permission_id` bigint NOT NULL,
  `operation` varchar(255) DEFAULT NULL,
  KEY `FKo4566leeveipjtvftf51d72l8` (`role_permission_id`),
  CONSTRAINT `FKo4566leeveipjtvftf51d72l8` FOREIGN KEY (`role_permission_id`) REFERENCES `role_module_permissions` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table ats_db.role_module_operations: ~39 rows (approximately)
INSERT INTO `role_module_operations` (`role_permission_id`, `operation`) VALUES
	(1, 'CREATE'),
	(1, 'APPROVE'),
	(1, 'VIEW'),
	(1, 'EDIT'),
	(1, 'DELETE'),
	(2, 'CREATE'),
	(2, 'VIEW'),
	(2, 'EDIT'),
	(2, 'DELETE'),
	(3, 'CREATE'),
	(3, 'VIEW'),
	(3, 'EDIT'),
	(3, 'DELETE'),
	(4, 'CREATE'),
	(4, 'VIEW'),
	(4, 'EDIT'),
	(4, 'DELETE'),
	(5, 'CREATE'),
	(5, 'VIEW'),
	(5, 'EDIT'),
	(5, 'DELETE'),
	(6, 'EXPORT'),
	(6, 'VIEW'),
	(7, 'CREATE'),
	(7, 'VIEW'),
	(7, 'EDIT'),
	(7, 'DELETE'),
	(8, 'CREATE'),
	(8, 'VIEW'),
	(8, 'EDIT'),
	(8, 'DELETE'),
	(9, 'CREATE'),
	(9, 'VIEW'),
	(9, 'EDIT'),
	(9, 'DELETE'),
	(10, 'EDIT'),
	(10, 'DELETE'),
	(10, 'CREATE'),
	(10, 'VIEW');

-- Dumping structure for table ats_db.role_module_permissions
CREATE TABLE IF NOT EXISTS `role_module_permissions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `module_id` bigint NOT NULL,
  `role_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK80i5dg390tukte9qggp14lpn1` (`role_id`,`module_id`),
  KEY `FKtivl2tol6pi2awhukhfuwwbm9` (`module_id`),
  CONSTRAINT `FK8wavgf3nmoislr85wbft7df2x` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`),
  CONSTRAINT `FKtivl2tol6pi2awhukhfuwwbm9` FOREIGN KEY (`module_id`) REFERENCES `permission_modules` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table ats_db.role_module_permissions: ~10 rows (approximately)
INSERT INTO `role_module_permissions` (`id`, `module_id`, `role_id`) VALUES
	(1, 2, 1),
	(2, 5, 1),
	(3, 3, 1),
	(4, 4, 1),
	(5, 7, 1),
	(6, 9, 1),
	(7, 1, 1),
	(8, 8, 1),
	(9, 6, 1),
	(10, 10, 1);

-- Dumping structure for table ats_db.role_permissions
CREATE TABLE IF NOT EXISTS `role_permissions` (
  `role_id` bigint NOT NULL,
  `permission` varchar(255) DEFAULT NULL,
  KEY `FKn5fotdgk8d1xvo8nav9uv3muc` (`role_id`),
  CONSTRAINT `FKn5fotdgk8d1xvo8nav9uv3muc` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table ats_db.role_permissions: ~33 rows (approximately)
INSERT INTO `role_permissions` (`role_id`, `permission`) VALUES
	(5, 'Jobs'),
	(5, 'Candidate Database'),
	(5, 'Dashboard'),
	(5, 'CREATE_JOBS'),
	(5, 'MANAGE_JOBS'),
	(2, 'Jobs'),
	(2, 'Candidate Database'),
	(2, 'Dashboard'),
	(2, 'Reports'),
	(2, 'System Settings'),
	(2, 'Hired Records'),
	(2, 'Job Applications'),
	(2, 'Pipeline Kanban'),
	(2, 'Interviews'),
	(6, 'Interviews'),
	(4, 'Jobs'),
	(4, 'Candidate Database'),
	(4, 'NEWS'),
	(4, 'Dashboard'),
	(4, 'Hired Records'),
	(4, 'Job Applications'),
	(4, 'Pipeline Kanban'),
	(4, 'Interviews'),
	(1, 'Jobs'),
	(1, 'Candidate Database'),
	(1, 'Transfers'),
	(1, 'Dashboard'),
	(1, 'Reports'),
	(1, 'System Settings'),
	(1, 'Hired Records'),
	(1, 'Job Applications'),
	(1, 'Pipeline Kanban'),
	(1, 'Interviews');

-- Dumping structure for table ats_db.salaries
CREATE TABLE IF NOT EXISTS `salaries` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `basic` varchar(255) DEFAULT NULL,
  `mobile` varchar(255) DEFAULT NULL,
  `other` varchar(255) DEFAULT NULL,
  `transport` varchar(255) DEFAULT NULL,
  `candidate_id` bigint DEFAULT NULL,
  `interview_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FKbjcdp1o7gn2f8ks8d2ucoif3j` (`candidate_id`),
  KEY `FKk3q1ag6l3dhjivw1oum5whr8u` (`interview_id`),
  CONSTRAINT `FKbjcdp1o7gn2f8ks8d2ucoif3j` FOREIGN KEY (`candidate_id`) REFERENCES `candidates` (`id`),
  CONSTRAINT `FKk3q1ag6l3dhjivw1oum5whr8u` FOREIGN KEY (`interview_id`) REFERENCES `interviews` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table ats_db.salaries: ~5 rows (approximately)
INSERT INTO `salaries` (`id`, `basic`, `mobile`, `other`, `transport`, `candidate_id`, `interview_id`) VALUES
	(1, '2000', '200', '300', '3000', 5, 5),
	(2, '1000', '1000', '500', '1000', 4, 6),
	(3, '2000', '1000', '200', '4000', 6, 7),
	(4, '2000', '400', '100', '2000', 7, 9),
	(5, '7000', '200', '300', '500', 8, 10),
	(6, '1000', '1000', '100', '1000', 9, 11);

-- Dumping structure for table ats_db.skills
CREATE TABLE IF NOT EXISTS `skills` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `category_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FKo8atm101160cg7fqog8v95pvs` (`category_id`),
  CONSTRAINT `FKo8atm101160cg7fqog8v95pvs` FOREIGN KEY (`category_id`) REFERENCES `job_categories` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table ats_db.skills: ~5 rows (approximately)
INSERT INTO `skills` (`id`, `name`, `category_id`) VALUES
	(1, 'Java', 1),
	(2, 'Springboot', 1),
	(3, 'Kafka', 1),
	(4, 'Docker', 1),
	(5, 'Microservices', 1),
	(6, 'Java', 2),
	(7, 'Springboot', 2),
	(8, 'Html', 2),
	(9, 'Css', 2);

-- Dumping structure for table ats_db.tenants
CREATE TABLE IF NOT EXISTS `tenants` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `contact_email` varchar(255) DEFAULT NULL,
  `created_at` datetime(6) DEFAULT NULL,
  `location` varchar(255) DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `subdomain` varchar(255) DEFAULT NULL,
  `suspended` bit(1) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK_4moql6miwoh3w0drxa2gmjbll` (`name`),
  UNIQUE KEY `UK_owdadmekvhjx3lk2yt24s9pyw` (`subdomain`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table ats_db.tenants: ~1 rows (approximately)
INSERT INTO `tenants` (`id`, `contact_email`, `created_at`, `location`, `name`, `subdomain`, `suspended`) VALUES
	(1, 'stie@singapore', '2026-07-08 11:44:28.774974', 'Singapore', 'STIE', 'stie', b'0'),
	(3, 'SKH@sg', '2026-07-14 05:28:55.727574', 'SKH', 'SKH', 'skh', b'0');

-- Dumping structure for table ats_db.tenant_departments
CREATE TABLE IF NOT EXISTS `tenant_departments` (
  `tenant_id` bigint NOT NULL,
  `department` varchar(255) DEFAULT NULL,
  KEY `FKseph3js2sr4xa4kiuy9ikbtva` (`tenant_id`),
  CONSTRAINT `FKseph3js2sr4xa4kiuy9ikbtva` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table ats_db.tenant_departments: ~0 rows (approximately)

-- Dumping structure for table ats_db.tenant_locations
CREATE TABLE IF NOT EXISTS `tenant_locations` (
  `tenant_id` bigint NOT NULL,
  `location` varchar(255) DEFAULT NULL,
  KEY `FK8h06lpm9odfy7xbko3wit4v29` (`tenant_id`),
  CONSTRAINT `FK8h06lpm9odfy7xbko3wit4v29` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table ats_db.tenant_locations: ~0 rows (approximately)

-- Dumping structure for table ats_db.users
CREATE TABLE IF NOT EXISTS `users` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `display_name` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `username` varchar(255) NOT NULL,
  `tenant_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK_r43af9ap4edm43mmtq01oddj6` (`username`),
  KEY `FK21hn1a5ja1tve7ae02fnn4cld` (`tenant_id`),
  CONSTRAINT `FK21hn1a5ja1tve7ae02fnn4cld` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table ats_db.users: ~9 rows (approximately)
INSERT INTO `users` (`id`, `display_name`, `email`, `password`, `username`, `tenant_id`) VALUES
	(1, 'System Administrator', 'admin@example.com', '$2a$10$yx.FkACEahVUV0mGjJQvQ.ymvy4mDLaJd2QSxbOBnzGKX81DHTX.q', 'admin', NULL),
	(2, 'StieAdmin', 'StieAdmin@gmail.com', '$2a$10$ayPzYucY/vLAL7pf1qydTO6USg1b7OiJfpEti8EvP07YROisMzHkG', 'StieAdmin', 1),
	(3, 'StieHR', 'StieHR@gmail.com', '$2a$10$dVwNwxErteqmf/26xmLhd.ve636/bG1zma/.AwEm8PpLUq9fd03Hq', 'StieHR', 1),
	(4, 'StieManager', 'StieManager@gmail.com', '$2a$10$r079NtIHHR.d3SwxwDsISelhqhvImpPrK8Rmyk.NcFCtthpG/J7C2', 'StieManager', 1),
	(5, 'StieInterviewer', 'salmanquadir@outlook.com', '$2a$10$1ny5EZ/tUP52FAbFaK2wY.u.huzA7jsBO3gxdzcI3nOQlQ5qiYdxu', 'StieInterviewer', 1),
	(8, 'skh-01', 'SKH@sg', '$2a$10$7AJyBD8ALzo8hPsi0UIq4.0nLdHf07aiCeLg2ohOdjX6GIkcsVrZ2', 'skh-01', 3),
	(9, 'skh-inv', 'skh-inv@sg', '$2a$10$XcVb3TpcMbda8.vvs1mfjufOZ7nIaMb66cDlA5Fo8DRpZxNUo1Rgi', 'skh-inv', 3),
	(10, 'skh-hr', 'skh-hr@sg', '$2a$10$p9BN5CrHTIU/BjkB.ZOQquTMXmUTvxiV6rqArK32eJnn740q02Zii', 'skh-hr', 3),
	(11, 'skh-hm', 'skh-hm@sg', '$2a$10$04KAGLv2PcfGB6mEx9/i7unStckgIHpg4uVCDYfHg6QXfY0OJwPcC', 'skh-hm', 3);

-- Dumping structure for table ats_db.user_granted_ops
CREATE TABLE IF NOT EXISTS `user_granted_ops` (
  `override_id` bigint NOT NULL,
  `operation` varchar(255) DEFAULT NULL,
  KEY `FKfxxtf9cee1heokrs9v6bkqtyq` (`override_id`),
  CONSTRAINT `FKfxxtf9cee1heokrs9v6bkqtyq` FOREIGN KEY (`override_id`) REFERENCES `user_permission_overrides` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table ats_db.user_granted_ops: ~0 rows (approximately)

-- Dumping structure for table ats_db.user_permission_overrides
CREATE TABLE IF NOT EXISTS `user_permission_overrides` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `module_id` bigint NOT NULL,
  `tenant_id` bigint DEFAULT NULL,
  `user_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKgde96hmp6ilfmukri6x0wvbeo` (`user_id`,`tenant_id`,`module_id`),
  KEY `FKay5d6akryobiobood8q4sg4b6` (`module_id`),
  KEY `FK2dt8by2k5a56ccf37bg101exp` (`tenant_id`),
  CONSTRAINT `FK2dt8by2k5a56ccf37bg101exp` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`),
  CONSTRAINT `FKay5d6akryobiobood8q4sg4b6` FOREIGN KEY (`module_id`) REFERENCES `permission_modules` (`id`),
  CONSTRAINT `FKkppc8es7a6ro6cey0regbxiit` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table ats_db.user_permission_overrides: ~0 rows (approximately)

-- Dumping structure for table ats_db.user_revoked_ops
CREATE TABLE IF NOT EXISTS `user_revoked_ops` (
  `override_id` bigint NOT NULL,
  `operation` varchar(255) DEFAULT NULL,
  KEY `FKsb74e77ep1m0eie32ip5mcsgb` (`override_id`),
  CONSTRAINT `FKsb74e77ep1m0eie32ip5mcsgb` FOREIGN KEY (`override_id`) REFERENCES `user_permission_overrides` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table ats_db.user_revoked_ops: ~0 rows (approximately)

-- Dumping structure for table ats_db.user_roles
CREATE TABLE IF NOT EXISTS `user_roles` (
  `user_id` bigint NOT NULL,
  `role_id` bigint NOT NULL,
  PRIMARY KEY (`user_id`,`role_id`),
  KEY `FKh8ciramu9cc9q3qcqiv4ue8a6` (`role_id`),
  CONSTRAINT `FKh8ciramu9cc9q3qcqiv4ue8a6` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`),
  CONSTRAINT `FKhfh9dx7w3ubf1co1vdev94g3f` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table ats_db.user_roles: ~5 rows (approximately)
INSERT INTO `user_roles` (`user_id`, `role_id`) VALUES
	(1, 1),
	(2, 2),
	(3, 4),
	(4, 5),
	(5, 6),
	(8, 2),
	(9, 6),
	(10, 4),
	(11, 5);

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
