SET FOREIGN_KEY_CHECKS=0;
-- users
CREATE TABLE IF NOT EXISTS `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(190) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone_enc` text COLLATE utf8mb4_unicode_ci,
  `pass_hash` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` enum('customer','kasir','admin') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'customer',
  `failed` tinyint unsigned NOT NULL DEFAULT '0',
  `locked_until` bigint unsigned NOT NULL DEFAULT '0',
  `pw_changed` bigint unsigned NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_users_email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `users` (`id`,`name`,`email`,`phone_enc`,`pass_hash`,`role`,`failed`,`locked_until`,`pw_changed`) VALUES (1,'Admin','admin@teletabis.id',NULL,'$2b$10$wPKqxikl5q1U6JOm7.f5juqsdfRz0sYdequAiSBQ6wcbvTybLv5rG','admin',0,0,1793884433103);
INSERT INTO `users` (`id`,`name`,`email`,`phone_enc`,`pass_hash`,`role`,`failed`,`locked_until`,`pw_changed`) VALUES (2,'Kasir','kasir@teletabis.id',NULL,'$2b$10$C5W7oRmx3lXo7K0OKb.wneViLswRYG/QGA8OfAJ2N3TTAX9ZqccIy','kasir',0,0,1793884433103);
INSERT INTO `users` (`id`,`name`,`email`,`phone_enc`,`pass_hash`,`role`,`failed`,`locked_until`,`pw_changed`) VALUES (3,'aulia','aulia@gmail.com','2teCXVmCgiuslIsm.lp7dKS3370ylmJKm6666WA==.EWPdXV18Bd33bPic','$2b$10$xh/c1WdDxKggS6iF6EFsbeNrqH9XaYgGxxADG45fUyFMI0wLqnpK.','customer',0,0,1794221929739);
INSERT INTO `users` (`id`,`name`,`email`,`phone_enc`,`pass_hash`,`role`,`failed`,`locked_until`,`pw_changed`) VALUES (4,'bilqis','bilqis@teletabis.id','35uryjJCW6nrguS8.oZ26DW5r6CSxrRNP6ap7KQ==.k35Qo5rnzImq9F1e','$2b$10$RlrQBRFT9dzRwOpnOwONS.l9Hm2edcGJ6UqUk.QMr6DMRwzuv/Xhq','customer',0,0,1795587965943);
-- pw_history
CREATE TABLE IF NOT EXISTS `pw_history` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `hash` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_pw_history_user` (`user_id`,`id`),
  CONSTRAINT `fk_pw_history_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `pw_history` (`id`,`user_id`,`hash`,`created_at`) VALUES (1,1,'$2b$10$wPKqxikl5q1U6JOm7.f5juqsdfRz0sYdequAiSBQ6wcbvTybLv5rG','2026-11-05 20:13:53');
INSERT INTO `pw_history` (`id`,`user_id`,`hash`,`created_at`) VALUES (2,2,'$2b$10$C5W7oRmx3lXo7K0OKb.wneViLswRYG/QGA8OfAJ2N3TTAX9ZqccIy','2026-11-05 20:13:53');
INSERT INTO `pw_history` (`id`,`user_id`,`hash`,`created_at`) VALUES (3,3,'$2b$10$xh/c1WdDxKggS6iF6EFsbeNrqH9XaYgGxxADG45fUyFMI0wLqnpK.','2026-11-09 17:58:49');
INSERT INTO `pw_history` (`id`,`user_id`,`hash`,`created_at`) VALUES (4,4,'$2b$10$RlrQBRFT9dzRwOpnOwONS.l9Hm2edcGJ6UqUk.QMr6DMRwzuv/Xhq','2026-11-25 13:26:05');
-- sessions
CREATE TABLE IF NOT EXISTS `sessions` (
  `token_hash` char(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  `expires` bigint unsigned NOT NULL,
  PRIMARY KEY (`token_hash`),
  KEY `idx_sessions_user` (`user_id`),
  KEY `idx_sessions_expiry` (`expires`),
  CONSTRAINT `fk_sessions_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `sessions` (`token_hash`,`user_id`,`expires`) VALUES ('0674cb0671f27e87b50295e6dff01350c690290e7011e69a4854ef670ec1fd16',2,1794487589139);
INSERT INTO `sessions` (`token_hash`,`user_id`,`expires`) VALUES ('075854368ad5cb8c9d3cb4b0ef089b47d07ff9d35ed49ab0e69be0f5dd5d8c31',1,1794482797469);
INSERT INTO `sessions` (`token_hash`,`user_id`,`expires`) VALUES ('0f11e7ff7121a30f6f07843b0cb07f2340f1b990271c6e89253c965de8ad40d4',1,1795590346788);
INSERT INTO `sessions` (`token_hash`,`user_id`,`expires`) VALUES ('11b78981baa1c50c67a01e29aa44e0ecfa7b280348e2521dfefa39435b14e8e6',4,1796304282636);
INSERT INTO `sessions` (`token_hash`,`user_id`,`expires`) VALUES ('1df4c1c13bd690e6418990bcd9814abf4e158256bf305bcdad33374fe93973ef',4,1795595246206);
INSERT INTO `sessions` (`token_hash`,`user_id`,`expires`) VALUES ('2f233946fb9063bb774598390feb73276665f16619319bd83f12d23675471f2c',1,1794480644652);
INSERT INTO `sessions` (`token_hash`,`user_id`,`expires`) VALUES ('3b13fe57ffd1b6e718c1dd4923e23fcf1c1fc74f144f841cec69081a99c35776',1,1796306479829);
INSERT INTO `sessions` (`token_hash`,`user_id`,`expires`) VALUES ('51072aee77b8cd47132b9aac8aa4561a7ffe6385453b30d79fa4bcd02b14c06f',2,1794487328338);
INSERT INTO `sessions` (`token_hash`,`user_id`,`expires`) VALUES ('6c87f3ef7e02a5491e535a6e1c1b206bf832da9b77ce51b61982617f9851dbdf',4,1796295955832);
INSERT INTO `sessions` (`token_hash`,`user_id`,`expires`) VALUES ('73fbdecc527cf70b2d31100b86cfc1dc3e457beb06720d5a75cccdd1b4bf1fe5',4,1796302828159);
INSERT INTO `sessions` (`token_hash`,`user_id`,`expires`) VALUES ('856a656ae6bf7b7c641fa079c92abd78a45ba679329c214c79a771e6a35d82ff',2,1795590435738);
INSERT INTO `sessions` (`token_hash`,`user_id`,`expires`) VALUES ('8ba25fb4acef8dc77a00ecb09496b1719d98fa1770bac212c9d745817f80e0b1',2,1794487515192);
INSERT INTO `sessions` (`token_hash`,`user_id`,`expires`) VALUES ('9d8f2c3a037b2e6d65d8a2ddc2b0fa55d8f9ff331dbb2a5ea5a020049b6108f7',2,1794487341341);
INSERT INTO `sessions` (`token_hash`,`user_id`,`expires`) VALUES ('ba384e33238b57e829c085d9e85f06d5b7c288df63ad39cd64de4fe6cab2b723',1,1794486954269);
INSERT INTO `sessions` (`token_hash`,`user_id`,`expires`) VALUES ('c349cab9300f106845da5d0a620f2e21014a2e31c35e61b64b9de42e74fb71e3',2,1796296038159);
INSERT INTO `sessions` (`token_hash`,`user_id`,`expires`) VALUES ('d875408dbe4fdb8487f05f5310af646883429b456ece474e13af486d8b935e43',4,1796304101216);
INSERT INTO `sessions` (`token_hash`,`user_id`,`expires`) VALUES ('dab63de2707d064d0d601e29c8fb956215574344e7e42edca3c79388ef13e9c7',2,1794486833924);
INSERT INTO `sessions` (`token_hash`,`user_id`,`expires`) VALUES ('df3dfef2c6a3812a6fe9c0370b894bb6b5db6ae59597006495139f34d133958a',2,1796304378631);
INSERT INTO `sessions` (`token_hash`,`user_id`,`expires`) VALUES ('f0d084e57e390ca65826380772e470e6305c48ceedf88d66c3bc199cf133fed6',2,1794480681116);
INSERT INTO `sessions` (`token_hash`,`user_id`,`expires`) VALUES ('f3937739e50d6b1ed1da83cc371ee9ff9fc6cee9894ee5b96df3bae7ca75fd7c',1,1793901201699);
-- services
CREATE TABLE IF NOT EXISTS `services` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `price` int unsigned NOT NULL,
  `discount_price` int unsigned DEFAULT NULL,
  `minutes` smallint unsigned NOT NULL,
  `image_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT '1',
  `sort_order` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_services_name` (`name`),
  KEY `idx_services_active_sort` (`active`,`sort_order`,`id`),
  CONSTRAINT `chk_services_discount` CHECK (((`discount_price` is null) or ((`discount_price` > 0) and (`discount_price` < `price`)))),
  CONSTRAINT `chk_services_minutes` CHECK (((`minutes` > 0) and (`minutes` <= 1440))),
  CONSTRAINT `chk_services_price` CHECK ((`price` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=61 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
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
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `bookings` (`id`,`user_id`,`service_id`,`booking_date`,`booking_time`,`status`,`stok_dipotong`,`rejection_reason`,`created`,`price`) VALUES (1,3,9,'2026-11-10','10:20:00','selesai',0,NULL,1794222005919,450000);
INSERT INTO `bookings` (`id`,`user_id`,`service_id`,`booking_date`,`booking_time`,`status`,`stok_dipotong`,`rejection_reason`,`created`,`price`) VALUES (2,4,2,'2026-12-04','09:00:00','menunggu',0,NULL,1796288803292,50000);
INSERT INTO `bookings` (`id`,`user_id`,`service_id`,`booking_date`,`booking_time`,`status`,`stok_dipotong`,`rejection_reason`,`created`,`price`) VALUES (3,4,1,'2026-12-04','12:00:00','menunggu',0,NULL,1796296955240,75000);
INSERT INTO `bookings` (`id`,`user_id`,`service_id`,`booking_date`,`booking_time`,`status`,`stok_dipotong`,`rejection_reason`,`created`,`price`) VALUES (4,4,6,'2026-12-04','12:00:00','menunggu',0,NULL,1796296955240,130000);
INSERT INTO `bookings` (`id`,`user_id`,`service_id`,`booking_date`,`booking_time`,`status`,`stok_dipotong`,`rejection_reason`,`created`,`price`) VALUES (5,4,11,'2026-12-04','12:00:00','menunggu',0,NULL,1796296955240,450000);
INSERT INTO `bookings` (`id`,`user_id`,`service_id`,`booking_date`,`booking_time`,`status`,`stok_dipotong`,`rejection_reason`,`created`,`price`) VALUES (6,4,16,'2026-12-04','12:00:00','menunggu',0,NULL,1796296955240,80000);
INSERT INTO `bookings` (`id`,`user_id`,`service_id`,`booking_date`,`booking_time`,`status`,`stok_dipotong`,`rejection_reason`,`created`,`price`) VALUES (7,4,21,'2026-12-04','12:00:00','menunggu',0,NULL,1796296955240,300000);
INSERT INTO `bookings` (`id`,`user_id`,`service_id`,`booking_date`,`booking_time`,`status`,`stok_dipotong`,`rejection_reason`,`created`,`price`) VALUES (8,4,26,'2026-12-04','12:00:00','menunggu',0,NULL,1796296955240,300000);
INSERT INTO `bookings` (`id`,`user_id`,`service_id`,`booking_date`,`booking_time`,`status`,`stok_dipotong`,`rejection_reason`,`created`,`price`) VALUES (9,4,1,'2026-12-04','12:30:00','menunggu',0,NULL,1796297098245,75000);
INSERT INTO `bookings` (`id`,`user_id`,`service_id`,`booking_date`,`booking_time`,`status`,`stok_dipotong`,`rejection_reason`,`created`,`price`) VALUES (10,4,6,'2026-12-04','12:30:00','menunggu',0,NULL,1796297098245,130000);
INSERT INTO `bookings` (`id`,`user_id`,`service_id`,`booking_date`,`booking_time`,`status`,`stok_dipotong`,`rejection_reason`,`created`,`price`) VALUES (11,4,11,'2026-12-04','12:30:00','menunggu',0,NULL,1796297098245,450000);
INSERT INTO `bookings` (`id`,`user_id`,`service_id`,`booking_date`,`booking_time`,`status`,`stok_dipotong`,`rejection_reason`,`created`,`price`) VALUES (12,4,16,'2026-12-04','12:30:00','menunggu',0,NULL,1796297098245,80000);
INSERT INTO `bookings` (`id`,`user_id`,`service_id`,`booking_date`,`booking_time`,`status`,`stok_dipotong`,`rejection_reason`,`created`,`price`) VALUES (13,4,21,'2026-12-04','12:30:00','menunggu',0,NULL,1796297098245,300000);
INSERT INTO `bookings` (`id`,`user_id`,`service_id`,`booking_date`,`booking_time`,`status`,`stok_dipotong`,`rejection_reason`,`created`,`price`) VALUES (14,4,26,'2026-12-04','12:30:00','menunggu',0,NULL,1796297098245,300000);
-- inventory
CREATE TABLE IF NOT EXISTS `inventory` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nama_barang` varchar(160) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kategori` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `jenis` enum('habis_pakai','alat') COLLATE utf8mb4_unicode_ci NOT NULL,
  `satuan` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `stok` decimal(10,2) unsigned NOT NULL DEFAULT '0.00',
  `stok_minimum` decimal(10,2) unsigned NOT NULL DEFAULT '0.00',
  `deleted_at` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_inventory_nama_barang` (`nama_barang`),
  KEY `idx_inventory_kategori` (`kategori`,`deleted_at`),
  KEY `idx_inventory_stok` (`stok`,`stok_minimum`),
  CONSTRAINT `chk_inventory_kategori` CHECK ((`kategori` in (_utf8mb4'Rambut',_utf8mb4'Kuku',_utf8mb4'Mata & Alis',_utf8mb4'Wajah & Badan',_utf8mb4'Makeup'))),
  CONSTRAINT `chk_inventory_stok_minimum` CHECK ((`stok_minimum` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=46 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `inventory` (`id`,`nama_barang`,`kategori`,`jenis`,`satuan`,`stok`,`stok_minimum`,`deleted_at`,`created_at`,`updated_at`) VALUES (1,'Shampoo','Rambut','habis_pakai','ml','20.00','5.00',NULL,'2026-11-12 16:24:15','2026-11-12 17:37:30');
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
INSERT INTO `inventory` (`id`,`nama_barang`,`kategori`,`jenis`,`satuan`,`stok`,`stok_minimum`,`deleted_at`,`created_at`,`updated_at`) VALUES (42,'Powder','Makeup','habis_pakai','gram','20.00','5.00',NULL,'2026-11-12 16:24:15','2026-11-12 17:36:50');
INSERT INTO `inventory` (`id`,`nama_barang`,`kategori`,`jenis`,`satuan`,`stok`,`stok_minimum`,`deleted_at`,`created_at`,`updated_at`) VALUES (43,'Eyeshadow','Makeup','habis_pakai','palette','20.00','1.00',NULL,'2026-11-12 16:24:15','2026-11-12 17:36:44');
INSERT INTO `inventory` (`id`,`nama_barang`,`kategori`,`jenis`,`satuan`,`stok`,`stok_minimum`,`deleted_at`,`created_at`,`updated_at`) VALUES (44,'Lipstick','Makeup','habis_pakai','pcs','20.00','1.00',NULL,'2026-11-12 16:24:15','2026-11-12 17:36:48');
INSERT INTO `inventory` (`id`,`nama_barang`,`kategori`,`jenis`,`satuan`,`stok`,`stok_minimum`,`deleted_at`,`created_at`,`updated_at`) VALUES (45,'softlens','Makeup','habis_pakai','pcs','0.00','5.00',NULL,'2026-12-03 18:58:53','2026-12-03 18:58:53');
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
  CONSTRAINT `fk_service_material_service` FOREIGN KEY (`service_id`) REFERENCES `services` (`id`) ON DELETE CASCADE,
  CONSTRAINT `chk_service_material_quantity` CHECK ((`jumlah_pakai` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=73 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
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
-- booking_inventory_usage
CREATE TABLE IF NOT EXISTS `booking_inventory_usage` (
  `booking_id` bigint unsigned NOT NULL,
  `inventory_id` bigint unsigned NOT NULL,
  `nama_barang` varchar(160) COLLATE utf8mb4_unicode_ci NOT NULL,
  `jumlah_pakai` decimal(10,2) unsigned NOT NULL,
  PRIMARY KEY (`booking_id`,`inventory_id`),
  KEY `fk_booking_inventory_usage_inventory` (`inventory_id`),
  CONSTRAINT `fk_booking_inventory_usage_booking` FOREIGN KEY (`booking_id`) REFERENCES `bookings` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_booking_inventory_usage_inventory` FOREIGN KEY (`inventory_id`) REFERENCES `inventory` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
-- inventory_logs
CREATE TABLE IF NOT EXISTS `inventory_logs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `inventory_id` bigint unsigned DEFAULT NULL,
  `booking_id` bigint unsigned DEFAULT NULL,
  `tipe` enum('masuk','keluar','koreksi','dibuat') COLLATE utf8mb4_unicode_ci NOT NULL,
  `jumlah` decimal(10,2) NOT NULL,
  `stok_sebelum` decimal(10,2) unsigned NOT NULL,
  `stok_sesudah` decimal(10,2) unsigned NOT NULL,
  `nama_barang` varchar(160) COLLATE utf8mb4_unicode_ci NOT NULL,
  `keterangan` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `created_by` bigint unsigned DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_inventory_logs_inventory` (`inventory_id`,`id`),
  KEY `idx_inventory_logs_booking` (`booking_id`,`id`),
  KEY `fk_inventory_logs_user` (`created_by`),
  CONSTRAINT `fk_inventory_logs_booking` FOREIGN KEY (`booking_id`) REFERENCES `bookings` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_inventory_logs_inventory` FOREIGN KEY (`inventory_id`) REFERENCES `inventory` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_inventory_logs_user` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=48 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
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
INSERT INTO `inventory_logs` (`id`,`inventory_id`,`booking_id`,`tipe`,`jumlah`,`stok_sebelum`,`stok_sesudah`,`nama_barang`,`keterangan`,`created_by`,`created_at`) VALUES (47,45,NULL,'dibuat','0.00','0.00','0.00','softlens','Barang ditambahkan ke daftar',1,'2026-12-03 18:58:53');
-- inventory_items
CREATE TABLE IF NOT EXISTS `inventory_items` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `code` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(160) COLLATE utf8mb4_unicode_ci NOT NULL,
  `category` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `unit` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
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
  `type` enum('masuk','keluar','koreksi') COLLATE utf8mb4_unicode_ci NOT NULL,
  `change_amount` decimal(12,2) NOT NULL,
  `stock_before` decimal(12,2) unsigned NOT NULL,
  `stock_after` decimal(12,2) unsigned NOT NULL,
  `note` varchar(160) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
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
  `action` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `detail` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `ip` varchar(45) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `prev_hash` char(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `hash` char(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_audit_timestamp` (`ts`),
  KEY `idx_audit_action_timestamp` (`action`,`ts`),
  KEY `fk_audit_user` (`user_id`),
  CONSTRAINT `fk_audit_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=136 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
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
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (113,'2026-12-03 09:05:55.848',4,'LOGIN_BERHASIL','','::1','ea792a8a491574511bfcea13fe11c77718b36b1ec373d4da6db182e18795e5c4','7431ad7a4d97bedc7c2ed08a8762a6ddf4908ffcccecc2e57ee31a3020e80fb3');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (114,'2026-12-03 09:06:43.302',4,'BOOKING_DIBUAT','#2','::1','7431ad7a4d97bedc7c2ed08a8762a6ddf4908ffcccecc2e57ee31a3020e80fb3','8ce7c30d7d41973ffa128fe4660b62e66c288baf1d6726167cbcbf0356566353');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (115,'2026-12-03 09:07:18.165',2,'LOGIN_BERHASIL','','::1','8ce7c30d7d41973ffa128fe4660b62e66c288baf1d6726167cbcbf0356566353','c4217a2eca798a2515a0b22f2ddeadf6869dbef1bc7de5a2b5081d703f016747');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (116,'2026-12-03 11:00:28.172',4,'LOGIN_BERHASIL','','::1','c4217a2eca798a2515a0b22f2ddeadf6869dbef1bc7de5a2b5081d703f016747','2795392407d0747fa260297608ab9e200cd711a3df127765efc032bed6653d48');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (117,'2026-12-03 11:21:41.225',4,'LOGIN_BERHASIL','','::1','2795392407d0747fa260297608ab9e200cd711a3df127765efc032bed6653d48','08d237142f3a9401f899683cf81b5076191fbb435c3b12bf03c174496349578b');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (118,'2026-12-03 11:22:35.274',4,'BOOKING_DIBUAT','#3','::1','08d237142f3a9401f899683cf81b5076191fbb435c3b12bf03c174496349578b','95a04629ae7ee489eee4ff0687dd5c5d8cb14a60dc6136e0f16e064c177dc11a');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (119,'2026-12-03 11:22:35.279',4,'BOOKING_DIBUAT','#4','::1','95a04629ae7ee489eee4ff0687dd5c5d8cb14a60dc6136e0f16e064c177dc11a','c010b7270d74c142cae01bc64c321af4d72c15f0722fbdfbd4906d6d1a86c489');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (120,'2026-12-03 11:22:35.285',4,'BOOKING_DIBUAT','#5','::1','c010b7270d74c142cae01bc64c321af4d72c15f0722fbdfbd4906d6d1a86c489','4502f6c95037ded92273d6a6a5a14000cb884fd3b1fb21a2a506890dec7724b2');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (121,'2026-12-03 11:22:35.290',4,'BOOKING_DIBUAT','#6','::1','4502f6c95037ded92273d6a6a5a14000cb884fd3b1fb21a2a506890dec7724b2','c01df85b8fc43cc260335aec6966fb3b6e6be711d50ca31f6a29590d4f71d90f');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (122,'2026-12-03 11:22:35.295',4,'BOOKING_DIBUAT','#7','::1','c01df85b8fc43cc260335aec6966fb3b6e6be711d50ca31f6a29590d4f71d90f','bcac203b88dea63dc5820a8e0149344612ebd6b8791658b60f5be2add6e44d00');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (123,'2026-12-03 11:22:35.300',4,'BOOKING_DIBUAT','#8','::1','bcac203b88dea63dc5820a8e0149344612ebd6b8791658b60f5be2add6e44d00','65955089142b11b205281a066026cd3d8fa27d4f027a42bce9a8723cd4eefcee');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (124,'2026-12-03 11:24:42.640',4,'LOGIN_BERHASIL','','::1','65955089142b11b205281a066026cd3d8fa27d4f027a42bce9a8723cd4eefcee','5e31ef03846417d129be074257a1425dc305b250301e81caf99028a44a407d7c');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (125,'2026-12-03 11:24:58.264',4,'BOOKING_DIBUAT','#9','::1','5e31ef03846417d129be074257a1425dc305b250301e81caf99028a44a407d7c','f7e00c31497556b33e5eecfd9ce3e3bd0166b3022edd30b3aeebc3dcbf87a341');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (126,'2026-12-03 11:24:58.271',4,'BOOKING_DIBUAT','#10','::1','f7e00c31497556b33e5eecfd9ce3e3bd0166b3022edd30b3aeebc3dcbf87a341','a67958bdf3b5d2349ed31e4aa80634466bd231c4bf5a5ae2db6ddd1804fb976f');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (127,'2026-12-03 11:24:58.277',4,'BOOKING_DIBUAT','#11','::1','a67958bdf3b5d2349ed31e4aa80634466bd231c4bf5a5ae2db6ddd1804fb976f','bead5ffd3acca274b5e7ffe0ec8bf7dfbef52ab52604dc2a04418167439a7be4');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (128,'2026-12-03 11:24:58.283',4,'BOOKING_DIBUAT','#12','::1','bead5ffd3acca274b5e7ffe0ec8bf7dfbef52ab52604dc2a04418167439a7be4','b6aee50b9d631450aca945f68e6944923bcceb309052ef0cbfd0ad1038593347');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (129,'2026-12-03 11:24:58.290',4,'BOOKING_DIBUAT','#13','::1','b6aee50b9d631450aca945f68e6944923bcceb309052ef0cbfd0ad1038593347','b0efe14b19cf629848cc9ec06c8fbac8a262e78835b5feba5a14c0689e74f5dc');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (130,'2026-12-03 11:24:58.296',4,'BOOKING_DIBUAT','#14','::1','b0efe14b19cf629848cc9ec06c8fbac8a262e78835b5feba5a14c0689e74f5dc','98ffec2fd5954848b541d74ee1d2c7e29702743f8e8a51b7f5ca2c725e33410c');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (131,'2026-12-03 11:26:18.635',2,'LOGIN_BERHASIL','','::1','98ffec2fd5954848b541d74ee1d2c7e29702743f8e8a51b7f5ca2c725e33410c','d9bdb1d7b3618d0d25164fc4776496f6b7b2a6b84bf3e1e02f970da0137cb792');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (132,'2026-12-03 11:31:35.878',1,'LOGIN_BERHASIL','','::1','d9bdb1d7b3618d0d25164fc4776496f6b7b2a6b84bf3e1e02f970da0137cb792','adf47628c0aad482d6ea0ae508e7443691bff23b2dd660789b13bcfc71ebaf82');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (133,'2026-12-03 11:58:53.729',1,'BARANG_DITAMBAH','softlens','::1','adf47628c0aad482d6ea0ae508e7443691bff23b2dd660789b13bcfc71ebaf82','89c95b50ee921225de338d344f17e7324ab88658f007cdd2c5b3bcc2bec43b63');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (134,'2026-12-03 12:01:07.632',1,'LOGOUT','','::1','89c95b50ee921225de338d344f17e7324ab88658f007cdd2c5b3bcc2bec43b63','1b3dbd44ef8ebb18a78c4b2a5c0e25c1091b5c76569cd209841d31c302deb7c9');
INSERT INTO `audit_log` (`id`,`ts`,`user_id`,`action`,`detail`,`ip`,`prev_hash`,`hash`) VALUES (135,'2026-12-03 12:01:19.833',1,'LOGIN_BERHASIL','','::1','1b3dbd44ef8ebb18a78c4b2a5c0e25c1091b5c76569cd209841d31c302deb7c9','55a68ef4ccb0ac5bc37fd19f34e882121d6857f7c288fb241d9987e6c4284394');
SET FOREIGN_KEY_CHECKS=1;
