# ************************************************************
# Sequel Ace SQL dump
# Version 20046
#
# https://sequel-ace.com/
# https://github.com/Sequel-Ace/Sequel-Ace
#
# Host: 106.15.102.17 (MySQL 5.6.24)
# Database: timeline
# Generation Time: 2026-04-09 14:09:44 +0000
# ************************************************************


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
SET NAMES utf8mb4;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE='NO_AUTO_VALUE_ON_ZERO', SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


# Dump of table family_members
# ------------------------------------------------------------

CREATE TABLE `family_members` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '成员ID',
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '成员姓名',
  `age` int(3) DEFAULT NULL COMMENT '年龄(0-120)',
  `gender` enum('male','female','other') COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '性别(男/女/其他)',
  `chronic_conditions` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '基础疾病/慢性病',
  `current_health` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '当前健康/症状',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_name` (`name`) COMMENT '姓名唯一索引'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='家庭成员档案表';



# Dump of table temperature_records
# ------------------------------------------------------------

CREATE TABLE `temperature_records` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '记录ID',
  `member_id` bigint(20) NOT NULL COMMENT '成员ID',
  `member_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '成员姓名(冗余存储用于同步)',
  `record_date` date NOT NULL COMMENT '记录日期',
  `record_time` time NOT NULL COMMENT '记录时间(分钟粒度)',
  `record_datetime` datetime NOT NULL COMMENT '记录日期时间(用于排序)',
  `temperature` decimal(4,2) NOT NULL COMMENT '体温(30-45℃，精确到0.1)',
  `status` enum('normal','low_fever','high_fever') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'normal' COMMENT '体温状态(正常/低热/高热)',
  `measurement_method` enum('ear','armpit','oral','rectal','forehead','other') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'ear' COMMENT '测量方式(耳温/腋温/口温/肛温/额温/其他)',
  `took_antipyretic` tinyint(1) NOT NULL DEFAULT '0' COMMENT '是否已服退烧药(0:否,1:是)',
  `symptoms` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '当时症状',
  `remarks` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '备注',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_member_id` (`member_id`) COMMENT '成员ID索引',
  KEY `idx_member_name` (`member_name`) COMMENT '成员姓名索引',
  KEY `idx_record_datetime` (`record_datetime`) COMMENT '记录时间倒序索引',
  KEY `idx_record_date` (`record_date`) COMMENT '记录日期索引'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='体温记录表';




/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;
/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
