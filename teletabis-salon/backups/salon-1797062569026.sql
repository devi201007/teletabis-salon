SET FOREIGN_KEY_CHECKS=0;
-- users
CREATE TABLE IF NOT EXISTS `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(190) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone_enc` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `pass_hash` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` enum('customer','kasir','admin_operasional','admin_keamanan') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'customer',
  `failed` tinyint unsigned NOT NULL DEFAULT '0',
  `locked_until` bigint unsigned NOT NULL DEFAULT '0',
  `pw_changed` bigint unsigned NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_users_email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `users` (`id`,`name`,`email`,`phone_enc`,`pass_hash`,`role`,`failed`,`locked_until`,`pw_changed`) VALUES (1,'Admin','admin@teletabis.id',NULL,'$2b$10$DwRImYDNNNWGRNBXUsTr8eujrWEp7cf8d402DigypELk4iX9ggx0C','admin_operasional',0,0,1796561254905);
INSERT INTO `users` (`id`,`name`,`email`,`phone_enc`,`pass_hash`,`role`,`failed`,`locked_until`,`pw_changed`) VALUES (2,'Kasir','kasir@teletabis.id',NULL,'$2b$10$4pazcFw.62rvBfHGiTs1J.xZ3eUpiXv9wVz9EwOo3jMGOOoH5fuyW','kasir',0,0,1796561254905);
INSERT INTO `users` (`id`,`name`,`email`,`phone_enc`,`pass_hash`,`role`,`failed`,`locked_until`,`pw_changed`) VALUES (3,'aulia','aulia@gmail.com','2teCXVmCgiuslIsm.lp7dKS3370ylmJKm6666WA==.EWPdXV18Bd33bPic','$2b$10$xh/c1WdDxKggS6iF6EFsbeNrqH9XaYgGxxADG45fUyFMI0wLqnpK.','customer',0,0,1794221929739);
INSERT INTO `users` (`id`,`name`,`email`,`phone_enc`,`pass_hash`,`role`,`failed`,`locked_until`,`pw_changed`) VALUES (4,'Bilqis','bilqis@teletabis.id','35uryjJCW6nrguS8.oZ26DW5r6CSxrRNP6ap7KQ==.k35Qo5rnzImq9F1e','$2b$10$JYZyaI2jT6Em7kYKlREdcOzUp/60Q5qJ1ryQoMBP3bMD0SeEttbAS','customer',0,0,1796561254905);
INSERT INTO `users` (`id`,`name`,`email`,`phone_enc`,`pass_hash`,`role`,`failed`,`locked_until`,`pw_changed`) VALUES (5,'bleeeh','bleeeh@teletabis.id','ZVmrBbSV0w5j0BzA.oykOBHEOYmIH2Ed+tUF66Q==.e1JxBpR3hUEEqlg=','$2b$10$VuQCE5uI7Bq8.GG7APWx3.ZHGAMWJH/HscX1A03dFm72XIxXnzRha','customer',0,0,1796704452719);
INSERT INTO `users` (`id`,`name`,`email`,`phone_enc`,`pass_hash`,`role`,`failed`,`locked_until`,`pw_changed`) VALUES (6,'Admin Keamanan','keamanan@teletabis.id',NULL,'$2a$10$qSN8Zxrlb7gnjQRaQdtDhe5RNV.Gl7uhET4g04fWbAW7n8uuiaDAy','admin_keamanan',0,0,1797061888662);
-- pw_history
CREATE TABLE IF NOT EXISTS `pw_history` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `hash` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_pw_history_user` (`user_id`,`id`),
  CONSTRAINT `fk_pw_history_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `pw_history` (`id`,`user_id`,`hash`,`created_at`) VALUES (1,1,'$2b$10$wPKqxikl5q1U6JOm7.f5juqsdfRz0sYdequAiSBQ6wcbvTybLv5rG','2026-11-05 20:13:53');
INSERT INTO `pw_history` (`id`,`user_id`,`hash`,`created_at`) VALUES (2,2,'$2b$10$C5W7oRmx3lXo7K0OKb.wneViLswRYG/QGA8OfAJ2N3TTAX9ZqccIy','2026-11-05 20:13:53');
INSERT INTO `pw_history` (`id`,`user_id`,`hash`,`created_at`) VALUES (3,3,'$2b$10$xh/c1WdDxKggS6iF6EFsbeNrqH9XaYgGxxADG45fUyFMI0wLqnpK.','2026-11-09 17:58:49');
INSERT INTO `pw_history` (`id`,`user_id`,`hash`,`created_at`) VALUES (4,4,'$2b$10$RlrQBRFT9dzRwOpnOwONS.l9Hm2edcGJ6UqUk.QMr6DMRwzuv/Xhq','2026-11-25 13:26:05');
INSERT INTO `pw_history` (`id`,`user_id`,`hash`,`created_at`) VALUES (5,4,'$2b$10$keAG4xaeUrSM4u9XmcQC0OEzyQs.onI/1h.6AwrsIOnmlIVQnN/4e','2026-12-03 16:09:05');
INSERT INTO `pw_history` (`id`,`user_id`,`hash`,`created_at`) VALUES (6,1,'','2026-12-06 19:46:36');
INSERT INTO `pw_history` (`id`,`user_id`,`hash`,`created_at`) VALUES (7,2,'.HVbMOmHeDEp7FU.IOrcOe/TPl.4jDt6e1a.meAAS74Oth2x6','2026-12-06 19:46:36');
INSERT INTO `pw_history` (`id`,`user_id`,`hash`,`created_at`) VALUES (8,4,'/Asz6c0Z0HIq','2026-12-06 19:46:36');
INSERT INTO `pw_history` (`id`,`user_id`,`hash`,`created_at`) VALUES (9,1,'$2b$10$DwRImYDNNNWGRNBXUsTr8eujrWEp7cf8d402DigypELk4iX9ggx0C','2026-12-06 19:47:35');
INSERT INTO `pw_history` (`id`,`user_id`,`hash`,`created_at`) VALUES (10,2,'$2b$10$4pazcFw.62rvBfHGiTs1J.xZ3eUpiXv9wVz9EwOo3jMGOOoH5fuyW','2026-12-06 19:47:35');
INSERT INTO `pw_history` (`id`,`user_id`,`hash`,`created_at`) VALUES (11,4,'$2b$10$JYZyaI2jT6Em7kYKlREdcOzUp/60Q5qJ1ryQoMBP3bMD0SeEttbAS','2026-12-06 19:47:35');
INSERT INTO `pw_history` (`id`,`user_id`,`hash`,`created_at`) VALUES (12,5,'$2b$10$qg.iyvdPccPl8rBmYLloPuftjV5lPvE1P2Z3D0NtPaWQQ5K5H8w5y','2026-12-08 11:25:34');
INSERT INTO `pw_history` (`id`,`user_id`,`hash`,`created_at`) VALUES (13,5,'$2b$10$VuQCE5uI7Bq8.GG7APWx3.ZHGAMWJH/HscX1A03dFm72XIxXnzRha','2026-12-08 11:34:12');
INSERT INTO `pw_history` (`id`,`user_id`,`hash`,`created_at`) VALUES (14,6,'$2a$10$qSN8Zxrlb7gnjQRaQdtDhe5RNV.Gl7uhET4g04fWbAW7n8uuiaDAy','2026-12-12 14:51:28');
-- sessions
CREATE TABLE IF NOT EXISTS `sessions` (
  `token_hash` char(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  `expires` bigint unsigned NOT NULL,
  PRIMARY KEY (`token_hash`),
  KEY `idx_sessions_user` (`user_id`),
  KEY `idx_sessions_expiry` (`expires`),
  CONSTRAINT `fk_sessions_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `sessions` (`token_hash`,`user_id`,`expires`) VALUES ('6acb8c4c9654c61826b61f35d3c6d8aeac5c9d6c70d2e60dffa747a13955e04e',1,1797069699461);
INSERT INTO `sessions` (`token_hash`,`user_id`,`expires`) VALUES ('7142c213cbd56f9b3223371ec3b8ff8997daa1982be8edf581c5430089b288e4',6,1797069671502);
-- services
CREATE TABLE IF NOT EXISTS `services` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `price` int unsigned NOT NULL,
  `discount_price` int unsigned DEFAULT NULL,
  `minutes` smallint unsigned NOT NULL,
  `image_path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT '1',
  `sort_order` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_services_name` (`name`),
  KEY `idx_services_active_sort` (`active`,`sort_order`,`id`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
INSERT INTO `services` (`id`,`name`,`description`,`price`,`discount_price`,`minutes`,`image_path`,`active`,`sort_order`) VALUES (1,'Potong Rambut Wanita','Potongan rambut yang disesuaikan dengan bentuk wajah, tekstur rambut, dan gaya yang kamu inginkan.',75000,NULL,45,'/images/services/potong-rambut-wanita-1.jpg',1,1);
INSERT INTO `services` (`id`,`name`,`description`,`price`,`discount_price`,`minutes`,`image_path`,`active`,`sort_order`) VALUES (2,'Potong Rambut Pria','Potong dan rapikan rambut dengan gaya pilihanmu, dilengkapi finishing agar tampak bersih dan rapi.',50000,NULL,30,'/images/services/potong-rambut-pria-2.jpg',1,2);
INSERT INTO `services` (`id`,`name`,`description`,`price`,`discount_price`,`minutes`,`image_path`,`active`,`sort_order`) VALUES (3,'Hair Wash','Keramas dan bilas rambut dengan pijatan lembut untuk membantu membersihkan kulit kepala dan menyegarkan rambut.',35000,NULL,30,'/images/services/hair-wash-3.jpg',1,3);
INSERT INTO `services` (`id`,`name`,`description`,`price`,`discount_price`,`minutes`,`image_path`,`active`,`sort_order`) VALUES (4,'Creambath','Perawatan rambut dengan krim bernutrisi dan pijatan kulit kepala untuk membantu rambut terasa lebih lembut dan rileks.',120000,NULL,60,'/images/services/creambath-4.jpg',1,4);
INSERT INTO `services` (`id`,`name`,`description`,`price`,`discount_price`,`minutes`,`image_path`,`active`,`sort_order`) VALUES (5,'Hair Spa','Perawatan intensif dengan masker rambut dan pijatan untuk membantu menjaga kelembapan serta kilau rambut.',150000,NULL,60,'/images/services/164677e6-4157-4d8e-b9d2-8858ea3bedce.jpg',1,5);
INSERT INTO `services` (`id`,`name`,`description`,`price`,`discount_price`,`minutes`,`image_path`,`active`,`sort_order`) VALUES (6,'Hair Mask','Masker rambut bernutrisi untuk membantu merawat rambut kering atau kusam agar terasa lebih halus.',130000,NULL,45,'/images/services/hair-mask-6.jpg',1,6);
INSERT INTO `services` (`id`,`name`,`description`,`price`,`discount_price`,`minutes`,`image_path`,`active`,`sort_order`) VALUES (7,'Hair Coloring Basic','Pewarnaan rambut satu warna dengan pilihan warna yang dikonsultasikan terlebih dahulu bersama stylist.',350000,NULL,120,'/images/services/hair-coloring-basic-7.jpg',1,7);
INSERT INTO `services` (`id`,`name`,`description`,`price`,`discount_price`,`minutes`,`image_path`,`active`,`sort_order`) VALUES (8,'Hair Coloring Premium','Pewarnaan rambut premium dengan konsultasi warna dan aplikasi lebih detail untuk hasil yang lebih personal.',550000,NULL,180,'/images/services/hair-coloring-premium-8.jpg',1,8);
INSERT INTO `services` (`id`,`name`,`description`,`price`,`discount_price`,`minutes`,`image_path`,`active`,`sort_order`) VALUES (9,'Highlight Rambut','Teknik pewarnaan pada beberapa bagian rambut untuk memberi dimensi dan aksen warna.',450000,NULL,180,'/images/services/highlight-rambut-9.jpg',1,9);
INSERT INTO `services` (`id`,`name`,`description`,`price`,`discount_price`,`minutes`,`image_path`,`active`,`sort_order`) VALUES (10,'Bleaching','Proses mencerahkan warna rambut sebagai persiapan warna tertentu, dengan konsultasi kondisi rambut sebelumnya.',600000,NULL,180,'/images/services/bleaching-10.jpg',1,10);
INSERT INTO `services` (`id`,`name`,`description`,`price`,`discount_price`,`minutes`,`image_path`,`active`,`sort_order`) VALUES (11,'Smoothing','Perawatan pelurusan untuk membantu rambut tampak lebih halus dan mudah diatur.',450000,NULL,150,'/images/services/smoothing-11.jpg',1,11);
INSERT INTO `services` (`id`,`name`,`description`,`price`,`discount_price`,`minutes`,`image_path`,`active`,`sort_order`) VALUES (12,'Rebonding','Perawatan pelurusan rambut untuk hasil yang tampak lebih lurus, rapi, dan tahan lama.',500000,NULL,180,'/images/services/rebonding-12.jpg',1,12);
INSERT INTO `services` (`id`,`name`,`description`,`price`,`discount_price`,`minutes`,`image_path`,`active`,`sort_order`) VALUES (13,'Keratin Treatment','Perawatan keratin untuk membantu menghaluskan tampilan rambut dan mengurangi kesan kusut.',700000,NULL,180,'/images/services/keratin-treatment-13.jpg',1,13);
INSERT INTO `services` (`id`,`name`,`description`,`price`,`discount_price`,`minutes`,`image_path`,`active`,`sort_order`) VALUES (14,'Hair Extension','Penambahan rambut untuk memberi panjang atau volume sesuai gaya dan warna yang dikonsultasikan.',800000,NULL,180,'/images/services/hair-extension-14.jpg',1,14);
INSERT INTO `services` (`id`,`name`,`description`,`price`,`discount_price`,`minutes`,`image_path`,`active`,`sort_order`) VALUES (15,'Hair Styling','Penataan rambut untuk acara atau aktivitas khusus sesuai inspirasi gaya pilihanmu.',100000,NULL,60,'/images/services/hair-styling-15.jpg',1,15);
INSERT INTO `services` (`id`,`name`,`description`,`price`,`discount_price`,`minutes`,`image_path`,`active`,`sort_order`) VALUES (16,'Blow Dry','Pengeringan sekaligus penataan dengan blow dryer untuk hasil rambut yang lebih bervolume dan rapi.',80000,NULL,45,'/images/services/blow-dry-16.jpg',1,16);
INSERT INTO `services` (`id`,`name`,`description`,`price`,`discount_price`,`minutes`,`image_path`,`active`,`sort_order`) VALUES (17,'Manicure','Perawatan kuku tangan meliputi merapikan bentuk kuku, membersihkan kutikula, dan merawat tangan.',100000,NULL,45,'/images/services/manicure-17.jpg',1,17);
INSERT INTO `services` (`id`,`name`,`description`,`price`,`discount_price`,`minutes`,`image_path`,`active`,`sort_order`) VALUES (18,'Pedicure','Perawatan kuku kaki meliputi merapikan kuku, membersihkan area kuku, dan perawatan kaki yang menenangkan.',100000,NULL,45,'/images/services/pedicure-18.jpg',1,18);
INSERT INTO `services` (`id`,`name`,`description`,`price`,`discount_price`,`minutes`,`image_path`,`active`,`sort_order`) VALUES (19,'Manicure Pedicure Paket','Paket perawatan lengkap untuk kuku tangan dan kaki agar tampak rapi dan terawat.',180000,NULL,75,'/images/services/manicure-pedicure-paket-19.jpg',1,19);
INSERT INTO `services` (`id`,`name`,`description`,`price`,`discount_price`,`minutes`,`image_path`,`active`,`sort_order`) VALUES (20,'Nail Art Basic','Hiasan kuku dengan desain sederhana dan pilihan warna yang dapat disesuaikan.',150000,NULL,60,'/images/services/nail-art-basic-20.jpg',1,20);
INSERT INTO `services` (`id`,`name`,`description`,`price`,`discount_price`,`minutes`,`image_path`,`active`,`sort_order`) VALUES (21,'Nail Art Premium','Desain nail art lebih detail dengan pilihan dekorasi dan sentuhan artistik sesuai inspirasimu.',300000,NULL,90,'/images/services/nail-art-premium-21.jpg',1,21);
INSERT INTO `services` (`id`,`name`,`description`,`price`,`discount_price`,`minutes`,`image_path`,`active`,`sort_order`) VALUES (22,'Eyebrow Shaping','Merapikan bentuk alis agar terlihat seimbang dan sesuai dengan karakter wajah.',75000,NULL,30,'/images/services/eyebrow-shaping-22.jpg',1,22);
INSERT INTO `services` (`id`,`name`,`description`,`price`,`discount_price`,`minutes`,`image_path`,`active`,`sort_order`) VALUES (23,'Eyelash Extension','Aplikasi extension bulu mata untuk memberi tampilan lebih lentik dan bervolume.',250000,NULL,120,'/images/services/eyelash-extension-23.jpg',1,23);
INSERT INTO `services` (`id`,`name`,`description`,`price`,`discount_price`,`minutes`,`image_path`,`active`,`sort_order`) VALUES (24,'Facial Basic','Perawatan wajah dasar meliputi pembersihan dan perawatan kulit agar terasa lebih segar.',150000,NULL,60,'/images/services/facial-basic-24.jpg',1,24);
INSERT INTO `services` (`id`,`name`,`description`,`price`,`discount_price`,`minutes`,`image_path`,`active`,`sort_order`) VALUES (25,'Facial Acne','Perawatan wajah yang difokuskan untuk kulit berjerawat dengan tahapan yang disesuaikan kondisi kulit.',250000,NULL,75,'/images/services/facial-acne-25.jpg',1,25);
INSERT INTO `services` (`id`,`name`,`description`,`price`,`discount_price`,`minutes`,`image_path`,`active`,`sort_order`) VALUES (26,'Facial Brightening','Perawatan wajah untuk membantu kulit tampak lebih cerah dan terasa lebih segar.',300000,NULL,75,'/images/services/facial-brightening-26.jpg',1,26);
INSERT INTO `services` (`id`,`name`,`description`,`price`,`discount_price`,`minutes`,`image_path`,`active`,`sort_order`) VALUES (27,'Totok Wajah','Pijatan lembut pada titik-titik wajah untuk membantu memberi sensasi rileks dan menyegarkan.',175000,NULL,45,'/images/services/totok-wajah-27.jpg',1,27);
INSERT INTO `services` (`id`,`name`,`description`,`price`,`discount_price`,`minutes`,`image_path`,`active`,`sort_order`) VALUES (28,'Body Scrub','Eksfoliasi tubuh dengan scrub untuk membantu mengangkat sel kulit mati dan membuat kulit terasa lebih halus.',250000,NULL,60,'/images/services/body-scrub-28.jpg',1,28);
INSERT INTO `services` (`id`,`name`,`description`,`price`,`discount_price`,`minutes`,`image_path`,`active`,`sort_order`) VALUES (29,'Body Spa','Rangkaian perawatan tubuh yang menenangkan untuk membantu tubuh terasa rileks dan kulit terawat.',350000,NULL,90,'/images/services/body-spa-29.jpg',1,29);
INSERT INTO `services` (`id`,`name`,`description`,`price`,`discount_price`,`minutes`,`image_path`,`active`,`sort_order`) VALUES (30,'Makeup Party','Riasan untuk pesta atau acara spesial, disesuaikan dengan tema acara dan gaya yang kamu inginkan.',500000,NULL,120,'/images/services/makeup-party-30.jpg',1,30);
-- bookings
CREATE TABLE IF NOT EXISTS `bookings` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `service_id` bigint unsigned NOT NULL,
  `booking_date` date NOT NULL,
  `booking_time` time NOT NULL,
  `status` enum('menunggu','dikonfirmasi','selesai','batal','ditolak') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'menunggu',
  `stok_dipotong` tinyint(1) NOT NULL DEFAULT '0',
  `rejection_reason` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created` bigint unsigned NOT NULL,
  `price` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_bookings_customer` (`user_id`,`booking_date`,`booking_time`),
  KEY `idx_bookings_slot` (`booking_date`,`booking_time`,`status`),
  KEY `idx_bookings_created` (`user_id`,`created`),
  KEY `fk_bookings_service` (`service_id`),
  CONSTRAINT `fk_bookings_service` FOREIGN KEY (`service_id`) REFERENCES `services` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `fk_bookings_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `bookings` (`id`,`user_id`,`service_id`,`booking_date`,`booking_time`,`status`,`stok_dipotong`,`rejection_reason`,`created`,`price`) VALUES (1,3,9,'2026-11-10','10:20:00','selesai',0,NULL,1794222005919,450000);
INSERT INTO `bookings` (`id`,`user_id`,`service_id`,`booking_date`,`booking_time`,`status`,`stok_dipotong`,`rejection_reason`,`created`,`price`) VALUES (2,4,1,'2026-12-04','10:00:00','menunggu',0,NULL,1796288591705,75000);
INSERT INTO `bookings` (`id`,`user_id`,`service_id`,`booking_date`,`booking_time`,`status`,`stok_dipotong`,`rejection_reason`,`created`,`price`) VALUES (3,5,1,'2026-12-09','11:00:00','dikonfirmasi',1,NULL,1796704344447,75000);
INSERT INTO `bookings` (`id`,`user_id`,`service_id`,`booking_date`,`booking_time`,`status`,`stok_dipotong`,`rejection_reason`,`created`,`price`) VALUES (4,5,4,'2026-12-09','11:00:00','ditolak',0,'stok kurang',1796704344447,120000);
-- inventory
CREATE TABLE IF NOT EXISTS `inventory` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nama_barang` varchar(160) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `kategori` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `jenis` enum('habis_pakai','alat') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `satuan` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `stok` decimal(10,2) unsigned NOT NULL DEFAULT '0.00',
  `stok_minimum` decimal(10,2) unsigned NOT NULL DEFAULT '0.00',
  `deleted_at` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_inventory_nama_barang` (`nama_barang`),
  KEY `idx_inventory_kategori` (`kategori`,`deleted_at`),
  KEY `idx_inventory_stok` (`stok`,`stok_minimum`)
) ENGINE=InnoDB AUTO_INCREMENT=99 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
INSERT INTO `inventory` (`id`,`nama_barang`,`kategori`,`jenis`,`satuan`,`stok`,`stok_minimum`,`deleted_at`,`created_at`,`updated_at`) VALUES (1,'Shampoo','Rambut','habis_pakai','ml','0.00','5.00',NULL,'2026-11-12 16:24:15','2026-12-08 11:38:16');
INSERT INTO `inventory` (`id`,`nama_barang`,`kategori`,`jenis`,`satuan`,`stok`,`stok_minimum`,`deleted_at`,`created_at`,`updated_at`) VALUES (2,'Conditioner','Rambut','habis_pakai','ml','20.00','5.00',NULL,'2026-11-12 16:24:15','2026-11-12 17:37:05');
INSERT INTO `inventory` (`id`,`nama_barang`,`kategori`,`jenis`,`satuan`,`stok`,`stok_minimum`,`deleted_at`,`created_at`,`updated_at`) VALUES (3,'Creambath Cream','Rambut','habis_pakai','gram','20.00','5.00',NULL,'2026-11-12 16:24:15','2026-11-12 17:37:07');
INSERT INTO `inventory` (`id`,`nama_barang`,`kategori`,`jenis`,`satuan`,`stok`,`stok_minimum`,`deleted_at`,`created_at`,`updated_at`) VALUES (4,'Hair Spa Cream','Rambut','habis_pakai','gram','20.00','5.00',NULL,'2026-11-12 16:24:15','2026-11-12 17:37:19');
INSERT INTO `inventory` (`id`,`nama_barang`,`kategori`,`jenis`,`satuan`,`stok`,`stok_minimum`,`deleted_at`,`created_at`,`updated_at`) VALUES (5,'Hair Mask','Rambut','habis_pakai','gram','20.00','5.00',NULL,'2026-11-12 16:24:15','2026-11-12 17:37:17');
INSERT INTO `inventory` (`id`,`nama_barang`,`kategori`,`jenis`,`satuan`,`stok`,`stok_minimum`,`deleted_at`,`created_at`,`updated_at`) VALUES (6,'Hair Color','Rambut','habis_pakai','tube','20.00','1.00',NULL,'2026-11-12 16:24:15','2026-11-12 17:37:13');
INSERT INTO `inventory` (`id`,`nama_barang`,`kategori`,`jenis`,`satuan`,`stok`,`stok_minimum`,`deleted_at`,`created_at`,`updated_at`) VALUES (7,'Developer','Rambut','habis_pakai','ml','20.00','5.00',NULL,'2026-11-12 16:24:15','2026-11-12 17:37:08');
INSERT INTO `inventory` (`id`,`nama_barang`,`kategori`,`jenis`,`satuan`,`stok`,`stok_minimum`,`deleted_at`,`created_at`,`updated_at`) VALUES (8,'Toner Rambut','Rambut','habis_pakai','ml','20.00','5.00',NULL,'2026-11-12 16:24:15','2026-11-12 17:37:34');
INSERT INTO `inventory` (`id`,`nama_barang`,`kategori`,`jenis`,`satuan`,`stok`,`stok_minimum`,`deleted_at`,`created_at`,`updated_at`) VALUES (9,'Bleaching Powder','Rambut','habis_pakai','gram','20.00','5.00',NULL,'2026-11-12 16:24:15','2026-11-12 17:37:00');
INSERT INTO `inventory` (`id`,`nama_barang`,`kategori`,`jenis`,`satuan`,`stok`,`stok_minimum`,`deleted_at`,`created_at`,`updated_at`) VALUES (10,'Smoothing Cream','Rambut','habis_pakai','gram','20.00','5.00',NULL,'2026-11-12 16:24:15','2026-11-12 17:37:33');
INSERT INTO `inventory` (`id`,`nama_barang`,`kategori`,`jenis`,`satuan`,`stok`,`stok_minimum`,`deleted_at`,`created_at`,`updated_at`) VALUES (11,'Rebonding Cream','Rambut','habis_pakai','gram','20.00','5.00',NULL,'2026-11-12 16:24:15','2026-11-12 17:37:29');
INSERT INTO `inventory` (`id`,`nama_barang`,`kategori`,`jenis`,`satuan`,`stok`,`stok_minimum`,`deleted_at`,`created_at`,`updated_at`) VALUES (12,'Neutralizer','Rambut','habis_pakai','ml','20.00','5.00',NULL,'2026-11-12 16:24:15','2026-11-12 17:37:27');
INSERT INTO `inventory` (`id`,`nama_barang`,`kategori`,`jenis`,`satuan`,`stok`,`stok_minimum`,`deleted_at`,`created_at`,`updated_at`) VALUES (13,'Keratin Treatment','Rambut','habis_pakai','ml','20.00','5.00',NULL,'2026-11-12 16:24:15','2026-11-12 17:37:24');
INSERT INTO `inventory` (`id`,`nama_barang`,`kategori`,`jenis`,`satuan`,`stok`,`stok_minimum`,`deleted_at`,`created_at`,`updated_at`) VALUES (14,'Hair Extension','Rambut','habis_pakai','helai','20.00','1.00',NULL,'2026-11-12 16:24:15','2026-11-12 17:37:16');
INSERT INTO `inventory` (`id`,`nama_barang`,`kategori`,`jenis`,`satuan`,`stok`,`stok_minimum`,`deleted_at`,`created_at`,`updated_at`) VALUES (15,'Extension Ring','Rambut','habis_pakai','pcs','20.00','1.00',NULL,'2026-11-12 16:24:15','2026-11-12 17:37:10');
INSERT INTO `inventory` (`id`,`nama_barang`,`kategori`,`jenis`,`satuan`,`stok`,`stok_minimum`,`deleted_at`,`created_at`,`updated_at`) VALUES (16,'Hair Spray','Rambut','habis_pakai','kali pakai','20.00','1.00',NULL,'2026-11-12 16:24:15','2026-11-12 17:37:21');
INSERT INTO `inventory` (`id`,`nama_barang`,`kategori`,`jenis`,`satuan`,`stok`,`stok_minimum`,`deleted_at`,`created_at`,`updated_at`) VALUES (17,'Hair Wax','Rambut','habis_pakai','gram','20.00','5.00',NULL,'2026-11-12 16:24:15','2026-11-12 17:37:23');
INSERT INTO `inventory` (`id`,`nama_barang`,`kategori`,`jenis`,`satuan`,`stok`,`stok_minimum`,`deleted_at`,`created_at`,`updated_at`) VALUES (18,'Sisir','Rambut','alat','pcs','20.00','1.00',NULL,'2026-11-12 16:24:15','2026-11-12 17:37:32');
INSERT INTO `inventory` (`id`,`nama_barang`,`kategori`,`jenis`,`satuan`,`stok`,`stok_minimum`,`deleted_at`,`created_at`,`updated_at`) VALUES (19,'Gunting','Rambut','alat','pcs','20.00','1.00',NULL,'2026-11-12 16:24:15','2026-11-12 17:37:14');
INSERT INTO `inventory` (`id`,`nama_barang`,`kategori`,`jenis`,`satuan`,`stok`,`stok_minimum`,`deleted_at`,`created_at`,`updated_at`) VALUES (20,'Nail Polish','Kuku','habis_pakai','botol','20.00','1.00',NULL,'2026-11-12 16:24:15','2026-11-12 17:36:36');
INSERT INTO `inventory` (`id`,`nama_barang`,`kategori`,`jenis`,`satuan`,`stok`,`stok_minimum`,`deleted_at`,`created_at`,`updated_at`) VALUES (21,'Cuticle Oil','Kuku','habis_pakai','ml','20.00','5.00',NULL,'2026-11-12 16:24:15','2026-11-12 17:36:23');
INSERT INTO `inventory` (`id`,`nama_barang`,`kategori`,`jenis`,`satuan`,`stok`,`stok_minimum`,`deleted_at`,`created_at`,`updated_at`) VALUES (22,'Gel Polish','Kuku','habis_pakai','botol','20.00','1.00',NULL,'2026-11-12 16:24:15','2026-11-12 17:36:28');
INSERT INTO `inventory` (`id`,`nama_barang`,`kategori`,`jenis`,`satuan`,`stok`,`stok_minimum`,`deleted_at`,`created_at`,`updated_at`) VALUES (23,'Rhinestones','Kuku','habis_pakai','pcs','20.00','1.00',NULL,'2026-11-12 16:24:15','2026-11-12 17:36:42');
INSERT INTO `inventory` (`id`,`nama_barang`,`kategori`,`jenis`,`satuan`,`stok`,`stok_minimum`,`deleted_at`,`created_at`,`updated_at`) VALUES (24,'Nail File','Kuku','alat','pcs','20.00','1.00',NULL,'2026-11-12 16:24:15','2026-11-12 17:36:34');
INSERT INTO `inventory` (`id`,`nama_barang`,`kategori`,`jenis`,`satuan`,`stok`,`stok_minimum`,`deleted_at`,`created_at`,`updated_at`) VALUES (25,'Nail Art Brush','Kuku','alat','pcs','20.00','1.00',NULL,'2026-11-12 16:24:15','2026-11-12 17:36:32');
INSERT INTO `inventory` (`id`,`nama_barang`,`kategori`,`jenis`,`satuan`,`stok`,`stok_minimum`,`deleted_at`,`created_at`,`updated_at`) VALUES (26,'Peralatan Manicure Pedicure','Kuku','alat','set','20.00','1.00',NULL,'2026-11-12 16:24:15','2026-11-12 17:36:38');
INSERT INTO `inventory` (`id`,`nama_barang`,`kategori`,`jenis`,`satuan`,`stok`,`stok_minimum`,`deleted_at`,`created_at`,`updated_at`) VALUES (27,'Eyebrow Pencil','Mata & Alis','habis_pakai','pcs','20.00','1.00',NULL,'2026-11-12 16:24:15','2026-11-12 17:36:52');
INSERT INTO `inventory` (`id`,`nama_barang`,`kategori`,`jenis`,`satuan`,`stok`,`stok_minimum`,`deleted_at`,`created_at`,`updated_at`) VALUES (28,'Eyelash Extension','Mata & Alis','habis_pakai','set','20.00','1.00',NULL,'2026-11-12 16:24:15','2026-11-12 17:36:57');
INSERT INTO `inventory` (`id`,`nama_barang`,`kategori`,`jenis`,`satuan`,`stok`,`stok_minimum`,`deleted_at`,`created_at`,`updated_at`) VALUES (29,'Eyelash Glue','Mata & Alis','habis_pakai','botol','20.00','1.00',NULL,'2026-11-12 16:24:15','2026-11-12 17:36:59');
INSERT INTO `inventory` (`id`,`nama_barang`,`kategori`,`jenis`,`satuan`,`stok`,`stok_minimum`,`deleted_at`,`created_at`,`updated_at`) VALUES (30,'Eyebrow Razor','Mata & Alis','alat','pcs','20.00','1.00',NULL,'2026-11-12 16:24:15','2026-11-12 17:36:54');
INSERT INTO `inventory` (`id`,`nama_barang`,`kategori`,`jenis`,`satuan`,`stok`,`stok_minimum`,`deleted_at`,`created_at`,`updated_at`) VALUES (31,'Cleanser','Wajah & Badan','habis_pakai','ml','20.00','5.00',NULL,'2026-11-12 16:24:15','2026-11-12 17:37:45');
INSERT INTO `inventory` (`id`,`nama_barang`,`kategori`,`jenis`,`satuan`,`stok`,`stok_minimum`,`deleted_at`,`created_at`,`updated_at`) VALUES (32,'Toner Wajah','Wajah & Badan','habis_pakai','ml','20.00','5.00',NULL,'2026-11-12 16:24:15','2026-11-12 17:37:51');
INSERT INTO `inventory` (`id`,`nama_barang`,`kategori`,`jenis`,`satuan`,`stok`,`stok_minimum`,`deleted_at`,`created_at`,`updated_at`) VALUES (33,'Facial Mask','Wajah & Badan','habis_pakai','sachet','20.00','1.00',NULL,'2026-11-12 16:24:15','2026-11-12 17:37:46');
INSERT INTO `inventory` (`id`,`nama_barang`,`kategori`,`jenis`,`satuan`,`stok`,`stok_minimum`,`deleted_at`,`created_at`,`updated_at`) VALUES (34,'Acne Treatment','Wajah & Badan','habis_pakai','ml','20.00','5.00',NULL,'2026-11-12 16:24:15','2026-11-12 17:37:36');
INSERT INTO `inventory` (`id`,`nama_barang`,`kategori`,`jenis`,`satuan`,`stok`,`stok_minimum`,`deleted_at`,`created_at`,`updated_at`) VALUES (35,'Brightening Serum','Wajah & Badan','habis_pakai','ml','20.00','5.00',NULL,'2026-11-12 16:24:15','2026-11-12 17:37:44');
INSERT INTO `inventory` (`id`,`nama_barang`,`kategori`,`jenis`,`satuan`,`stok`,`stok_minimum`,`deleted_at`,`created_at`,`updated_at`) VALUES (36,'Massage Cream','Wajah & Badan','habis_pakai','gram','20.00','5.00',NULL,'2026-11-12 16:24:15','2026-11-12 17:37:48');
INSERT INTO `inventory` (`id`,`nama_barang`,`kategori`,`jenis`,`satuan`,`stok`,`stok_minimum`,`deleted_at`,`created_at`,`updated_at`) VALUES (37,'Massage Oil','Wajah & Badan','habis_pakai','ml','20.00','5.00',NULL,'2026-11-12 16:24:15','2026-11-12 17:37:50');
INSERT INTO `inventory` (`id`,`nama_barang`,`kategori`,`jenis`,`satuan`,`stok`,`stok_minimum`,`deleted_at`,`created_at`,`updated_at`) VALUES (38,'Body Scrub','Wajah & Badan','habis_pakai','gram','20.00','5.00',NULL,'2026-11-12 16:24:15','2026-11-12 17:37:42');
INSERT INTO `inventory` (`id`,`nama_barang`,`kategori`,`jenis`,`satuan`,`stok`,`stok_minimum`,`deleted_at`,`created_at`,`updated_at`) VALUES (39,'Body Lotion','Wajah & Badan','habis_pakai','ml','20.00','5.00',NULL,'2026-11-12 16:24:15','2026-11-12 17:37:37');
INSERT INTO `inventory` (`id`,`nama_barang`,`kategori`,`jenis`,`satuan`,`stok`,`stok_minimum`,`deleted_at`,`created_at`,`updated_at`) VALUES (40,'Body Mask','Wajah & Badan','habis_pakai','gram','20.00','5.00',NULL,'2026-11-12 16:24:15','2026-11-12 17:37:39');
INSERT INTO `inventory` (`id`,`nama_barang`,`kategori`,`jenis`,`satuan`,`stok`,`stok_minimum`,`deleted_at`,`created_at`,`updated_at`) VALUES (41,'Foundation','Makeup','habis_pakai','gram','20.00','5.00',NULL,'2026-11-12 16:24:15','2026-11-12 17:36:45');
INSERT INTO `inventory` (`id`,`nama_barang`,`kategori`,`jenis`,`satuan`,`stok`,`stok_minimum`,`deleted_at`,`created_at`,`updated_at`) VALUES (42,'Powder','Makeup','habis_pakai','gram','22.00','5.00',NULL,'2026-11-12 16:24:15','2026-12-03 16:12:40');
INSERT INTO `inventory` (`id`,`nama_barang`,`kategori`,`jenis`,`satuan`,`stok`,`stok_minimum`,`deleted_at`,`created_at`,`updated_at`) VALUES (43,'Eyeshadow','Makeup','habis_pakai','palette','20.00','1.00',NULL,'2026-11-12 16:24:15','2026-11-12 17:36:44');
INSERT INTO `inventory` (`id`,`nama_barang`,`kategori`,`jenis`,`satuan`,`stok`,`stok_minimum`,`deleted_at`,`created_at`,`updated_at`) VALUES (44,'Lipstick','Makeup','habis_pakai','pcs','20.00','1.00',NULL,'2026-11-12 16:24:15','2026-11-12 17:36:48');
INSERT INTO `inventory` (`id`,`nama_barang`,`kategori`,`jenis`,`satuan`,`stok`,`stok_minimum`,`deleted_at`,`created_at`,`updated_at`) VALUES (54,'Lip balm','Makeup','habis_pakai','pcs','10.00','5.00','2026-12-12 15:02:05','2026-12-08 11:53:03','2026-12-12 15:02:05');
-- service_materials
CREATE TABLE IF NOT EXISTS `service_materials` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `service_id` bigint unsigned NOT NULL,
  `inventory_id` bigint unsigned NOT NULL,
  `jumlah_pakai` decimal(10,2) unsigned NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_service_material` (`service_id`,`inventory_id`),
  KEY `idx_service_material_inventory` (`inventory_id`),
  CONSTRAINT `fk_service_material_inventory` FOREIGN KEY (`inventory_id`) REFERENCES `inventory` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `fk_service_material_service` FOREIGN KEY (`service_id`) REFERENCES `services` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=217 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
INSERT INTO `service_materials` (`id`,`service_id`,`inventory_id`,`jumlah_pakai`) VALUES (1,1,1,'20.00');
INSERT INTO `service_materials` (`id`,`service_id`,`inventory_id`,`jumlah_pakai`) VALUES (2,1,18,'1.00');
INSERT INTO `service_materials` (`id`,`service_id`,`inventory_id`,`jumlah_pakai`) VALUES (3,1,19,'1.00');
INSERT INTO `service_materials` (`id`,`service_id`,`inventory_id`,`jumlah_pakai`) VALUES (4,2,1,'20.00');
INSERT INTO `service_materials` (`id`,`service_id`,`inventory_id`,`jumlah_pakai`) VALUES (5,2,18,'1.00');
INSERT INTO `service_materials` (`id`,`service_id`,`inventory_id`,`jumlah_pakai`) VALUES (6,2,19,'1.00');
INSERT INTO `service_materials` (`id`,`service_id`,`inventory_id`,`jumlah_pakai`) VALUES (7,3,1,'20.00');
INSERT INTO `service_materials` (`id`,`service_id`,`inventory_id`,`jumlah_pakai`) VALUES (8,3,2,'15.00');
INSERT INTO `service_materials` (`id`,`service_id`,`inventory_id`,`jumlah_pakai`) VALUES (9,16,1,'20.00');
INSERT INTO `service_materials` (`id`,`service_id`,`inventory_id`,`jumlah_pakai`) VALUES (10,16,2,'15.00');
INSERT INTO `service_materials` (`id`,`service_id`,`inventory_id`,`jumlah_pakai`) VALUES (11,4,1,'20.00');
INSERT INTO `service_materials` (`id`,`service_id`,`inventory_id`,`jumlah_pakai`) VALUES (12,4,3,'30.00');
INSERT INTO `service_materials` (`id`,`service_id`,`inventory_id`,`jumlah_pakai`) VALUES (13,5,1,'20.00');
INSERT INTO `service_materials` (`id`,`service_id`,`inventory_id`,`jumlah_pakai`) VALUES (14,5,4,'30.00');
INSERT INTO `service_materials` (`id`,`service_id`,`inventory_id`,`jumlah_pakai`) VALUES (15,6,1,'20.00');
INSERT INTO `service_materials` (`id`,`service_id`,`inventory_id`,`jumlah_pakai`) VALUES (16,6,5,'30.00');
INSERT INTO `service_materials` (`id`,`service_id`,`inventory_id`,`jumlah_pakai`) VALUES (17,7,6,'1.00');
INSERT INTO `service_materials` (`id`,`service_id`,`inventory_id`,`jumlah_pakai`) VALUES (18,7,7,'60.00');
INSERT INTO `service_materials` (`id`,`service_id`,`inventory_id`,`jumlah_pakai`) VALUES (19,8,6,'1.00');
INSERT INTO `service_materials` (`id`,`service_id`,`inventory_id`,`jumlah_pakai`) VALUES (20,8,7,'60.00');
INSERT INTO `service_materials` (`id`,`service_id`,`inventory_id`,`jumlah_pakai`) VALUES (21,8,8,'30.00');
INSERT INTO `service_materials` (`id`,`service_id`,`inventory_id`,`jumlah_pakai`) VALUES (22,9,9,'40.00');
INSERT INTO `service_materials` (`id`,`service_id`,`inventory_id`,`jumlah_pakai`) VALUES (23,9,7,'60.00');
INSERT INTO `service_materials` (`id`,`service_id`,`inventory_id`,`jumlah_pakai`) VALUES (24,9,6,'1.00');
INSERT INTO `service_materials` (`id`,`service_id`,`inventory_id`,`jumlah_pakai`) VALUES (25,10,9,'30.00');
INSERT INTO `service_materials` (`id`,`service_id`,`inventory_id`,`jumlah_pakai`) VALUES (26,10,7,'60.00');
INSERT INTO `service_materials` (`id`,`service_id`,`inventory_id`,`jumlah_pakai`) VALUES (27,11,10,'60.00');
INSERT INTO `service_materials` (`id`,`service_id`,`inventory_id`,`jumlah_pakai`) VALUES (28,12,11,'60.00');
INSERT INTO `service_materials` (`id`,`service_id`,`inventory_id`,`jumlah_pakai`) VALUES (29,12,12,'60.00');
INSERT INTO `service_materials` (`id`,`service_id`,`inventory_id`,`jumlah_pakai`) VALUES (30,13,13,'30.00');
INSERT INTO `service_materials` (`id`,`service_id`,`inventory_id`,`jumlah_pakai`) VALUES (31,14,14,'10.00');
INSERT INTO `service_materials` (`id`,`service_id`,`inventory_id`,`jumlah_pakai`) VALUES (32,14,15,'10.00');
INSERT INTO `service_materials` (`id`,`service_id`,`inventory_id`,`jumlah_pakai`) VALUES (33,15,16,'1.00');
INSERT INTO `service_materials` (`id`,`service_id`,`inventory_id`,`jumlah_pakai`) VALUES (34,15,17,'5.00');
INSERT INTO `service_materials` (`id`,`service_id`,`inventory_id`,`jumlah_pakai`) VALUES (35,17,20,'0.10');
INSERT INTO `service_materials` (`id`,`service_id`,`inventory_id`,`jumlah_pakai`) VALUES (36,17,24,'1.00');
INSERT INTO `service_materials` (`id`,`service_id`,`inventory_id`,`jumlah_pakai`) VALUES (37,17,21,'2.00');
INSERT INTO `service_materials` (`id`,`service_id`,`inventory_id`,`jumlah_pakai`) VALUES (38,18,20,'0.10');
INSERT INTO `service_materials` (`id`,`service_id`,`inventory_id`,`jumlah_pakai`) VALUES (39,18,24,'1.00');
INSERT INTO `service_materials` (`id`,`service_id`,`inventory_id`,`jumlah_pakai`) VALUES (40,18,21,'2.00');
INSERT INTO `service_materials` (`id`,`service_id`,`inventory_id`,`jumlah_pakai`) VALUES (41,19,26,'1.00');
INSERT INTO `service_materials` (`id`,`service_id`,`inventory_id`,`jumlah_pakai`) VALUES (42,19,20,'0.10');
INSERT INTO `service_materials` (`id`,`service_id`,`inventory_id`,`jumlah_pakai`) VALUES (43,19,21,'2.00');
INSERT INTO `service_materials` (`id`,`service_id`,`inventory_id`,`jumlah_pakai`) VALUES (44,20,22,'0.10');
INSERT INTO `service_materials` (`id`,`service_id`,`inventory_id`,`jumlah_pakai`) VALUES (45,20,25,'1.00');
INSERT INTO `service_materials` (`id`,`service_id`,`inventory_id`,`jumlah_pakai`) VALUES (46,21,22,'0.10');
INSERT INTO `service_materials` (`id`,`service_id`,`inventory_id`,`jumlah_pakai`) VALUES (47,21,23,'10.00');
INSERT INTO `service_materials` (`id`,`service_id`,`inventory_id`,`jumlah_pakai`) VALUES (48,21,25,'1.00');
INSERT INTO `service_materials` (`id`,`service_id`,`inventory_id`,`jumlah_pakai`) VALUES (49,22,30,'1.00');
INSERT INTO `service_materials` (`id`,`service_id`,`inventory_id`,`jumlah_pakai`) VALUES (50,22,27,'0.05');
INSERT INTO `service_materials` (`id`,`service_id`,`inventory_id`,`jumlah_pakai`) VALUES (51,23,28,'1.00');
INSERT INTO `service_materials` (`id`,`service_id`,`inventory_id`,`jumlah_pakai`) VALUES (52,23,29,'0.10');
INSERT INTO `service_materials` (`id`,`service_id`,`inventory_id`,`jumlah_pakai`) VALUES (53,24,31,'5.00');
INSERT INTO `service_materials` (`id`,`service_id`,`inventory_id`,`jumlah_pakai`) VALUES (54,24,32,'5.00');
INSERT INTO `service_materials` (`id`,`service_id`,`inventory_id`,`jumlah_pakai`) VALUES (55,24,33,'1.00');
INSERT INTO `service_materials` (`id`,`service_id`,`inventory_id`,`jumlah_pakai`) VALUES (56,25,31,'5.00');
INSERT INTO `service_materials` (`id`,`service_id`,`inventory_id`,`jumlah_pakai`) VALUES (57,25,34,'3.00');
INSERT INTO `service_materials` (`id`,`service_id`,`inventory_id`,`jumlah_pakai`) VALUES (58,25,33,'1.00');
INSERT INTO `service_materials` (`id`,`service_id`,`inventory_id`,`jumlah_pakai`) VALUES (59,26,31,'5.00');
INSERT INTO `service_materials` (`id`,`service_id`,`inventory_id`,`jumlah_pakai`) VALUES (60,26,35,'3.00');
INSERT INTO `service_materials` (`id`,`service_id`,`inventory_id`,`jumlah_pakai`) VALUES (61,26,33,'1.00');
INSERT INTO `service_materials` (`id`,`service_id`,`inventory_id`,`jumlah_pakai`) VALUES (62,27,36,'20.00');
INSERT INTO `service_materials` (`id`,`service_id`,`inventory_id`,`jumlah_pakai`) VALUES (63,27,37,'15.00');
INSERT INTO `service_materials` (`id`,`service_id`,`inventory_id`,`jumlah_pakai`) VALUES (64,28,38,'50.00');
INSERT INTO `service_materials` (`id`,`service_id`,`inventory_id`,`jumlah_pakai`) VALUES (65,28,39,'20.00');
INSERT INTO `service_materials` (`id`,`service_id`,`inventory_id`,`jumlah_pakai`) VALUES (66,29,38,'50.00');
INSERT INTO `service_materials` (`id`,`service_id`,`inventory_id`,`jumlah_pakai`) VALUES (67,29,37,'15.00');
INSERT INTO `service_materials` (`id`,`service_id`,`inventory_id`,`jumlah_pakai`) VALUES (68,29,40,'50.00');
INSERT INTO `service_materials` (`id`,`service_id`,`inventory_id`,`jumlah_pakai`) VALUES (69,30,41,'3.00');
INSERT INTO `service_materials` (`id`,`service_id`,`inventory_id`,`jumlah_pakai`) VALUES (70,30,42,'2.00');
INSERT INTO `service_materials` (`id`,`service_id`,`inventory_id`,`jumlah_pakai`) VALUES (71,30,43,'0.02');
INSERT INTO `service_materials` (`id`,`service_id`,`inventory_id`,`jumlah_pakai`) VALUES (72,30,44,'0.05');
-- service_optional_materials
CREATE TABLE IF NOT EXISTS `service_optional_materials` (
  `service_id` bigint unsigned NOT NULL,
  `inventory_id` bigint unsigned NOT NULL,
  `jumlah_pakai` decimal(10,2) unsigned NOT NULL,
  `additional_price` int unsigned NOT NULL,
  PRIMARY KEY (`service_id`,`inventory_id`),
  KEY `idx_optional_material_inventory` (`inventory_id`),
  CONSTRAINT `fk_optional_material_inventory` FOREIGN KEY (`inventory_id`) REFERENCES `inventory` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `fk_optional_material_service` FOREIGN KEY (`service_id`) REFERENCES `services` (`id`) ON DELETE CASCADE,
  CONSTRAINT `chk_optional_material_price` CHECK ((`additional_price` > 0)),
  CONSTRAINT `chk_optional_material_quantity` CHECK ((`jumlah_pakai` > 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
-- booking_optional_materials
CREATE TABLE IF NOT EXISTS `booking_optional_materials` (
  `booking_id` bigint unsigned NOT NULL,
  `inventory_id` bigint unsigned NOT NULL,
  `nama_barang` varchar(160) COLLATE utf8mb4_unicode_ci NOT NULL,
  `jumlah_pakai` decimal(10,2) unsigned NOT NULL,
  `additional_price` int unsigned NOT NULL,
  PRIMARY KEY (`booking_id`,`inventory_id`),
  KEY `fk_booking_optional_material_inventory` (`inventory_id`),
  CONSTRAINT `fk_booking_optional_material_booking` FOREIGN KEY (`booking_id`) REFERENCES `bookings` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_booking_optional_material_inventory` FOREIGN KEY (`inventory_id`) REFERENCES `inventory` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
-- booking_inventory_usage
CREATE TABLE IF NOT EXISTS `booking_inventory_usage` (
  `booking_id` bigint unsigned NOT NULL,
  `inventory_id` bigint unsigned NOT NULL,
  `nama_barang` varchar(160) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `jumlah_pakai` decimal(10,2) unsigned NOT NULL,
  PRIMARY KEY (`booking_id`,`inventory_id`),
  KEY `fk_booking_inventory_usage_inventory` (`inventory_id`),
  CONSTRAINT `fk_booking_inventory_usage_booking` FOREIGN KEY (`booking_id`) REFERENCES `bookings` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_booking_inventory_usage_inventory` FOREIGN KEY (`inventory_id`) REFERENCES `inventory` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `booking_inventory_usage` (`booking_id`,`inventory_id`,`nama_barang`,`jumlah_pakai`) VALUES (3,1,'Shampoo','20.00');
-- inventory_logs
CREATE TABLE IF NOT EXISTS `inventory_logs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `inventory_id` bigint unsigned DEFAULT NULL,
  `booking_id` bigint unsigned DEFAULT NULL,
  `tipe` enum('masuk','keluar','koreksi','dibuat') COLLATE utf8mb4_unicode_ci NOT NULL,
  `jumlah` decimal(10,2) NOT NULL,
  `stok_sebelum` decimal(10,2) unsigned NOT NULL,
  `stok_sesudah` decimal(10,2) unsigned NOT NULL,
  `nama_barang` varchar(160) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `keterangan` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `created_by` bigint unsigned DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_inventory_logs_inventory` (`inventory_id`,`id`),
  KEY `idx_inventory_logs_booking` (`booking_id`,`id`),
  KEY `fk_inventory_logs_user` (`created_by`),
  CONSTRAINT `fk_inventory_logs_booking` FOREIGN KEY (`booking_id`) REFERENCES `bookings` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_inventory_logs_inventory` FOREIGN KEY (`inventory_id`) REFERENCES `inventory` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_inventory_logs_user` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=51 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `inventory_logs` (`id`,`inventory_id`,`booking_id`,`tipe`,`jumlah`,`stok_sebelum`,`stok_sesudah`,`nama_barang`,`keterangan`,`created_by`,`created_at`) VALUES (1,1,NULL,'masuk','25.00','0.00','25.00','Shampoo','Perubahan stok',1,'2026-11-12 17:31:08');
INSERT INTO `inventory_logs` (`id`,`inventory_id`,`booking_id`,`tipe`,`jumlah`,`stok_sebelum`,`stok_sesudah`,`nama_barang`,`keterangan`,`created_by`,`created_at`) VALUES (2,1,NULL,'koreksi','-25.00','25.00','0.00','Shampoo','Mengembalikan stok uji admin',1,'2026-11-12 17:34:09');
INSERT INTO `inventory_logs` (`id`,`inventory_id`,`booking_id`,`tipe`,`jumlah`,`stok_sebelum`,`stok_sesudah`,`nama_barang`,`keterangan`,`created_by`,`created_at`) VALUES (3,21,NULL,'masuk','20.00','0.00','20.00','Cuticle Oil','Stok awal',1,'2026-11-12 17:36:23');
INSERT INTO `inventory_logs` (`id`,`inventory_id`,`booking_id`,`tipe`,`jumlah`,`stok_sebelum`,`stok_sesudah`,`nama_barang`,`keterangan`,`created_by`,`created_at`) VALUES (4,22,NULL,'masuk','20.00','0.00','20.00','Gel Polish','Stok awal',1,'2026-11-12 17:36:28');
INSERT INTO `inventory_logs` (`id`,`inventory_id`,`booking_id`,`tipe`,`jumlah`,`stok_sebelum`,`stok_sesudah`,`nama_barang`,`keterangan`,`created_by`,`created_at`) VALUES (5,25,NULL,'masuk','20.00','0.00','20.00','Nail Art Brush','Stok awal',1,'2026-11-12 17:36:32');
INSERT INTO `inventory_logs` (`id`,`inventory_id`,`booking_id`,`tipe`,`jumlah`,`stok_sebelum`,`stok_sesudah`,`nama_barang`,`keterangan`,`created_by`,`created_at`) VALUES (6,24,NULL,'masuk','20.00','0.00','20.00','Nail File','Stok awal',1,'2026-11-12 17:36:34');
INSERT INTO `inventory_logs` (`id`,`inventory_id`,`booking_id`,`tipe`,`jumlah`,`stok_sebelum`,`stok_sesudah`,`nama_barang`,`keterangan`,`created_by`,`created_at`) VALUES (7,20,NULL,'masuk','20.00','0.00','20.00','Nail Polish','Stok awal',1,'2026-11-12 17:36:36');
INSERT INTO `inventory_logs` (`id`,`inventory_id`,`booking_id`,`tipe`,`jumlah`,`stok_sebelum`,`stok_sesudah`,`nama_barang`,`keterangan`,`created_by`,`created_at`) VALUES (8,26,NULL,'masuk','20.00','0.00','20.00','Peralatan Manicure Pedicure','Stok awal',1,'2026-11-12 17:36:38');
INSERT INTO `inventory_logs` (`id`,`inventory_id`,`booking_id`,`tipe`,`jumlah`,`stok_sebelum`,`stok_sesudah`,`nama_barang`,`keterangan`,`created_by`,`created_at`) VALUES (9,23,NULL,'masuk','20.00','0.00','20.00','Rhinestones','Stok awal',1,'2026-11-12 17:36:42');
INSERT INTO `inventory_logs` (`id`,`inventory_id`,`booking_id`,`tipe`,`jumlah`,`stok_sebelum`,`stok_sesudah`,`nama_barang`,`keterangan`,`created_by`,`created_at`) VALUES (10,43,NULL,'masuk','20.00','0.00','20.00','Eyeshadow','Stok awal',1,'2026-11-12 17:36:44');
INSERT INTO `inventory_logs` (`id`,`inventory_id`,`booking_id`,`tipe`,`jumlah`,`stok_sebelum`,`stok_sesudah`,`nama_barang`,`keterangan`,`created_by`,`created_at`) VALUES (11,41,NULL,'masuk','20.00','0.00','20.00','Foundation','Stok awal',1,'2026-11-12 17:36:45');
INSERT INTO `inventory_logs` (`id`,`inventory_id`,`booking_id`,`tipe`,`jumlah`,`stok_sebelum`,`stok_sesudah`,`nama_barang`,`keterangan`,`created_by`,`created_at`) VALUES (12,44,NULL,'masuk','20.00','0.00','20.00','Lipstick','Stok awal',1,'2026-11-12 17:36:48');
INSERT INTO `inventory_logs` (`id`,`inventory_id`,`booking_id`,`tipe`,`jumlah`,`stok_sebelum`,`stok_sesudah`,`nama_barang`,`keterangan`,`created_by`,`created_at`) VALUES (13,42,NULL,'masuk','20.00','0.00','20.00','Powder','Stok awal',1,'2026-11-12 17:36:50');
INSERT INTO `inventory_logs` (`id`,`inventory_id`,`booking_id`,`tipe`,`jumlah`,`stok_sebelum`,`stok_sesudah`,`nama_barang`,`keterangan`,`created_by`,`created_at`) VALUES (14,27,NULL,'masuk','20.00','0.00','20.00','Eyebrow Pencil','Stok awal',1,'2026-11-12 17:36:52');
INSERT INTO `inventory_logs` (`id`,`inventory_id`,`booking_id`,`tipe`,`jumlah`,`stok_sebelum`,`stok_sesudah`,`nama_barang`,`keterangan`,`created_by`,`created_at`) VALUES (15,30,NULL,'masuk','20.00','0.00','20.00','Eyebrow Razor','Stok awal',1,'2026-11-12 17:36:54');
INSERT INTO `inventory_logs` (`id`,`inventory_id`,`booking_id`,`tipe`,`jumlah`,`stok_sebelum`,`stok_sesudah`,`nama_barang`,`keterangan`,`created_by`,`created_at`) VALUES (16,28,NULL,'masuk','20.00','0.00','20.00','Eyelash Extension','Stok awal',1,'2026-11-12 17:36:57');
INSERT INTO `inventory_logs` (`id`,`inventory_id`,`booking_id`,`tipe`,`jumlah`,`stok_sebelum`,`stok_sesudah`,`nama_barang`,`keterangan`,`created_by`,`created_at`) VALUES (17,29,NULL,'masuk','20.00','0.00','20.00','Eyelash Glue','Stok awal',1,'2026-11-12 17:36:59');
INSERT INTO `inventory_logs` (`id`,`inventory_id`,`booking_id`,`tipe`,`jumlah`,`stok_sebelum`,`stok_sesudah`,`nama_barang`,`keterangan`,`created_by`,`created_at`) VALUES (18,9,NULL,'masuk','20.00','0.00','20.00','Bleaching Powder','Stok awal',1,'2026-11-12 17:37:00');
INSERT INTO `inventory_logs` (`id`,`inventory_id`,`booking_id`,`tipe`,`jumlah`,`stok_sebelum`,`stok_sesudah`,`nama_barang`,`keterangan`,`created_by`,`created_at`) VALUES (19,2,NULL,'masuk','20.00','0.00','20.00','Conditioner','Stok awal',1,'2026-11-12 17:37:05');
INSERT INTO `inventory_logs` (`id`,`inventory_id`,`booking_id`,`tipe`,`jumlah`,`stok_sebelum`,`stok_sesudah`,`nama_barang`,`keterangan`,`created_by`,`created_at`) VALUES (20,3,NULL,'masuk','20.00','0.00','20.00','Creambath Cream','Stok awal',1,'2026-11-12 17:37:07');
INSERT INTO `inventory_logs` (`id`,`inventory_id`,`booking_id`,`tipe`,`jumlah`,`stok_sebelum`,`stok_sesudah`,`nama_barang`,`keterangan`,`created_by`,`created_at`) VALUES (21,7,NULL,'masuk','20.00','0.00','20.00','Developer','Stok awal',1,'2026-11-12 17:37:08');
INSERT INTO `inventory_logs` (`id`,`inventory_id`,`booking_id`,`tipe`,`jumlah`,`stok_sebelum`,`stok_sesudah`,`nama_barang`,`keterangan`,`created_by`,`created_at`) VALUES (22,15,NULL,'masuk','20.00','0.00','20.00','Extension Ring','Stok awal',1,'2026-11-12 17:37:10');
INSERT INTO `inventory_logs` (`id`,`inventory_id`,`booking_id`,`tipe`,`jumlah`,`stok_sebelum`,`stok_sesudah`,`nama_barang`,`keterangan`,`created_by`,`created_at`) VALUES (23,6,NULL,'masuk','20.00','0.00','20.00','Hair Color','Stok awal',1,'2026-11-12 17:37:13');
INSERT INTO `inventory_logs` (`id`,`inventory_id`,`booking_id`,`tipe`,`jumlah`,`stok_sebelum`,`stok_sesudah`,`nama_barang`,`keterangan`,`created_by`,`created_at`) VALUES (24,19,NULL,'masuk','20.00','0.00','20.00','Gunting','Stok awal',1,'2026-11-12 17:37:14');
INSERT INTO `inventory_logs` (`id`,`inventory_id`,`booking_id`,`tipe`,`jumlah`,`stok_sebelum`,`stok_sesudah`,`nama_barang`,`keterangan`,`created_by`,`created_at`) VALUES (25,14,NULL,'masuk','20.00','0.00','20.00','Hair Extension','Stok awal',1,'2026-11-12 17:37:16');
INSERT INTO `inventory_logs` (`id`,`inventory_id`,`booking_id`,`tipe`,`jumlah`,`stok_sebelum`,`stok_sesudah`,`nama_barang`,`keterangan`,`created_by`,`created_at`) VALUES (26,5,NULL,'masuk','20.00','0.00','20.00','Hair Mask','Stok awal',1,'2026-11-12 17:37:17');
INSERT INTO `inventory_logs` (`id`,`inventory_id`,`booking_id`,`tipe`,`jumlah`,`stok_sebelum`,`stok_sesudah`,`nama_barang`,`keterangan`,`created_by`,`created_at`) VALUES (27,4,NULL,'masuk','20.00','0.00','20.00','Hair Spa Cream','Stok awal',1,'2026-11-12 17:37:19');
INSERT INTO `inventory_logs` (`id`,`inventory_id`,`booking_id`,`tipe`,`jumlah`,`stok_sebelum`,`stok_sesudah`,`nama_barang`,`keterangan`,`created_by`,`created_at`) VALUES (28,16,NULL,'masuk','20.00','0.00','20.00','Hair Spray','Stok awal',1,'2026-11-12 17:37:21');
INSERT INTO `inventory_logs` (`id`,`inventory_id`,`booking_id`,`tipe`,`jumlah`,`stok_sebelum`,`stok_sesudah`,`nama_barang`,`keterangan`,`created_by`,`created_at`) VALUES (29,17,NULL,'masuk','20.00','0.00','20.00','Hair Wax','Stok awal',1,'2026-11-12 17:37:23');
INSERT INTO `inventory_logs` (`id`,`inventory_id`,`booking_id`,`tipe`,`jumlah`,`stok_sebelum`,`stok_sesudah`,`nama_barang`,`keterangan`,`created_by`,`created_at`) VALUES (30,13,NULL,'masuk','20.00','0.00','20.00','Keratin Treatment','Stok awal',1,'2026-11-12 17:37:24');
INSERT INTO `inventory_logs` (`id`,`inventory_id`,`booking_id`,`tipe`,`jumlah`,`stok_sebelum`,`stok_sesudah`,`nama_barang`,`keterangan`,`created_by`,`created_at`) VALUES (31,12,NULL,'masuk','20.00','0.00','20.00','Neutralizer','Stok awal',1,'2026-11-12 17:37:27');
INSERT INTO `inventory_logs` (`id`,`inventory_id`,`booking_id`,`tipe`,`jumlah`,`stok_sebelum`,`stok_sesudah`,`nama_barang`,`keterangan`,`created_by`,`created_at`) VALUES (32,11,NULL,'masuk','20.00','0.00','20.00','Rebonding Cream','Stok awal',1,'2026-11-12 17:37:29');
INSERT INTO `inventory_logs` (`id`,`inventory_id`,`booking_id`,`tipe`,`jumlah`,`stok_sebelum`,`stok_sesudah`,`nama_barang`,`keterangan`,`created_by`,`created_at`) VALUES (33,1,NULL,'masuk','20.00','0.00','20.00','Shampoo','Stok awal',1,'2026-11-12 17:37:30');
INSERT INTO `inventory_logs` (`id`,`inventory_id`,`booking_id`,`tipe`,`jumlah`,`stok_sebelum`,`stok_sesudah`,`nama_barang`,`keterangan`,`created_by`,`created_at`) VALUES (34,18,NULL,'masuk','20.00','0.00','20.00','Sisir','Stok awal',1,'2026-11-12 17:37:32');
INSERT INTO `inventory_logs` (`id`,`inventory_id`,`booking_id`,`tipe`,`jumlah`,`stok_sebelum`,`stok_sesudah`,`nama_barang`,`keterangan`,`created_by`,`created_at`) VALUES (35,10,NULL,'masuk','20.00','0.00','20.00','Smoothing Cream','Stok awal',1,'2026-11-12 17:37:33');
INSERT INTO `inventory_logs` (`id`,`inventory_id`,`booking_id`,`tipe`,`jumlah`,`stok_sebelum`,`stok_sesudah`,`nama_barang`,`keterangan`,`created_by`,`created_at`) VALUES (36,8,NULL,'masuk','20.00','0.00','20.00','Toner Rambut','Stok awal',1,'2026-11-12 17:37:34');
INSERT INTO `inventory_logs` (`id`,`inventory_id`,`booking_id`,`tipe`,`jumlah`,`stok_sebelum`,`stok_sesudah`,`nama_barang`,`keterangan`,`created_by`,`created_at`) VALUES (37,34,NULL,'masuk','20.00','0.00','20.00','Acne Treatment','Stok awal',1,'2026-11-12 17:37:36');
INSERT INTO `inventory_logs` (`id`,`inventory_id`,`booking_id`,`tipe`,`jumlah`,`stok_sebelum`,`stok_sesudah`,`nama_barang`,`keterangan`,`created_by`,`created_at`) VALUES (38,39,NULL,'masuk','20.00','0.00','20.00','Body Lotion','Stok awal',1,'2026-11-12 17:37:37');
INSERT INTO `inventory_logs` (`id`,`inventory_id`,`booking_id`,`tipe`,`jumlah`,`stok_sebelum`,`stok_sesudah`,`nama_barang`,`keterangan`,`created_by`,`created_at`) VALUES (39,40,NULL,'masuk','20.00','0.00','20.00','Body Mask','Stok awal',1,'2026-11-12 17:37:39');
INSERT INTO `inventory_logs` (`id`,`inventory_id`,`booking_id`,`tipe`,`jumlah`,`stok_sebelum`,`stok_sesudah`,`nama_barang`,`keterangan`,`created_by`,`created_at`) VALUES (40,38,NULL,'masuk','20.00','0.00','20.00','Body Scrub','Stok awal',1,'2026-11-12 17:37:42');
INSERT INTO `inventory_logs` (`id`,`inventory_id`,`booking_id`,`tipe`,`jumlah`,`stok_sebelum`,`stok_sesudah`,`nama_barang`,`keterangan`,`created_by`,`created_at`) VALUES (41,35,NULL,'masuk','20.00','0.00','20.00','Brightening Serum','Stok awal',1,'2026-11-12 17:37:44');
INSERT INTO `inventory_logs` (`id`,`inventory_id`,`booking_id`,`tipe`,`jumlah`,`stok_sebelum`,`stok_sesudah`,`nama_barang`,`keterangan`,`created_by`,`created_at`) VALUES (42,31,NULL,'masuk','20.00','0.00','20.00','Cleanser','Stok awal',1,'2026-11-12 17:37:45');
INSERT INTO `inventory_logs` (`id`,`inventory_id`,`booking_id`,`tipe`,`jumlah`,`stok_sebelum`,`stok_sesudah`,`nama_barang`,`keterangan`,`created_by`,`created_at`) VALUES (43,33,NULL,'masuk','20.00','0.00','20.00','Facial Mask','Stok awal',1,'2026-11-12 17:37:46');
INSERT INTO `inventory_logs` (`id`,`inventory_id`,`booking_id`,`tipe`,`jumlah`,`stok_sebelum`,`stok_sesudah`,`nama_barang`,`keterangan`,`created_by`,`created_at`) VALUES (44,36,NULL,'masuk','20.00','0.00','20.00','Massage Cream','Stok awal',1,'2026-11-12 17:37:48');
INSERT INTO `inventory_logs` (`id`,`inventory_id`,`booking_id`,`tipe`,`jumlah`,`stok_sebelum`,`stok_sesudah`,`nama_barang`,`keterangan`,`created_by`,`created_at`) VALUES (45,37,NULL,'masuk','20.00','0.00','20.00','Massage Oil','Stok awal',1,'2026-11-12 17:37:50');
INSERT INTO `inventory_logs` (`id`,`inventory_id`,`booking_id`,`tipe`,`jumlah`,`stok_sebelum`,`stok_sesudah`,`nama_barang`,`keterangan`,`created_by`,`created_at`) VALUES (46,32,NULL,'masuk','20.00','0.00','20.00','Toner Wajah','Stok awal',1,'2026-11-12 17:37:51');
INSERT INTO `inventory_logs` (`id`,`inventory_id`,`booking_id`,`tipe`,`jumlah`,`stok_sebelum`,`stok_sesudah`,`nama_barang`,`keterangan`,`created_by`,`created_at`) VALUES (47,42,NULL,'masuk','2.00','20.00','22.00','Powder','Perubahan stok',1,'2026-12-03 16:12:40');
INSERT INTO `inventory_logs` (`id`,`inventory_id`,`booking_id`,`tipe`,`jumlah`,`stok_sebelum`,`stok_sesudah`,`nama_barang`,`keterangan`,`created_by`,`created_at`) VALUES (48,1,3,'keluar','20.00','20.00','0.00','Shampoo','Pemakaian booking #3',2,'2026-12-08 11:38:16');
INSERT INTO `inventory_logs` (`id`,`inventory_id`,`booking_id`,`tipe`,`jumlah`,`stok_sebelum`,`stok_sesudah`,`nama_barang`,`keterangan`,`created_by`,`created_at`) VALUES (49,54,NULL,'dibuat','0.00','0.00','0.00','Lip balm','Barang ditambahkan ke daftar',1,'2026-12-08 11:53:03');
INSERT INTO `inventory_logs` (`id`,`inventory_id`,`booking_id`,`tipe`,`jumlah`,`stok_sebelum`,`stok_sesudah`,`nama_barang`,`keterangan`,`created_by`,`created_at`) VALUES (50,54,NULL,'masuk','10.00','0.00','10.00','Lip balm','Stok baru dari supplier',1,'2026-12-08 11:54:06');
-- inventory_items
CREATE TABLE IF NOT EXISTS `inventory_items` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `code` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(160) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `category` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `unit` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `quantity` decimal(12,2) unsigned NOT NULL DEFAULT '0.00',
  `low_stock_threshold` decimal(12,2) unsigned NOT NULL DEFAULT '0.00',
  `purchase_price` bigint unsigned NOT NULL DEFAULT '0',
  `active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_inventory_code` (`code`),
  UNIQUE KEY `uq_inventory_name` (`name`),
  KEY `idx_inventory_stock` (`active`,`quantity`,`low_stock_threshold`)
) ENGINE=InnoDB AUTO_INCREMENT=50 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `inventory_items` (`id`,`code`,`name`,`category`,`unit`,`quantity`,`low_stock_threshold`,`purchase_price`,`active`,`created_at`,`updated_at`) VALUES (1,'B01','Shampoo Salon','Hair Care','ml','5000.00','1000.00',40,1,'2026-11-12 15:49:33','2026-11-12 15:49:33');
INSERT INTO `inventory_items` (`id`,`code`,`name`,`category`,`unit`,`quantity`,`low_stock_threshold`,`purchase_price`,`active`,`created_at`,`updated_at`) VALUES (2,'B02','Kondisioner','Hair Care','ml','5000.00','1000.00',45,1,'2026-11-12 15:49:33','2026-11-12 15:49:33');
INSERT INTO `inventory_items` (`id`,`code`,`name`,`category`,`unit`,`quantity`,`low_stock_threshold`,`purchase_price`,`active`,`created_at`,`updated_at`) VALUES (3,'B03','Creambath Cream','Hair Care','gr','3000.00','500.00',60,1,'2026-11-12 15:49:33','2026-11-12 15:49:33');
INSERT INTO `inventory_items` (`id`,`code`,`name`,`category`,`unit`,`quantity`,`low_stock_threshold`,`purchase_price`,`active`,`created_at`,`updated_at`) VALUES (4,'B04','Hair Spa Cream','Hair Care','gr','3000.00','500.00',80,1,'2026-11-12 15:49:33','2026-11-12 15:49:33');
INSERT INTO `inventory_items` (`id`,`code`,`name`,`category`,`unit`,`quantity`,`low_stock_threshold`,`purchase_price`,`active`,`created_at`,`updated_at`) VALUES (5,'B05','Hair Mask','Hair Care','gr','3000.00','500.00',70,1,'2026-11-12 15:49:33','2026-11-12 15:49:33');
INSERT INTO `inventory_items` (`id`,`code`,`name`,`category`,`unit`,`quantity`,`low_stock_threshold`,`purchase_price`,`active`,`created_at`,`updated_at`) VALUES (6,'B06','Serum Rambut','Hair Care','ml','1000.00','200.00',150,1,'2026-11-12 15:49:33','2026-11-12 15:49:33');
INSERT INTO `inventory_items` (`id`,`code`,`name`,`category`,`unit`,`quantity`,`low_stock_threshold`,`purchase_price`,`active`,`created_at`,`updated_at`) VALUES (7,'B07','Hair Spray','Styling','ml','1000.00','200.00',60,1,'2026-11-12 15:49:33','2026-11-12 15:49:33');
INSERT INTO `inventory_items` (`id`,`code`,`name`,`category`,`unit`,`quantity`,`low_stock_threshold`,`purchase_price`,`active`,`created_at`,`updated_at`) VALUES (8,'B08','Gel/Wax Rambut','Styling','gr','1000.00','200.00',80,1,'2026-11-12 15:49:33','2026-11-12 15:49:33');
INSERT INTO `inventory_items` (`id`,`code`,`name`,`category`,`unit`,`quantity`,`low_stock_threshold`,`purchase_price`,`active`,`created_at`,`updated_at`) VALUES (9,'B09','Cat Rambut Basic','Coloring','tube','30.00','8.00',45000,1,'2026-11-12 15:49:33','2026-11-12 15:49:33');
INSERT INTO `inventory_items` (`id`,`code`,`name`,`category`,`unit`,`quantity`,`low_stock_threshold`,`purchase_price`,`active`,`created_at`,`updated_at`) VALUES (10,'B10','Cat Rambut Premium','Coloring','tube','20.00','5.00',85000,1,'2026-11-12 15:49:33','2026-11-12 15:49:33');
INSERT INTO `inventory_items` (`id`,`code`,`name`,`category`,`unit`,`quantity`,`low_stock_threshold`,`purchase_price`,`active`,`created_at`,`updated_at`) VALUES (11,'B11','Developer','Coloring','ml','5000.00','1000.00',25,1,'2026-11-12 15:49:33','2026-11-12 15:49:33');
INSERT INTO `inventory_items` (`id`,`code`,`name`,`category`,`unit`,`quantity`,`low_stock_threshold`,`purchase_price`,`active`,`created_at`,`updated_at`) VALUES (12,'B12','Bleaching Powder','Coloring','gr','1000.00','200.00',200,1,'2026-11-12 15:49:33','2026-11-12 15:49:33');
INSERT INTO `inventory_items` (`id`,`code`,`name`,`category`,`unit`,`quantity`,`low_stock_threshold`,`purchase_price`,`active`,`created_at`,`updated_at`) VALUES (13,'B13','Foil Highlight','Coloring','lembar','500.00','100.00',500,1,'2026-11-12 15:49:33','2026-11-12 15:49:33');
INSERT INTO `inventory_items` (`id`,`code`,`name`,`category`,`unit`,`quantity`,`low_stock_threshold`,`purchase_price`,`active`,`created_at`,`updated_at`) VALUES (14,'B14','Smoothing Cream','Chemical','ml','3000.00','500.00',100,1,'2026-11-12 15:49:33','2026-11-12 15:49:33');
INSERT INTO `inventory_items` (`id`,`code`,`name`,`category`,`unit`,`quantity`,`low_stock_threshold`,`purchase_price`,`active`,`created_at`,`updated_at`) VALUES (15,'B15','Rebonding Cream','Chemical','ml','3000.00','500.00',90,1,'2026-11-12 15:49:33','2026-11-12 15:49:33');
INSERT INTO `inventory_items` (`id`,`code`,`name`,`category`,`unit`,`quantity`,`low_stock_threshold`,`purchase_price`,`active`,`created_at`,`updated_at`) VALUES (16,'B16','Neutralizer','Chemical','ml','3000.00','500.00',50,1,'2026-11-12 15:49:33','2026-11-12 15:49:33');
INSERT INTO `inventory_items` (`id`,`code`,`name`,`category`,`unit`,`quantity`,`low_stock_threshold`,`purchase_price`,`active`,`created_at`,`updated_at`) VALUES (17,'B17','Keratin Treatment','Chemical','ml','2000.00','300.00',250,1,'2026-11-12 15:49:33','2026-11-12 15:49:33');
INSERT INTO `inventory_items` (`id`,`code`,`name`,`category`,`unit`,`quantity`,`low_stock_threshold`,`purchase_price`,`active`,`created_at`,`updated_at`) VALUES (18,'B18','Hair Extension','Extension','set','10.00','3.00',400000,1,'2026-11-12 15:49:33','2026-11-12 15:49:33');
INSERT INTO `inventory_items` (`id`,`code`,`name`,`category`,`unit`,`quantity`,`low_stock_threshold`,`purchase_price`,`active`,`created_at`,`updated_at`) VALUES (19,'B19','Lem/Klip Extension','Extension','pcs','100.00','20.00',5000,1,'2026-11-12 15:49:33','2026-11-12 15:49:33');
INSERT INTO `inventory_items` (`id`,`code`,`name`,`category`,`unit`,`quantity`,`low_stock_threshold`,`purchase_price`,`active`,`created_at`,`updated_at`) VALUES (20,'B20','Kutek','Nail','ml','500.00','100.00',1500,1,'2026-11-12 15:49:33','2026-11-12 15:49:33');
INSERT INTO `inventory_items` (`id`,`code`,`name`,`category`,`unit`,`quantity`,`low_stock_threshold`,`purchase_price`,`active`,`created_at`,`updated_at`) VALUES (21,'B21','Nail Remover','Nail','ml','1000.00','200.00',50,1,'2026-11-12 15:49:33','2026-11-12 15:49:33');
INSERT INTO `inventory_items` (`id`,`code`,`name`,`category`,`unit`,`quantity`,`low_stock_threshold`,`purchase_price`,`active`,`created_at`,`updated_at`) VALUES (22,'B22','Gel Kuku (Base/Top Coat)','Nail','ml','200.00','50.00',3000,1,'2026-11-12 15:49:33','2026-11-12 15:49:33');
INSERT INTO `inventory_items` (`id`,`code`,`name`,`category`,`unit`,`quantity`,`low_stock_threshold`,`purchase_price`,`active`,`created_at`,`updated_at`) VALUES (23,'B23','Hiasan Nail Art Basic','Nail','pcs','300.00','50.00',2000,1,'2026-11-12 15:49:33','2026-11-12 15:49:33');
INSERT INTO `inventory_items` (`id`,`code`,`name`,`category`,`unit`,`quantity`,`low_stock_threshold`,`purchase_price`,`active`,`created_at`,`updated_at`) VALUES (24,'B24','Hiasan Nail Art Premium','Nail','pcs','200.00','40.00',5000,1,'2026-11-12 15:49:33','2026-11-12 15:49:33');
INSERT INTO `inventory_items` (`id`,`code`,`name`,`category`,`unit`,`quantity`,`low_stock_threshold`,`purchase_price`,`active`,`created_at`,`updated_at`) VALUES (25,'B25','Lotion/Scrub Tangan Kaki','Nail','gr','2000.00','300.00',50,1,'2026-11-12 15:49:33','2026-11-12 15:49:33');
INSERT INTO `inventory_items` (`id`,`code`,`name`,`category`,`unit`,`quantity`,`low_stock_threshold`,`purchase_price`,`active`,`created_at`,`updated_at`) VALUES (26,'B26','Cleanser Wajah','Facial','ml','2000.00','300.00',80,1,'2026-11-12 15:49:33','2026-11-12 15:49:33');
INSERT INTO `inventory_items` (`id`,`code`,`name`,`category`,`unit`,`quantity`,`low_stock_threshold`,`purchase_price`,`active`,`created_at`,`updated_at`) VALUES (27,'B27','Masker Wajah Basic','Facial','gr','2000.00','300.00',70,1,'2026-11-12 15:49:33','2026-11-12 15:49:33');
INSERT INTO `inventory_items` (`id`,`code`,`name`,`category`,`unit`,`quantity`,`low_stock_threshold`,`purchase_price`,`active`,`created_at`,`updated_at`) VALUES (28,'B28','Masker Acne','Facial','gr','1500.00','250.00',100,1,'2026-11-12 15:49:33','2026-11-12 15:49:33');
INSERT INTO `inventory_items` (`id`,`code`,`name`,`category`,`unit`,`quantity`,`low_stock_threshold`,`purchase_price`,`active`,`created_at`,`updated_at`) VALUES (29,'B29','Masker Brightening','Facial','gr','1500.00','250.00',110,1,'2026-11-12 15:49:33','2026-11-12 15:49:33');
INSERT INTO `inventory_items` (`id`,`code`,`name`,`category`,`unit`,`quantity`,`low_stock_threshold`,`purchase_price`,`active`,`created_at`,`updated_at`) VALUES (30,'B30','Serum Acne','Facial','ml','500.00','100.00',300,1,'2026-11-12 15:49:33','2026-11-12 15:49:33');
INSERT INTO `inventory_items` (`id`,`code`,`name`,`category`,`unit`,`quantity`,`low_stock_threshold`,`purchase_price`,`active`,`created_at`,`updated_at`) VALUES (31,'B31','Serum Brightening','Facial','ml','500.00','100.00',350,1,'2026-11-12 15:49:33','2026-11-12 15:49:33');
INSERT INTO `inventory_items` (`id`,`code`,`name`,`category`,`unit`,`quantity`,`low_stock_threshold`,`purchase_price`,`active`,`created_at`,`updated_at`) VALUES (32,'B32','Krim Wajah','Facial','gr','1500.00','250.00',90,1,'2026-11-12 15:49:33','2026-11-12 15:49:33');
INSERT INTO `inventory_items` (`id`,`code`,`name`,`category`,`unit`,`quantity`,`low_stock_threshold`,`purchase_price`,`active`,`created_at`,`updated_at`) VALUES (33,'B33','Minyak Totok Wajah','Facial','ml','1500.00','250.00',60,1,'2026-11-12 15:49:33','2026-11-12 15:49:33');
INSERT INTO `inventory_items` (`id`,`code`,`name`,`category`,`unit`,`quantity`,`low_stock_threshold`,`purchase_price`,`active`,`created_at`,`updated_at`) VALUES (34,'B34','Body Scrub','Body','gr','4000.00','500.00',50,1,'2026-11-12 15:49:33','2026-11-12 15:49:33');
INSERT INTO `inventory_items` (`id`,`code`,`name`,`category`,`unit`,`quantity`,`low_stock_threshold`,`purchase_price`,`active`,`created_at`,`updated_at`) VALUES (35,'B35','Body Lotion','Body','ml','4000.00','500.00',40,1,'2026-11-12 15:49:33','2026-11-12 15:49:33');
INSERT INTO `inventory_items` (`id`,`code`,`name`,`category`,`unit`,`quantity`,`low_stock_threshold`,`purchase_price`,`active`,`created_at`,`updated_at`) VALUES (36,'B36','Minyak Spa Aromaterapi','Body','ml','2000.00','300.00',80,1,'2026-11-12 15:49:33','2026-11-12 15:49:33');
INSERT INTO `inventory_items` (`id`,`code`,`name`,`category`,`unit`,`quantity`,`low_stock_threshold`,`purchase_price`,`active`,`created_at`,`updated_at`) VALUES (37,'B37','Bulu Mata Extension','Lash','set','100.00','20.00',15000,1,'2026-11-12 15:49:33','2026-11-12 15:49:33');
INSERT INTO `inventory_items` (`id`,`code`,`name`,`category`,`unit`,`quantity`,`low_stock_threshold`,`purchase_price`,`active`,`created_at`,`updated_at`) VALUES (38,'B38','Lem Eyelash','Lash','ml','50.00','10.00',3000,1,'2026-11-12 15:49:33','2026-11-12 15:49:33');
INSERT INTO `inventory_items` (`id`,`code`,`name`,`category`,`unit`,`quantity`,`low_stock_threshold`,`purchase_price`,`active`,`created_at`,`updated_at`) VALUES (39,'B39','Wax Alis','Brow','gr','1000.00','200.00',100,1,'2026-11-12 15:49:33','2026-11-12 15:49:33');
INSERT INTO `inventory_items` (`id`,`code`,`name`,`category`,`unit`,`quantity`,`low_stock_threshold`,`purchase_price`,`active`,`created_at`,`updated_at`) VALUES (40,'B40','Foundation','Makeup','ml','500.00','100.00',400,1,'2026-11-12 15:49:33','2026-11-12 15:49:33');
INSERT INTO `inventory_items` (`id`,`code`,`name`,`category`,`unit`,`quantity`,`low_stock_threshold`,`purchase_price`,`active`,`created_at`,`updated_at`) VALUES (41,'B41','Bedak','Makeup','gr','500.00','100.00',300,1,'2026-11-12 15:49:33','2026-11-12 15:49:33');
INSERT INTO `inventory_items` (`id`,`code`,`name`,`category`,`unit`,`quantity`,`low_stock_threshold`,`purchase_price`,`active`,`created_at`,`updated_at`) VALUES (42,'B42','Makeup Pelengkap (eyeshadow/blush/lipstik)','Makeup','porsi','100.00','20.00',15000,1,'2026-11-12 15:49:33','2026-11-12 15:49:33');
INSERT INTO `inventory_items` (`id`,`code`,`name`,`category`,`unit`,`quantity`,`low_stock_threshold`,`purchase_price`,`active`,`created_at`,`updated_at`) VALUES (43,'B43','Kapas','Umum','pcs','3000.00','500.00',100,1,'2026-11-12 15:49:33','2026-11-12 15:49:33');
INSERT INTO `inventory_items` (`id`,`code`,`name`,`category`,`unit`,`quantity`,`low_stock_threshold`,`purchase_price`,`active`,`created_at`,`updated_at`) VALUES (44,'B44','Sarung Tangan Sekali Pakai','Umum','pasang','300.00','60.00',1500,1,'2026-11-12 15:49:33','2026-11-12 15:49:33');
INSERT INTO `inventory_items` (`id`,`code`,`name`,`category`,`unit`,`quantity`,`low_stock_threshold`,`purchase_price`,`active`,`created_at`,`updated_at`) VALUES (45,'B45','Handuk Sekali Pakai','Umum','pcs','400.00','80.00',2000,1,'2026-11-12 15:49:33','2026-11-12 15:49:33');
INSERT INTO `inventory_items` (`id`,`code`,`name`,`category`,`unit`,`quantity`,`low_stock_threshold`,`purchase_price`,`active`,`created_at`,`updated_at`) VALUES (46,'B46','Cape Sekali Pakai','Umum','pcs','300.00','60.00',1500,1,'2026-11-12 15:49:33','2026-11-12 15:49:33');
INSERT INTO `inventory_items` (`id`,`code`,`name`,`category`,`unit`,`quantity`,`low_stock_threshold`,`purchase_price`,`active`,`created_at`,`updated_at`) VALUES (47,'B47','Shampoo Retail','Retail','botol','20.00','5.00',45000,1,'2026-11-12 15:49:33','2026-11-12 15:49:33');
INSERT INTO `inventory_items` (`id`,`code`,`name`,`category`,`unit`,`quantity`,`low_stock_threshold`,`purchase_price`,`active`,`created_at`,`updated_at`) VALUES (48,'B48','Serum Retail','Retail','botol','15.00','4.00',90000,1,'2026-11-12 15:49:33','2026-11-12 15:49:33');
INSERT INTO `inventory_items` (`id`,`code`,`name`,`category`,`unit`,`quantity`,`low_stock_threshold`,`purchase_price`,`active`,`created_at`,`updated_at`) VALUES (49,'B49','Masker Retail','Retail','pcs','25.00','5.00',35000,1,'2026-11-12 15:49:33','2026-11-12 15:49:33');
-- inventory_movements
CREATE TABLE IF NOT EXISTS `inventory_movements` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `item_id` bigint unsigned NOT NULL,
  `type` enum('masuk','keluar','koreksi') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `change_amount` decimal(12,2) NOT NULL,
  `stock_before` decimal(12,2) unsigned NOT NULL,
  `stock_after` decimal(12,2) unsigned NOT NULL,
  `note` varchar(160) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `user_id` bigint unsigned DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_inventory_movements_item` (`item_id`,`id`),
  KEY `fk_inventory_movements_user` (`user_id`),
  CONSTRAINT `fk_inventory_movements_item` FOREIGN KEY (`item_id`) REFERENCES `inventory_items` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `fk_inventory_movements_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=50 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `inventory_movements` (`id`,`item_id`,`type`,`change_amount`,`stock_before`,`stock_after`,`note`,`user_id`,`created_at`) VALUES (1,1,'koreksi','5000.00','0.00','5000.00','Stok awal dari seeder',NULL,'2026-11-12 15:49:33');
INSERT INTO `inventory_movements` (`id`,`item_id`,`type`,`change_amount`,`stock_before`,`stock_after`,`note`,`user_id`,`created_at`) VALUES (2,2,'koreksi','5000.00','0.00','5000.00','Stok awal dari seeder',NULL,'2026-11-12 15:49:33');
INSERT INTO `inventory_movements` (`id`,`item_id`,`type`,`change_amount`,`stock_before`,`stock_after`,`note`,`user_id`,`created_at`) VALUES (3,3,'koreksi','3000.00','0.00','3000.00','Stok awal dari seeder',NULL,'2026-11-12 15:49:33');
INSERT INTO `inventory_movements` (`id`,`item_id`,`type`,`change_amount`,`stock_before`,`stock_after`,`note`,`user_id`,`created_at`) VALUES (4,4,'koreksi','3000.00','0.00','3000.00','Stok awal dari seeder',NULL,'2026-11-12 15:49:33');
INSERT INTO `inventory_movements` (`id`,`item_id`,`type`,`change_amount`,`stock_before`,`stock_after`,`note`,`user_id`,`created_at`) VALUES (5,5,'koreksi','3000.00','0.00','3000.00','Stok awal dari seeder',NULL,'2026-11-12 15:49:33');
INSERT INTO `inventory_movements` (`id`,`item_id`,`type`,`change_amount`,`stock_before`,`stock_after`,`note`,`user_id`,`created_at`) VALUES (6,6,'koreksi','1000.00','0.00','1000.00','Stok awal dari seeder',NULL,'2026-11-12 15:49:33');
INSERT INTO `inventory_movements` (`id`,`item_id`,`type`,`change_amount`,`stock_before`,`stock_after`,`note`,`user_id`,`created_at`) VALUES (7,7,'koreksi','1000.00','0.00','1000.00','Stok awal dari seeder',NULL,'2026-11-12 15:49:33');
INSERT INTO `inventory_movements` (`id`,`item_id`,`type`,`change_amount`,`stock_before`,`stock_after`,`note`,`user_id`,`created_at`) VALUES (8,8,'koreksi','1000.00','0.00','1000.00','Stok awal dari seeder',NULL,'2026-11-12 15:49:33');
INSERT INTO `inventory_movements` (`id`,`item_id`,`type`,`change_amount`,`stock_before`,`stock_after`,`note`,`user_id`,`created_at`) VALUES (9,9,'koreksi','30.00','0.00','30.00','Stok awal dari seeder',NULL,'2026-11-12 15:49:33');
INSERT INTO `inventory_movements` (`id`,`item_id`,`type`,`change_amount`,`stock_before`,`stock_after`,`note`,`user_id`,`created_at`) VALUES (10,10,'koreksi','20.00','0.00','20.00','Stok awal dari seeder',NULL,'2026-11-12 15:49:33');
INSERT INTO `inventory_movements` (`id`,`item_id`,`type`,`change_amount`,`stock_before`,`stock_after`,`note`,`user_id`,`created_at`) VALUES (11,11,'koreksi','5000.00','0.00','5000.00','Stok awal dari seeder',NULL,'2026-11-12 15:49:33');
INSERT INTO `inventory_movements` (`id`,`item_id`,`type`,`change_amount`,`stock_before`,`stock_after`,`note`,`user_id`,`created_at`) VALUES (12,12,'koreksi','1000.00','0.00','1000.00','Stok awal dari seeder',NULL,'2026-11-12 15:49:33');
INSERT INTO `inventory_movements` (`id`,`item_id`,`type`,`change_amount`,`stock_before`,`stock_after`,`note`,`user_id`,`created_at`) VALUES (13,13,'koreksi','500.00','0.00','500.00','Stok awal dari seeder',NULL,'2026-11-12 15:49:33');
INSERT INTO `inventory_movements` (`id`,`item_id`,`type`,`change_amount`,`stock_before`,`stock_after`,`note`,`user_id`,`created_at`) VALUES (14,14,'koreksi','3000.00','0.00','3000.00','Stok awal dari seeder',NULL,'2026-11-12 15:49:33');
INSERT INTO `inventory_movements` (`id`,`item_id`,`type`,`change_amount`,`stock_before`,`stock_after`,`note`,`user_id`,`created_at`) VALUES (15,15,'koreksi','3000.00','0.00','3000.00','Stok awal dari seeder',NULL,'2026-11-12 15:49:33');
INSERT INTO `inventory_movements` (`id`,`item_id`,`type`,`change_amount`,`stock_before`,`stock_after`,`note`,`user_id`,`created_at`) VALUES (16,16,'koreksi','3000.00','0.00','3000.00','Stok awal dari seeder',NULL,'2026-11-12 15:49:33');
INSERT INTO `inventory_movements` (`id`,`item_id`,`type`,`change_amount`,`stock_before`,`stock_after`,`note`,`user_id`,`created_at`) VALUES (17,17,'koreksi','2000.00','0.00','2000.00','Stok awal dari seeder',NULL,'2026-11-12 15:49:33');
INSERT INTO `inventory_movements` (`id`,`item_id`,`type`,`change_amount`,`stock_before`,`stock_after`,`note`,`user_id`,`created_at`) VALUES (18,18,'koreksi','10.00','0.00','10.00','Stok awal dari seeder',NULL,'2026-11-12 15:49:33');
INSERT INTO `inventory_movements` (`id`,`item_id`,`type`,`change_amount`,`stock_before`,`stock_after`,`note`,`user_id`,`created_at`) VALUES (19,19,'koreksi','100.00','0.00','100.00','Stok awal dari seeder',NULL,'2026-11-12 15:49:33');
INSERT INTO `inventory_movements` (`id`,`item_id`,`type`,`change_amount`,`stock_before`,`stock_after`,`note`,`user_id`,`created_at`) VALUES (20,20,'koreksi','500.00','0.00','500.00','Stok awal dari seeder',NULL,'2026-11-12 15:49:33');
INSERT INTO `inventory_movements` (`id`,`item_id`,`type`,`change_amount`,`stock_before`,`stock_after`,`note`,`user_id`,`created_at`) VALUES (21,21,'koreksi','1000.00','0.00','1000.00','Stok awal dari seeder',NULL,'2026-11-12 15:49:33');
INSERT INTO `inventory_movements` (`id`,`item_id`,`type`,`change_amount`,`stock_before`,`stock_after`,`note`,`user_id`,`created_at`) VALUES (22,22,'koreksi','200.00','0.00','200.00','Stok awal dari seeder',NULL,'2026-11-12 15:49:33');
INSERT INTO `inventory_movements` (`id`,`item_id`,`type`,`change_amount`,`stock_before`,`stock_after`,`note`,`user_id`,`created_at`) VALUES (23,23,'koreksi','300.00','0.00','300.00','Stok awal dari seeder',NULL,'2026-11-12 15:49:33');
INSERT INTO `inventory_movements` (`id`,`item_id`,`type`,`change_amount`,`stock_before`,`stock_after`,`note`,`user_id`,`created_at`) VALUES (24,24,'koreksi','200.00','0.00','200.00','Stok awal dari seeder',NULL,'2026-11-12 15:49:33');
INSERT INTO `inventory_movements` (`id`,`item_id`,`type`,`change_amount`,`stock_before`,`stock_after`,`note`,`user_id`,`created_at`) VALUES (25,25,'koreksi','2000.00','0.00','2000.00','Stok awal dari seeder',NULL,'2026-11-12 15:49:33');
INSERT INTO `inventory_movements` (`id`,`item_id`,`type`,`change_amount`,`stock_before`,`stock_after`,`note`,`user_id`,`created_at`) VALUES (26,26,'koreksi','2000.00','0.00','2000.00','Stok awal dari seeder',NULL,'2026-11-12 15:49:33');
INSERT INTO `inventory_movements` (`id`,`item_id`,`type`,`change_amount`,`stock_before`,`stock_after`,`note`,`user_id`,`created_at`) VALUES (27,27,'koreksi','2000.00','0.00','2000.00','Stok awal dari seeder',NULL,'2026-11-12 15:49:33');
INSERT INTO `inventory_movements` (`id`,`item_id`,`type`,`change_amount`,`stock_before`,`stock_after`,`note`,`user_id`,`created_at`) VALUES (28,28,'koreksi','1500.00','0.00','1500.00','Stok awal dari seeder',NULL,'2026-11-12 15:49:33');
INSERT INTO `inventory_movements` (`id`,`item_id`,`type`,`change_amount`,`stock_before`,`stock_after`,`note`,`user_id`,`created_at`) VALUES (29,29,'koreksi','1500.00','0.00','1500.00','Stok awal dari seeder',NULL,'2026-11-12 15:49:33');
INSERT INTO `inventory_movements` (`id`,`item_id`,`type`,`change_amount`,`stock_before`,`stock_after`,`note`,`user_id`,`created_at`) VALUES (30,30,'koreksi','500.00','0.00','500.00','Stok awal dari seeder',NULL,'2026-11-12 15:49:33');
INSERT INTO `inventory_movements` (`id`,`item_id`,`type`,`change_amount`,`stock_before`,`stock_after`,`note`,`user_id`,`created_at`) VALUES (31,31,'koreksi','500.00','0.00','500.00','Stok awal dari seeder',NULL,'2026-11-12 15:49:33');
INSERT INTO `inventory_movements` (`id`,`item_id`,`type`,`change_amount`,`stock_before`,`stock_after`,`note`,`user_id`,`created_at`) VALUES (32,32,'koreksi','1500.00','0.00','1500.00','Stok awal dari seeder',NULL,'2026-11-12 15:49:33');
INSERT INTO `inventory_movements` (`id`,`item_id`,`type`,`change_amount`,`stock_before`,`stock_after`,`note`,`user_id`,`created_at`) VALUES (33,33,'koreksi','1500.00','0.00','1500.00','Stok awal dari seeder',NULL,'2026-11-12 15:49:33');
INSERT INTO `inventory_movements` (`id`,`item_id`,`type`,`change_amount`,`stock_before`,`stock_after`,`note`,`user_id`,`created_at`) VALUES (34,34,'koreksi','4000.00','0.00','4000.00','Stok awal dari seeder',NULL,'2026-11-12 15:49:33');
INSERT INTO `inventory_movements` (`id`,`item_id`,`type`,`change_amount`,`stock_before`,`stock_after`,`note`,`user_id`,`created_at`) VALUES (35,35,'koreksi','4000.00','0.00','4000.00','Stok awal dari seeder',NULL,'2026-11-12 15:49:33');
INSERT INTO `inventory_movements` (`id`,`item_id`,`type`,`change_amount`,`stock_before`,`stock_after`,`note`,`user_id`,`created_at`) VALUES (36,36,'koreksi','2000.00','0.00','2000.00','Stok awal dari seeder',NULL,'2026-11-12 15:49:33');
INSERT INTO `inventory_movements` (`id`,`item_id`,`type`,`change_amount`,`stock_before`,`stock_after`,`note`,`user_id`,`created_at`) VALUES (37,37,'koreksi','100.00','0.00','100.00','Stok awal dari seeder',NULL,'2026-11-12 15:49:33');
INSERT INTO `inventory_movements` (`id`,`item_id`,`type`,`change_amount`,`stock_before`,`stock_after`,`note`,`user_id`,`created_at`) VALUES (38,38,'koreksi','50.00','0.00','50.00','Stok awal dari seeder',NULL,'2026-11-12 15:49:33');
INSERT INTO `inventory_movements` (`id`,`item_id`,`type`,`change_amount`,`stock_before`,`stock_after`,`note`,`user_id`,`created_at`) VALUES (39,39,'koreksi','1000.00','0.00','1000.00','Stok awal dari seeder',NULL,'2026-11-12 15:49:33');
INSERT INTO `inventory_movements` (`id`,`item_id`,`type`,`change_amount`,`stock_before`,`stock_after`,`note`,`user_id`,`created_at`) VALUES (40,40,'koreksi','500.00','0.00','500.00','Stok awal dari seeder',NULL,'2026-11-12 15:49:33');
INSERT INTO `inventory_movements` (`id`,`item_id`,`type`,`change_amount`,`stock_before`,`stock_after`,`note`,`user_id`,`created_at`) VALUES (41,41,'koreksi','500.00','0.00','500.00','Stok awal dari seeder',NULL,'2026-11-12 15:49:33');
INSERT INTO `inventory_movements` (`id`,`item_id`,`type`,`change_amount`,`stock_before`,`stock_after`,`note`,`user_id`,`created_at`) VALUES (42,42,'koreksi','100.00','0.00','100.00','Stok awal dari seeder',NULL,'2026-11-12 15:49:33');
INSERT INTO `inventory_movements` (`id`,`item_id`,`type`,`change_amount`,`stock_before`,`stock_after`,`note`,`user_id`,`created_at`) VALUES (43,43,'koreksi','3000.00','0.00','3000.00','Stok awal dari seeder',NULL,'2026-11-12 15:49:33');
INSERT INTO `inventory_movements` (`id`,`item_id`,`type`,`change_amount`,`stock_before`,`stock_after`,`note`,`user_id`,`created_at`) VALUES (44,44,'koreksi','300.00','0.00','300.00','Stok awal dari seeder',NULL,'2026-11-12 15:49:33');
INSERT INTO `inventory_movements` (`id`,`item_id`,`type`,`change_amount`,`stock_before`,`stock_after`,`note`,`user_id`,`created_at`) VALUES (45,45,'koreksi','400.00','0.00','400.00','Stok awal dari seeder',NULL,'2026-11-12 15:49:33');
INSERT INTO `inventory_movements` (`id`,`item_id`,`type`,`change_amount`,`stock_before`,`stock_after`,`note`,`user_id`,`created_at`) VALUES (46,46,'koreksi','300.00','0.00','300.00','Stok awal dari seeder',NULL,'2026-11-12 15:49:33');
INSERT INTO `inventory_movements` (`id`,`item_id`,`type`,`change_amount`,`stock_before`,`stock_after`,`note`,`user_id`,`created_at`) VALUES (47,47,'koreksi','20.00','0.00','20.00','Stok awal dari seeder',NULL,'2026-11-12 15:49:33');
INSERT INTO `inventory_movements` (`id`,`item_id`,`type`,`change_amount`,`stock_before`,`stock_after`,`note`,`user_id`,`created_at`) VALUES (48,48,'koreksi','15.00','0.00','15.00','Stok awal dari seeder',NULL,'2026-11-12 15:49:33');
INSERT INTO `inventory_movements` (`id`,`item_id`,`type`,`change_amount`,`stock_before`,`stock_after`,`note`,`user_id`,`created_at`) VALUES (49,49,'koreksi','25.00','0.00','25.00','Stok awal dari seeder',NULL,'2026-11-12 15:49:33');
-- audit_log
CREATE TABLE IF NOT EXISTS `audit_log` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `ts` datetime(3) NOT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `action` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `detail` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `ip` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `prev_hash` char(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `hash` char(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_audit_timestamp` (`ts`),
  KEY `idx_audit_action_timestamp` (`action`,`ts`),
  KEY `fk_audit_user` (`user_id`),
  CONSTRAINT `fk_audit_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=212 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (1,'2026-11-05 13:36:08.399',1,'LOGIN_BERHASIL','','::1','GENESIS','19110fa290dcd054c5cd31d86d0f82b25a51f9ae33b6c40e1a419aec35960758');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (2,'2026-11-05 13:56:15.099',1,'BACKUP_DIBUAT','salon-1793886975038.sql','::1','19110fa290dcd054c5cd31d86d0f82b25a51f9ae33b6c40e1a419aec35960758','689757bd93305d66f2e28609d23281b812bb226c22f18ef0947cd23f08517e97');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (3,'2026-11-05 13:56:18.147',1,'BACKUP_DIBUAT','salon-1793886978110.sql','::1','689757bd93305d66f2e28609d23281b812bb226c22f18ef0947cd23f08517e97','19725c7a48deed9e506a6014c66b869ba976322b9eaeb784fa18bb835dbc1d19');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (4,'2026-11-05 14:14:08.077',1,'LOGOUT','','::1','19725c7a48deed9e506a6014c66b869ba976322b9eaeb784fa18bb835dbc1d19','4d9d3d57c4e4c84ed9d7bf9abccbff2d0297197762d21b9379933c0ded96bc0f');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (5,'2026-11-05 14:16:58.620',2,'LOGIN_DILUAR_JAM_KERJA','','::1','4d9d3d57c4e4c84ed9d7bf9abccbff2d0297197762d21b9379933c0ded96bc0f','e66f86ea3056cb97deb7ff2a292dc5b4e18ba6d7b7a67d0ee7a93daa0d5aa67e');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (6,'2026-11-05 14:17:08.772',2,'LOGIN_DILUAR_JAM_KERJA','','::1','e66f86ea3056cb97deb7ff2a292dc5b4e18ba6d7b7a67d0ee7a93daa0d5aa67e','1c8e28e7008151eb1e81e43104ce509a485a897cb0bce38970a75a2a84f3366d');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (7,'2026-11-05 14:20:57.828',NULL,'CAPTCHA_GAGAL','','::1','1c8e28e7008151eb1e81e43104ce509a485a897cb0bce38970a75a2a84f3366d','c7cf9517c8c930b3ebcad7093e10b7238156cffa639bb3e16c3e0134fb52c8d3');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (8,'2026-11-05 14:21:06.102',NULL,'CAPTCHA_GAGAL','','::1','c7cf9517c8c930b3ebcad7093e10b7238156cffa639bb3e16c3e0134fb52c8d3','3d8861070c323e4bf25025464e0c5a726ad29724411ad98b5022b73266244ad7');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (9,'2026-11-05 14:44:01.511',NULL,'CAPTCHA_GAGAL','','::1','3d8861070c323e4bf25025464e0c5a726ad29724411ad98b5022b73266244ad7','f7ca8b2e48d62ed1ed1610c4efdac67f4a4343fd2cde6ddc0bed74ed69874241');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (10,'2026-11-05 14:44:06.844',1,'LOGIN_BERHASIL','','::1','f7ca8b2e48d62ed1ed1610c4efdac67f4a4343fd2cde6ddc0bed74ed69874241','b09d6a514991b8c612a38ffdb626f0569a80a04fa50faca376eb2b01c5c77e3e');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (11,'2026-11-05 14:55:11.451',1,'LOGOUT','','::1','b09d6a514991b8c612a38ffdb626f0569a80a04fa50faca376eb2b01c5c77e3e','ebcc94fe95d8a406689cfea96721b280a0d908a9d3b29e2ce37bab9fc6ace821');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (12,'2026-11-05 14:57:53.962',1,'LOGIN_BERHASIL','','::1','ebcc94fe95d8a406689cfea96721b280a0d908a9d3b29e2ce37bab9fc6ace821','d1052278c08682d4b7ef629b16bd859ff206e6339bdc2f2b75826a9ab9c43457');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (13,'2026-11-05 15:03:08.899',1,'LOGOUT','','::1','d1052278c08682d4b7ef629b16bd859ff206e6339bdc2f2b75826a9ab9c43457','33f7d02c3b6025c0f397e90e3987423042c41f4490b60c6b333c02015e5e1221');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (14,'2026-11-05 15:05:58.786',1,'LOGIN_BERHASIL','','::1','33f7d02c3b6025c0f397e90e3987423042c41f4490b60c6b333c02015e5e1221','7a78ed36d4455b030a142d46ded601c107750ad8a6bfd53a434815d753b0e170');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (15,'2026-11-05 15:10:19.738',1,'LOGOUT','','::1','7a78ed36d4455b030a142d46ded601c107750ad8a6bfd53a434815d753b0e170','87c1106f2ba0e67cceb35a240cfaea97a68138abfcc8359fa8a9461620f94dd0');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (16,'2026-11-05 15:28:46.086',1,'LOGIN_BERHASIL','','::ffff:127.0.0.1','87c1106f2ba0e67cceb35a240cfaea97a68138abfcc8359fa8a9461620f94dd0','f6bb6f5f20b74b372430216ad9e7b0e56b22d793c448da7ea807849caa3804d0');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (17,'2026-11-05 15:28:46.121',1,'LAYANAN_DIUBAH','#4 Creambath','::ffff:127.0.0.1','f6bb6f5f20b74b372430216ad9e7b0e56b22d793c448da7ea807849caa3804d0','9ebdef06717b90ef15f6c1ff3b067cdbf9b4b1d1b7ac8875a18a386f05e41674');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (18,'2026-11-05 15:28:46.155',1,'LOGOUT','','::ffff:127.0.0.1','9ebdef06717b90ef15f6c1ff3b067cdbf9b4b1d1b7ac8875a18a386f05e41674','f293301cce1642d2a4c1b9dddba693d48612127efeb68581447b84c91016d10a');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (19,'2026-11-05 15:40:53.345',1,'LOGIN_BERHASIL','','::ffff:127.0.0.1','f293301cce1642d2a4c1b9dddba693d48612127efeb68581447b84c91016d10a','3f65bfddefc36bf564c5d1780e89d8fa3e7592df215c9492c3ef05c3936c5cbc');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (20,'2026-11-05 15:40:53.374',1,'LAYANAN_DIUBAH','#4 Creambath','::ffff:127.0.0.1','3f65bfddefc36bf564c5d1780e89d8fa3e7592df215c9492c3ef05c3936c5cbc','c00f9af9e301f74731f9b27089436b9c4f34af85fd5c5b00d208f0a94808e915');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (21,'2026-11-05 15:40:53.393',1,'LOGOUT','','::ffff:127.0.0.1','c00f9af9e301f74731f9b27089436b9c4f34af85fd5c5b00d208f0a94808e915','201ab7c042e83baf5b3fa493ece529135d134895d18428363f0869d6e102988e');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (22,'2026-11-05 15:52:58.576',1,'LOGIN_BERHASIL','','::ffff:127.0.0.1','201ab7c042e83baf5b3fa493ece529135d134895d18428363f0869d6e102988e','5d071310534f5483845357045406d535ae16eb619ef9c8b3e2ad90f6d21de03e');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (23,'2026-11-05 15:52:58.626',1,'FOTO_LAYANAN_DIUNGGAH','#5 Hair Spa','::ffff:127.0.0.1','5d071310534f5483845357045406d535ae16eb619ef9c8b3e2ad90f6d21de03e','aa1be8547e9ecd3616227182e815b069fc118731755910b11bd2c2f13d619fb7');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (24,'2026-11-05 15:52:58.652',1,'LOGOUT','','::ffff:127.0.0.1','aa1be8547e9ecd3616227182e815b069fc118731755910b11bd2c2f13d619fb7','595d055017e2124e24c33296ef8153d137010850d6be214b7c3c442a5312d7f9');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (25,'2026-11-05 15:53:21.710',1,'LOGIN_BERHASIL','','::1','595d055017e2124e24c33296ef8153d137010850d6be214b7c3c442a5312d7f9','25b39dc1e019e63c2b74adcd174ae0182879427d7a3527fd8d6b605aabc9d0c8');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (26,'2026-11-05 15:53:36.628',1,'FOTO_LAYANAN_DIUNGGAH','#5 Hair Spa','::1','25b39dc1e019e63c2b74adcd174ae0182879427d7a3527fd8d6b605aabc9d0c8','e58f5d2caf8522126dd46efd901f0d5214050d4c08f4dce85d0903feedeab04a');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (27,'2026-11-09 10:58:49.793',3,'REGISTRASI','aulia@gmail.com','::1','e58f5d2caf8522126dd46efd901f0d5214050d4c08f4dce85d0903feedeab04a','e907cfdd20cda62f8122b0157ec30b9f6f24f302c29714d2590ad450cedd7d3d');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (28,'2026-11-09 10:59:23.734',3,'LOGIN_BERHASIL','','::1','e907cfdd20cda62f8122b0157ec30b9f6f24f302c29714d2590ad450cedd7d3d','6f9fb288cc50e6d710691cbfa7497eb985fcf3d3f25a699e4824be9d7e0f0a56');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (29,'2026-11-09 11:00:05.930',3,'BOOKING_DIBUAT','#1','::1','6f9fb288cc50e6d710691cbfa7497eb985fcf3d3f25a699e4824be9d7e0f0a56','8596a853d3478896b36637c070a9459d19cc5102c4608b236b3002111be36837');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (30,'2026-11-09 11:01:35.503',3,'LOGOUT','','::1','8596a853d3478896b36637c070a9459d19cc5102c4608b236b3002111be36837','9c446ff74d6278dc8410f7ef832ee94ceb033ae15cac276f30efd89e29c862a1');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (31,'2026-11-09 11:02:18.126',2,'LOGIN_BERHASIL','','::1','9c446ff74d6278dc8410f7ef832ee94ceb033ae15cac276f30efd89e29c862a1','5c684a8fa44b1a3e2c805ecb7057ed2c4bd9a22d80bb906ba843b1de1348c17f');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (32,'2026-11-09 11:02:28.331',2,'BOOKING_STATUS','#1 -> dikonfirmasi','::1','5c684a8fa44b1a3e2c805ecb7057ed2c4bd9a22d80bb906ba843b1de1348c17f','76bdba2796a0160d30d45ae88e060deaca4fe6c449f0ef13257dc73fb81deb69');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (33,'2026-11-09 11:06:50.834',2,'LOGOUT','','::1','76bdba2796a0160d30d45ae88e060deaca4fe6c449f0ef13257dc73fb81deb69','2791050831e83ba010280fb4b08ba1e1ad3559bd2ba03799cc9c9f67e3d66f2f');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (34,'2026-11-09 11:07:35.952',3,'LOGIN_GAGAL','aulia@gmail.com','::1','2791050831e83ba010280fb4b08ba1e1ad3559bd2ba03799cc9c9f67e3d66f2f','5fd00c46867557d0e6e9abdaea5082fbcc3f28f9f98c187140588d573ab21d01');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (35,'2026-11-09 11:07:40.635',3,'LOGIN_GAGAL','aulia@gmail.com','::1','5fd00c46867557d0e6e9abdaea5082fbcc3f28f9f98c187140588d573ab21d01','7eb973962944c408e31f878b4a32906efeb0ad73344d74bd4eb92216e5d40c6d');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (36,'2026-11-09 11:07:49.538',3,'LOGIN_GAGAL','aulia@gmail.com','::1','7eb973962944c408e31f878b4a32906efeb0ad73344d74bd4eb92216e5d40c6d','3cb244dcd8c4649778bd2c8c4a8a93bf66341c457adcfc898458a49782a62a7c');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (37,'2026-11-09 11:08:03.493',3,'LOGIN_BERHASIL','','::1','3cb244dcd8c4649778bd2c8c4a8a93bf66341c457adcfc898458a49782a62a7c','5a898968b17ecbb4143dfe0dccd544053a0751cc71dcd6de9539f491e5b1175e');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (38,'2026-11-09 11:24:07.970',3,'LOGOUT','','::1','5a898968b17ecbb4143dfe0dccd544053a0751cc71dcd6de9539f491e5b1175e','412a58ed7bd6b3512e1969b2c67f9cb49fb24a11012b2ce96d4c184c6caa6aa5');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (39,'2026-11-09 11:25:19.310',3,'LOGIN_BERHASIL','','::1','412a58ed7bd6b3512e1969b2c67f9cb49fb24a11012b2ce96d4c184c6caa6aa5','6192e59d423f5ca6a17220ac63de528a09a89e9d4f59d7cef10bed8fd53b5efd');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (40,'2026-11-09 12:22:06.073',3,'LOGOUT','','::1','6192e59d423f5ca6a17220ac63de528a09a89e9d4f59d7cef10bed8fd53b5efd','72d85a49cd8eca7fde63d847527dd2f8217ed0b1f97ba6650aa1084d559fcfe9');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (41,'2026-11-12 08:50:21.739',1,'LOGIN_GAGAL','admin@teletabis.id','::1','72d85a49cd8eca7fde63d847527dd2f8217ed0b1f97ba6650aa1084d559fcfe9','b139e1c6ff6dc7564703c2ea24485de9459f07ad7ac727f364438d0c4353eac2');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (42,'2026-11-12 08:50:44.659',1,'LOGIN_BERHASIL','','::1','b139e1c6ff6dc7564703c2ea24485de9459f07ad7ac727f364438d0c4353eac2','f7c64063f02da8b7cbaa8833bb1abf8a65d687ee3556a873778e6758782e82a8');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (43,'2026-11-12 08:51:21.120',2,'LOGIN_BERHASIL','','::1','f7c64063f02da8b7cbaa8833bb1abf8a65d687ee3556a873778e6758782e82a8','4b44a668e462a2e6f0f7a28d0b149f3d416134a45c4224b7c23fde36b67f2baf');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (44,'2026-11-12 08:51:27.872',2,'BOOKING_STATUS','#1 -> selesai','::1','4b44a668e462a2e6f0f7a28d0b149f3d416134a45c4224b7c23fde36b67f2baf','b15c4f1afabb686b0249fe2434cdd0c1b1007610ca820ce6dc9bf81bb6d41c21');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (45,'2026-11-12 09:26:37.475',1,'LOGIN_BERHASIL','','::1','b15c4f1afabb686b0249fe2434cdd0c1b1007610ca820ce6dc9bf81bb6d41c21','ef1e13ff9e46f418693906959e30ff603955d96c45d5ca5abaabb1186c62d133');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (46,'2026-11-12 10:30:43.185',1,'LOGIN_BERHASIL','','::1','ef1e13ff9e46f418693906959e30ff603955d96c45d5ca5abaabb1186c62d133','f011da046daca74a6d0c8108f2086b13b200c343d26a01d3f8927912591ba1cb');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (47,'2026-11-12 10:31:08.871',1,'STOK_DIUBAH','Shampoo masuk 25','::1','f011da046daca74a6d0c8108f2086b13b200c343d26a01d3f8927912591ba1cb','a2f3161b11d58c999379b0ac3831626f124d94ec5c971972fa8869e05b8c101b');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (48,'2026-11-12 10:31:35.838',1,'LOGOUT','','::1','a2f3161b11d58c999379b0ac3831626f124d94ec5c971972fa8869e05b8c101b','952fa45e0094b03c9d7ff88dfabe3cce4050a0c4e71f74a9cef5adcaaaa953b1');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (49,'2026-11-12 10:31:59.214',NULL,'LOGIN_GAGAL','kasir@teletabis.com','::1','952fa45e0094b03c9d7ff88dfabe3cce4050a0c4e71f74a9cef5adcaaaa953b1','26a80ff7c0d2b50ad70705b2690986d4e100b12d2b8eeefca316079d8a05ac3a');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (50,'2026-11-12 10:32:13.114',NULL,'LOGIN_GAGAL','kasir@teletabis.com','::1','26a80ff7c0d2b50ad70705b2690986d4e100b12d2b8eeefca316079d8a05ac3a','5223e6936369091dd191940eeb3113bf1f6db3381ed4c86e54ceb64db18b60be');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (51,'2026-11-12 10:32:54.661',NULL,'CAPTCHA_GAGAL','','::1','5223e6936369091dd191940eeb3113bf1f6db3381ed4c86e54ceb64db18b60be','8aa65ad818699ba5fd7f6e6c5c0c11089fcf555689b979a78deef7345baefbdd');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (52,'2026-11-12 10:33:07.717',NULL,'CAPTCHA_GAGAL','','::1','8aa65ad818699ba5fd7f6e6c5c0c11089fcf555689b979a78deef7345baefbdd','7769aac659ef83380c0b14574abce7af5b9a9a9b3bd8f6787ab7f64e320dd68d');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (53,'2026-11-12 10:33:53.932',2,'LOGIN_BERHASIL','','::1','7769aac659ef83380c0b14574abce7af5b9a9a9b3bd8f6787ab7f64e320dd68d','781b30ac7fe252d0594d5d78bc3470970a038aa17e65999b5bc025acde660d04');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (54,'2026-11-12 10:35:54.278',1,'LOGIN_BERHASIL','','::1','781b30ac7fe252d0594d5d78bc3470970a038aa17e65999b5bc025acde660d04','594d7d31ba72eeafbb4fe4f09e1bfd1c3085fe5ff4f92d55e31910eadbbfdebe');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (55,'2026-11-12 10:36:23.076',1,'STOK_AWAL_DIISI','1 barang','::1','594d7d31ba72eeafbb4fe4f09e1bfd1c3085fe5ff4f92d55e31910eadbbfdebe','42be06b6992ab31a4bd09cc64df2f48c805cd00917bef2d7e987fc0f89fee19e');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (56,'2026-11-12 10:36:28.336',1,'STOK_AWAL_DIISI','1 barang','::1','42be06b6992ab31a4bd09cc64df2f48c805cd00917bef2d7e987fc0f89fee19e','365c6c82ccb87a16443ad60c0170cbda1dbc0f52e5b74398105ea87cdf87ef22');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (57,'2026-11-12 10:36:32.345',1,'STOK_AWAL_DIISI','1 barang','::1','365c6c82ccb87a16443ad60c0170cbda1dbc0f52e5b74398105ea87cdf87ef22','02fbe9f4b705060c92ad4f53d2982b5ac1a14128b8919ddbe76417bb79c91668');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (58,'2026-11-12 10:36:34.632',1,'STOK_AWAL_DIISI','1 barang','::1','02fbe9f4b705060c92ad4f53d2982b5ac1a14128b8919ddbe76417bb79c91668','4ee0a676d30c91165a904b7ab8958e59dec5e7979efe2ce01a23e7db6d4b2e1f');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (59,'2026-11-12 10:36:36.605',1,'STOK_AWAL_DIISI','1 barang','::1','4ee0a676d30c91165a904b7ab8958e59dec5e7979efe2ce01a23e7db6d4b2e1f','10cd50bd6ae0257a5f696d5e2331c4ca7918f7e1d534f42963e284fd3f1e6bc3');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (60,'2026-11-12 10:36:38.802',1,'STOK_AWAL_DIISI','1 barang','::1','10cd50bd6ae0257a5f696d5e2331c4ca7918f7e1d534f42963e284fd3f1e6bc3','9d73b41e9ed089a209e06d2adce7d9938771f709e327d103797a241a638b29ec');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (61,'2026-11-12 10:36:42.270',1,'STOK_AWAL_DIISI','1 barang','::1','9d73b41e9ed089a209e06d2adce7d9938771f709e327d103797a241a638b29ec','1546e899fc8acc1e9eabfce927c821f93e2288b940ecdb1c0cd865a4a70b1a89');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (62,'2026-11-12 10:36:44.009',1,'STOK_AWAL_DIISI','1 barang','::1','1546e899fc8acc1e9eabfce927c821f93e2288b940ecdb1c0cd865a4a70b1a89','8d7d99aa3b41c8450506b857e00d24fbddca3a94968a1fedc12a24592f1a0998');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (63,'2026-11-12 10:36:45.969',1,'STOK_AWAL_DIISI','1 barang','::1','8d7d99aa3b41c8450506b857e00d24fbddca3a94968a1fedc12a24592f1a0998','f2b54d83698ebf9e2770ab8e30c24b44ed97275ca517cf2c7e8cf425b5867df9');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (64,'2026-11-12 10:36:48.261',1,'STOK_AWAL_DIISI','1 barang','::1','f2b54d83698ebf9e2770ab8e30c24b44ed97275ca517cf2c7e8cf425b5867df9','e9e260ed8190d1e17263b3f7c4a8261d324d55694a03331a67d2d2710af26cb2');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (65,'2026-11-12 10:36:50.209',1,'STOK_AWAL_DIISI','1 barang','::1','e9e260ed8190d1e17263b3f7c4a8261d324d55694a03331a67d2d2710af26cb2','271ddaf678492d9db545cfcdca2fd8aeb6486c637bb8ffa7a759a1c761aacc4d');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (66,'2026-11-12 10:36:52.543',1,'STOK_AWAL_DIISI','1 barang','::1','271ddaf678492d9db545cfcdca2fd8aeb6486c637bb8ffa7a759a1c761aacc4d','fb8d665c121aa09e5e2c20e791c94737160d2535c65b8c39f9b7cbcae73e5048');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (67,'2026-11-12 10:36:54.359',1,'STOK_AWAL_DIISI','1 barang','::1','fb8d665c121aa09e5e2c20e791c94737160d2535c65b8c39f9b7cbcae73e5048','8203c2bc8cbb35262f25aabb59fa0a82d5d359bcf8451e52cb73f653a8d67c35');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (68,'2026-11-12 10:36:57.638',1,'STOK_AWAL_DIISI','1 barang','::1','8203c2bc8cbb35262f25aabb59fa0a82d5d359bcf8451e52cb73f653a8d67c35','7a6c89790c4c5b0b208f6da498eea987a12615550bf970e27217702d9a228eb0');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (69,'2026-11-12 10:36:59.301',1,'STOK_AWAL_DIISI','1 barang','::1','7a6c89790c4c5b0b208f6da498eea987a12615550bf970e27217702d9a228eb0','c7ea720448d74d0a014452539dac77cce64b7c0ef436f9b39559e34b31c49e5f');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (70,'2026-11-12 10:37:00.951',1,'STOK_AWAL_DIISI','1 barang','::1','c7ea720448d74d0a014452539dac77cce64b7c0ef436f9b39559e34b31c49e5f','ce3c47e35acee6da8e0d6a6a744e2647ebb9894ac59d85d3e9a58a93e619374c');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (71,'2026-11-12 10:37:05.150',1,'STOK_AWAL_DIISI','1 barang','::1','ce3c47e35acee6da8e0d6a6a744e2647ebb9894ac59d85d3e9a58a93e619374c','d3654eb20f616a8b4db327cbe5c566350edb87e60485b1b7cd9ec6c02f62a019');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (72,'2026-11-12 10:37:07.042',1,'STOK_AWAL_DIISI','1 barang','::1','d3654eb20f616a8b4db327cbe5c566350edb87e60485b1b7cd9ec6c02f62a019','db6761c58d7339b0f1640740480bb5390aa51ab848cd17d05c936bbd59338d11');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (73,'2026-11-12 10:37:08.722',1,'STOK_AWAL_DIISI','1 barang','::1','db6761c58d7339b0f1640740480bb5390aa51ab848cd17d05c936bbd59338d11','4810aa6b999b51a5094a0d904cf7542300bd68bb767f56b2490bf73693e8879c');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (74,'2026-11-12 10:37:10.271',1,'STOK_AWAL_DIISI','1 barang','::1','4810aa6b999b51a5094a0d904cf7542300bd68bb767f56b2490bf73693e8879c','20d518614fc540aca1b87bb7825890853bd7c902c50da53fabfbb84446c6ccb9');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (75,'2026-11-12 10:37:13.059',1,'STOK_AWAL_DIISI','1 barang','::1','20d518614fc540aca1b87bb7825890853bd7c902c50da53fabfbb84446c6ccb9','004d8fc8e65b0b526bd78902589e7c9a702d9bb7c8d314080c5490dffd534312');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (76,'2026-11-12 10:37:14.872',1,'STOK_AWAL_DIISI','1 barang','::1','004d8fc8e65b0b526bd78902589e7c9a702d9bb7c8d314080c5490dffd534312','e756600ae7c319503aad0b234facb9120995a185ebb3a6cb70b64576153c3f7a');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (77,'2026-11-12 10:37:16.564',1,'STOK_AWAL_DIISI','1 barang','::1','e756600ae7c319503aad0b234facb9120995a185ebb3a6cb70b64576153c3f7a','90e5bf9ae153ad6abb1f0e371f9b760bf97cde6557f893cb685e684eb2efcbac');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (78,'2026-11-12 10:37:17.947',1,'STOK_AWAL_DIISI','1 barang','::1','90e5bf9ae153ad6abb1f0e371f9b760bf97cde6557f893cb685e684eb2efcbac','9c7b6e1762806282d41fed8550642b8244939bc7644a44f202598de6c10b6010');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (79,'2026-11-12 10:37:19.503',1,'STOK_AWAL_DIISI','1 barang','::1','9c7b6e1762806282d41fed8550642b8244939bc7644a44f202598de6c10b6010','4690df1a272de1eefad0add387722166a5e0d3fe864781608b3e1fbc43030453');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (80,'2026-11-12 10:37:21.052',1,'STOK_AWAL_DIISI','1 barang','::1','4690df1a272de1eefad0add387722166a5e0d3fe864781608b3e1fbc43030453','44ef14d2630e1d8f9f1d7ea35e1953aa7c3ff74cf470bed14649c9452c3fab63');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (81,'2026-11-12 10:37:23.121',1,'STOK_AWAL_DIISI','1 barang','::1','44ef14d2630e1d8f9f1d7ea35e1953aa7c3ff74cf470bed14649c9452c3fab63','a03c4a5f8bbb0fac7d87b7e0097d80aeba4e1d5b33f12f9e2106f537303e9df8');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (82,'2026-11-12 10:37:24.965',1,'STOK_AWAL_DIISI','1 barang','::1','a03c4a5f8bbb0fac7d87b7e0097d80aeba4e1d5b33f12f9e2106f537303e9df8','5a168fdc39e0b7dd6fdd461d49e981563e47e131050257afb38ec54ed78cc8d6');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (83,'2026-11-12 10:37:27.866',1,'STOK_AWAL_DIISI','1 barang','::1','5a168fdc39e0b7dd6fdd461d49e981563e47e131050257afb38ec54ed78cc8d6','b0c443c9eb47440377be2c8b492c1f0a884ef1cee9b76b7312fd21e4227fff0e');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (84,'2026-11-12 10:37:29.426',1,'STOK_AWAL_DIISI','1 barang','::1','b0c443c9eb47440377be2c8b492c1f0a884ef1cee9b76b7312fd21e4227fff0e','f21c1962d4134db07c76af20887451926d26e9891d2acff47a12457e098eda5e');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (85,'2026-11-12 10:37:30.863',1,'STOK_AWAL_DIISI','1 barang','::1','f21c1962d4134db07c76af20887451926d26e9891d2acff47a12457e098eda5e','d71ad183761105656ed2261004ef600db1c23308886d95fb212164f335e32b7c');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (86,'2026-11-12 10:37:32.132',1,'STOK_AWAL_DIISI','1 barang','::1','d71ad183761105656ed2261004ef600db1c23308886d95fb212164f335e32b7c','ce42ef353756d968326a7def0ff72c8e1900b73e14e0ef9832e79be5d87813b6');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (87,'2026-11-12 10:37:33.572',1,'STOK_AWAL_DIISI','1 barang','::1','ce42ef353756d968326a7def0ff72c8e1900b73e14e0ef9832e79be5d87813b6','7b9f466046e3eba856e9d95b32aaa0423c8e14f7f8d93aa6a477244a2f580101');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (88,'2026-11-12 10:37:34.976',1,'STOK_AWAL_DIISI','1 barang','::1','7b9f466046e3eba856e9d95b32aaa0423c8e14f7f8d93aa6a477244a2f580101','0c2f18f76ea50ea3e34a79116da8c9fc66ae2c274edf95f312bd93ab9008c1ff');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (89,'2026-11-12 10:37:36.260',1,'STOK_AWAL_DIISI','1 barang','::1','0c2f18f76ea50ea3e34a79116da8c9fc66ae2c274edf95f312bd93ab9008c1ff','c89cd1ef3df790b850c335f0e9b0306d245bcec2fdb17dc4177094fc88f8bf79');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (90,'2026-11-12 10:37:37.653',1,'STOK_AWAL_DIISI','1 barang','::1','c89cd1ef3df790b850c335f0e9b0306d245bcec2fdb17dc4177094fc88f8bf79','d91589ee8b7b140138e0788c57c5b7e880f6644723ef395c17abd080deb54c3b');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (91,'2026-11-12 10:37:39.922',1,'STOK_AWAL_DIISI','1 barang','::1','d91589ee8b7b140138e0788c57c5b7e880f6644723ef395c17abd080deb54c3b','c3efe2e1ad91bb01809d7ab57b4b6ae44d2c9673f38377e6d6bd46fc975b26ef');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (92,'2026-11-12 10:37:42.270',1,'STOK_AWAL_DIISI','1 barang','::1','c3efe2e1ad91bb01809d7ab57b4b6ae44d2c9673f38377e6d6bd46fc975b26ef','a92903c90726c33a1d7b5ef68da0cb1a113cc6a01885ba8fceb203306fb31cfc');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (93,'2026-11-12 10:37:44.495',1,'STOK_AWAL_DIISI','1 barang','::1','a92903c90726c33a1d7b5ef68da0cb1a113cc6a01885ba8fceb203306fb31cfc','0e5b5e54398cf6208bec9512c162536474e49f06e428622d8a74a372d859da0c');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (94,'2026-11-12 10:37:45.785',1,'STOK_AWAL_DIISI','1 barang','::1','0e5b5e54398cf6208bec9512c162536474e49f06e428622d8a74a372d859da0c','089812bb0030abf0db52579f55d0804ba9260a8ab6adb629fc66549c89772a25');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (95,'2026-11-12 10:37:47.005',1,'STOK_AWAL_DIISI','1 barang','::1','089812bb0030abf0db52579f55d0804ba9260a8ab6adb629fc66549c89772a25','3c65d6ec91c322eeb3c03e1c32340171cba34e03ead87f8dd826d460def97bc7');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (96,'2026-11-12 10:37:48.252',1,'STOK_AWAL_DIISI','1 barang','::1','3c65d6ec91c322eeb3c03e1c32340171cba34e03ead87f8dd826d460def97bc7','93a2f8f04853beb36789458fc845ccb083f0383beae73e17176b38a2c1c19080');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (97,'2026-11-12 10:37:50.393',1,'STOK_AWAL_DIISI','1 barang','::1','93a2f8f04853beb36789458fc845ccb083f0383beae73e17176b38a2c1c19080','e59ae8ddecbf2cdbd9698c4daef8244114e7acd3391acabed329fa9eb20c5f0a');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (98,'2026-11-12 10:37:51.682',1,'STOK_AWAL_DIISI','1 barang','::1','e59ae8ddecbf2cdbd9698c4daef8244114e7acd3391acabed329fa9eb20c5f0a','d55d8206ad0d6f32b8b1b3c2dcbeeaddcb142aa9dd8098f3d16d8463c9d6c014');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (99,'2026-11-12 10:40:04.412',2,'LOGIN_BERHASIL','','::1','d55d8206ad0d6f32b8b1b3c2dcbeeaddcb142aa9dd8098f3d16d8463c9d6c014','7138aaf1d4e1b7aa35d46c91d5027c020eca715b73698b64c709c41547c0a41a');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (100,'2026-11-12 10:42:08.346',2,'LOGIN_BERHASIL','','::1','7138aaf1d4e1b7aa35d46c91d5027c020eca715b73698b64c709c41547c0a41a','c36a3b16f9199e0c9d7925ede2f9e49f94703582db11e88b27e0138cd3166ced');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (101,'2026-11-12 10:42:08.368',2,'AKSES_DITOLAK','admin:* /api/admin/inventory/21/stock','::1','c36a3b16f9199e0c9d7925ede2f9e49f94703582db11e88b27e0138cd3166ced','7b7e31f3b48d6fbd72ddfa8a1ef9023cf7651e5326a990cbee066e49d4e16200');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (102,'2026-11-12 10:42:21.346',2,'LOGIN_BERHASIL','','::1','7b7e31f3b48d6fbd72ddfa8a1ef9023cf7651e5326a990cbee066e49d4e16200','bc2f93b3f66b58a7fa5764534068f813bd4cc77e29927d93d4fe56a05adb7596');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (103,'2026-11-12 10:44:55.752',2,'LOGOUT','','::1','bc2f93b3f66b58a7fa5764534068f813bd4cc77e29927d93d4fe56a05adb7596','c21aefddfe25a15b7665e2885937b29608ff4cc6e81cf37d79eb074aa446a9b1');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (104,'2026-11-12 10:45:15.199',2,'LOGIN_BERHASIL','','::1','c21aefddfe25a15b7665e2885937b29608ff4cc6e81cf37d79eb074aa446a9b1','317cd96d42b6e829df75e8b024469c9641576f4288f21113e59fe912719e1c66');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (105,'2026-11-12 10:46:29.148',2,'LOGIN_BERHASIL','','::1','317cd96d42b6e829df75e8b024469c9641576f4288f21113e59fe912719e1c66','0e07b26eeff4b6ebb6d9f5d112354404595c329fc126cd0ae92755425afa32af');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (106,'2026-11-25 05:05:24.205',1,'LOGIN_GAGAL','admin@teletabis.id','::1','0e07b26eeff4b6ebb6d9f5d112354404595c329fc126cd0ae92755425afa32af','b12dde731b16517059a38b101897ff7db83e752376e38742d32a54857bce4e37');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (107,'2026-11-25 05:05:33.303',1,'LOGIN_GAGAL','admin@teletabis.id','::1','b12dde731b16517059a38b101897ff7db83e752376e38742d32a54857bce4e37','ddf48681dd92924375c8981fa8886dc305b330c6445e67db933fc2c97f9596d5');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (108,'2026-11-25 05:05:46.798',1,'LOGIN_BERHASIL','','::1','ddf48681dd92924375c8981fa8886dc305b330c6445e67db933fc2c97f9596d5','4b39478dca0037abf7bd30076dbfd6f3e61a04f127a5a4caf7766989fdac08ab');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (109,'2026-11-25 05:07:15.742',2,'LOGIN_BERHASIL','','::1','4b39478dca0037abf7bd30076dbfd6f3e61a04f127a5a4caf7766989fdac08ab','e9bcbc322413be844eaec901d172a31c53130ae8a3a146e2d615fd2e03224de2');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (110,'2026-11-25 06:26:05.951',4,'REGISTRASI','bilqis@teletabis.id','::1','e9bcbc322413be844eaec901d172a31c53130ae8a3a146e2d615fd2e03224de2','b38926119fbb706b9292f803641054c6a12a13e7bceca75061baabb7af015fe2');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (111,'2026-11-25 06:27:10.069',NULL,'CAPTCHA_GAGAL','','::1','b38926119fbb706b9292f803641054c6a12a13e7bceca75061baabb7af015fe2','20d357de48116a2bf252839d1048d41669384b97c826254103b2b163c1770798');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (112,'2026-11-25 06:27:26.210',4,'LOGIN_BERHASIL','','::1','20d357de48116a2bf252839d1048d41669384b97c826254103b2b163c1770798','ea792a8a491574511bfcea13fe11c77718b36b1ec373d4da6db182e18795e5c4');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (113,'2026-12-03 09:02:38.394',4,'LOGIN_BERHASIL','','::1','ea792a8a491574511bfcea13fe11c77718b36b1ec373d4da6db182e18795e5c4','1a51302577d46aa1d802438a7e4f08f6fb4ceaa5ce002b94898e5a915e53de6d');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (114,'2026-12-03 09:03:11.712',4,'BOOKING_DIBUAT','#2','::1','1a51302577d46aa1d802438a7e4f08f6fb4ceaa5ce002b94898e5a915e53de6d','215c1b0c41a6db8ea96119c378fa8cadfeb965a7404009cf5648929d36fb6047');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (115,'2026-12-03 09:03:58.802',1,'LOGIN_BERHASIL','','::1','215c1b0c41a6db8ea96119c378fa8cadfeb965a7404009cf5648929d36fb6047','9b584dc395dbb5b503d5cdbfd8ec6ed5a564d981a87a0ab0447b225faf986652');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (116,'2026-12-03 09:04:35.965',2,'LOGIN_BERHASIL','','::1','9b584dc395dbb5b503d5cdbfd8ec6ed5a564d981a87a0ab0447b225faf986652','aafba5dc61a035ec2ed5e6de8dc14407ee374cbcabf738072cc8e2f072e492b4');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (117,'2026-12-03 09:09:05.678',4,'GANTI_PASSWORD','','::1','aafba5dc61a035ec2ed5e6de8dc14407ee374cbcabf738072cc8e2f072e492b4','46fdc9d03f59998605828c912785616f388b8a6c87e4c251833936c8012accc9');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (118,'2026-12-03 09:09:17.335',4,'LOGOUT','','::1','46fdc9d03f59998605828c912785616f388b8a6c87e4c251833936c8012accc9','ec9a3b22dcb253d835fe7ba505ed912997a8e6c34cddfe01ef9577c9f1cb0a0d');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (119,'2026-12-03 09:09:30.038',4,'LOGIN_BERHASIL','','::1','ec9a3b22dcb253d835fe7ba505ed912997a8e6c34cddfe01ef9577c9f1cb0a0d','934e3bd70c39db017fb987da7cd071ec70c3cfa5dbdeb548722f1259d5a37034');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (120,'2026-12-03 09:12:40.922',1,'STOK_DIUBAH','Powder masuk 22','::1','934e3bd70c39db017fb987da7cd071ec70c3cfa5dbdeb548722f1259d5a37034','9b298d9ec65b486d2cb47342d02c8c4285a75ba744c73b83f4a812b32cb9f4bd');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (121,'2026-12-03 09:25:17.548',1,'BACKUP_DIBUAT','salon-1796289917374.sql','::1','9b298d9ec65b486d2cb47342d02c8c4285a75ba744c73b83f4a812b32cb9f4bd','13c4eaa0ce2377fe0abfaf0a68e86cc6e7cc9365157d8b8895a3f7428b113ba0');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (122,'2026-12-03 09:26:13.817',1,'SEMUA_SESI_DIKUNCI','16 sesi','::1','13c4eaa0ce2377fe0abfaf0a68e86cc6e7cc9365157d8b8895a3f7428b113ba0','410ba518afc32e902808b8de10ec6e50f49e6be9963bc395b360e73eb51c1b75');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (123,'2026-12-03 09:58:00.866',1,'LOGIN_BERHASIL','','::1','410ba518afc32e902808b8de10ec6e50f49e6be9963bc395b360e73eb51c1b75','df299db76df9b0fb93183cb6a28d041201651d259ea0a3836c7b0109df19f3b0');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (124,'2026-12-03 09:58:34.436',2,'LOGIN_BERHASIL','','::1','df299db76df9b0fb93183cb6a28d041201651d259ea0a3836c7b0109df19f3b0','e053649ecc9f33922cc9d5040ea1f3cf094a45fc6030253691ca4a4184349be6');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (125,'2026-12-04 07:02:00.308',2,'LOGIN_BERHASIL','','::1','e053649ecc9f33922cc9d5040ea1f3cf094a45fc6030253691ca4a4184349be6','cf789c54bac7bc9f1fb799ec194701a6f3268538ba50b0358267c3acd3f37605');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (126,'2026-12-04 07:02:32.001',2,'LOGOUT','','::1','cf789c54bac7bc9f1fb799ec194701a6f3268538ba50b0358267c3acd3f37605','7315687854307886d8c251ac952ed9840f098dc55fcc76636cd4c01677115852');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (127,'2026-12-04 07:02:47.674',1,'LOGIN_BERHASIL','','::1','7315687854307886d8c251ac952ed9840f098dc55fcc76636cd4c01677115852','bde3aaf5f1cbee105ea986e510a2c1fdf611bdab8557a5b8357f3611860d907b');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (128,'2026-12-04 07:03:26.883',1,'LOGOUT','','::1','bde3aaf5f1cbee105ea986e510a2c1fdf611bdab8557a5b8357f3611860d907b','fdf366e011c91cad1b5a8279868fd5cc28fffabe839b331061c6245290be9559');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (129,'2026-12-04 07:03:59.331',1,'LOGIN_BERHASIL','','::1','fdf366e011c91cad1b5a8279868fd5cc28fffabe839b331061c6245290be9559','20538da08970394833edd9d4067d05e8723f02f9e7dbbdab2ec3a063d9f26aa2');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (130,'2026-12-04 07:08:47.356',1,'LOGIN_BERHASIL','','::1','20538da08970394833edd9d4067d05e8723f02f9e7dbbdab2ec3a063d9f26aa2','e2063a3dc4ada7f19eb62ae2d17d8a3e87ca6adcc24302a94bc70ce49d7a1fad');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (131,'2026-12-06 12:09:11.168',NULL,'CAPTCHA_GAGAL','','::1','e2063a3dc4ada7f19eb62ae2d17d8a3e87ca6adcc24302a94bc70ce49d7a1fad','2a72d0b1fe9a4ed3787dfbb7e05c1b270e850e6b95edf45d2a3b9d247167d7b3');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (132,'2026-12-06 12:09:18.292',1,'LOGIN_GAGAL','admin@teletabis.id','::1','2a72d0b1fe9a4ed3787dfbb7e05c1b270e850e6b95edf45d2a3b9d247167d7b3','1d2e0f4fb3c2e03b80d1e64eb7236c4e22a65a207b284462719e687a2890c2b0');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (133,'2026-12-06 12:11:53.336',1,'LOGIN_GAGAL','admin@teletabis.id','::1','1d2e0f4fb3c2e03b80d1e64eb7236c4e22a65a207b284462719e687a2890c2b0','2e2d404096429e1fd557570d39f8e06a82274310d84a9b8d651db08b5e72a570');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (134,'2026-12-06 12:12:01.388',1,'LOGIN_GAGAL','admin@teletabis.id','::1','2e2d404096429e1fd557570d39f8e06a82274310d84a9b8d651db08b5e72a570','b14170b5267355cf41c2885d50949c1e26b0cb140dd4a0634af11d00aae709b9');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (135,'2026-12-06 12:12:06.327',1,'LOGIN_GAGAL','admin@teletabis.id','::1','b14170b5267355cf41c2885d50949c1e26b0cb140dd4a0634af11d00aae709b9','4b0b09c8126d3139da3b619e5cd344d542ce56ba73f6bbdba44a8ae36211f99f');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (136,'2026-12-06 12:14:04.369',2,'LOGIN_GAGAL','kasir@teletabis.id','::1','4b0b09c8126d3139da3b619e5cd344d542ce56ba73f6bbdba44a8ae36211f99f','468a9e05cab851213a16d93f60e6aa765c278c8f04fc0cbbe8c76f3f0596de11');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (137,'2026-12-06 12:14:17.132',2,'LOGIN_GAGAL','kasir@teletabis.id','::1','468a9e05cab851213a16d93f60e6aa765c278c8f04fc0cbbe8c76f3f0596de11','a796a7e5f4afa6395e09d922b86697dcf48d203fd17f614e93650306b97bec38');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (138,'2026-12-06 12:14:25.241',2,'LOGIN_GAGAL','kasir@teletabis.id','::1','a796a7e5f4afa6395e09d922b86697dcf48d203fd17f614e93650306b97bec38','462e31f350fcada0ebaac5f327464d5d01243729e038e5e4171c53bca33a5735');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (139,'2026-12-06 12:14:48.666',4,'LOGIN_GAGAL','bilqis@teletabis.id','::1','462e31f350fcada0ebaac5f327464d5d01243729e038e5e4171c53bca33a5735','31c816c6b7eaf75b306b1f5e43b592ed3e679b281315fc02396ec81096b240d5');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (140,'2026-12-06 12:24:36.127',NULL,'LOGIN_GAGAL','admin@teletabis','::1','31c816c6b7eaf75b306b1f5e43b592ed3e679b281315fc02396ec81096b240d5','932435f378d550c9779b156ad02ea3150162fb9ec3ce24402a99d0a5fecfb0f3');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (141,'2026-12-06 12:26:26.375',NULL,'LOGIN_GAGAL','admin@teletabis','::1','932435f378d550c9779b156ad02ea3150162fb9ec3ce24402a99d0a5fecfb0f3','4321cfab42205d7418fae7c6972bf02e74e91a762b7e826ea334124255e8a9a5');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (142,'2026-12-06 12:26:34.287',NULL,'LOGIN_GAGAL','admin@teletabis','::1','4321cfab42205d7418fae7c6972bf02e74e91a762b7e826ea334124255e8a9a5','2861bfe85379e1942bb6140cb219f6c5c954cdd914985cf514a562029ce0e4a6');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (143,'2026-12-06 12:26:45.278',NULL,'LOGIN_GAGAL','admin@teletabis','::1','2861bfe85379e1942bb6140cb219f6c5c954cdd914985cf514a562029ce0e4a6','e65d4c9691c4a55beceab0befaef2b3fbbf4cb5766b7f78e70b13ef4d5d249cc');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (144,'2026-12-06 12:28:20.000',NULL,'LOGIN_GAGAL','admin@teletabis','::1','e65d4c9691c4a55beceab0befaef2b3fbbf4cb5766b7f78e70b13ef4d5d249cc','63962acc6feb3b6e09bd2dd6a499accc869e585b7f6d10f8aad91a99c5329730');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (145,'2026-12-06 12:28:28.725',NULL,'LOGIN_GAGAL','admin@teletabis','::1','63962acc6feb3b6e09bd2dd6a499accc869e585b7f6d10f8aad91a99c5329730','f8955a86fa12d977b155d3b06f0f1e6aef7d6f71d2e08529cb3e9d6d3109ee18');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (146,'2026-12-06 12:28:46.957',1,'LOGIN_GAGAL','admin@teletabis.id','::1','f8955a86fa12d977b155d3b06f0f1e6aef7d6f71d2e08529cb3e9d6d3109ee18','2c885a2fedbeadb06bb243cdd050d53d5810d705d815963c0a6458774a181794');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (147,'2026-12-06 12:28:57.507',1,'LOGIN_TERKUNCI','','::1','2c885a2fedbeadb06bb243cdd050d53d5810d705d815963c0a6458774a181794','3e94c80387ee413afdf8c35a9a44076539cd201bbac97d40c2794712efdd0daa');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (148,'2026-12-06 12:40:02.618',NULL,'CAPTCHA_GAGAL','','::1','3e94c80387ee413afdf8c35a9a44076539cd201bbac97d40c2794712efdd0daa','93ac2d13dd135a45c3e251e53bec1c9c1b8c7eadcc7a91080e45847725a1bac8');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (149,'2026-12-06 12:40:08.355',1,'LOGIN_TERKUNCI','','::1','93ac2d13dd135a45c3e251e53bec1c9c1b8c7eadcc7a91080e45847725a1bac8','f023a125385d0f6af847bfc072c6ad3c84eb3c76eaee1abd751b94bb82ed263a');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (150,'2026-12-06 12:47:07.499',1,'LOGIN_GAGAL','admin@teletabis.id','::ffff:127.0.0.1','f023a125385d0f6af847bfc072c6ad3c84eb3c76eaee1abd751b94bb82ed263a','54a2542dc24def62f8f56228d2a9f1288b431829e36a212eb785ee69293a7aa4');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (151,'2026-12-06 12:47:07.521',2,'LOGIN_GAGAL','kasir@teletabis.id','::ffff:127.0.0.1','54a2542dc24def62f8f56228d2a9f1288b431829e36a212eb785ee69293a7aa4','1d938c591578df5b324f1b185461243070b304db6e6becd9d70e584643c46ca4');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (152,'2026-12-06 12:47:07.536',4,'LOGIN_GAGAL','bilqis@teletabis.id','::ffff:127.0.0.1','1d938c591578df5b324f1b185461243070b304db6e6becd9d70e584643c46ca4','3c8ff280caa0f4109a6f6118074c1f52a2c6bb715725be756167f8233f6cefc7');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (153,'2026-12-06 12:47:54.165',1,'LOGIN_BERHASIL','','::ffff:127.0.0.1','3c8ff280caa0f4109a6f6118074c1f52a2c6bb715725be756167f8233f6cefc7','6f967f3ac3e5b6554f0bb0c4a209568e70419056efd842cf6b13918c46d02588');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (154,'2026-12-06 12:47:54.198',1,'LOGOUT','','::ffff:127.0.0.1','6f967f3ac3e5b6554f0bb0c4a209568e70419056efd842cf6b13918c46d02588','0e43ea2ca5dffd99aa2853f0acc7e0ff125a2981dc7ceb490cc46d9c78ea5a2e');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (155,'2026-12-06 12:47:54.330',2,'LOGIN_BERHASIL','','::ffff:127.0.0.1','0e43ea2ca5dffd99aa2853f0acc7e0ff125a2981dc7ceb490cc46d9c78ea5a2e','05d8c30e4a3a89a6d6eeb77a30bdbb0cef64969a5bd52a23b2a4bf7b14ec8dc6');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (156,'2026-12-06 12:47:54.347',2,'LOGOUT','','::ffff:127.0.0.1','05d8c30e4a3a89a6d6eeb77a30bdbb0cef64969a5bd52a23b2a4bf7b14ec8dc6','92bdb5933c937e86dbd12d9538db22c35ada866f2c614de3428312c7160538ac');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (157,'2026-12-06 12:47:54.468',4,'LOGIN_BERHASIL','','::ffff:127.0.0.1','92bdb5933c937e86dbd12d9538db22c35ada866f2c614de3428312c7160538ac','345583c12b426a35cb74698994e5300044ac69f4c2374cec392fa28c381ad906');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (158,'2026-12-06 12:47:54.480',4,'LOGOUT','','::ffff:127.0.0.1','345583c12b426a35cb74698994e5300044ac69f4c2374cec392fa28c381ad906','ec6f96a16ee1e3411482c82f05a55cd48d320c62f3e0b7ce2ede3276ff8d9091');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (159,'2026-12-06 12:49:26.344',1,'LOGIN_BERHASIL','','::1','ec6f96a16ee1e3411482c82f05a55cd48d320c62f3e0b7ce2ede3276ff8d9091','33b417863cddd7a44cec5360901d1b09280f25b5995505c40a07687be38da0f7');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (160,'2026-12-06 12:49:56.094',2,'LOGIN_BERHASIL','','::1','33b417863cddd7a44cec5360901d1b09280f25b5995505c40a07687be38da0f7','20c39d6543d3f90ed5f03caa5b1847c7cd4159e69be8a9ff3436d8f5df36b6ba');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (161,'2026-12-06 12:50:19.487',4,'LOGIN_BERHASIL','','::1','20c39d6543d3f90ed5f03caa5b1847c7cd4159e69be8a9ff3436d8f5df36b6ba','c22864976009c6779c743138aeb80438f6b88f8ba6a909160c46a472e7730eaa');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (162,'2026-12-06 12:51:13.518',1,'LOGIN_BERHASIL','','::ffff:127.0.0.1','c22864976009c6779c743138aeb80438f6b88f8ba6a909160c46a472e7730eaa','6ed226d3cc7b66b866e28044aafc36a4b5090079bcb27a5e841808188bfeb38d');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (163,'2026-12-06 12:51:13.686',1,'LOGOUT','','::ffff:127.0.0.1','6ed226d3cc7b66b866e28044aafc36a4b5090079bcb27a5e841808188bfeb38d','65462275214fdaf2d77706b37e1b6f231cf46f693533943f186e4d643aa2467d');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (164,'2026-12-06 12:51:13.851',2,'LOGIN_BERHASIL','','::ffff:127.0.0.1','65462275214fdaf2d77706b37e1b6f231cf46f693533943f186e4d643aa2467d','c453669eace0277b5342ca86c3074901e900e0c8aa084e4ae5c46c5d20c24ce4');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (165,'2026-12-06 12:51:13.876',2,'AKSES_DITOLAK','admin:* /api/admin/stats','::ffff:127.0.0.1','c453669eace0277b5342ca86c3074901e900e0c8aa084e4ae5c46c5d20c24ce4','3a994f4a35b48008f5945faf9586a903eb63fdf0ab91ca2eb5414375ef74b5d2');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (166,'2026-12-06 12:51:13.887',2,'AKSES_DITOLAK','admin:* /api/admin/users','::ffff:127.0.0.1','3a994f4a35b48008f5945faf9586a903eb63fdf0ab91ca2eb5414375ef74b5d2','65c4f6da5115dbe70410e0fc6c43f75337f267b69b2d8ed106c046558a615ab2');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (167,'2026-12-06 12:51:13.898',2,'AKSES_DITOLAK','admin:* /api/admin/audit','::ffff:127.0.0.1','65c4f6da5115dbe70410e0fc6c43f75337f267b69b2d8ed106c046558a615ab2','e540fac5bfb5701bf1db475157282c45847a73e68820518ee6d8569f2105b651');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (168,'2026-12-06 12:51:13.909',2,'AKSES_DITOLAK','admin:* /api/admin/backups','::ffff:127.0.0.1','e540fac5bfb5701bf1db475157282c45847a73e68820518ee6d8569f2105b651','ffdd1c6a1755429aef0010d33c6aced3d56d1ef97a839d6f9823f28505b24c58');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (169,'2026-12-06 12:51:13.920',2,'AKSES_DITOLAK','admin:* /api/admin/services','::ffff:127.0.0.1','ffdd1c6a1755429aef0010d33c6aced3d56d1ef97a839d6f9823f28505b24c58','e960b469672319ec565c2bd2587a78e24d2b1b48ae14ab833437e116131b1932');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (170,'2026-12-06 12:51:13.932',2,'AKSES_DITOLAK','admin:* /api/admin/inventory','::ffff:127.0.0.1','e960b469672319ec565c2bd2587a78e24d2b1b48ae14ab833437e116131b1932','85ffc5657238fa69178a1a840d9bb9bf8303a794367eba1f4388d096fefe4c5a');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (171,'2026-12-06 12:51:13.947',2,'LOGOUT','','::ffff:127.0.0.1','85ffc5657238fa69178a1a840d9bb9bf8303a794367eba1f4388d096fefe4c5a','972e948e4d163a9f672ad7003bce9235710760489b7a55a6541b12a441bd9329');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (172,'2026-12-06 12:51:14.134',4,'LOGIN_BERHASIL','','::ffff:127.0.0.1','972e948e4d163a9f672ad7003bce9235710760489b7a55a6541b12a441bd9329','095604e667d2beb930a71e12ae31735277235800fe67e07c5ca69b797114834b');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (173,'2026-12-06 12:51:14.158',4,'AKSES_DITOLAK','admin:* /api/admin/stats','::ffff:127.0.0.1','095604e667d2beb930a71e12ae31735277235800fe67e07c5ca69b797114834b','bcc9930afaacfaf6b58725dcf9ed74438de1c79e612a44956668b527620a7d68');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (174,'2026-12-06 12:51:14.174',4,'AKSES_DITOLAK','admin:* /api/admin/users','::ffff:127.0.0.1','bcc9930afaacfaf6b58725dcf9ed74438de1c79e612a44956668b527620a7d68','de45f50d46e34f676a612307386ae5cdca75855dbd6f573791468449f15cf160');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (175,'2026-12-06 12:51:14.185',4,'AKSES_DITOLAK','admin:* /api/admin/audit','::ffff:127.0.0.1','de45f50d46e34f676a612307386ae5cdca75855dbd6f573791468449f15cf160','bb9c6d84ace80f2c5afaf64d6885ea146adf9e6e2c824e620c6ab3ab81e314ed');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (176,'2026-12-06 12:51:14.196',4,'AKSES_DITOLAK','admin:* /api/admin/backups','::ffff:127.0.0.1','bb9c6d84ace80f2c5afaf64d6885ea146adf9e6e2c824e620c6ab3ab81e314ed','6189075fdbda6c2d7fe3638b7a36d80b4d8f32a5af3b69e77d831c301e2a3ef2');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (177,'2026-12-06 12:51:14.210',4,'AKSES_DITOLAK','admin:* /api/admin/services','::ffff:127.0.0.1','6189075fdbda6c2d7fe3638b7a36d80b4d8f32a5af3b69e77d831c301e2a3ef2','868b4fa0474d0687abfa9bdad7a204beca1fd049e3fb0b9695c6a22629006304');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (178,'2026-12-06 12:51:14.221',4,'AKSES_DITOLAK','admin:* /api/admin/inventory','::ffff:127.0.0.1','868b4fa0474d0687abfa9bdad7a204beca1fd049e3fb0b9695c6a22629006304','3c67fd0b89ef51e9ee3f901fa9a0475c07f733ae6bdeb84d512ea11dd3e92add');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (179,'2026-12-06 12:51:14.236',4,'LOGOUT','','::ffff:127.0.0.1','3c67fd0b89ef51e9ee3f901fa9a0475c07f733ae6bdeb84d512ea11dd3e92add','a22d3096c7872067f19ef058083ce4c1de3be8afa6d5ca349c61c387c0cd0193');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (180,'2026-12-06 12:52:00.175',1,'LOGIN_BERHASIL','','::ffff:127.0.0.1','a22d3096c7872067f19ef058083ce4c1de3be8afa6d5ca349c61c387c0cd0193','0664d9ef090baf21cc94564df9ed5594795a52d95d51b99785595aa2d912069f');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (181,'2026-12-06 12:52:00.205',1,'LOGOUT','','::ffff:127.0.0.1','0664d9ef090baf21cc94564df9ed5594795a52d95d51b99785595aa2d912069f','2c762412cac7b9a83d1c4c68f3b84bf04ebb365570c07e29332878dbec0e4c8c');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (182,'2026-12-06 12:52:00.341',2,'LOGIN_BERHASIL','','::ffff:127.0.0.1','2c762412cac7b9a83d1c4c68f3b84bf04ebb365570c07e29332878dbec0e4c8c','0c05a47f6575360cab08dce09331b3738bb88e2ab45d7cda30761b4743b3163e');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (183,'2026-12-06 12:52:00.376',2,'LOGOUT','','::ffff:127.0.0.1','0c05a47f6575360cab08dce09331b3738bb88e2ab45d7cda30761b4743b3163e','17dabd4c9e0ec618c5cba76dfc755ddc67e856d20014b1e041b1d8e7c8c068a8');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (184,'2026-12-06 12:52:00.515',4,'LOGIN_BERHASIL','','::ffff:127.0.0.1','17dabd4c9e0ec618c5cba76dfc755ddc67e856d20014b1e041b1d8e7c8c068a8','1ef459629cd3a49d7a9344f96b1e257547af209ad16e4319e6631d4bf906348d');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (185,'2026-12-06 12:52:00.532',4,'LOGOUT','','::ffff:127.0.0.1','1ef459629cd3a49d7a9344f96b1e257547af209ad16e4319e6631d4bf906348d','cb7fdfe183a62e93c08dcd0057cfea3eebf9296f1b3d3916e46de35dc16c4664');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (186,'2026-12-06 12:53:35.074',1,'LOGIN_BERHASIL','','::1','cb7fdfe183a62e93c08dcd0057cfea3eebf9296f1b3d3916e46de35dc16c4664','74d3c53f4932d3dc5971a3b16829a88627b4413b40a43165847f19778a147ade');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (187,'2026-12-06 12:54:06.793',2,'LOGIN_BERHASIL','','::1','74d3c53f4932d3dc5971a3b16829a88627b4413b40a43165847f19778a147ade','f450036abae31d71d8b7006c07256024cf9aa195e6f984082363e077286ac06f');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (188,'2026-12-06 12:54:51.713',4,'LOGIN_BERHASIL','','::1','f450036abae31d71d8b7006c07256024cf9aa195e6f984082363e077286ac06f','45496bb17ddb391f7116f0651fb456166bb5b42384fb192a9696826352ac901f');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (189,'2026-12-08 04:17:25.374',1,'LOGIN_BERHASIL','','::1','45496bb17ddb391f7116f0651fb456166bb5b42384fb192a9696826352ac901f','6234b0234b5bb7a172f644b24dc5b209dcef27e7965779510d5c2043af612beb');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (190,'2026-12-08 04:17:50.618',2,'LOGIN_BERHASIL','','::1','6234b0234b5bb7a172f644b24dc5b209dcef27e7965779510d5c2043af612beb','dbc382bec3f4828f5b2479f9e85482947f66641e87a212e425c0d0b54716668b');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (191,'2026-12-08 04:18:16.266',4,'LOGIN_BERHASIL','','::1','dbc382bec3f4828f5b2479f9e85482947f66641e87a212e425c0d0b54716668b','a85de78ed34edafc3f731509a19d9d7b5a8517860464e0d5ccf88b743f1263c2');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (192,'2026-12-08 04:25:34.567',5,'REGISTRASI','bleeeh@teletabis.id','::1','a85de78ed34edafc3f731509a19d9d7b5a8517860464e0d5ccf88b743f1263c2','dfe565d3a0e51868e269b2365e0664cb7376f80a651cdf05f6feb74490cd3682');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (193,'2026-12-08 04:27:59.162',NULL,'CAPTCHA_GAGAL','','::1','dfe565d3a0e51868e269b2365e0664cb7376f80a651cdf05f6feb74490cd3682','da67497e7f0992bee512bf0e4ce564bcdec545fd1b9c6081a81fc1f9e5562fe0');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (194,'2026-12-08 04:28:03.763',5,'LOGIN_BERHASIL','','::1','da67497e7f0992bee512bf0e4ce564bcdec545fd1b9c6081a81fc1f9e5562fe0','623c728502edbe4481aa02db2abe0154d7758b461dd3acf1a16d0fdd433b6515');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (195,'2026-12-08 04:32:24.497',5,'BOOKING_DIBUAT','#3','::1','623c728502edbe4481aa02db2abe0154d7758b461dd3acf1a16d0fdd433b6515','5e637bcb90d1dea8fece58f3c6128b4ec2e180357aa814fada465f5846df0c3c');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (196,'2026-12-08 04:32:24.509',5,'BOOKING_DIBUAT','#4','::1','5e637bcb90d1dea8fece58f3c6128b4ec2e180357aa814fada465f5846df0c3c','b70def1662c51bd66463f46955ad56c64f2ce2bcf0e93db0640b17169a09d0b5');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (197,'2026-12-08 04:34:12.739',5,'GANTI_PASSWORD','','::1','b70def1662c51bd66463f46955ad56c64f2ce2bcf0e93db0640b17169a09d0b5','9076fbdeae39848e7ee07782b9ad4119269d27838e7911eb215210b31f90ccd9');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (198,'2026-12-08 04:38:16.613',2,'BOOKING_STATUS','#3 -> dikonfirmasi','::1','9076fbdeae39848e7ee07782b9ad4119269d27838e7911eb215210b31f90ccd9','59f5042dd5eb3c36119786d586ded7aed92f57341ef48816fef6954adf6f3fe4');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (199,'2026-12-08 04:38:50.222',2,'BOOKING_STATUS','#4 -> ditolak | stok kurang','::1','59f5042dd5eb3c36119786d586ded7aed92f57341ef48816fef6954adf6f3fe4','919328136f0113e98e3762c38d5b1bdfd1e714f5378c323e002b9c87ddc78d72');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (200,'2026-12-08 04:53:03.114',1,'BARANG_DITAMBAH','Lip balm','::1','919328136f0113e98e3762c38d5b1bdfd1e714f5378c323e002b9c87ddc78d72','4ed8149a273496ca4b1a1e750d23cc763ab0d1acd1a07c2c8bafd246585753f0');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (201,'2026-12-08 04:54:06.023',1,'STOK_DIUBAH','Lip balm masuk 10','::1','4ed8149a273496ca4b1a1e750d23cc763ab0d1acd1a07c2c8bafd246585753f0','9cd912d9916907bd3917395c3249c827a70cfeafe0e6c93e70fef31631ff22fc');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (202,'2026-12-12 07:52:39.499',6,'LOGIN_BERHASIL','','::1','9cd912d9916907bd3917395c3249c827a70cfeafe0e6c93e70fef31631ff22fc','6acaf5e06b88f493e172698ed0673a686dc5c88773d19c999cafa709796290e5');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (203,'2026-12-12 07:54:15.411',1,'LOGIN_BERHASIL','','::1','6acaf5e06b88f493e172698ed0673a686dc5c88773d19c999cafa709796290e5','6473d8d7f64698d4ebe15fd7af8150aa4adc770434fe5930f336501b439167c1');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (204,'2026-12-12 07:54:32.140',6,'SESI_ADMIN_OPERASIONAL_DAN_KASIR_DIKUNCI','7 sesi','::1','6473d8d7f64698d4ebe15fd7af8150aa4adc770434fe5930f336501b439167c1','85c5d5cb3f0f5c05ca590bbb25cc382d7e604fde6b9c01579fdb205608ad35b9');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (205,'2026-12-12 07:54:51.700',6,'BACKUP_DIBUAT','salon-1797062091563.sql','::1','85c5d5cb3f0f5c05ca590bbb25cc382d7e604fde6b9c01579fdb205608ad35b9','13fed9786347cb3a12622029dd75e3e8fc42be2d7036e6ad57002b9cf7a60b34');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (207,'2026-12-12 07:58:57.206',6,'BACKUP_DIPULIHKAN','salon-1797062327541.sql; cadangan sebelum restore: salon-1797062336451.sql','::1','13fed9786347cb3a12622029dd75e3e8fc42be2d7036e6ad57002b9cf7a60b34','a907cfd2b30981b1306d9cf3d3c9422bfc3d4366b0f80d252b9f510ee71683be');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (208,'2026-12-12 08:01:08.333',NULL,'CAPTCHA_GAGAL','','::1','a907cfd2b30981b1306d9cf3d3c9422bfc3d4366b0f80d252b9f510ee71683be','a8b9a28067b3764db3fc1a219d3b7731f619a8e9b46b4d355f0649a2c3721474');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (209,'2026-12-12 08:01:11.521',6,'LOGIN_BERHASIL','','::1','a8b9a28067b3764db3fc1a219d3b7731f619a8e9b46b4d355f0649a2c3721474','ac8283e978b7c84281189bf58e10524c67d6e2d8632770cd9244e9855fbec205');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (210,'2026-12-12 08:01:39.469',1,'LOGIN_BERHASIL','','::1','ac8283e978b7c84281189bf58e10524c67d6e2d8632770cd9244e9855fbec205','6e2f57bcb7af9370634d6d618f57ae2c2344e7eaf177903e82d9ec6472a39c8c');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (211,'2026-12-12 08:02:05.089',1,'BARANG_DIHAPUS','#54 Lip balm','::1','6e2f57bcb7af9370634d6d618f57ae2c2344e7eaf177903e82d9ec6472a39c8c','06b65fcb746b19e63e69a21d8c57280f988d48f9bd4733562ad10cad93353515');
SET FOREIGN_KEY_CHECKS=1;
