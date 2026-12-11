DROP TABLE IF EXISTS `gusset_scans`;
DROP TABLE IF EXISTS `gusset_ads`;
DROP TABLE IF EXISTS `gusset_campaigns`;
DROP TABLE IF EXISTS `gusset_brands`;
DROP TABLE IF EXISTS `coupon_shares`;
DROP TABLE IF EXISTS `coupon_records`;
DROP TABLE IF EXISTS `bags_masters`;
DROP TABLE IF EXISTS `campaign_brand_histories`;
DROP TABLE IF EXISTS `coupons`;
DROP TABLE IF EXISTS `brand_masters`;
DROP TABLE IF EXISTS `campaign_masters`;
DROP TABLE IF EXISTS `cms`;
DROP TABLE IF EXISTS `admins`;
DROP TABLE IF EXISTS `user_masters`;

CREATE TABLE `user_masters` (
  `id` int NOT NULL AUTO_INCREMENT,
  `first_name` varchar(255) NOT NULL,
  `last_name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `country_code` varchar(255) DEFAULT NULL,
  `mobile` varchar(255) DEFAULT NULL,
  `login_type` enum('manual','twilio','google','facebook','apple') DEFAULT NULL,
  `role` enum('user') DEFAULT NULL,
  `otp` varchar(255) DEFAULT NULL,
  `verified` tinyint(1) DEFAULT '0',
  `is_deleted` enum('0','1') DEFAULT '0',
  `jwt_login_token` varchar(255) DEFAULT NULL,
  `social_unique_login_id` varchar(255) DEFAULT NULL,
  `is_login` enum('0','1') DEFAULT '0',
  `profile_pic` varchar(255) DEFAULT NULL,
  `status` enum('active','inactive') DEFAULT 'active',
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

LOCK TABLES `user_masters` WRITE;
/*!40000 ALTER TABLE `user_masters` DISABLE KEYS */;
INSERT INTO `user_masters` VALUES (1,'sachin','ds','sachindeep.redsky@gmail.com','+1','1234567890','manual','user',NULL,1,'0','eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJkYXRhIjoxLCJpYXQiOjE3ODIxOTE4NjUsImV4cCI6MTc4MjE5NTQ2NX0.fBG4mxeKhs6l19D7zyVUUJ44WQOf6_KcUpjfuPSICFk',NULL,'0',NULL,'inactive','2026-06-02 07:57:54','2026-06-23 05:18:02');
/*!40000 ALTER TABLE `user_masters` ENABLE KEYS */;
UNLOCK TABLES;

CREATE TABLE `admins` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `is_deleted` enum('0','1') DEFAULT '0',
  `profile_picture` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

LOCK TABLES `admins` WRITE;
/*!40000 ALTER TABLE `admins` DISABLE KEYS */;
INSERT INTO `admins` VALUES (2,'Sachindeep','sachindeep.redsky@gmail.com','e10adc3949ba59abbe56e057f20f883e','0','/dist/img/5976.jpg','2026-06-02 15:07:42','2026-06-02 10:54:17');
/*!40000 ALTER TABLE `admins` ENABLE KEYS */;
UNLOCK TABLES;

CREATE TABLE cms (
    id INT NOT NULL AUTO_INCREMENT,
    title VARCHAR(255) NOT NULL,
    description TEXT NOT NULL,
    type VARCHAR(255) NOT NULL,
    created_at DATETIME NOT NULL,
    updated_at DATETIME NOT NULL,
    PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

LOCK TABLES `cms` WRITE;
INSERT INTO `cms` (`id`, `title`, `description`, `type`, `created_at`, `updated_at`) VALUES
(1, 'About Us', '<p><strong>Section 1</strong><br>Welcome to our platform. We provide an easy and secure way to manage campaigns, brands, bags, coupons, and users. Our goal is to simplify campaign management and coupon distribution while ensuring a smooth experience for administrators and users.<br><br><strong>Section 2</strong><br>Bagvertising helps brands showcase their products and offers through strategically placed advertisements on shopping bags. By combining traditional advertising with digital technology, we create an interactive experience that helps brands reach customers in a simple, effective, and memorable way.</p><p><strong>Section 3</strong><br>Our platform enables advertisers and businesses to manage campaigns, promotional content, QR codes, coupons, and campaign performance from one convenient platform.</p>', 'about_us', '2026-10-07 06:37:16', '2026-10-07 06:49:54'),
(2, 'Terms of Use', '<p><strong>Section 1</strong><br>By using this platform, you agree to use it only for lawful purposes. Users are responsible for maintaining the confidentiality of their accounts. Coupons and campaigns are subject to their respective validity periods. Misuse of the platform may result in account suspension or termination.</p><p><strong>Section 2</strong><br>Advertisers are responsible for ensuring that all campaign content, advertisements, offers, images, coupons, and other materials uploaded to Bagvertising are accurate, lawful, and do not infringe the rights of any third party.</p><p>Bagvertising reserves the right to remove or restrict content that violates applicable laws, these Terms, or platform policies.</p><p><strong>Section 3</strong><br>Bagvertising may update these Terms of Use from time to time. Updated terms will be made available through the platform.</p>', 'terms_of_use', '2026-10-07 06:37:16', '2026-10-07 06:51:21'),
(3, 'Privacy Policy', '<p><strong>Section 1</strong><br>We respect your privacy and are committed to protecting your personal information. We collect only the information required to provide our services, improve user experience, and manage campaigns. Your information will not be shared with third parties except as required by law or to provide our services.</p><p><strong>Section 2</strong><br>Bagvertising may collect information related to QR code scans, campaign interactions, and advertising engagement to help advertisers understand campaign performance.</p><p>Where appropriate, information may be aggregated or otherwise handled in a manner designed to protect individual users.</p><p><strong>Section 3</strong><br>We take reasonable technical and organizational measures to protect information against unauthorized access, loss, misuse, alteration, or disclosure. However, no internet-based system can be guaranteed to be completely secure</p>', 'privacy_policy', '2026-10-07 06:37:16', '2026-10-07 06:52:56'),
(4, 'FAQ', 'Q: How do I redeem a coupon?\nA: Present the coupon QR code or coupon code before it expires.\n\nQ: Can I use a coupon more than once?\nA: No. A coupon can only be used once unless otherwise specified.\n\nQ: How can I contact support?\nA: Please contact the administrator through the support section of the application.', 'faq', '2026-10-07 06:37:16', '2026-10-07 06:37:16');

UNLOCK TABLES;

CREATE TABLE `campaign_masters` (
  `id` int NOT NULL AUTO_INCREMENT,
  `campaign_id` varchar(255) NOT NULL,
  `campaign_name` varchar(255) NOT NULL,
  `bags` int DEFAULT NULL,
  `coupons` int DEFAULT NULL,
  `status` enum('published','unpublished','draft') NOT NULL DEFAULT 'unpublished',
  `description` text,
  `expiry_date` varchar(255) DEFAULT NULL,
  `starting_date` varchar(255) DEFAULT NULL,
  `qr_code` varchar(255) NOT NULL DEFAULT '',
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  `deleted_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `campaign_id` (`campaign_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `brand_masters` (
  `id` int NOT NULL AUTO_INCREMENT,
  `brand_name` varchar(255) NOT NULL,
  `status` enum('active','inactive') DEFAULT 'active',
  `brand_logo` varchar(255) DEFAULT NULL,
  `website_url` text DEFAULT NULL,
  `campaign_id` int DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  KEY `campaign_id` (`campaign_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `coupons` (
  `id` int NOT NULL AUTO_INCREMENT,
  `coupon_code` varchar(255) NOT NULL,
  `user_name` varchar(255) NOT NULL DEFAULT '',
  `title` varchar(255) NOT NULL DEFAULT '',
  `description` text NOT NULL,
  `status` enum('used','unused') NOT NULL DEFAULT 'unused',
  `expiry_date` varchar(255) DEFAULT NULL,
  `starting_date` varchar(255) DEFAULT NULL,
  `is_expired` tinyint(1) DEFAULT '0',
  `assign_status` enum('assigned','unassigned') NOT NULL DEFAULT 'unassigned',
  `coupon_image` text,
  `user_id` int DEFAULT NULL,
  `brand_id` int DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  KEY `brand_id` (`brand_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `campaign_brand_histories` (
  `id` int NOT NULL AUTO_INCREMENT,
  `status` enum('active','inactive') DEFAULT 'active',
  `campaign_id` int DEFAULT NULL,
  `brand_id` int DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  `deleted_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `campaign_id` (`campaign_id`),
  KEY `brand_id` (`brand_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `bags_masters` (
  `id` int NOT NULL AUTO_INCREMENT,
  `product_id` varchar(255) NOT NULL,
  `bag_name` varchar(255) NOT NULL,
  `expiry_date` varchar(255) NOT NULL,
  `starting_date` varchar(255) DEFAULT NULL,
  `status` tinyint(1) DEFAULT '0',
  `is_expired` tinyint(1) DEFAULT '0',
  `qr_code` varchar(255) DEFAULT '',
  `campaign_id` int DEFAULT NULL,
  `brand_id` int DEFAULT NULL,
  `coupon_id` int DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  KEY `campaign_id` (`campaign_id`),
  KEY `brand_id` (`brand_id`),
  KEY `coupon_id` (`coupon_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `coupon_records` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `product_Id` varchar(255) NOT NULL,
  `coupon_id` int NOT NULL,
  `friend_id` int DEFAULT NULL,
  `status` enum('active','used','expired','assigned') DEFAULT 'active',
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  KEY `coupon_id` (`coupon_id`),
  KEY `friend_id` (`friend_id`),
  UNIQUE KEY `unique_user_coupon_product` (`user_id`,`coupon_id`,`product_Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE IF NOT EXISTS `coupon_shares` (
  `id` int NOT NULL AUTO_INCREMENT,
  `coupon_id` int NOT NULL,
  `product_id` varchar(255) NOT NULL,
  `sharer_user_id` int NOT NULL,
  `share_token` varchar(128) NOT NULL,
  `share_url` varchar(512) NOT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `share_token` (`share_token`),
  KEY `coupon_id` (`coupon_id`),
  KEY `sharer_user_id` (`sharer_user_id`),
  KEY `product_id` (`product_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `gusset_brands` (
  `id` int NOT NULL AUTO_INCREMENT,
  `brand_name` varchar(255) NOT NULL,
  `brand_logo` varchar(255) DEFAULT NULL,
  `status` enum('active','inactive') DEFAULT 'active',
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `gusset_campaigns` (
  `id` int NOT NULL AUTO_INCREMENT,
  `gusset_brand_id` int NOT NULL,
  `campaign_name` varchar(255) NOT NULL,
  `destination_url` text NOT NULL,
  `creative_url` varchar(255) DEFAULT NULL,
  `status` enum('active','inactive') DEFAULT 'active',
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  KEY `gusset_brand_id` (`gusset_brand_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `gusset_ads` (
  `id` int NOT NULL AUTO_INCREMENT,
  `gusset_campaign_id` int NOT NULL,
  `ad_id` varchar(100) NOT NULL,
  `qr_token` varchar(100) NOT NULL,
  `destination_url` text NOT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `ad_id` (`ad_id`),
  UNIQUE KEY `qr_token` (`qr_token`),
  KEY `gusset_campaign_id` (`gusset_campaign_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `gusset_scans` (
  `id` int NOT NULL AUTO_INCREMENT,
  `click_id` varchar(100) NOT NULL,
  `qr_token` varchar(100) NOT NULL,
  `gusset_ad_id` varchar(100) DEFAULT NULL,
  `event_type` enum('gusset_scan','gusset_view') NOT NULL DEFAULT 'gusset_scan',
  `ip_address` varchar(100) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `referer` text DEFAULT NULL,
  `scanned_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `click_id` (`click_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;