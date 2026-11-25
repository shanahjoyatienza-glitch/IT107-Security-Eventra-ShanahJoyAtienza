BEGIN TRANSACTION;
CREATE TABLE activity_log (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        event_type TEXT NOT NULL,
        username_typed TEXT,
        user_id INTEGER,
        ip_address TEXT,
        user_agent TEXT,
        details TEXT,
        created_at TEXT DEFAULT CURRENT_TIMESTAMP
    );
INSERT INTO "activity_log" VALUES(148,'CAPTCHA_FAILED','',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) OpenCode/2.3.2 Chrome/152.0.7977.167 Electron/44.9.1 Safari/537.36','login','2026-11-20 14:58:25');
INSERT INTO "activity_log" VALUES(149,'CAPTCHA_FAILED','',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36','register','2026-11-20 15:04:05');
INSERT INTO "activity_log" VALUES(150,'CAPTCHA_FAILED','',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36','login','2026-11-20 15:04:40');
INSERT INTO "activity_log" VALUES(151,'LOGIN_FAILED','admin',1,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) OpenCode/2.3.2 Chrome/152.0.7977.167 Electron/44.9.1 Safari/537.36','','2026-11-20 15:11:35');
INSERT INTO "activity_log" VALUES(152,'LOGIN_FAILED','juandelacruz97',NULL,'127.0.0.1','Werkzeug/3.1.8','','2026-11-22 06:14:49');
INSERT INTO "activity_log" VALUES(153,'OTP_SENT','',1,'127.0.0.1','Werkzeug/3.1.8','purpose=login','2026-11-22 06:15:51');
INSERT INTO "activity_log" VALUES(154,'CAPTCHA_FAILED','',NULL,'127.0.0.1','curl/8.13.0','login','2026-11-22 07:14:52');
INSERT INTO "activity_log" VALUES(155,'CAPTCHA_FAILED','',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','login','2026-11-22 07:50:12');
INSERT INTO "activity_log" VALUES(156,'CAPTCHA_FAILED','',NULL,'127.0.0.1','Python-urllib/3.14','login','2026-11-22 07:51:11');
INSERT INTO "activity_log" VALUES(157,'CAPTCHA_FAILED','',NULL,'127.0.0.1','Python-urllib/3.14','login','2026-11-22 07:51:12');
INSERT INTO "activity_log" VALUES(158,'LOGIN_FAILED','no_such_user',NULL,'127.0.0.1','Python-urllib/3.14','','2026-11-22 07:51:33');
INSERT INTO "activity_log" VALUES(159,'CAPTCHA_FAILED','',NULL,'127.0.0.1','Python-urllib/3.14','login','2026-11-22 07:51:33');
INSERT INTO "activity_log" VALUES(160,'LOGIN_FAILED','no_such_user',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) OpenCode/2.3.2 Chrome/152.0.7977.167 Electron/44.9.1 Safari/537.36','','2026-11-22 07:52:34');
INSERT INTO "activity_log" VALUES(161,'LOGIN_FAILED','no_such_user',NULL,'127.0.0.1','Python-urllib/3.14','','2026-11-22 07:54:11');
INSERT INTO "activity_log" VALUES(162,'LOGIN_FAILED','no_such_user',NULL,'127.0.0.1','Python-urllib/3.14','','2026-11-22 07:54:13');
INSERT INTO "activity_log" VALUES(163,'LOGIN_FAILED','no_such_user',NULL,'127.0.0.1','Python-urllib/3.14','','2026-11-22 07:54:15');
INSERT INTO "activity_log" VALUES(164,'CAPTCHA_FAILED','',NULL,'127.0.0.1','Python-urllib/3.14','login','2026-11-22 07:54:17');
INSERT INTO "activity_log" VALUES(165,'CAPTCHA_FAILED','',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','login','2026-11-22 08:15:04');
INSERT INTO "activity_log" VALUES(166,'LOGIN_FAILED','no_such_user',NULL,'127.0.0.1','Python-urllib/3.14','','2026-11-23 05:07:50');
INSERT INTO "activity_log" VALUES(167,'CAPTCHA_FAILED','',NULL,'127.0.0.1','Python-urllib/3.14','login','2026-11-23 05:07:50');
INSERT INTO "activity_log" VALUES(168,'CAPTCHA_FAILED','',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','register','2026-11-23 05:23:46');
INSERT INTO "activity_log" VALUES(169,'CSRF_REJECTED','',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) OpenCode/2.3.2 Chrome/152.0.7977.167 Electron/44.9.1 Safari/537.36','login','2026-11-23 05:25:31');
INSERT INTO "activity_log" VALUES(170,'LOGIN_FAILED','no_such_user',NULL,'127.0.0.1','Python-urllib/3.14','','2026-11-23 05:25:53');
INSERT INTO "activity_log" VALUES(171,'CAPTCHA_FAILED','',NULL,'127.0.0.1','Python-urllib/3.14','login','2026-11-23 05:25:57');
INSERT INTO "activity_log" VALUES(172,'LOGIN_FAILED','no_such_user',NULL,'127.0.0.1','Python-urllib/3.14','','2026-11-23 05:28:21');
INSERT INTO "activity_log" VALUES(173,'LOGIN_FAILED','no_such_user',NULL,'127.0.0.1','Python-urllib/3.14','','2026-11-23 05:38:05');
INSERT INTO "activity_log" VALUES(174,'LOGIN_FAILED','shanahjoy',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','','2026-11-23 05:47:02');
INSERT INTO "activity_log" VALUES(175,'LOGIN_FAILED','shanahjoy',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','','2026-11-23 05:49:40');
INSERT INTO "activity_log" VALUES(176,'LOGIN_FAILED','shanah.atienza@gmail.com',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','','2026-11-23 05:54:38');
INSERT INTO "activity_log" VALUES(177,'LOGIN_FAILED','shanahjoy',6,'127.0.0.1','Python-urllib/3.14','','2026-11-23 05:55:06');
INSERT INTO "activity_log" VALUES(178,'LOGIN_FAILED','shanahjoy',6,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','','2026-11-23 05:55:10');
INSERT INTO "activity_log" VALUES(179,'CAPTCHA_FAILED','',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','login','2026-11-23 05:55:20');
INSERT INTO "activity_log" VALUES(180,'LOGIN_FAILED','shanah.atienza@gmail.com',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','','2026-11-23 05:55:33');
INSERT INTO "activity_log" VALUES(181,'LOGIN_FAILED','shanahjoy',6,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','','2026-11-23 06:05:26');
INSERT INTO "activity_log" VALUES(182,'OTP_SENT','',6,'127.0.0.1','Python-urllib/3.14','purpose=login','2026-11-23 06:11:59');
INSERT INTO "activity_log" VALUES(183,'CSRF_REJECTED','',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','login','2026-11-23 06:42:20');
INSERT INTO "activity_log" VALUES(184,'OTP_SENT','',6,'127.0.0.1','Python-urllib/3.14','purpose=login','2026-11-23 07:11:22');
INSERT INTO "activity_log" VALUES(185,'OTP_FAILED','sja.shanahjoyatienza@gmail.com',6,'127.0.0.1','Python-urllib/3.14','attempt 1','2026-11-23 07:11:25');
INSERT INTO "activity_log" VALUES(186,'OTP_SENT','',6,'127.0.0.1','Python-urllib/3.14','purpose=login','2026-11-23 18:13:01');
INSERT INTO "activity_log" VALUES(187,'CSRF_REJECTED','',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','login','2026-11-23 18:14:40');
INSERT INTO "activity_log" VALUES(188,'CSRF_REJECTED','',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','login','2026-11-23 18:14:49');
INSERT INTO "activity_log" VALUES(189,'LOGIN_FAILED','shanahjoy',6,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','','2026-11-23 18:15:29');
INSERT INTO "activity_log" VALUES(190,'LOGIN_FAILED','shanahjoy',6,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','','2026-11-23 18:21:03');
INSERT INTO "activity_log" VALUES(191,'OTP_SENT','',6,'127.0.0.1','Python-urllib/3.14','purpose=login','2026-11-23 18:27:16');
INSERT INTO "activity_log" VALUES(192,'LOGIN_FAILED','shanahjoy',6,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','','2026-11-23 18:28:07');
INSERT INTO "activity_log" VALUES(193,'OTP_SENT','',6,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','purpose=login','2026-11-23 18:28:42');
INSERT INTO "activity_log" VALUES(194,'OTP_FAILED','sja.shanahjoyatienza@gmail.com',6,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','attempt 1','2026-11-23 18:29:00');
INSERT INTO "activity_log" VALUES(195,'OTP_FAILED','sja.shanahjoyatienza@gmail.com',6,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','attempt 2','2026-11-23 18:29:19');
INSERT INTO "activity_log" VALUES(196,'OTP_FAILED','sja.shanahjoyatienza@gmail.com',6,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','attempt 3','2026-11-23 18:29:57');
INSERT INTO "activity_log" VALUES(197,'OTP_SENT','',6,'127.0.0.1','Python-urllib/3.14','purpose=login','2026-11-23 18:33:05');
INSERT INTO "activity_log" VALUES(198,'OTP_SENT','',6,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','purpose=login','2026-11-23 18:37:22');
INSERT INTO "activity_log" VALUES(199,'LOGIN_SUCCESS','shanahjoy',6,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','session created','2026-11-23 18:38:13');
INSERT INTO "activity_log" VALUES(200,'OTP_SENT','',6,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','purpose=login','2026-11-23 18:52:44');
INSERT INTO "activity_log" VALUES(201,'LOGIN_SUCCESS','shanahjoy',6,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','session created','2026-11-23 18:53:11');
INSERT INTO "activity_log" VALUES(202,'OTP_SENT','',6,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','purpose=login','2026-11-23 19:08:16');
INSERT INTO "activity_log" VALUES(203,'LOGIN_SUCCESS','shanahjoy',6,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','session created','2026-11-23 19:08:43');
INSERT INTO "activity_log" VALUES(204,'OTP_SENT','',6,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','purpose=login','2026-11-23 19:26:20');
INSERT INTO "activity_log" VALUES(205,'LOGIN_SUCCESS','shanahjoy',6,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','session created','2026-11-23 19:27:26');
INSERT INTO "activity_log" VALUES(206,'CSRF_REJECTED','',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','login','2026-11-23 19:49:21');
INSERT INTO "activity_log" VALUES(207,'OTP_SENT','',6,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','purpose=login','2026-11-23 19:50:39');
INSERT INTO "activity_log" VALUES(208,'LOGIN_SUCCESS','shanahjoy',6,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','session created','2026-11-23 19:51:13');
INSERT INTO "activity_log" VALUES(209,'OTP_SENT','',6,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','purpose=login','2026-11-23 20:01:57');
INSERT INTO "activity_log" VALUES(210,'LOGIN_SUCCESS','shanahjoy',6,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','session created','2026-11-23 20:02:36');
INSERT INTO "activity_log" VALUES(211,'ADMIN_ACCESS_DENIED','Test User',NULL,'127.0.0.1','Python-urllib/3.14','','2026-11-23 20:26:04');
INSERT INTO "activity_log" VALUES(212,'ADMIN_VIEWED_DASHBOARD','Test User',NULL,'127.0.0.1','Python-urllib/3.14','','2026-11-23 20:26:04');
INSERT INTO "activity_log" VALUES(213,'ADMIN_VIEWED_DASHBOARD','System Administrator',NULL,'127.0.0.1','curl/8.13.0','','2026-11-23 20:28:13');
INSERT INTO "activity_log" VALUES(214,'CSRF_REJECTED','',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','login','2026-11-23 20:31:23');
INSERT INTO "activity_log" VALUES(215,'LOGIN_FAILED','admin',1,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','','2026-11-23 20:32:15');
INSERT INTO "activity_log" VALUES(216,'LOGIN_FAILED','admin',1,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','','2026-11-23 20:32:39');
INSERT INTO "activity_log" VALUES(217,'LOGIN_FAILED','admin',1,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','','2026-11-23 20:33:04');
INSERT INTO "activity_log" VALUES(218,'LOCKOUT_TIER_1','admin',1,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','failures=3','2026-11-23 20:33:04');
INSERT INTO "activity_log" VALUES(219,'ALERT_EMAIL_SENT','admin',1,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','Failed sign-in attempts on your account','2026-11-23 20:33:08');
INSERT INTO "activity_log" VALUES(220,'OTP_SENT','',1,'127.0.0.1','Python-urllib/3.14','purpose=login','2026-11-23 20:35:08');
INSERT INTO "activity_log" VALUES(221,'OTP_SENT','',1,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','purpose=login','2026-11-23 20:36:59');
INSERT INTO "activity_log" VALUES(222,'LOGIN_SUCCESS','admin',1,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','session created','2026-11-23 20:37:35');
INSERT INTO "activity_log" VALUES(223,'ADMIN_VIEWED_DASHBOARD','Admin Eventra',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','','2026-11-23 20:37:35');
INSERT INTO "activity_log" VALUES(224,'RESORT_SELECTED','Shanah Atienza',6,'127.0.0.1','Python-urllib/3.14','siargao','2026-11-23 20:51:56');
INSERT INTO "activity_log" VALUES(225,'RESORT_APPROVED','Siargao Sunset Beach Resort',6,'127.0.0.1','Python-urllib/3.14','1','2026-11-23 20:51:57');
INSERT INTO "activity_log" VALUES(226,'ADMIN_VIEWED_DASHBOARD','System Administrator',NULL,'127.0.0.1','Python-urllib/3.14','','2026-11-23 20:52:00');
INSERT INTO "activity_log" VALUES(227,'ADMIN_ACCESS_DENIED','Shanah Atienza',NULL,'127.0.0.1','Python-urllib/3.14','','2026-11-23 20:52:00');
INSERT INTO "activity_log" VALUES(228,'CSRF_REJECTED','',NULL,'127.0.0.1','Python-urllib/3.14','select_resort','2026-11-23 20:52:00');
INSERT INTO "activity_log" VALUES(229,'ADMIN_VIEWED_DASHBOARD','System Administrator',NULL,'127.0.0.1','curl/8.13.0','','2026-11-23 20:52:29');
INSERT INTO "activity_log" VALUES(230,'OTP_SENT','',1,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','purpose=login','2026-11-23 20:55:15');
INSERT INTO "activity_log" VALUES(231,'LOGIN_SUCCESS','admin',1,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','session created','2026-11-23 20:55:39');
INSERT INTO "activity_log" VALUES(232,'ADMIN_VIEWED_DASHBOARD','Admin Eventra',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','','2026-11-23 20:55:39');
INSERT INTO "activity_log" VALUES(233,'CSRF_REJECTED','',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','login','2026-11-23 20:56:11');
INSERT INTO "activity_log" VALUES(234,'OTP_SENT','',6,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','purpose=login','2026-11-23 20:56:37');
INSERT INTO "activity_log" VALUES(235,'LOGIN_SUCCESS','shanahjoy',6,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','session created','2026-11-23 20:57:05');
INSERT INTO "activity_log" VALUES(236,'ADMIN_ACCESS_DENIED','sja atienza',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','','2026-11-23 20:57:43');
INSERT INTO "activity_log" VALUES(237,'RESORT_SELECTED','Shanah Atienza',6,'127.0.0.1','Python-urllib/3.14','davao','2026-11-23 21:07:51');
INSERT INTO "activity_log" VALUES(238,'ADMIN_VIEWED_DASHBOARD','System Administrator',NULL,'127.0.0.1','Python-urllib/3.14','','2026-11-23 21:07:51');
INSERT INTO "activity_log" VALUES(239,'RESORT_APPROVED','Davao Grand Convention Center',6,'127.0.0.1','Python-urllib/3.14','2','2026-11-23 21:07:52');
INSERT INTO "activity_log" VALUES(240,'ADMIN_VIEWED_DASHBOARD','System Administrator',NULL,'127.0.0.1','Python-urllib/3.14','','2026-11-23 21:07:55');
INSERT INTO "activity_log" VALUES(241,'OTP_SENT','',1,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','purpose=login','2026-11-23 21:10:07');
INSERT INTO "activity_log" VALUES(242,'LOGIN_SUCCESS','admin',1,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','session created','2026-11-23 21:10:25');
INSERT INTO "activity_log" VALUES(243,'ADMIN_VIEWED_DASHBOARD','Admin Eventra',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','','2026-11-23 21:10:25');
INSERT INTO "activity_log" VALUES(244,'CSRF_REJECTED','',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','login','2026-11-23 21:11:47');
INSERT INTO "activity_log" VALUES(245,'OTP_SENT','',6,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','purpose=login','2026-11-23 21:12:27');
INSERT INTO "activity_log" VALUES(246,'LOGIN_SUCCESS','shanahjoy',6,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','session created','2026-11-23 21:12:48');
INSERT INTO "activity_log" VALUES(247,'ADMIN_ACCESS_DENIED','sja atienza',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','','2026-11-23 21:13:04');
INSERT INTO "activity_log" VALUES(248,'OTP_SENT','',1,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','purpose=login','2026-11-23 21:13:51');
INSERT INTO "activity_log" VALUES(249,'LOGIN_SUCCESS','admin',1,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','session created','2026-11-23 21:14:11');
INSERT INTO "activity_log" VALUES(250,'ADMIN_VIEWED_DASHBOARD','Admin Eventra',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','','2026-11-23 21:14:11');
INSERT INTO "activity_log" VALUES(251,'OTP_SENT','',1,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','purpose=login','2026-11-24 17:36:31');
INSERT INTO "activity_log" VALUES(252,'OTP_SENT','',1,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','purpose=login','2026-11-24 17:37:47');
INSERT INTO "activity_log" VALUES(253,'OTP_SENT','',6,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','purpose=login','2026-11-24 17:40:17');
INSERT INTO "activity_log" VALUES(254,'LOGIN_FAILED','shanahjoy',6,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','','2026-11-24 17:45:35');
INSERT INTO "activity_log" VALUES(255,'CAPTCHA_FAILED','',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','login','2026-11-24 17:45:47');
INSERT INTO "activity_log" VALUES(256,'CAPTCHA_FAILED','',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','login','2026-11-24 17:46:02');
INSERT INTO "activity_log" VALUES(257,'LOGIN_FAILED','shanah.atienza@gmail.com',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','','2026-11-24 17:46:19');
INSERT INTO "activity_log" VALUES(258,'LOGIN_FAILED','shanah.atienza@gmail.com',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','','2026-11-24 17:46:31');
INSERT INTO "activity_log" VALUES(259,'CSRF_REJECTED','',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','login','2026-11-24 17:56:58');
INSERT INTO "activity_log" VALUES(260,'LOGIN_FAILED','shanahjoy',6,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','','2026-11-24 17:57:30');
INSERT INTO "activity_log" VALUES(261,'OTP_SENT','',6,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','purpose=login','2026-11-24 17:58:24');
INSERT INTO "activity_log" VALUES(262,'LOGIN_SUCCESS','shanahjoy',6,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','session created','2026-11-24 17:58:53');
INSERT INTO "activity_log" VALUES(263,'CSRF_REJECTED','',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','admin_login','2026-11-24 17:59:23');
INSERT INTO "activity_log" VALUES(264,'OTP_SENT','',1,'127.0.0.1','Python-urllib/3.14','purpose=login','2026-11-24 18:08:06');
INSERT INTO "activity_log" VALUES(265,'CAPTCHA_FAILED','',NULL,'127.0.0.1','Python-urllib/3.14','login','2026-11-24 18:08:10');
INSERT INTO "activity_log" VALUES(266,'CSRF_REJECTED','',NULL,'127.0.0.1','Python-urllib/3.14','admin_login','2026-11-24 18:08:10');
INSERT INTO "activity_log" VALUES(267,'OTP_SENT','',1,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','purpose=login','2026-11-24 18:10:56');
INSERT INTO "activity_log" VALUES(268,'LOGIN_SUCCESS','admin',1,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','session created','2026-11-24 18:11:38');
INSERT INTO "activity_log" VALUES(269,'ADMIN_VIEWED_DASHBOARD','Admin Eventra',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','','2026-11-24 18:11:38');
INSERT INTO "activity_log" VALUES(270,'RESORT_SELECTED','Shanah Atienza',6,'127.0.0.1','Python-urllib/3.14','siargao','2026-11-24 18:29:36');
INSERT INTO "activity_log" VALUES(271,'ADMIN_VIEWED_DASHBOARD','System Administrator',NULL,'127.0.0.1','Python-urllib/3.14','','2026-11-24 18:29:37');
INSERT INTO "activity_log" VALUES(272,'RESORT_APPROVED','Siargao Sunset Beach Resort',6,'127.0.0.1','Python-urllib/3.14','3','2026-11-24 18:29:38');
INSERT INTO "activity_log" VALUES(273,'ADMIN_VIEWED_DASHBOARD','System Administrator',NULL,'127.0.0.1','Python-urllib/3.14','','2026-11-24 18:29:41');
INSERT INTO "activity_log" VALUES(274,'ADMIN_VIEWED_DASHBOARD','System Administrator',NULL,'127.0.0.1','curl/8.13.0','','2026-11-24 18:30:19');
INSERT INTO "activity_log" VALUES(275,'CSRF_REJECTED','',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','login','2026-11-24 18:33:20');
INSERT INTO "activity_log" VALUES(276,'CSRF_REJECTED','',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','login','2026-11-24 18:34:54');
INSERT INTO "activity_log" VALUES(277,'OTP_SENT','',6,'127.0.0.1','Python-urllib/3.14','purpose=login','2026-11-24 18:46:39');
INSERT INTO "activity_log" VALUES(278,'OTP_SENT','',1,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','purpose=login','2026-11-24 18:48:21');
INSERT INTO "activity_log" VALUES(279,'LOGIN_SUCCESS','admin',1,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','session created','2026-11-24 18:48:43');
INSERT INTO "activity_log" VALUES(280,'ADMIN_VIEWED_DASHBOARD','Admin Eventra',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','','2026-11-24 18:48:44');
INSERT INTO "activity_log" VALUES(281,'CSRF_REJECTED','',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','login','2026-11-24 18:49:22');
INSERT INTO "activity_log" VALUES(282,'OTP_SENT','',6,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','purpose=login','2026-11-24 18:49:58');
INSERT INTO "activity_log" VALUES(283,'LOGIN_SUCCESS','shanahjoy',6,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','session created','2026-11-24 18:50:23');
INSERT INTO "activity_log" VALUES(284,'ADMIN_ACCESS_DENIED','sja atienza',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','','2026-11-24 18:50:35');
INSERT INTO "activity_log" VALUES(285,'ADMIN_ACCESS_DENIED','sja atienza',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','','2026-11-24 18:50:36');
INSERT INTO "activity_log" VALUES(286,'ADMIN_ACCESS_DENIED','sja atienza',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','','2026-11-24 18:50:37');
INSERT INTO "activity_log" VALUES(287,'OTP_SENT','',1,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','purpose=login','2026-11-24 18:51:21');
INSERT INTO "activity_log" VALUES(288,'LOGIN_SUCCESS','admin',1,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','session created','2026-11-24 18:51:38');
INSERT INTO "activity_log" VALUES(289,'ADMIN_VIEWED_DASHBOARD','Admin Eventra',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','','2026-11-24 18:51:38');
INSERT INTO "activity_log" VALUES(290,'ADMIN_VIEWED_DASHBOARD','Admin Eventra',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','','2026-11-24 18:51:47');
INSERT INTO "activity_log" VALUES(291,'RESORT_SELECTED','Shanah Atienza',6,'127.0.0.1','Python-urllib/3.14','siargao on 2026-12-20','2026-11-24 19:13:36');
INSERT INTO "activity_log" VALUES(292,'ADMIN_VIEWED_DASHBOARD','System Administrator',NULL,'127.0.0.1','Python-urllib/3.14','','2026-11-24 19:13:37');
INSERT INTO "activity_log" VALUES(293,'RESORT_APPROVED','Siargao Sunset Beach Resort',6,'127.0.0.1','Python-urllib/3.14','4','2026-11-24 19:13:37');
INSERT INTO "activity_log" VALUES(294,'ADMIN_VIEWED_DASHBOARD','System Administrator',NULL,'127.0.0.1','Python-urllib/3.14','','2026-11-24 19:13:37');
INSERT INTO "activity_log" VALUES(295,'RESORT_SELECTED','Sam User',3,'127.0.0.1','Python-urllib/3.14','siargao on 2026-12-20','2026-11-24 19:13:37');
INSERT INTO "activity_log" VALUES(296,'RESORT_UNAVAILABLE','Siargao Sunset Beach Resort',3,'127.0.0.1','Python-urllib/3.14','5','2026-11-24 19:13:38');
INSERT INTO "activity_log" VALUES(297,'ADMIN_VIEWED_DASHBOARD','System Administrator',NULL,'127.0.0.1','Python-urllib/3.14','','2026-11-24 19:13:38');
INSERT INTO "activity_log" VALUES(298,'ADMIN_VIEWED_DASHBOARD','System Administrator',NULL,'127.0.0.1','curl/8.13.0','','2026-11-24 19:14:06');
INSERT INTO "activity_log" VALUES(299,'OTP_SENT','',1,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','purpose=login','2026-11-24 19:17:28');
INSERT INTO "activity_log" VALUES(300,'LOGIN_SUCCESS','admin',1,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','session created','2026-11-24 19:17:51');
INSERT INTO "activity_log" VALUES(301,'ADMIN_VIEWED_DASHBOARD','Admin Eventra',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','','2026-11-24 19:17:51');
INSERT INTO "activity_log" VALUES(302,'CSRF_REJECTED','',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','login','2026-11-24 19:18:21');
INSERT INTO "activity_log" VALUES(303,'OTP_SENT','',6,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','purpose=login','2026-11-24 19:19:00');
INSERT INTO "activity_log" VALUES(304,'LOGIN_SUCCESS','shanahjoy',6,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','session created','2026-11-24 19:19:20');
INSERT INTO "activity_log" VALUES(305,'RESORT_SELECTED','sja atienza',6,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','siargao on 2026-12-25','2026-11-24 19:20:26');
INSERT INTO "activity_log" VALUES(306,'ADMIN_ACCESS_DENIED','sja atienza',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','','2026-11-24 19:20:40');
INSERT INTO "activity_log" VALUES(307,'ADMIN_ACCESS_DENIED','sja atienza',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','','2026-11-24 19:20:41');
INSERT INTO "activity_log" VALUES(308,'ADMIN_ACCESS_DENIED','sja atienza',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','','2026-11-24 19:20:45');
INSERT INTO "activity_log" VALUES(309,'OTP_SENT','',1,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','purpose=login','2026-11-24 19:21:43');
INSERT INTO "activity_log" VALUES(310,'LOGIN_SUCCESS','admin',1,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','session created','2026-11-24 19:22:03');
INSERT INTO "activity_log" VALUES(311,'ADMIN_VIEWED_DASHBOARD','Admin Eventra',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','','2026-11-24 19:22:03');
INSERT INTO "activity_log" VALUES(312,'RESORT_APPROVED','Siargao Sunset Beach Resort',6,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','6','2026-11-24 19:22:12');
INSERT INTO "activity_log" VALUES(313,'ADMIN_VIEWED_DASHBOARD','Admin Eventra',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','','2026-11-24 19:22:12');
INSERT INTO "activity_log" VALUES(314,'ADMIN_VIEWED_DASHBOARD','Admin Eventra',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','','2026-11-24 19:23:26');
INSERT INTO "activity_log" VALUES(315,'ADMIN_VIEWED_DASHBOARD','Admin Eventra',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','','2026-11-24 19:23:31');
INSERT INTO "activity_log" VALUES(316,'ADMIN_VIEWED_DASHBOARD','Admin Eventra',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','','2026-11-24 19:23:33');
INSERT INTO "activity_log" VALUES(317,'OTP_SENT','',6,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','purpose=login','2026-11-24 19:24:11');
INSERT INTO "activity_log" VALUES(318,'LOGIN_SUCCESS','shanahjoy',6,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','session created','2026-11-24 19:24:30');
INSERT INTO "activity_log" VALUES(319,'RESORT_SELECTED','Shanah Atienza',6,'127.0.0.1','Python-urllib/3.14','siargao on 2026-12-25','2026-11-24 19:31:58');
INSERT INTO "activity_log" VALUES(320,'RESORT_UNAVAILABLE','Siargao Sunset Beach Resort',6,'127.0.0.1','Python-urllib/3.14','7','2026-11-24 19:31:59');
INSERT INTO "activity_log" VALUES(321,'ADMIN_VIEWED_DASHBOARD','System Administrator',NULL,'127.0.0.1','Python-urllib/3.14','','2026-11-24 19:31:59');
INSERT INTO "activity_log" VALUES(322,'RESORT_SELECTED','Shanah Atienza',6,'127.0.0.1','Python-urllib/3.14','davao on 2027-01-10','2026-11-24 19:32:01');
INSERT INTO "activity_log" VALUES(323,'RESORT_SELECTED','Shanah Atienza',6,'127.0.0.1','Python-urllib/3.14','siargao on 2026-12-25','2026-11-24 19:33:11');
INSERT INTO "activity_log" VALUES(324,'RESORT_APPROVED','Siargao Sunset Beach Resort',6,'127.0.0.1','Python-urllib/3.14','9','2026-11-24 19:33:13');
INSERT INTO "activity_log" VALUES(325,'ADMIN_VIEWED_DASHBOARD','System Administrator',NULL,'127.0.0.1','Python-urllib/3.14','','2026-11-24 19:33:13');
INSERT INTO "activity_log" VALUES(326,'RESORT_SELECTED','Shanah Atienza',6,'127.0.0.1','Python-urllib/3.14','davao on 2027-01-10','2026-11-24 19:33:14');
INSERT INTO "activity_log" VALUES(327,'LOGIN_FAILED','shanahjoy',6,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','','2026-11-24 19:36:36');
INSERT INTO "activity_log" VALUES(328,'OTP_SENT','',6,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','purpose=login','2026-11-24 19:38:49');
INSERT INTO "activity_log" VALUES(329,'LOGIN_SUCCESS','shanahjoy',6,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','session created','2026-11-24 19:39:24');
INSERT INTO "activity_log" VALUES(330,'RESORT_SELECTED','sja atienza',6,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','davao on 2027-12-26','2026-11-24 19:40:20');
INSERT INTO "activity_log" VALUES(331,'LOGIN_FAILED','admin',1,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','','2026-11-24 19:41:12');
INSERT INTO "activity_log" VALUES(332,'OTP_SENT','',1,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','purpose=login','2026-11-24 19:41:39');
INSERT INTO "activity_log" VALUES(333,'OTP_SENT','',1,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','purpose=login','2026-11-24 19:42:42');
INSERT INTO "activity_log" VALUES(334,'OTP_SENT','',1,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','purpose=login','2026-11-24 19:44:01');
INSERT INTO "activity_log" VALUES(335,'LOGIN_SUCCESS','admin',1,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','session created','2026-11-24 19:44:24');
INSERT INTO "activity_log" VALUES(336,'ADMIN_VIEWED_DASHBOARD','Admin Eventra',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','','2026-11-24 19:44:24');
INSERT INTO "activity_log" VALUES(337,'RESORT_REJECTED','Davao Grand Convention Center',6,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','11','2026-11-24 19:44:51');
INSERT INTO "activity_log" VALUES(338,'ADMIN_VIEWED_DASHBOARD','Admin Eventra',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','','2026-11-24 19:44:52');
INSERT INTO "activity_log" VALUES(339,'ADMIN_VIEWED_DASHBOARD','Admin Eventra',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','','2026-11-24 19:45:21');
INSERT INTO "activity_log" VALUES(340,'LOGIN_FAILED','shanahjoy',6,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','','2026-11-24 19:46:13');
INSERT INTO "activity_log" VALUES(341,'LOGIN_FAILED','shanahjoy',6,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','','2026-11-24 19:46:48');
INSERT INTO "activity_log" VALUES(342,'OTP_SENT','',6,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','purpose=login','2026-11-24 19:47:27');
INSERT INTO "activity_log" VALUES(343,'LOGIN_SUCCESS','shanahjoy',6,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','session created','2026-11-24 19:47:45');
INSERT INTO "activity_log" VALUES(344,'ADMIN_VIEWED_DASHBOARD','System Administrator',NULL,'127.0.0.1','curl/8.13.0','','2026-11-24 20:07:46');
INSERT INTO "activity_log" VALUES(345,'RESORT_SELECTED','Shanah Atienza',6,'127.0.0.1','Python-urllib/3.14','siargao on 2026-12-25','2026-11-24 20:08:43');
INSERT INTO "activity_log" VALUES(346,'RESORT_APPROVED','Siargao Sunset Beach Resort',6,'127.0.0.1','Python-urllib/3.14','12','2026-11-24 20:08:44');
INSERT INTO "activity_log" VALUES(347,'ADMIN_VIEWED_DASHBOARD','System Administrator',NULL,'127.0.0.1','Python-urllib/3.14','','2026-11-24 20:08:44');
INSERT INTO "activity_log" VALUES(348,'RESORT_SELECTED','Sam User',3,'127.0.0.1','Python-urllib/3.14','siargao on 2026-12-25','2026-11-24 20:08:44');
INSERT INTO "activity_log" VALUES(349,'RESORT_APPROVED','Siargao Sunset Beach Resort',3,'127.0.0.1','Python-urllib/3.14','13','2026-11-24 20:08:44');
INSERT INTO "activity_log" VALUES(350,'ADMIN_VIEWED_DASHBOARD','System Administrator',NULL,'127.0.0.1','Python-urllib/3.14','','2026-11-24 20:08:45');
INSERT INTO "activity_log" VALUES(351,'RESORT_COMPLETED','Siargao Sunset Beach Resort',6,'127.0.0.1','Python-urllib/3.14','12','2026-11-24 20:08:45');
INSERT INTO "activity_log" VALUES(352,'ADMIN_VIEWED_DASHBOARD','System Administrator',NULL,'127.0.0.1','Python-urllib/3.14','','2026-11-24 20:08:45');
INSERT INTO "activity_log" VALUES(353,'REVIEW_SUBMITTED','Siargao Sunset Beach Resort',6,'127.0.0.1','Python-urllib/3.14','12','2026-11-24 20:08:46');
INSERT INTO "activity_log" VALUES(354,'RESORT_SELECTED','Shanah Atienza',6,'127.0.0.1','Python-urllib/3.14','davao on 2027-02-14','2026-11-24 20:09:43');
INSERT INTO "activity_log" VALUES(355,'RESORT_APPROVED','Davao Grand Convention Center',6,'127.0.0.1','Python-urllib/3.14','14','2026-11-24 20:09:43');
INSERT INTO "activity_log" VALUES(356,'ADMIN_VIEWED_DASHBOARD','System Administrator',NULL,'127.0.0.1','Python-urllib/3.14','','2026-11-24 20:09:43');
INSERT INTO "activity_log" VALUES(357,'RESORT_SELECTED','Sam User',3,'127.0.0.1','Python-urllib/3.14','davao on 2027-02-14','2026-11-24 20:09:44');
INSERT INTO "activity_log" VALUES(358,'RESORT_UNAVAILABLE','Davao Grand Convention Center',3,'127.0.0.1','Python-urllib/3.14','15','2026-11-24 20:09:44');
INSERT INTO "activity_log" VALUES(359,'ADMIN_VIEWED_DASHBOARD','System Administrator',NULL,'127.0.0.1','Python-urllib/3.14','','2026-11-24 20:09:44');
INSERT INTO "activity_log" VALUES(360,'ADMIN_VIEWED_DASHBOARD','System Administrator',NULL,'127.0.0.1','curl/8.13.0','','2026-11-24 20:10:22');
INSERT INTO "activity_log" VALUES(361,'CSRF_REJECTED','',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','login','2026-11-24 20:14:00');
INSERT INTO "activity_log" VALUES(362,'OTP_SENT','',6,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','purpose=login','2026-11-24 20:14:26');
INSERT INTO "activity_log" VALUES(363,'LOGIN_SUCCESS','shanahjoy',6,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','session created','2026-11-24 20:14:48');
INSERT INTO "activity_log" VALUES(364,'RESORT_SELECTED','Shanah Atienza',6,'127.0.0.1','Python-urllib/3.14','siargao on 2027-03-15','2026-11-24 20:23:13');
INSERT INTO "activity_log" VALUES(365,'OTP_SENT','',6,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','purpose=login','2026-11-24 20:25:04');
INSERT INTO "activity_log" VALUES(366,'LOGIN_SUCCESS','shanahjoy',6,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','session created','2026-11-24 20:25:38');
INSERT INTO "activity_log" VALUES(367,'OTP_SENT','',6,'127.0.0.1','Python-urllib/3.14','purpose=login','2026-11-25 02:20:45');
INSERT INTO "activity_log" VALUES(368,'OTP_FAILED','sja.shanahjoyatienza@gmail.com',6,'127.0.0.1','Python-urllib/3.14','attempt 1','2026-11-25 02:20:48');
INSERT INTO "activity_log" VALUES(369,'OTP_SENT','',6,'127.0.0.1','Python-urllib/3.14','purpose=login','2026-11-25 02:21:35');
INSERT INTO "activity_log" VALUES(370,'LOGIN_SUCCESS','shanahjoy',6,'127.0.0.1','Python-urllib/3.14','session created','2026-11-25 02:21:37');
INSERT INTO "activity_log" VALUES(371,'ADMIN_ACCESS_DENIED','sja atienza',NULL,'127.0.0.1','Python-urllib/3.14','','2026-11-25 02:21:38');
INSERT INTO "activity_log" VALUES(372,'LOGIN_FAILED',''' or ''1''=''1',NULL,'127.0.0.1','Python-urllib/3.14','','2026-11-25 02:22:37');
INSERT INTO "activity_log" VALUES(373,'CSRF_REJECTED','',NULL,'127.0.0.1','Python-urllib/3.14','login','2026-11-25 02:22:39');
INSERT INTO "activity_log" VALUES(374,'CSRF_REJECTED','',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','login','2026-11-25 02:48:31');
INSERT INTO "activity_log" VALUES(375,'OTP_SENT','',6,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','purpose=login','2026-11-25 02:48:57');
INSERT INTO "activity_log" VALUES(376,'OTP_SENT','',6,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','purpose=login','2026-11-25 02:50:05');
INSERT INTO "activity_log" VALUES(377,'LOGIN_SUCCESS','shanahjoy',6,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','session created','2026-11-25 02:50:34');
INSERT INTO "activity_log" VALUES(378,'OTP_SENT','',6,'127.0.0.1','Python-urllib/3.14','purpose=login','2026-11-25 03:30:38');
INSERT INTO "activity_log" VALUES(379,'LOGIN_SUCCESS','shanahjoy',6,'127.0.0.1','Python-urllib/3.14','session created','2026-11-25 03:30:43');
INSERT INTO "activity_log" VALUES(380,'OTP_SENT','',6,'127.0.0.1','Python-urllib/3.14','purpose=login','2026-11-25 03:31:36');
INSERT INTO "activity_log" VALUES(381,'LOGIN_SUCCESS','shanahjoy',6,'127.0.0.1','Python-urllib/3.14','session created','2026-11-25 03:31:39');
INSERT INTO "activity_log" VALUES(382,'ADMIN_ACCESS_DENIED','sja atienza',NULL,'127.0.0.1','Python-urllib/3.14','','2026-11-25 03:31:40');
CREATE TABLE alert_events (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        user_id INTEGER NOT NULL,
        tier INTEGER NOT NULL,
        episode INTEGER NOT NULL,
        sent_at TEXT DEFAULT CURRENT_TIMESTAMP,
        UNIQUE(user_id, tier, episode)
    );
INSERT INTO "alert_events" VALUES(6,1,1,1,'2026-11-23 20:33:04');
CREATE TABLE ip_blocks (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        ip_address TEXT NOT NULL,
        blocked_until TEXT NOT NULL,
        created_at TEXT DEFAULT CURRENT_TIMESTAMP
    );
CREATE TABLE lab_users (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            username TEXT UNIQUE NOT NULL,
            password_hash TEXT NOT NULL,
            created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        );
INSERT INTO "lab_users" VALUES(53,'admin12','scrypt:32768:8:1$Dh1MJoG6t1aye6CH$bebe906e0fecc09b7c4ecf5fe92a6277f8baf8e902f1353bb7a121df55e09f347e5d2b7ed43fe148ce4e74428d4dfffae42e79bea933e8ad5e623ce91fa47534','2026-11-15 03:33:32');
INSERT INTO "lab_users" VALUES(54,'kaye','scrypt:32768:8:1$FJbadf9vcGGPuKZ4$bf4fef7507eeb2f88aaa6a56d8d6377b0440e9e0767d06fd45c5319ef1659fc3090a3173dc9b67e84eac803773c8692b5cb00f4e4d11cc4fd347568a79f4a084','2026-11-15 03:33:33');
CREATE TABLE login_attempts (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            username TEXT NOT NULL,
            ip_address TEXT NOT NULL,
            attempted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        );
CREATE TABLE notifications (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        user_id INTEGER NOT NULL,
        reservation_id INTEGER,
        type TEXT NOT NULL,
        title TEXT NOT NULL,
        message TEXT NOT NULL,
        details TEXT,
        is_read INTEGER NOT NULL DEFAULT 0,
        created_at TEXT DEFAULT CURRENT_TIMESTAMP
    );
CREATE TABLE otps (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        user_id INTEGER NOT NULL,
        purpose TEXT NOT NULL,
        code_hash TEXT NOT NULL,
        expires_at TEXT NOT NULL,
        attempts INTEGER NOT NULL DEFAULT 0,
        used INTEGER NOT NULL DEFAULT 0,
        resend_count INTEGER NOT NULL DEFAULT 0,
        last_sent_at TEXT,
        created_at TEXT DEFAULT CURRENT_TIMESTAMP
    );
INSERT INTO "otps" VALUES(39,6,'login','scrypt:32768:8:1$ozeWOLbH6g11Hiyd$ed34871e2ed7e3e51c597461167fef7ceacb7711755dcf2497f5b2162be3da28b195df95de9a15b812af6f5e5bb2ad4b68450fca6a1618d3ac18caf4d9e14400','2026-11-23 18:36:04',0,1,0,'2026-11-23 18:33:04','2026-11-23 18:33:04');
INSERT INTO "otps" VALUES(40,6,'login','scrypt:32768:8:1$nfi8bH5QVIEc5bmo$aa569ebbc8a2f789b16557f33d4bfe33017e501815d4561e15c7528e3aa1df811fea0318ded9be0cb1f93665846bec44a68116425acd2f9db5d4d47ee8c4c22e','2026-11-23 18:40:22',0,1,0,'2026-11-23 18:37:22','2026-11-23 18:37:22');
INSERT INTO "otps" VALUES(41,6,'login','scrypt:32768:8:1$drIRVLowHXayWDwK$6cc7a0be8b024387ca633eedc002b0e419f437f9c193f1690b5594280ea7bf2e0a92825c82a2c0d261ee72b833d40dc955e9e3b0753f1198c29986deb4ec3364','2026-11-23 18:55:43',0,1,0,'2026-11-23 18:52:44','2026-11-23 18:52:44');
INSERT INTO "otps" VALUES(42,6,'login','scrypt:32768:8:1$0lvUX24FwMKxU27c$bcca58e7a1f2be3fdec1c1d87614912dd796369a9d4d373d6e7857e80f03e397cff6325710e5c1221372c3eea67cf09f724f2e5b9c50ceb8ae1e8f0e25bc6970','2026-11-23 19:11:16',0,1,0,'2026-11-23 19:08:16','2026-11-23 19:08:16');
INSERT INTO "otps" VALUES(43,6,'login','scrypt:32768:8:1$9iCrT6O7eQwhaoj4$18c8f724db673b53e95253a35d96ee4a9aecc155c6f080bf86d1f8a4af53138063a8b8849746ccf172f11b47567d1e4c2f970ead1478c464cd772778454338ee','2026-11-23 19:29:19',0,1,0,'2026-11-23 19:26:20','2026-11-23 19:26:20');
INSERT INTO "otps" VALUES(44,6,'login','scrypt:32768:8:1$t3aGNbbyTBYTVZOC$6db338f7390ee26dea32168a57f5d0d44c65c1b6be2e6aeb255d6f7a74204be137896fc3cab44ef71bd511f6eb08b4e0648a47d37051616ff691a6d1c41129ce','2026-11-23 19:53:39',0,1,0,'2026-11-23 19:50:39','2026-11-23 19:50:39');
INSERT INTO "otps" VALUES(45,6,'login','scrypt:32768:8:1$LjgDXv5ICKquoLrK$427ded9aafc2dd9a4e761808800f1d024f7fa9862efc614d111152814fab721e417631b5f1d45efd6dc1ffa0426e8712e1cc54abaadb156037073c8a4711accf','2026-11-23 20:04:57',0,1,0,'2026-11-23 20:01:57','2026-11-23 20:01:57');
INSERT INTO "otps" VALUES(46,1,'login','scrypt:32768:8:1$wnVWfcgyebXXZAJq$a1727db35f591ef73e6dde80a6a323202be155b5d1b1350017e065a7c60563bd045ab31f6abf168581609f6b53764c2c7783728ec58e4a3fc956fe2f1ca821a3','2026-11-23 20:38:08',0,1,0,'2026-11-23 20:35:08','2026-11-23 20:35:08');
INSERT INTO "otps" VALUES(47,1,'login','scrypt:32768:8:1$CfY9MRRbPxSKnCGi$ac5e864c2b62a61f9c7d6315d796586ce04fe9076dab63ae758ac67828155308252d9c8b3dc708a05246d47b2e3aa72e588ce8e6762ec04624b1819a459c90a6','2026-11-23 20:39:59',0,1,0,'2026-11-23 20:36:59','2026-11-23 20:36:59');
INSERT INTO "otps" VALUES(48,1,'login','scrypt:32768:8:1$6qmu1VjRmE8DLga9$0245c9e0f3b033c79b76dfa2714b0b98536472767844dca014da4931919a4118f468043a272dad4daaf21147fa6e112b8b0b457140337cd40bcb52e888cf4e67','2026-11-23 20:58:14',0,1,0,'2026-11-23 20:55:15','2026-11-23 20:55:15');
INSERT INTO "otps" VALUES(49,6,'login','scrypt:32768:8:1$PWwqmcJGnIORXVw5$6a99fc97d7d99ac8bb4d0012c2954de337cebb56c85ade8b3be3a62cec9699d0e541c3d41dfbfc465b3524224278e697a60fd26fc41eac599ad3bdf0fbbe8612','2026-11-23 20:59:36',0,1,0,'2026-11-23 20:56:37','2026-11-23 20:56:37');
INSERT INTO "otps" VALUES(50,1,'login','scrypt:32768:8:1$ckyGcX2caRNj7VFu$9f60e554434a575cd41a9727afc3a0561cb48264c8225e5a9ba282e0f95475207e353887da65fd1ad74646c8c557c3a01f1fbbf9ef1680e1b9fe5b9b0088fa58','2026-11-23 21:13:06',0,1,0,'2026-11-23 21:10:07','2026-11-23 21:10:07');
INSERT INTO "otps" VALUES(51,6,'login','scrypt:32768:8:1$TH0Lia06UrjfEFk6$4bf3fc3507d86813be0d135205d300f4ea8401ecd1b54bee242e1f2d7b08345bcc4f3a5b2412c4b1c83075aca7388dac0ac620dcb6652db0509ebce9ac674378','2026-11-23 21:15:26',0,1,0,'2026-11-23 21:12:27','2026-11-23 21:12:27');
INSERT INTO "otps" VALUES(52,1,'login','scrypt:32768:8:1$woNsPYs0ibIQjDEq$b113cd181c70e91fc3f2960d09877c3a0db1123f8d8c47a789a2bd73ea0f0bd6e3898cc8785e9bee79e0520797b842ada63a87ac443d4e7688a0373f4449e1d6','2026-11-23 21:16:50',0,1,0,'2026-11-23 21:13:51','2026-11-23 21:13:51');
INSERT INTO "otps" VALUES(53,1,'login','scrypt:32768:8:1$JW7UYqqwYxteuJVq$7684503732479f6c617f868e684b7839de212d0cd72b71121ad4e92a85c7775bef6e4af7cb5b83409af5391d9691d52c7248cad234a5b69063d48b6224960267','2026-11-24 17:39:30',0,1,0,'2026-11-24 17:36:31','2026-11-24 17:36:31');
INSERT INTO "otps" VALUES(54,1,'login','scrypt:32768:8:1$GfLjxDoNWoDvRjtY$3ab61d741a4d7c56e7fcce3d9f7e9cd021eef73a740c9ad10711bc7b7ac2e20333a81d512e7d1fa7cc00f5a58d69c6ddd7d3ead7e571b8afc094db1ec165a951','2026-11-24 17:40:47',0,1,0,'2026-11-24 17:37:47','2026-11-24 17:37:47');
INSERT INTO "otps" VALUES(55,6,'login','scrypt:32768:8:1$hKvLPmXlCIsoNRMu$9bc688eef71ce79d0f283e91c73c92c48d2a8fba6580837ef085adea646d7c087e5132a67ee02f3eb2f50f464cbf0f517a368ae3a688ab77c38d98c4ee0edc3b','2026-11-24 17:43:16',0,1,0,'2026-11-24 17:40:17','2026-11-24 17:40:17');
INSERT INTO "otps" VALUES(56,6,'login','scrypt:32768:8:1$VEbdIvQ7aVKGJzVt$10b313c61f449c7e4b631f206b9d17b925e75b9685a5dced889f545c1139dda3d883a38db4a261b0ed707e801d8e691590299709d20ea38e32d1682f56eaaea6','2026-11-24 18:01:23',0,1,0,'2026-11-24 17:58:23','2026-11-24 17:58:23');
INSERT INTO "otps" VALUES(58,1,'login','scrypt:32768:8:1$QwQxlwo6UXjqGRiY$a8a47751db87a818032284acb29500139c756459069ac64ddf696617bef5da72dc80a7ee066a6df179a04213bb0715983c186bb1657e67ad232c63c77940a223','2026-11-24 18:13:55',0,1,0,'2026-11-24 18:10:55','2026-11-24 18:10:55');
INSERT INTO "otps" VALUES(60,1,'login','scrypt:32768:8:1$Ojlz6wCmiX9sV3L9$85a84384b1f890aaf580b0389e613147aa753ab3dea6b489b84f165e8f16f774e3e078db4e10f7a308c56bbe89f6602e58b3b1e3725fef285809b33cfeef5234','2026-11-24 18:51:21',0,1,0,'2026-11-24 18:48:21','2026-11-24 18:48:21');
INSERT INTO "otps" VALUES(61,6,'login','scrypt:32768:8:1$zmJ41xFqJzQBC3VU$988f43881e84598080312fba1fd5383b6bc046c1bb9ab3c6c438a6a026553f8dcb67df471f20fcd52d24aad5a11c3698e4a919495fdcb14af4e6f5b24d1fe770','2026-11-24 18:52:57',0,1,0,'2026-11-24 18:49:57','2026-11-24 18:49:57');
INSERT INTO "otps" VALUES(62,1,'login','scrypt:32768:8:1$slrYgwQwb7ULKH7O$4e2b5828c464d9c4163f523cf37772e6f7525e10bf1f42b432d4561521a9d5690320cfdfcd8c8463f5bdbc725c97633ccd592c9cd02c8a46cafd68d837fdde82','2026-11-24 18:54:21',0,1,0,'2026-11-24 18:51:21','2026-11-24 18:51:21');
INSERT INTO "otps" VALUES(63,1,'login','scrypt:32768:8:1$ySoCnkf27do4lKRI$5b3b5ceec09b01f5dc25dbfd0be49737344e1f094b08070dfb7b82f514177e5aca44920b6ea645d4617265f6d06d594c27919031a4eec6803495c89752cc84ab','2026-11-24 19:20:27',0,1,0,'2026-11-24 19:17:28','2026-11-24 19:17:28');
INSERT INTO "otps" VALUES(64,6,'login','scrypt:32768:8:1$T4bWb6jyHtphyqkh$c8e5d26c7a2dcbcf27c094970eacf653d18e10a285cd7e7a858b4f2a5750410aa3fef14b134856920a54ff982c7d9932f7b86260e536976d991f00d57319c124','2026-11-24 19:21:59',0,1,0,'2026-11-24 19:18:59','2026-11-24 19:18:59');
INSERT INTO "otps" VALUES(65,1,'login','scrypt:32768:8:1$ht2ECXwjL5BmzVRB$134803e356c8b2c4bdc77eafa32558d12eccb3109aec42eb4ea6114e204c6099a4ec1400bb6ddf2049819aa11c23e921fe332d1aae550c27d7f822e15e32ec83','2026-11-24 19:24:43',0,1,0,'2026-11-24 19:21:43','2026-11-24 19:21:43');
INSERT INTO "otps" VALUES(66,6,'login','scrypt:32768:8:1$vPl8eP5YV4hf5KYY$1a05b4fd1b28a767ea248a71c6d3e1422af73bec7d6a52349fd9d3bd0e4007ea3bd66dd52975abda0fdccf684ae7500bce4fc7af74ac6f1fcaa9a7478f357f32','2026-11-24 19:27:10',0,1,0,'2026-11-24 19:24:11','2026-11-24 19:24:11');
INSERT INTO "otps" VALUES(67,6,'login','scrypt:32768:8:1$3WCvYMsJjDxQz4Yj$195c9966198b5f56ae37487937e5b3327e5a28862c12d65a5c6d9c3ebf88287e0e519cc22e55683e6fbc23031fd68df1711396ac3a65584d4f89b025298aab47','2026-11-24 19:41:49',0,1,0,'2026-11-24 19:38:49','2026-11-24 19:38:49');
INSERT INTO "otps" VALUES(68,1,'login','scrypt:32768:8:1$Mkkvkp5W5E8uFijz$2b2b10b604afea15a3211662172fa099dd405ed928e4acf15a190381d0037ef573aead9826bd94b13793ef4938df997383754b2572591201309b5ffaf77da542','2026-11-24 19:44:39',0,1,0,'2026-11-24 19:41:39','2026-11-24 19:41:39');
INSERT INTO "otps" VALUES(69,1,'login','scrypt:32768:8:1$ejiwNoJVCVFKWARw$793f63c86e99e8145a07a4aef027884380a17af115ebf7b7ec1791503cdb632bf6b3c91f57dc268073afe0ae6917d2d58a07d411c6f57e2f13eab02c47e60184','2026-11-24 19:45:42',0,1,0,'2026-11-24 19:42:42','2026-11-24 19:42:42');
INSERT INTO "otps" VALUES(70,1,'login','scrypt:32768:8:1$FQJia42pNPyvc1Jz$0fe46d1ca68b67d8b2799c07f465dbf5dca27e63cb0f1164f0b14674e190888fe8a0ef055c05e0701010c7ff6b70df561b32328684861cf84d89aa500a736bd3','2026-11-24 19:47:01',0,1,0,'2026-11-24 19:44:01','2026-11-24 19:44:01');
INSERT INTO "otps" VALUES(71,6,'login','scrypt:32768:8:1$zvxOn3frzifVRClp$95b03d0c9426090d9c0eebf400546c2fecce1763d5b0e892c6f5fdf4a66a6aa1a644962025d6ae023b8c8cd3ade72700ffe7c7a58029abda5f31af9060cd8cad','2026-11-24 19:50:26',0,1,0,'2026-11-24 19:47:27','2026-11-24 19:47:27');
INSERT INTO "otps" VALUES(72,6,'login','scrypt:32768:8:1$VoVEoQO8TcMn5W1R$f4970ab8cbdc331a50dbb1fedc53152f8eb460e6a9e28e1bb9304954ba249c95fde38a8087a4b056fd35623954db6c60164b2a48a6bb722eae8ca19384f83c6e','2026-11-24 20:17:25',0,1,0,'2026-11-24 20:14:26','2026-11-24 20:14:26');
INSERT INTO "otps" VALUES(73,6,'login','scrypt:32768:8:1$yqD4CHaRKAG7yBf4$4969381c1715fd6c05b154b8ad20657b9cbcfd09672cb61d31ee7de321e52debb3e220ac6b87239c3bcd677c11ea77e026c9734e9fca866aa71225fadc4ad362','2026-11-24 20:28:03',0,1,0,'2026-11-24 20:25:04','2026-11-24 20:25:04');
INSERT INTO "otps" VALUES(75,6,'login','scrypt:32768:8:1$CCs7qOf3lfUTE6VE$23f8ed67ab0182ab54be27b8dccf48c076971a0934016e89d485ed5f5f2df564ce8356b3dca856d90ab36180511071aa8f02e7e5424deb5d5501984072736993','2026-11-25 02:23:44',1,1,0,'2026-11-25 02:20:45','2026-11-25 02:20:45');
INSERT INTO "otps" VALUES(76,6,'login','scrypt:32768:8:1$axuMx0RmtRBlnkjf$14fc1c6f0aa3f7786fcbc0b3c01ecee203e36daa31a337830d000231da9976a88fee0644e834deb344f84fd50d342b90c6848f05542a80d82580d0cd808b2344','2026-11-25 02:24:34',0,1,0,'2026-11-25 02:21:35','2026-11-25 02:21:35');
INSERT INTO "otps" VALUES(78,6,'login','scrypt:32768:8:1$SxHPcjep040aa3rm$daf17e88de8529b201db4cc1d987c8c234a0cc8d9548074d7b1ca2253689849a6a4a33664690d1bf2891ff50e761dccbe50c637b36e1bab1a7dcd9ce65a34acc','2026-11-25 02:51:57',0,1,0,'2026-11-25 02:48:57','2026-11-25 02:48:57');
INSERT INTO "otps" VALUES(79,6,'login','scrypt:32768:8:1$OIfGtffUORnybzbL$a7cd5cd63921aa2d59f3f1e623c08d12023ec20388ba8ccae743f7b0fe469844c8b2545e46c95e9f39c65a8dcd01f7ba15fdbda20864f6a857ac206bc723526f','2026-11-25 02:53:04',0,1,0,'2026-11-25 02:50:05','2026-11-25 02:50:05');
INSERT INTO "otps" VALUES(80,6,'login','scrypt:32768:8:1$tog2ZPx27iXZwZSE$f0bb32f75e4ddafc808fe8be29493f06697022c71269f0e2a11cced5504fd3cc868c616c11fa01794afb5c83469381c54ff9700b976af1f652ce2dc748e71bff','2026-11-25 03:33:37',0,1,0,'2026-11-25 03:30:38','2026-11-25 03:30:38');
INSERT INTO "otps" VALUES(81,6,'login','scrypt:32768:8:1$JzZoIqtsjOtF6Vmp$b7000a9baf9551ea997adedfea43233351d1f14506e9bc62918584fbdf0a53df4ebf2cac4d40458053a6a40b06cb14d717a8b91cfcc5b7930f2c34d7a2466864','2026-11-25 03:33:38',0,1,0,'2026-11-25 03:30:38','2026-11-25 03:30:38');
INSERT INTO "otps" VALUES(82,6,'login','scrypt:32768:8:1$5LZNaag1PUkNoPpu$bed6bff7672fe024c358bfa9ca2825f56fbf2245f621f95e0623ca7e6bba278c98354a45244e0ccca1c4e6a23ca9a32119d567eccde55560f5038da80277dca8','2026-11-25 03:34:35',0,1,0,'2026-11-25 03:31:36','2026-11-25 03:31:36');
CREATE TABLE password_history (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        user_id INTEGER NOT NULL,
        password_hash TEXT NOT NULL,
        created_at TEXT DEFAULT CURRENT_TIMESTAMP
    );
INSERT INTO "password_history" VALUES(16,1,'scrypt:32768:8:1$PwoyMJQZY68jq2CD$a52764048e26167e6538acc9fafaba12ac8d13ac7b819ca1ef9868d255f9d8458df2fe1011f976dbcbaa1f4d8c44efccdb17f5da2d2dc99b179f8c3d15ab3e85','2026-11-20 12:14:03');
INSERT INTO "password_history" VALUES(25,6,'scrypt:32768:8:1$swxP0SRWg6z8NQp2$f2ac4a4e0939024b5a6e1f00fa211a5a36015e43418715071948a5b9578e99bf40b88a370179f137e5f2e6503fa979ee1734e258b4eab8b012cd3d4dbebd006e','2026-11-23 06:11:31');
INSERT INTO "password_history" VALUES(26,6,'scrypt:32768:8:1$Gh3UMeq5i4pU7Hkp$854f66a884c59be8a64538feeeac9575ec8cb1f99472ad60ec5aebc76d868920f7baf67297ef45aa63d52aaf18dad5ce0f7260dff01387f15bd482ddff9bc11a','2026-11-23 18:26:24');
INSERT INTO "password_history" VALUES(27,23,'scrypt:32768:8:1$2rACLLe4vBDjRpO3$27baec10632fd50bada8354b424abf026c105d24996d1f0a55b921e89882c9e4d8de0c963ac182f133468104dec018b021ce7cab125d9c494ff515517e7143a5','2026-11-25 03:35:17');
INSERT INTO "password_history" VALUES(28,24,'scrypt:32768:8:1$WUnKkG3DOlTM3dqv$453901a52c2b19d9b4c9366a952c5968bac1c5d254104767f87383f579f4ed65671c9d46499bac3bb2e3feca0f60c36782a34a79b999b3b27768926988fca4e7','2026-11-25 03:35:18');
CREATE TABLE resort_requests (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        user_id INTEGER NOT NULL,
        venue_key TEXT NOT NULL,
        venue_name TEXT NOT NULL,
        venue_location TEXT NOT NULL,
        venue_price INTEGER NOT NULL,
        status TEXT NOT NULL DEFAULT 'pending',
        created_at TEXT DEFAULT CURRENT_TIMESTAMP,
        decided_at TEXT,
        decided_by INTEGER,
        decision_note TEXT
    , user_notified_at TEXT, reservation_date TEXT, completed_at TEXT);
CREATE TABLE security_flags (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        pattern TEXT NOT NULL,
        target TEXT NOT NULL,
        details TEXT,
        flag_date TEXT NOT NULL,
        created_at TEXT DEFAULT CURRENT_TIMESTAMP,
        UNIQUE(pattern, target, flag_date)
    );
INSERT INTO "security_flags" VALUES(9,'IP_OVER_THRESHOLD','127.0.0.1','14 failures, 3 usernames','2026-11-24','2026-11-23 20:26:34');
INSERT INTO "security_flags" VALUES(10,'OFF_HOURS_LOGIN','shanahjoy','log-in at 02:38 PHT','2026-11-24','2026-11-23 20:26:34');
CREATE TABLE sessions (
        sid TEXT PRIMARY KEY,
        data TEXT NOT NULL,
        last_activity REAL NOT NULL,
        absolute_expiry REAL NOT NULL
    );
INSERT INTO "sessions" VALUES('krH95DSjZdBgraDtkkf5nuh35HX66wrxjFWavDAFkMw','{"csrf": "rBKpRAX5UqeArm26ROTXMz-kP11T3vClaoiHWC8Nwxw"}',1.795186254218372345e+09,1.795186734218372345e+09);
INSERT INTO "sessions" VALUES('2BJYUknjT9V1699VTdDxrqTW_J-EwDHP3b2UMRmtcDo','{"csrf": "Vj8eM8qd9fagQhLjuuX_2IetUSPuk-4OkGPUkuuHAgI"}',1.79518625435371685e+09,1.79518673435371685e+09);
INSERT INTO "sessions" VALUES('fKBwCFe1DnOyMPbz5Xwu2EOmonDzQE10hvUgW-biVF0','{"csrf": "Rh-f4KAcSF3r4aHulu4A9ZVHuoDM12OItXg_A51QoxM"}',1.795325791789606095e+09,1.795326271789606095e+09);
INSERT INTO "sessions" VALUES('dxaSsSWZRRmuP4co3Pd2pLY3A5Z7E9uKiq52xv7P-LA','{"csrf": "2QS_Ne529aVpmoMStNvu75fEp7XLViW70m5mLyIwxoE"}',1.795326736521910668e+09,1.795327216521910668e+09);
INSERT INTO "sessions" VALUES('k9HDMBB40EgXKEaCAW12IO3tJea8TL29ogeTzoT5L-c','{"csrf": "v14QRB1lKaAW1OOa33R7TsfTKI9auciSC4hWcZqqLks"}',1.795327878612917901e+09,1.795328358612917901e+09);
INSERT INTO "sessions" VALUES('mulTLm9ap3w404h-qnqpRGzdVaWD6L0qmf5boqpLlns','{"csrf": "b0TpX14y9Fv1BUo2CXNnU2ugyAkwEkIZ8Zl0IZ-x2Yc"}',1.795327906030645847e+09,1.795328386030645847e+09);
INSERT INTO "sessions" VALUES('PkdnsG0yJFdm_9fnPvBIDji1CRfFB_Lu750YLseP-QE','{"csrf": "nIb-8p5zSrfFIJp0vQSa_uEQHqrEUdswPS2ejPfbPO4"}',1.795327906950936318e+09,1.795328386950936318e+09);
INSERT INTO "sessions" VALUES('oDgTYA9lrjl3QIKY0WDknO6owCXq2wgL1rkPbCIxfDs','{"csrf": "Tn4M3dlBBSw9SCu0aTBD1trf7LnNACLb7NVkF5By1AQ"}',1.795327906703042031e+09,1.795328386703042031e+09);
INSERT INTO "sessions" VALUES('no6vHtJ1xuk4w0iOuKtUvisYXf2zvsJabw3g8OS8eTU','{"csrf": "8mb9YBPubcObcw-IP1CZl9gKuWhzihvdZzWDNwYqagw", "captcha_login": "", "last_login_username": "juandelacruz97", "login_failed": 1, "flashes": [{"message": "Invalid username or password.", "category": "error"}]}',1.795328091185396433e+09,1.795328571185396433e+09);
INSERT INTO "sessions" VALUES('JsKpEX-40nrHkjPJxlkQ3sZDn_LT45vmGiv_Xse4Gz4','{"csrf": "xn8GR2WaCweUg-tp1RiHkHg3YE_U8g1-JWTol3IC-Zo", "captcha_login": "", "last_login_username": "admin", "otp_context": {"user_id": 1, "purpose": "login", "email": "sja.shanahjoyatienza@gmail.com", "name": "Admin", "role": "admin", "remember": false}}',1.795328153342517852e+09,1.795328633342517852e+09);
INSERT INTO "sessions" VALUES('fMNfnDn334CqWJFCvV-WeaZGFaPBjx9sND8skYPziMw','{"csrf": "Sx9DOhciTiUzCwsCS646AU8zrcAkWuC7d08UXhPTaVc"}',1.795329244953641177e+09,1.795329724953641177e+09);
INSERT INTO "sessions" VALUES('8JugaqjHaXFOr83ZTlJw9seDdIUitRs2gcZR_uLYfkE','{"csrf": "8VWCzmvkcwmo7prbGjluXBZ7_GPz2sEF1nDgb3NCmbY"}',1.795329258752870799e+09,1.795329738752870799e+09);
INSERT INTO "sessions" VALUES('2SdQqw7H7p_wf2wT5PyGPzxN5QzH3jYky1P1jRb9NYE','{"csrf": "k6SzXP3V1ISLVfwXzlUJ8OC-sgvel7c_SuFn-Q2Sdoc"}',1.795329277674674749e+09,1.795329757674674749e+09);
INSERT INTO "sessions" VALUES('xofdgYuu3GejY6YykAROEz46ieS3X1i6wHxPPiYOBg8','{"csrf": "zhSFbDgerf15zHo2A5EMmjDRvEj8oKeaEvU40BADZNI", "captcha_login": "WZEV5"}',1.795329323420595885e+09,1.795329803420595885e+09);
INSERT INTO "sessions" VALUES('FZIumpSbqQxAzfVXQ27nr-iFGbg5x4ZIoARTXKVpT_I','{"csrf": "cgxEzImA0OyawynThXE7lv-2EKXd32naBkWZ1BgYSak"}',1.795329363710343361e+09,1.795329843710343361e+09);
INSERT INTO "sessions" VALUES('WMINA7F2D5ROWy93YJVM7fjNz-M4-QTGYrmFO-bXhnA','{"csrf": "7dxe4J5GptgdDNixpFxhqqzhS-g-HfJsK2klg6F3_BA"}',1.795329364312188149e+09,1.795329844312188149e+09);
INSERT INTO "sessions" VALUES('o5oYb1KpQjwVU80RG9S9Vmm5UcapVWn8nD0MUxEK4vc','{"csrf": "o7pOC1-ojHKfcnhKYP-sA-otJzL_CgfEyyhk0kuynX0"}',1795329364.13219,1795329844.13219);
INSERT INTO "sessions" VALUES('hSJpxQRo5CuEawjVfd-cknc2vlbpCbkqtyguGzkX1CA','{"csrf": "_IJT6hUD_nnOChx0P3tlyuJWvefd26tCrq8_OVpoKsQ"}',1.795329768371277332e+09,1.795330248371277332e+09);
INSERT INTO "sessions" VALUES('FtHwn8dm5gMsqffBS4toMMYO37liiE91254A0ChWV4Q','{"captcha_login": "PTXAL"}',1.795330300049047232e+09,1.795330780049047232e+09);
INSERT INTO "sessions" VALUES('TQ8T1Fqgx-K9doZK5uNxLuHiY-MiNbQA2Lrzij0srKA','{"captcha_register": "5TEBA", "csrf": "4aKmC8TxfXCPxj9rhge6TpDPWdV_Yx-fg-4wW6TCinQ"}',1.795330300584772587e+09,1.795330780584772587e+09);
INSERT INTO "sessions" VALUES('qrVoIpCfLTTmhM58x5avfTtc-4NCBiiuI0lJTyNe-vc','{"csrf": "BoTF-Kr9hBvpSy1eVIPuam_Da-QkDXKrkT19Kc5SMHw"}',1.79533157625071597e+09,1.79533205625071597e+09);
INSERT INTO "sessions" VALUES('YjEwFV0i1wjOiTnk5OOftNAR3D8eCL6OGxkpdqxWWL8','{"csrf": "_lyGuEprqkjFgxb7gOHGwAntps5KIRH5aqA6UFsgJ0I"}',1.795331577232213258e+09,1.795332057232213258e+09);
INSERT INTO "sessions" VALUES('BFi2N5iMtKDnLSBHfT61TSfIbhzTJXgBSFvjn3a9Sgs','{"csrf": "HijruOKp9NehiIO8IBBI9o-w_jW5pqzUR9wV1rJ25NI"}',1.795331580850882531e+09,1.795332060850882531e+09);
INSERT INTO "sessions" VALUES('fu_y9l-JId7gXjUhygCVkJKyYXwabCx6a5mraAEr_oU','{"flashes": [{"message": "Please log in to access your dashboard.", "category": "error"}]}',1795331583.13311,1795332063.13311);
INSERT INTO "sessions" VALUES('7cDyFRmELsx0TKDhpfpi6lBC9PtZS22bPOGqTfdF7nQ','{"csrf": "ORtq1GExiwL57KxudZ8aL5dtfZ79ziUFUxlbdxSafJA"}',1.79533158660934186e+09,1.79533206660934186e+09);
INSERT INTO "sessions" VALUES('OSyb1XN5TDfGHQDoXOropAac-VuGcG3p6f_5W_iBQps','{"captcha_login": "4K8RK"}',1.795331587771543265e+09,1.795332067771543265e+09);
INSERT INTO "sessions" VALUES('CzFDo9SUEBMNH8t0-9kz6uJWeXeEVcXOd5OgXdQXvwg','{"csrf": "Hgr056CaTTVB5kUxIMvZmKVOBIsTh9JMXe-TuUbdWdQ", "captcha_login": "", "flashes": [{"message": "Please complete the CAPTCHA to prove you are not a robot.", "category": "error"}]}',1.795331692222465038e+09,1.795332172222465038e+09);
INSERT INTO "sessions" VALUES('6mlTskf2FluX5f0zFvdouXJhRHcjnXuhSOKYbodl2hg','{"csrf": "MZ7K825xUN1u-TVeaVQXe3nnpYb4PQpOvS6uUwVMq3U"}',1.795331717444966555e+09,1.795332197444966555e+09);
INSERT INTO "sessions" VALUES('_fMnah5TaZ2KORBPDinxe4POBOTXlrtQf-GQ3nxGnJc','{"csrf": "E-e93C9VZoP3ckT3JAGFT8v_i31_MGDDx_XyhdZM_IM"}',1.795332081948305369e+09,1.795332561948305369e+09);
INSERT INTO "sessions" VALUES('H48djwgdNtnU0NIvZ_DpzJ49ihGhtXxSpSfZVvPtnZk','{"csrf": "5oU-FewlDOoNGs4FZdqbOWWq9JDEnPkiyoKS3qrtIt8"}',1.795332131079452753e+09,1.795332611079452753e+09);
INSERT INTO "sessions" VALUES('mQ8H9cidFn8S0QJGtd3IQ8hkSEWDZsQtbvDmcgE_6CE','{"csrf": "FG3Wrn9vFEniTrq1_1yN6AfwgQ0c-oY8HUjrzI6c1io"}',1.79533213155221057e+09,1.79533261155221057e+09);
INSERT INTO "sessions" VALUES('OCcdfgiAquZqyueZ-JCPY0hnoSnHHwVGDO-Wff6yOdA','{"csrf": "FRUyG2surQe1FDDvfhG8f14tA3PG3H1s2DeYfeX0UDE"}',1.795332132062273503e+09,1.795332612062273503e+09);
INSERT INTO "sessions" VALUES('35IFhMmQCRELhlpwyXo9giuRaMuSqQPSwKuY0Ov_tbE','{"flashes": [{"message": "Please log in to access your dashboard.", "category": "error"}]}',1.795332134185474395e+09,1.795332614185474395e+09);
INSERT INTO "sessions" VALUES('07jXM-fYvUOSi3auiw9CCaHcmjP7smgTmwW8Hd0v7Cg','{"csrf": "8Llrqku0MI0J_1CrxhwhEEKqrA9TL92WnP4y9e-xWi8"}',1.795332135269670248e+09,1.795332615269670248e+09);
INSERT INTO "sessions" VALUES('9-ndFYbHjkNQMvH1RAP_cSqQ5bp9FNchdZUttn_-a9I','{"captcha_login": "QZ38A"}',1.795332136145785571e+09,1.795332616145785571e+09);
INSERT INTO "sessions" VALUES('YVcHxj8FetqK50aAzNcuJHaSaahLcTk1h5mXsgw0VYQ','{"captcha_register": "G5R27"}',1.795332136586962939e+09,1.795332616586962939e+09);
INSERT INTO "sessions" VALUES('M8Yi9ma7H1qEZQSRMW29ciViashuaFyjrcJUOP-mhSM','{"csrf": "vHeZ1QoVtI66orGVP6PDOa0WHXjFBDMitY9P-Tyd1Y4"}',1.795333551797824859e+09,1.795334031797824859e+09);
INSERT INTO "sessions" VALUES('Fpx_aSFFJhBz2oBE58RkCVTnzZhzRgraZ6bo-nBK3sg','{"csrf": "ysWNRTwhUPTTA4FD4rJdZNdKlPyHgCHL41d0i3OvbcA"}',1.795333638341090679e+09,1.795334118341090679e+09);
INSERT INTO "sessions" VALUES('JeCYYpclPVKhVZNjuo2G7BIaObwtEz96X6T6j_Dnvik','{"csrf": "aS_JmZwuJp8JbqnRk8E2g3yNr-eV1gqpV6XLAQSjoR4"}',1.795333666364711999e+09,1.795334146364711999e+09);
INSERT INTO "sessions" VALUES('6RdHbldVeVQQTfS9b98r12zsk5sLTCwdsvmaTkjzevo','{"csrf": "u4OnZaNxpLvv1-LC4nmJGUJO5q4c9kASLRtXQfTrWgM"}',1.795333697369676828e+09,1.795334177369676828e+09);
INSERT INTO "sessions" VALUES('n-V2OSU4gmP-6CslgLOGfl37s2OW2cqXIMc21x3FFJQ','{"csrf": "IjPa3ALJW2r4-OFCCkKOmaWDw8VGByoh6yNzjU5M0ro", "captcha_login": "F9K67", "last_login_username": "no_such_user", "login_failed": 1}',1.795333955962306738e+09,1.795334435962306738e+09);
INSERT INTO "sessions" VALUES('RdtnekKMC161FI3PrEwguRPuY4CvVXU4qe7ARxxQVzc','{"csrf": "sFWSUSUWYkGcbbECj1VyTPma6wfUC8g9sWTMjkRsWnw"}',1.795333747468029022e+09,1.795334227468029022e+09);
INSERT INTO "sessions" VALUES('69KRCYm68F61Dcup5lsy7kUpux_dfVZOORJUirNa408','{"csrf": "Za0c7ioX3qQIvkyxsO12i2KDN8643Jc0GUYCU4Igf-0", "captcha_login": ""}',1.795333871870419025e+09,1.795334351870419025e+09);
INSERT INTO "sessions" VALUES('XVkacZQN2UdKneha83zd6wyKjyn6LorhsxNCNfkwHN4','{"csrf": "HqAPU7rWbeFA0C9JEZAcqwXRDKoJCeg8S5yVEVmnrcU", "captcha_login": ""}',1.79533387238898921e+09,1.79533435238898921e+09);
INSERT INTO "sessions" VALUES('k2vnOMAbWl9E5TX2i79tkI11sSK1Jp3SEvcMQI0bT5I','{"csrf": "deHmXky2r7jabLColrVIS80f7zyMYaEgJ3-AjaBk4B8", "captcha_login": "", "last_login_username": "no_such_user", "login_failed": 1}',1.795333893619462728e+09,1.795334373619462728e+09);
INSERT INTO "sessions" VALUES('-GOA_N6lNAHOANVBCL3_pMiC27zoGLYmxyRzyx2TPew','{"csrf": "fIrxumd8K13FUPLA7Pz5vlLKyELM49Ss0b-BBuXmK48", "captcha_login": ""}',1.795333893981082916e+09,1.795334373981082916e+09);
INSERT INTO "sessions" VALUES('pZyBX8Pj-iEwAbDk-qJ8aPp60Ill7hVBkNLjM7430fE','{"csrf": "lIdGco1Uq-hoAbeEP3nU7HDiIlgftaeBF5dF75F1uUo", "captcha_login": "", "last_login_username": "no_such_user", "login_failed": 1}',1.795334051574709416e+09,1.795334531574709416e+09);
INSERT INTO "sessions" VALUES('HXDFNRS_K3IH81S3cvsyEt23_eIkv_7jSNT5uTKNU04','{"csrf": "TPuX7sFYQwOFhSSKNvlStq3yNLCu_Md6z0MJmFRh3-o", "captcha_login": "", "last_login_username": "no_such_user", "login_failed": 1}',1.795334053536150694e+09,1.795334533536150694e+09);
INSERT INTO "sessions" VALUES('76NUWdMqox7X0ZXTetPKYhwPHuaFfuUDaskTHEVQRBM','{"csrf": "fjtFb-jYXh5mSpaBZWljo-Q9IWOVSmEixgPpyTft4To", "captcha_login": "", "last_login_username": "no_such_user", "login_failed": 1}',1.795334055460530281e+09,1.795334535460530281e+09);
INSERT INTO "sessions" VALUES('IzUNvuwE_ItrWrHynExeIUxW4I-2FFIRIiJLTz5pL_A','{"csrf": "-mpNrZEsG4LvhmTTYIPscC_POY_mitHPdwvswoWqBWA", "captcha_login": ""}',1.795334057218432427e+09,1.795334537218432427e+09);
INSERT INTO "sessions" VALUES('q34EE10mzonSaQ1aDDcgSVAmXyP9qKaniD3Kj01Yhfk','{"csrf": "_9Tk-Ytk1yAMTSBj02SIcAkzd4FF3a-M2eSis15urIU", "captcha_login": ""}',1.79533530449664545e+09,1.79533578449664545e+09);
INSERT INTO "sessions" VALUES('kByhk20oTKmh6cGIbT65X2rIifla4XKm-LTPkAI7jjM','{"csrf": "haMJaqRdxivfXuGuNWZEM0YXkx4k1rlBoNvQyjdLcp4", "captcha_login": "", "last_login_username": "no_such_user", "login_failed": 1}',1.795410470673965455e+09,1.795410950673965455e+09);
INSERT INTO "sessions" VALUES('WXfDBdEHBMXXA6ykydfEj1kxCo6LrLI935Asi0sWr0E','{"csrf": "AB757f8vMhZszfQHYvuNO1f93Ab1SNWPH1GTL5lFKIw", "captcha_login": ""}',1.795410470976310254e+09,1.795410950976310254e+09);
INSERT INTO "sessions" VALUES('O22zpDixgY8HNBAXFw636gDEQUU-f6B_4jgyDU5f-Bg','{"csrf": "L2NJ_pRK-fwGfP8nsAee9tCYW5xrMJ7EKrC5DTJcTH4"}',1.795410539017448903e+09,1.795411019017448903e+09);
INSERT INTO "sessions" VALUES('I5MNz40Q9iyvArDT9Vl9mycJhKIfiOGz-7VYtWvQlbk','{"csrf": "uKX4S-C8MUosx3lTqB1mR79-kiMH74rI6P0iaKRzbLI"}',1.795410539624916076e+09,1.795411019624916076e+09);
INSERT INTO "sessions" VALUES('zsOO7_Lilc453EB0yk5NMkFt5eBpnnBttFlCMpNn9NU','{"csrf": "kIu_hCnq6Bm8ca1CTCjtxYP6Ps4v2AZSyibFB10auyw"}',1.795410539996253013e+09,1.795411019996253013e+09);
INSERT INTO "sessions" VALUES('x94-Cvf4XscbiIVaHH6J3dilCwY1ic5sb-SZPz93lVA','{"csrf": "EiGqnzXQd44UA7QDjeFMJXd-5NWJxlmsvxheFv-yOLw"}',1.795410540611863851e+09,1.795411020611863851e+09);
INSERT INTO "sessions" VALUES('jjO_8nv9TnlI1hoSLCiEWsUrOBQD2BZ_4YcbDzkXwo8','{"csrf": "kMSPwKF7lldqUNQF4yTcbhTQtLuM7NwsK65iMqUnQOQ"}',1.795410541160907984e+09,1.795411021160907984e+09);
INSERT INTO "sessions" VALUES('eE7HI6s9ckhuv2ypVF1GEZlegMqJoEDay1t5sHs38c8','{"csrf": "OirV8qM3kFWoJXUw13eXCSw3p4VxblzNQOwzNA0wL_8"}',1795410640.01638,1795411120.01638);
INSERT INTO "sessions" VALUES('qOJBBwedB6hnxPBqGZ1u18tWGvknie_XXOPXnddwnk0','{"csrf": "aNv4l0WkE1dvXipg6nqPQh3PiSdn0bDnWsUE_cNUNR4"}',1.795410641043034554e+09,1.795411121043034554e+09);
INSERT INTO "sessions" VALUES('MBwIkbFMchcdkr_XbwdUCJ-r_5yj4awRsEbJ_PVNiZg','{"csrf": "o_t6YzZ98jHbBJLZJJp_UMkkFEnmDxt1Vzjr7eOCmxs"}',1.79541151929765749e+09,1.79541199929765749e+09);
INSERT INTO "sessions" VALUES('zJCnU0c-zA-sKE8H-oWy9nF7sDpdz4EBdEipMVp-60c','{"csrf": "V_hJXbofeQ0Z7SOzKF1Ukcja9_9qA8G0NihoQ6OQY7Y", "captcha_login": "14", "captcha_q_login": "8 + 6 = ?", "captcha_admin": "9", "captcha_q_admin": "3 + 6 = ?", "captcha_register": "10", "captcha_q_register": "7 + 3 = ?", "captcha_forgot": "0", "captcha_q_forgot": "3 - 3 = ?"}',1.795411726596617221e+09,1.795412206596617221e+09);
INSERT INTO "sessions" VALUES('UNtb89fpVx-rXU1J2uDYAkJFy5auedNdDsym0sa29sw','{"csrf": "3T3tzODMYfi_kznkWHvoHVpyRfltjklifFl-OExBlP8", "captcha_login": "", "last_login_username": "no_such_user", "login_failed": 1}',1.795411554523764134e+09,1.795412034523764134e+09);
INSERT INTO "sessions" VALUES('ZphMjmxntdpdSNlpBZVwS0D9CnUZOGaJMFm4dTR1-FU','{"csrf": "mNHYQFeFt_fXJfAFcF6rLPuqfRaYfXI6HYoPgM7jEdc", "captcha_login": ""}',1.795411557643522501e+09,1.795412037643522501e+09);
INSERT INTO "sessions" VALUES('j1KVqZ0QM81cD4ZCddZEkDevR1T7o4bnTbVFl_CgxIM','{"captcha_login": "1", "captcha_q_login": "3 - 2 = ?", "captcha_admin": "6", "captcha_q_admin": "2 + 4 = ?", "captcha_register": "10", "captcha_q_register": "2 + 8 = ?", "captcha_forgot": "15", "captcha_q_forgot": "6 + 9 = ?", "csrf": "QJWG9-UMi-Me1PhEPLqnn0WBxbosqJRZpb4Bsq9uRdI", "last_login_username": "no_such_user", "login_failed": 1}',1.795411701970366477e+09,1.795412181970366477e+09);
INSERT INTO "sessions" VALUES('b4olt5PvOtVcCmLMmweBOHsQITWjVCXx7Qbl8oi5fAQ','{"captcha_login": "4", "captcha_q_login": "3 + 1 = ?", "captcha_admin": "5", "captcha_q_admin": "1 + 4 = ?", "captcha_register": "14", "captcha_q_register": "9 + 5 = ?", "captcha_forgot": "3", "captcha_q_forgot": "2 + 1 = ?", "csrf": "3ZV-6nIah8wDLXHp6AvBfX1HW-seBNnx1YKVeZYMMj4"}',1.795412257102435111e+09,1.795412737102435111e+09);
INSERT INTO "sessions" VALUES('vbCH5gC6LYxYDzazW4U56r7Ype6m1RlBMv1b-rxBet8','{"captcha_login": "1", "captcha_q_login": "5 - 4 = ?", "captcha_admin": "3", "captcha_q_admin": "1 + 2 = ?", "captcha_register": "7", "captcha_q_register": "3 + 4 = ?", "captcha_forgot": "12", "captcha_q_forgot": "4 + 8 = ?", "csrf": "9F7Q5jEp5nXRo3kECW2l6t_WQYh3iUMxMLBGefveEKE", "last_login_username": "no_such_user", "login_failed": 1}',1.795412285171512842e+09,1.795412765171512842e+09);
INSERT INTO "sessions" VALUES('_JFJGlm2OY132zFYzygrOkLN1XGxKMnn9OipOVj4-Ew','{"captcha_login": "7", "captcha_q_login": "4 + 3 = ?", "captcha_admin": "12", "captcha_q_admin": "9 + 3 = ?", "captcha_register": "4", "captcha_q_register": "2 + 2 = ?", "captcha_forgot": "12", "captcha_q_forgot": "7 + 5 = ?", "csrf": "j5_lOz-4_DB_8F73c7bsZJ0gUvNnIdC-ROgEZa5GEXI", "last_login_username": "shanahjoy", "login_failed": 1}',1.795413306915686131e+09,1.795413786915686131e+09);
INSERT INTO "sessions" VALUES('FWoRlL6Fl9zOx5YRKSweaMQwP4x-jhfSQXNyUf47-xM','{"captcha_login": "15", "captcha_q_login": "6 + 9 = ?", "captcha_admin": "2", "captcha_q_admin": "9 - 7 = ?", "captcha_register": "6", "captcha_q_register": "3 + 3 = ?", "captcha_forgot": "8", "captcha_q_forgot": "5 + 3 = ?", "csrf": "sFPvmgzCEdtKDT8fnkKiwz_jfrlcfKJ-NjLTnB_jjq0", "last_login_username": "shanahjoy", "otp_context": {"user_id": 6, "purpose": "login", "email": "sja.shanahjoyatienza@gmail.com", "name": "sja", "role": "user", "remember": false}}',1.795414322396747589e+09,1.795414802396747589e+09);
INSERT INTO "sessions" VALUES('VNiTsnfZ0AnCOvtqqGigBkJEMsg6XSA5XPRWd9ekQiA','{"captcha_login": "1", "captcha_q_login": "2 - 1 = ?", "captcha_admin": "5", "captcha_q_admin": "3 + 2 = ?", "captcha_register": "5", "captcha_q_register": "9 - 4 = ?", "captcha_forgot": "7", "captcha_q_forgot": "9 - 2 = ?", "csrf": "fXomCtu6K-J3Sljd3VKUdM1iyRsEv1rKgXO3lpiQ5PI", "last_login_username": "shanahjoy", "otp_context": {"user_id": 6, "purpose": "login", "email": "sja.shanahjoyatienza@gmail.com", "name": "sja", "role": "user", "remember": false}}',1.795417885413795948e+09,1.795418365413795948e+09);
INSERT INTO "sessions" VALUES('eJ0oV1RLdbNrgiv_i-ipk91ocujYwZUUBrbntmXLUPw','{"captcha_login": "15", "captcha_q_login": "8 + 7 = ?", "captcha_admin": "4", "captcha_q_admin": "7 - 3 = ?", "captcha_register": "1", "captcha_q_register": "9 - 8 = ?", "captcha_forgot": "0", "captcha_q_forgot": "7 - 7 = ?", "csrf": "Kh41uz6NM6m0ENkQXBuURGxnTdTjafZ53roPz_Jo05o", "last_login_username": "shanahjoy", "otp_context": {"user_id": 6, "purpose": "login", "email": "sja.shanahjoyatienza@gmail.com", "name": "sja", "role": "user", "remember": false}}',1.795457585426721811e+09,1.795458065426721811e+09);
INSERT INTO "sessions" VALUES('TYSymfcjI2g0Fhxm-pJOnHi9PNOzCcE6TVyZ13QjHgY','{"captcha_login": "9", "captcha_q_login": "2 + 7 = ?", "captcha_admin": "0", "captcha_q_admin": "5 - 5 = ?", "captcha_register": "7", "captcha_q_register": "8 - 1 = ?", "captcha_forgot": "18", "captcha_q_forgot": "9 + 9 = ?", "csrf": "B3eTVI3Pr4VwF9RkohWH_KWWBGNdpTnhlVNxY1TQ6FE"}',1.795457585760272979e+09,1.795458065760272979e+09);
INSERT INTO "sessions" VALUES('qVRcoi4NG0FCeASIZl2JVqYdeA28dT8TFzomNF_TOkY','{"captcha_login": "17", "captcha_q_login": "8 + 9 = ?", "captcha_admin": "12", "captcha_q_admin": "3 + 9 = ?", "captcha_register": "8", "captcha_q_register": "7 + 1 = ?", "captcha_forgot": "10", "captcha_q_forgot": "9 + 1 = ?", "csrf": "Hh7amU317Ux-dhjfeof8saGnMHl8yqVlNMvK8zEBfsY", "last_login_username": "shanahjoy", "otp_context": {"user_id": 6, "purpose": "login", "email": "sja.shanahjoyatienza@gmail.com", "name": "sja", "role": "user", "remember": false}}',1.795458439582280636e+09,1.795458919582280636e+09);
INSERT INTO "sessions" VALUES('1HwVX5LKCh_gn0MjAatTbkcqPFGQILs4stbb05nL5VM','{"captcha_login": "12", "captcha_q_login": "4 + 8 = ?", "captcha_admin": "4", "captcha_q_admin": "7 - 3 = ?", "captcha_register": "6", "captcha_q_register": "5 + 1 = ?", "captcha_forgot": "11", "captcha_q_forgot": "4 + 7 = ?", "csrf": "0dqHAR8CEGhu-zeRHrbbC89JVVvrL0bHD7rrqGZp0_o", "last_login_username": "shanahjoy", "otp_context": {"user_id": 6, "purpose": "login", "email": "sja.shanahjoyatienza@gmail.com", "name": "sja", "role": "user", "remember": false}}',1.795458787861597537e+09,1.795459267861597537e+09);
INSERT INTO "sessions" VALUES('FLNNQJnaC2lSXj58k0zomI_eeQVJzrmhZDHg7YeGaAQ','{"captcha_login": "4", "captcha_q_login": "1 + 3 = ?", "captcha_admin": "2", "captcha_q_admin": "5 - 3 = ?", "captcha_register": "14", "captcha_q_register": "9 + 5 = ?", "captcha_forgot": "1", "captcha_q_forgot": "2 - 1 = ?", "csrf": "d_jn-RQfnxKH50IDxxjH-j_om4knaQ2fDqfbvimpAyQ"}',1.795463027829373599e+09,1.795463507829373599e+09);
INSERT INTO "sessions" VALUES('F9qMb2Tf1rZP1wPqv67_2OZn11m9PVqIv5GcO3tkOQA','{"captcha_login": "1", "captcha_q_login": "9 - 8 = ?", "captcha_admin": "5", "captcha_q_admin": "4 + 1 = ?", "captcha_register": "2", "captcha_q_register": "4 - 2 = ?", "captcha_forgot": "12", "captcha_q_forgot": "9 + 3 = ?", "csrf": "LqYamP6spGWDmAOdrvhDCuwQSDePQyKYTW_nt9wqWCk"}',1.7954630282846272e+09,1.7954635082846272e+09);
INSERT INTO "sessions" VALUES('YUAfymTPlJaDMU3Dj2vgvNY_XMuDjcykFDihJgq7vn0','{"captcha_login": "1", "captcha_q_login": "3 - 2 = ?", "captcha_admin": "8", "captcha_q_admin": "1 + 7 = ?", "captcha_register": "0", "captcha_q_register": "5 - 5 = ?", "captcha_forgot": "15", "captcha_q_forgot": "7 + 8 = ?", "csrf": "hvfo3gu2DB3AyWB8BIiGGWQNTiD8aHsElmxplAjHyls"}',1.795463028534580946e+09,1.795463508534580946e+09);
INSERT INTO "sessions" VALUES('myfe7mQXaHhnbdAMYBVuPdGqpXpFNv6OJ2_crqip9Rw','{"captcha_login": "2", "captcha_q_login": "6 - 4 = ?", "captcha_admin": "7", "captcha_q_admin": "6 + 1 = ?", "captcha_register": "10", "captcha_q_register": "8 + 2 = ?", "captcha_forgot": "5", "captcha_q_forgot": "9 - 4 = ?", "csrf": "NhzGWBvScZ_qDtbIP1OUNvcwprxVR_cBKAN0GcK3QYQ"}',1.795463028728136777e+09,1.795463508728136777e+09);
INSERT INTO "sessions" VALUES('fgDLKidaJF5IvAh-ycjdYvhPGgNDXcnpl2khgnTj_bI','{"captcha_login": "2", "captcha_q_login": "3 - 1 = ?", "captcha_admin": "0", "captcha_q_admin": "7 - 7 = ?", "captcha_register": "0", "captcha_q_register": "2 - 2 = ?", "captcha_forgot": "3", "captcha_q_forgot": "7 - 4 = ?", "csrf": "byar53lQYBYEbxe-bKBNKXqp_SMu5e5rkz2CfOqlLAw"}',1.795463029088889599e+09,1.795463509088889599e+09);
INSERT INTO "sessions" VALUES('LPUnwRfKhE20bqGZsOL6YWKFYan4SbCcSDKZyIg6768','{"captcha_login": "4", "captcha_q_login": "9 - 5 = ?", "captcha_admin": "2", "captcha_q_admin": "9 - 7 = ?", "captcha_register": "4", "captcha_q_register": "6 - 2 = ?", "captcha_forgot": "13", "captcha_q_forgot": "9 + 4 = ?", "csrf": "xbZh2Z4Ow0WR8Px_qwRoANCoUj25XquQw1ZODgWqER0"}',1.795464534963796854e+09,1.795465014963796854e+09);
INSERT INTO "sessions" VALUES('tOlE2eQ2GAF3eE5IEjgiwVXIsR6lHI7vL79fkgTmIJo','{"captcha_login": "12", "captcha_q_login": "5 + 7 = ?", "captcha_admin": "13", "captcha_q_admin": "6 + 7 = ?", "captcha_register": "9", "captcha_q_register": "7 + 2 = ?", "captcha_forgot": "10", "captcha_q_forgot": "8 + 2 = ?", "csrf": "9outzcfnU1jSVbMJWABBVteEzunhChwF52wsVH20rQE"}',1.795465529442373038e+09,1.795466009442373038e+09);
INSERT INTO "sessions" VALUES('8_cn3PKCchH4qocsVou_c2V4EpRHv-_8bBFysPXrphY','{"flashes": [{"message": "Please log in to access your dashboard.", "category": "error"}]}',1.79546552963996911e+09,1.79546600963996911e+09);
INSERT INTO "sessions" VALUES('0c5gzkb6yUzdbm2LnLsI84aAaCmXt9LcV5sPsrKmOTI','{"captcha_login": "16", "captcha_q_login": "7 + 9 = ?", "captcha_admin": "5", "captcha_q_admin": "2 + 3 = ?", "captcha_register": "11", "captcha_q_register": "4 + 7 = ?", "captcha_forgot": "0", "captcha_q_forgot": "8 - 8 = ?", "csrf": "Z_lJLr6nM7hqXfk7EfMAkCugQ7bueoBfqy4yNXiRrbk"}',1.795465723387188435e+09,1.795466203387188435e+09);
INSERT INTO "sessions" VALUES('JPZZuSVphcE39IwaQ8jm-NLV7cKU31hxAbkYATZ_XX8','{"captcha_login": "1", "captcha_q_login": "5 - 4 = ?", "captcha_admin": "0", "captcha_q_admin": "8 - 8 = ?", "captcha_register": "9", "captcha_q_register": "5 + 4 = ?", "captcha_forgot": "6", "captcha_q_forgot": "1 + 5 = ?", "csrf": "m9Psb3LcLhigzVcVObg78Ai5k_ydheObUuPDi5BCDX0", "last_login_username": "admin", "otp_context": {"user_id": 1, "purpose": "login", "email": "sja.shanahjoyatienza@gmail.com", "name": "Admin", "role": "admin", "remember": false}}',1.795466112462973118e+09,1.795466592462973118e+09);
INSERT INTO "sessions" VALUES('fR0DWuf3Um_DCACTUDKfTVBYW7ijGR7CdPHGLi_nKbo','{"captcha_login": "6", "captcha_q_login": "7 - 1 = ?", "captcha_admin": "0", "captcha_q_admin": "3 - 3 = ?", "captcha_register": "9", "captcha_q_register": "6 + 3 = ?", "captcha_forgot": "7", "captcha_q_forgot": "8 - 1 = ?", "csrf": "aDp7H_TPz4kXPKSDgCCjhwC9lYe10ULK447twU3YaUc"}',1.795467985680767774e+09,1.795468465680767774e+09);
INSERT INTO "sessions" VALUES('p9e8Z86zS8c1cXwtLUojxZXHdrWiKo1jhxLEjU4_hyA','{"csrf": "_u2xIrQDfYLXGHEgoyhZ5qWX8PXBLUk21W9uuGUGkOU", "user_id": 1, "user_name": "Admin Eventra", "user_email": "admin@eventra.com", "user_role": "admin", "captcha_login": "10", "captcha_q_login": "1 + 9 = ?", "captcha_admin": "9", "captcha_q_admin": "3 + 6 = ?", "captcha_register": "5", "captcha_q_register": "6 - 1 = ?", "captcha_forgot": "0", "captcha_q_forgot": "7 - 7 = ?"}',1.795468451951511144e+09,1.795468931951511144e+09);
INSERT INTO "sessions" VALUES('9RIJ-v0dHOW1PG0nf6ggOSWb8LKgPeW_G5qHMiY9dLM','{"captcha_login": "4", "captcha_q_login": "8 - 4 = ?", "captcha_admin": "9", "captcha_q_admin": "5 + 4 = ?", "captcha_register": "7", "captcha_q_register": "6 + 1 = ?", "captcha_forgot": "9", "captcha_q_forgot": "1 + 8 = ?", "csrf": "OD7S0U5LkU-aHWHo3KqHBsXaU4SSXJ8ntLGTsCN9WOs"}',1.795543684501285553e+09,1.795544164501285553e+09);
INSERT INTO "sessions" VALUES('97pbIi1meM17BMHadg0ltOCderjTuwphHN4dohNfkMU','{"csrf": "8crC1SyZFXf26hJdt9UARjaA-eBLP1Z3OD9FWDtK1Zs"}',1.795545200287384987e+09,1.795545680287384987e+09);
INSERT INTO "sessions" VALUES('-kotnCNS1pgQNd1FoBVhU8ZTyq26FKOWeQj55xrRrrM','{"csrf": "jqas_MW4TFEODR5I05B_jjpKTAC12Eru8A1oD13HHQM", "user_id": 1, "user_name": "Admin Eventra", "user_email": "admin@eventra.com", "user_role": "admin", "captcha_login": "3", "captcha_q_login": "8 - 5 = ?", "captcha_admin": "8", "captcha_q_admin": "6 + 2 = ?", "captcha_register": "13", "captcha_q_register": "6 + 7 = ?", "captcha_forgot": "1", "captcha_q_forgot": "8 - 7 = ?"}',1.795546838584151507e+09,1.795547318584151507e+09);
INSERT INTO "sessions" VALUES('78NALgI4ogtK8j2czAJ8W6Ty9p2wm2eQWUUfNmnLQZM','{"captcha_login": "7", "captcha_q_login": "3 + 4 = ?", "captcha_admin": "15", "captcha_q_admin": "6 + 9 = ?", "captcha_register": "13", "captcha_q_register": "7 + 6 = ?", "captcha_forgot": "6", "captcha_q_forgot": "7 - 1 = ?", "csrf": "yvlUxbQdDOE-SpK59ZcBotBmBfetjdoa40YHS5yjAoQ"}',1.795548761567130566e+09,1.795549241567130566e+09);
INSERT INTO "sessions" VALUES('a5Q2z7fG884b_e1siySOeZqLAdJGBl1XRkfkTIOwBSc','{"captcha_login": "9", "captcha_q_login": "7 + 2 = ?", "captcha_admin": "8", "captcha_q_admin": "7 + 1 = ?", "captcha_register": "14", "captcha_q_register": "8 + 6 = ?", "captcha_forgot": "4", "captcha_q_forgot": "8 - 4 = ?", "csrf": "AQmulNJbMhjZhHB5rjVdUVRvd4jWTPNPsqjJnTAD1P4"}',1.795550863085294961e+09,1.795551343085294961e+09);
INSERT INTO "sessions" VALUES('a-2nfSH0rMj9ianx9EiAy7CHr8xS6VMrYRrzqLUpVHA','{"flashes": [{"message": "Please log in to access your dashboard.", "category": "error"}]}',1.79555086338532567e+09,1.79555134338532567e+09);
INSERT INTO "sessions" VALUES('7kU_AU2V8Tns-wOdfFbATXCRjZlrfOk5IGS7VI7mrjg','{"flashes": [{"message": "Please log in to view your notifications.", "category": "error"}]}',1.795550863808886051e+09,1.795551343808886051e+09);
INSERT INTO "sessions" VALUES('l2gcDsGr2Y10TyHNSnq8NcznCBr2VHtTsRa9nQNzN7M','{"captcha_login": "4", "captcha_q_login": "7 - 3 = ?", "captcha_admin": "0", "captcha_q_admin": "8 - 8 = ?", "captcha_register": "9", "captcha_q_register": "7 + 2 = ?", "captcha_forgot": "1", "captcha_q_forgot": "5 - 4 = ?", "csrf": "W_H157eCphxBNVJYIrhCUB_zmLDohLgu7OMVBddYIIY"}',1.795551541711109877e+09,1.795552021711109877e+09);
INSERT INTO "sessions" VALUES('ui_design_user','{"user_id": 6, "user_name": "Shanah Atienza", "user_email": "sja.shanahjoyatienza@gmail.com", "user_role": "user", "csrf": "testtoken", "captcha_login": "5", "captcha_q_login": "2 + 3 = ?", "captcha_admin": "3", "captcha_q_admin": "7 - 4 = ?", "captcha_register": "3", "captcha_q_register": "9 - 6 = ?", "captcha_forgot": "6", "captcha_q_forgot": "1 + 5 = ?"}',1.795553027337606907e+09,1.795553507337606907e+09);
INSERT INTO "sessions" VALUES('H5Neii1f_uZmxqSaEC_qWpcmBXIJG9DzByoXbbJwk7s','{"captcha_login": "6", "captcha_q_login": "8 - 2 = ?", "captcha_admin": "10", "captcha_q_admin": "9 + 1 = ?", "captcha_register": "14", "captcha_q_register": "8 + 6 = ?", "captcha_forgot": "0", "captcha_q_forgot": "7 - 7 = ?", "csrf": "2mx0vQipZ46AoDK5axlNTQClQW-_B-g92FSTmP86Y3A"}',1.795553128762966632e+09,1.795553608762966632e+09);
INSERT INTO "sessions" VALUES('HATtiZytbnQHguDsG_fjmZGNxM-fJqVx3PszVV4JBrg','{"captcha_login": "3", "captcha_q_login": "4 - 1 = ?", "captcha_admin": "5", "captcha_q_admin": "4 + 1 = ?", "captcha_register": "10", "captcha_q_register": "4 + 6 = ?", "captcha_forgot": "8", "captcha_q_forgot": "9 - 1 = ?", "csrf": "XTbXgY3Bp0zeqlaPmrxuzE6J7eaoNBjHDAgHXskRz0w"}',1.795553130272923946e+09,1.795553610272923946e+09);
INSERT INTO "sessions" VALUES('o-5605LIOD9s5STnrCWHoJ8Yp12YIMi9mORDU6Ymq-8','{"captcha_login": "7", "captcha_q_login": "6 + 1 = ?", "captcha_admin": "2", "captcha_q_admin": "8 - 6 = ?", "captcha_register": "0", "captcha_q_register": "6 - 6 = ?", "captcha_forgot": "12", "captcha_q_forgot": "5 + 7 = ?", "csrf": "LhyWaQzO5-caBpo_3yeLXr74r4qqJUaVJrLa4eyHMos"}',1795553170.22093,1795553650.22093);
INSERT INTO "sessions" VALUES('k9FExk4jkUH-Avko916C4vHfN-fAUSawGunZHTtspoM','{"captcha_login": "14", "captcha_q_login": "5 + 9 = ?", "captcha_admin": "6", "captcha_q_admin": "1 + 5 = ?", "captcha_register": "14", "captcha_q_register": "6 + 8 = ?", "captcha_forgot": "3", "captcha_q_forgot": "6 - 3 = ?", "csrf": "brpANDUfV4DLM0lK2YIIX4C-BzCYyPOro-duoNO_Yjw"}',1.795556999554761887e+09,1.795557479554761887e+09);
INSERT INTO "sessions" VALUES('qJxcTUxCchVKmT2fDTwgPf_1XSvxwzsLOb3sT5npDR4','{"captcha_login": "5", "captcha_q_login": "4 + 1 = ?", "captcha_admin": "1", "captcha_q_admin": "6 - 5 = ?", "captcha_register": "10", "captcha_q_register": "5 + 5 = ?", "captcha_forgot": "5", "captcha_q_forgot": "8 - 3 = ?", "csrf": "NoqJuf0Borb-wboWpPxjfXr3HouyK_XQ0NyZPNJ6J2A"}',1.795557004730639696e+09,1.795557484730639696e+09);
INSERT INTO "sessions" VALUES('e8gU6pEBP9Mq7ul6qAOIEOj2p8ATfTCMn38YamXeRE0','{"captcha_login": "11", "captcha_q_login": "5 + 6 = ?", "captcha_admin": "1", "captcha_q_admin": "5 - 4 = ?", "captcha_register": "2", "captcha_q_register": "4 - 2 = ?", "captcha_forgot": "8", "captcha_q_forgot": "9 - 1 = ?", "csrf": "OonaiA_vL0F67WAVvFLCHwNOGITz1vEcXA-_kPX8lqo"}',1.795556945699878215e+09,1.795557425699878215e+09);
INSERT INTO "sessions" VALUES('guWiLe23o_aJjMtGTCqcOur3GEhZv32SlfomYw2ryiY','{"captcha_login": "1", "captcha_q_login": "8 - 7 = ?", "captcha_admin": "1", "captcha_q_admin": "7 - 6 = ?", "captcha_register": "8", "captcha_q_register": "6 + 2 = ?", "captcha_forgot": "2", "captcha_q_forgot": "6 - 4 = ?", "csrf": "6c-yiIcGP7xFL4L1z-IxlPynKGJuCf-qooVqca966d8"}',1.795557006888629437e+09,1.795557486888629437e+09);
INSERT INTO "sessions" VALUES('JG_Jspnwz9K1NjnE4jOtnjE5wsvcreUTjm3ho8eTPJU','{"captcha_login": "4", "captcha_q_login": "1 + 3 = ?", "captcha_admin": "5", "captcha_q_admin": "3 + 2 = ?", "captcha_register": "3", "captcha_q_register": "4 - 1 = ?", "captcha_forgot": "7", "captcha_q_forgot": "3 + 4 = ?", "csrf": "c96o9ZXLSha9SCFgnVZL1o3wotMzId5wsCOUl2Gsb3s"}',1.795556977019092082e+09,1.795557457019092082e+09);
INSERT INTO "sessions" VALUES('QVwBT4uyHZfJkzrFypKy6vMpIMooeK4x_wlE8C8yYXk','{"captcha_login": "8", "captcha_q_login": "7 + 1 = ?", "captcha_admin": "8", "captcha_q_admin": "9 - 1 = ?", "captcha_register": "11", "captcha_q_register": "7 + 4 = ?", "captcha_forgot": "8", "captcha_q_forgot": "3 + 5 = ?", "csrf": "36-yTiVa1d98FbXjUZB1XS7S6MLyCVwhHaxrGJ7h51E"}',1.795569368001625538e+09,1.795569848001625538e+09);
INSERT INTO "sessions" VALUES('_38odUgQGz1InzI2VT602DNLyubq4vTJNMrpCKpIHHk','{"captcha_login": "0", "captcha_q_login": "2 - 2 = ?", "captcha_admin": "5", "captcha_q_admin": "9 - 4 = ?", "captcha_register": "5", "captcha_q_register": "7 - 2 = ?", "captcha_forgot": "14", "captcha_q_forgot": "6 + 8 = ?", "csrf": "3vNVGwVPvVcleOcBPhuvkYe-Q_yaGDfMvzA8XAOa41Y"}',1.795569396502946615e+09,1.795569876502946615e+09);
INSERT INTO "sessions" VALUES('Hx0sbYKFYr9fj86qkATTi5U6yT4h1BvL39dqw07cWhc','{"captcha_login": "10", "captcha_q_login": "9 + 1 = ?", "captcha_admin": "15", "captcha_q_admin": "6 + 9 = ?", "captcha_register": "0", "captcha_q_register": "2 - 2 = ?", "captcha_forgot": "3", "captcha_q_forgot": "7 - 4 = ?", "csrf": "3AShWutrnajuEwheEGubdETSuWmZqD37-nHPrp-4qD8"}',1.795569400159512759e+09,1.795569880159512759e+09);
INSERT INTO "sessions" VALUES('XxTl2QSIRa8JW5H5ncCXPDyf6kQzY2la4ygIsak5MLc','{"captcha_login": "8", "captcha_q_login": "9 - 1 = ?", "captcha_admin": "4", "captcha_q_admin": "8 - 4 = ?", "captcha_register": "6", "captcha_q_register": "5 + 1 = ?", "captcha_forgot": "3", "captcha_q_forgot": "8 - 5 = ?", "csrf": "BPiECkFYM6Vy60BwDsp_tP1YxAEG48fip2JcKso_bAc"}',1.795569403773413181e+09,1.795569883773413181e+09);
INSERT INTO "sessions" VALUES('daOiCdfAFLOyrXe0raUMc1ssYrv2r6vbGk1T-Rue2pI','{"captcha_login": "8", "captcha_q_login": "6 + 2 = ?", "captcha_admin": "0", "captcha_q_admin": "7 - 7 = ?", "captcha_register": "4", "captcha_q_register": "2 + 2 = ?", "captcha_forgot": "1", "captcha_q_forgot": "2 - 1 = ?", "csrf": "fm1Znkjqwl4f8_L5u_F_P1pewjKhDUHyOw54zW11pJ8"}',1.795569422406396151e+09,1.795569902406396151e+09);
INSERT INTO "sessions" VALUES('g6SMAjukMdoDc-khVw79b9I2hNRPMk16wqd4wbR_LXg','{"captcha_login": "4", "captcha_q_login": "7 - 3 = ?", "captcha_admin": "9", "captcha_q_admin": "6 + 3 = ?", "captcha_register": "2", "captcha_q_register": "4 - 2 = ?", "captcha_forgot": "1", "captcha_q_forgot": "9 - 8 = ?", "csrf": "Q3RgluXk1G9ZIJ1aBxe2_4SH9wUQ1R_9iBg3c6Hd-UE"}',1.795569429422048807e+09,1.795569909422048807e+09);
INSERT INTO "sessions" VALUES('4CPQuRRLQ6veiSW5CqYMIacYXU6OKyow9Z3yCjlsnN8','{"captcha_login": "4", "captcha_q_login": "5 - 1 = ?", "captcha_admin": "5", "captcha_q_admin": "9 - 4 = ?", "captcha_register": "5", "captcha_q_register": "8 - 3 = ?", "captcha_forgot": "10", "captcha_q_forgot": "2 + 8 = ?", "csrf": "7cQEqAEhw06xNJ4udlmlk4tbIdGzVMJ8D9DFEjXJAeI"}',1.795569436323205471e+09,1.795569916323205471e+09);
INSERT INTO "sessions" VALUES('1VEiNJtyvYDtdwXUoYQp7u_DjYWRJdRi8Ezbeja1VU8','{"captcha_login": "6", "captcha_q_login": "2 + 4 = ?", "captcha_admin": "1", "captcha_q_admin": "3 - 2 = ?", "captcha_register": "1", "captcha_q_register": "6 - 5 = ?", "captcha_forgot": "1", "captcha_q_forgot": "4 - 3 = ?", "csrf": "WZY4amtVM7kjfm8GZx_wUS1uJOZIVy8RRDUGGlEJYvo"}',1.795569439941158771e+09,1.795569919941158771e+09);
INSERT INTO "sessions" VALUES('E81qkqqlhJSmNleOL9uZyq4I-WLqWLLqpq953lNJKmY','{"captcha_login": "3", "captcha_q_login": "2 + 1 = ?", "captcha_admin": "2", "captcha_q_admin": "7 - 5 = ?", "captcha_register": "3", "captcha_q_register": "6 - 3 = ?", "captcha_forgot": "4", "captcha_q_forgot": "6 - 2 = ?", "csrf": "LqoiC6b_rpoLvHufx5p8kOOym6_TWQVFVpmkSZ9Guts"}',1.795569443319128752e+09,1.795569923319128752e+09);
INSERT INTO "sessions" VALUES('nSPa1RxwP5nxGs6IVie8hm2VG62buICHxQ4-lslnuDM','{"captcha_login": "12", "captcha_q_login": "4 + 8 = ?", "captcha_admin": "4", "captcha_q_admin": "6 - 2 = ?", "captcha_register": "3", "captcha_q_register": "8 - 5 = ?", "captcha_forgot": "7", "captcha_q_forgot": "9 - 2 = ?", "csrf": "hZyJ5abrEQ_4UvsXMG3KdFglRPx4J4uozIJEkNIohBA"}',1.795569447437831164e+09,1.795569927437831164e+09);
INSERT INTO "sessions" VALUES('tPtM-MPEJdDSVpXGJy3qwJIJKUT-NX5uxBaNEp4pRoM','{"captcha_login": "6", "captcha_q_login": "8 - 2 = ?", "captcha_admin": "1", "captcha_q_admin": "6 - 5 = ?", "captcha_register": "3", "captcha_q_register": "6 - 3 = ?", "captcha_forgot": "9", "captcha_q_forgot": "7 + 2 = ?", "csrf": "GzBY5I7pE7UiTGx6tY50p407GPA4Wm-fr7eRT-1ucsU"}',1.79556945131880331e+09,1.79556993131880331e+09);
INSERT INTO "sessions" VALUES('09_p5DBVDKYkMWySkvJHcnarXAr10vsy82xMyNQmAU8','{"captcha_login": "7", "captcha_q_login": "2 + 5 = ?", "captcha_admin": "13", "captcha_q_admin": "4 + 9 = ?", "captcha_register": "3", "captcha_q_register": "1 + 2 = ?", "captcha_forgot": "7", "captcha_q_forgot": "6 + 1 = ?", "csrf": "sU9-HEEUdZaqTAIfKX-pbzKSKRCUGC51vx-jAFTCFvc"}',1.795569455164463759e+09,1.795569935164463759e+09);
INSERT INTO "sessions" VALUES('CKd0zuKl9QVSQkADJPLy-N475aHlJxA6t1bYEKtZTsk','{"captcha_login": "8", "captcha_q_login": "5 + 3 = ?", "captcha_admin": "15", "captcha_q_admin": "7 + 8 = ?", "captcha_register": "9", "captcha_q_register": "1 + 8 = ?", "captcha_forgot": "5", "captcha_q_forgot": "3 + 2 = ?", "csrf": "_amVPeiNWYysITWAo-q_p6Vfh4Lrqsrru86mhlCyHV4"}',1.795569477016239404e+09,1.795569957016239404e+09);
INSERT INTO "sessions" VALUES('Bt03yXbNChNkadPTml23MOicq8yfy_BWcPmV-QyZcSw','{"captcha_login": "7", "captcha_q_login": "2 + 5 = ?", "captcha_admin": "2", "captcha_q_admin": "3 - 1 = ?", "captcha_register": "9", "captcha_q_register": "6 + 3 = ?", "captcha_forgot": "6", "captcha_q_forgot": "8 - 2 = ?", "csrf": "59H_Jn0Sys_jqo0w8OpK-xlgh8LNOeBrd4AqGzkmKtQ", "last_login_username": "shanahjoy", "otp_context": {"user_id": 6, "purpose": "login", "email": "sja.shanahjoyatienza@gmail.com", "name": "sja", "role": "user", "remember": false}}',1.795573255239725828e+09,1.795573735239725828e+09);
INSERT INTO "sessions" VALUES('qEMHZBZ4QPkO0xUlwSkaDX2GdrL5uMPXfW8pwnK87FE','{"csrf": "ACyaW7liDOzpmxJuQoGZWbOL0DoOV9AtDqTxJd9Qx30", "user_id": 6, "user_name": "sja atienza", "user_email": "sja.shanahjoyatienza@gmail.com", "user_role": "user", "captcha_login": "3", "captcha_q_login": "4 - 1 = ?", "captcha_admin": "0", "captcha_q_admin": "7 - 7 = ?", "captcha_register": "0", "captcha_q_register": "4 - 4 = ?", "captcha_forgot": "8", "captcha_q_forgot": "5 + 3 = ?"}',1.795573298852225065e+09,1.795573778852225065e+09);
INSERT INTO "sessions" VALUES('aZy239a_J4plE2yF3b7jkv-nD4lB53CxWbU1M-Maq94','{"csrf": "L2yGG6fgQl3dqswfFWi0dcECfOqoAelcN8T2M_7O_l8"}',1.795573355635167598e+09,1.795573835635167598e+09);
INSERT INTO "sessions" VALUES('i1C3T850sES-CHY_NIOquNogAyfYkPrnj7vbTanUBAE','{"captcha_login": "10", "captcha_q_login": "7 + 3 = ?", "captcha_admin": "7", "captcha_q_admin": "9 - 2 = ?", "captcha_register": "5", "captcha_q_register": "6 - 1 = ?", "captcha_forgot": "12", "captcha_q_forgot": "6 + 6 = ?", "csrf": "JbLYn3KqoifrarLNvuQaetEpTp9rsX8BNh_CzxOqjYA", "last_login_username": "'' or ''1''=''1", "login_failed": 1}',1.795573359862798452e+09,1.795573839862798452e+09);
INSERT INTO "sessions" VALUES('t-WAbDyPBOSXXfjvbOf1TzhS1orR8H_WWZb_bk8YNlw','{"csrf": "JyZ5EbsMEY36Mn04iBUtUZo7F9PT6LTDWL2wCRQLhv0"}',1.795573357702188492e+09,1.795573837702188492e+09);
INSERT INTO "sessions" VALUES('-PJLVT1tx8bgxPyPJ5x4R2BI0RyHHZmiV59-2YU3Lds','{"captcha_login": "5", "captcha_q_login": "2 + 3 = ?", "captcha_admin": "10", "captcha_q_admin": "2 + 8 = ?", "captcha_register": "9", "captcha_q_register": "7 + 2 = ?", "captcha_forgot": "2", "captcha_q_forgot": "9 - 7 = ?", "csrf": "etpS6nDt2u1CZE2wWUYTJsm6fM3v8QzCzMS4kx7Y0Us"}',1.795573359692841053e+09,1.795573839692841053e+09);
INSERT INTO "sessions" VALUES('dYTGV2a8sSYoyLWlsdV4nbgwe7jC_Yd7bWwPW1V0YB0','{"captcha_login": "H3GEF", "captcha_q_login": "H3GEF", "captcha_admin": "CVKVP", "captcha_q_admin": "CVKVP", "captcha_register": "JZ85T", "captcha_q_register": "JZ85T", "captcha_forgot": "YRCN3", "captcha_q_forgot": "YRCN3", "csrf": "UDrYav_SyyGh4bZZI8860FStKcmg9Nhcsd63sPSrkBE"}',1.795576073180857419e+09,1.795576553180857419e+09);
INSERT INTO "sessions" VALUES('wM5qOzhiV5YkIO9IKMuNucsYNFR7jZOCKO-rELhoi9w','{"captcha_login": "ZADET", "captcha_q_login": "ZADET", "captcha_admin": "27AEA", "captcha_q_admin": "27AEA", "captcha_register": "7BWA6", "captcha_q_register": "7BWA6", "captcha_forgot": "EG6UP", "captcha_q_forgot": "EG6UP", "csrf": "zuu8eCW-LmbiI0nECQNRJl-Q3Mo7_tNnlKRUOdX6U7o"}',1.795576702257408143e+09,1.795577182257408143e+09);
INSERT INTO "sessions" VALUES('hW50t1P5meaxht2ogs2HOR6BAR43cxmtABw0NXKyKVc','{"captcha_login": "AJWHZ", "captcha_q_login": "AJWHZ", "captcha_admin": "4RFGN", "captcha_q_admin": "4RFGN", "captcha_register": "TDLZT", "captcha_q_register": "TDLZT", "captcha_forgot": "KAQMS", "captcha_q_forgot": "KAQMS", "csrf": "bbQ6rDBw9XLuhoejl79AVWpBQ4dRL6z-tRW5WTr1H6w"}',1.795577046741731643e+09,1.795577526741731643e+09);
INSERT INTO "sessions" VALUES('PDQbn5Qk-YcjeD-2bnEco9mKx3j-lWoERBMAPxOgd2I','{"csrf": "9ck1BCQNTv2KrgaGhuNE732UIfeyJRLb3HO6H0kPf3s", "user_id": 6, "user_name": "sja atienza", "user_email": "sja.shanahjoyatienza@gmail.com", "user_role": "user", "captcha_login": "VUCLR", "captcha_q_login": "VUCLR", "captcha_admin": "BA696", "captcha_q_admin": "BA696", "captcha_register": "PSL3Y", "captcha_q_register": "PSL3Y", "captcha_forgot": "QY97X", "captcha_q_forgot": "QY97X"}',1.79557744550814128e+09,1.79557792550814128e+09);
INSERT INTO "sessions" VALUES('anp5LcSs6H1VKn1EL12MMrXnSLzj2-iIRBWUKoIY_z0','{"csrf": "h0HGiZrdYlnj78LkBWAuB1FnWb6cxWgdl-IWh7hExCs", "user_id": 6, "user_name": "sja atienza", "user_email": "sja.shanahjoyatienza@gmail.com", "user_role": "user", "captcha_login": "99TGK", "captcha_q_login": "99TGK", "captcha_admin": "P5YHS", "captcha_q_admin": "P5YHS", "captcha_register": "UD4UN", "captcha_q_register": "UD4UN", "captcha_forgot": "5ALXU", "captcha_q_forgot": "5ALXU"}',1.795577501258832454e+09,1.795577981258832454e+09);
CREATE TABLE users (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            first_name TEXT NOT NULL,
            last_name TEXT NOT NULL,
            email TEXT UNIQUE NOT NULL,
            password_hash TEXT NOT NULL,
            role TEXT NOT NULL DEFAULT 'user',
            created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        , consent_at TIMESTAMP, consent_version TEXT, security_q1 TEXT, security_a1 TEXT, security_q2 TEXT, security_a2 TEXT, security_q3 TEXT, security_a3 TEXT, id_number TEXT, username TEXT, middle_name TEXT, name_extension TEXT, extension_other TEXT, birthdate TEXT, age INTEGER, purok TEXT, barangay TEXT, city TEXT, province TEXT, country TEXT, zip TEXT, is_active INTEGER NOT NULL DEFAULT 1, verified_at TEXT, ticket_type TEXT, event_date TEXT, ticket_reference_enc TEXT, ticket_reference_hash TEXT, special_requests TEXT, failed_attempts INTEGER NOT NULL DEFAULT 0, lockout_tier INTEGER NOT NULL DEFAULT 0, locked_until TEXT);
INSERT INTO "users" VALUES(1,'Admin','Eventra','admin@eventra.com','scrypt:32768:8:1$PwoyMJQZY68jq2CD$a52764048e26167e6538acc9fafaba12ac8d13ac7b819ca1ef9868d255f9d8458df2fe1011f976dbcbaa1f4d8c44efccdb17f5da2d2dc99b179f8c3d15ab3e85','admin','2026-11-12 08:05:08',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'admin',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,'2026-11-25 03:35:16',NULL,NULL,NULL,NULL,NULL,0,0,NULL);
INSERT INTO "users" VALUES(2,'Test','User','test@test.com','scrypt:32768:8:1$CR4NiFZ6JsWqxccB$5952cec8f0057752d16f245aa204c9c60729f397c7e11cb524be93a092fb882191dcc7571aa2751f39ec96a85b51a85bc74cdf28a00d56956dca48df943fffc9','user','2026-11-12 08:07:17',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'testuser',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL);
INSERT INTO "users" VALUES(3,'sam','sam','sam@gmail.com','scrypt:32768:8:1$RpqRxChCqO2z0dlk$f34e6d3b7215ed6b10dbd7a29a6379b1726b9cb2588ae99987e39849bd8a77b42a43293720fb5d861642dea5005f0b7ab629e4debb477504a4fc3330e723501a','user','2026-11-12 08:09:37',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'samuser',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL);
INSERT INTO "users" VALUES(4,'shanah','joy','shanah@gmail.com','scrypt:32768:8:1$AKKvIWUCr18njfMH$7185b81869e145dad54b8a8afeb93d85ec46fe2916a9c31a3f99479f105acbf45e3d5a7ba8d4d0eaf6a39e8da9d3b1c2b8e6be339886ef4ae83d2d7b69df597d','user','2026-11-15 01:18:36','2026-11-15 01:18:36','v1.0','mother_maiden','scrypt:32768:8:1$XXuiqC3evwViuegV$9d1ff7683adf219c3c5263031286f5ce2e937b5615bd4e8ef60475a244943ecba20e77b8e6aa8d01936d337f94e131c6e97f27fbd4374c800244fe5de5f52532','birth_city','scrypt:32768:8:1$JYzFwfyxegnlZ2JA$ec23a44fb69a005541eebeca9a78ee9cbd16975dc5c37e7e65a39a5eb188a322a584f32713df13f4cfeccc1c6c18cac31a0276c597c7d799781af6f4d2fade7b','first_school','scrypt:32768:8:1$M0dpRxUQY68hIcYr$7b08e9f4bf61e63a8c720f3b4c6767e4d7cf927394567d63de34ec183738a5b603eed67ed43026fffc91c0119c666e37b27e18d357410f87d706b945d4dd580e',NULL,'shanahuser',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL);
INSERT INTO "users" VALUES(5,'elma','elma','elma@gmail.com','scrypt:32768:8:1$WVNzLswaA79ay6oA$ae5c06ae0912f754ad275e487bd69bb347f48197309dc8aa55ddf2ea4f5ce08f69145c6341a3f7dd66917e98b7202858a59b7b4cedefa04a829138d7f73ddc2f','user','2026-11-15 01:30:32','2026-11-15 01:30:32','v1.0','mother_maiden','scrypt:32768:8:1$89xP4Naxbv0XgQXL$6b0fa3cd110bf1ccbf2ba1c5efaec18b252e786583cc2c9073ea70b4b656aed6b58b8e3a82357a938afbc3089cadd2826ad356de6e92699d08cc48a25ce8f1fb','first_pet','scrypt:32768:8:1$mptowkjhvz1yHmBf$fa6233bd0aa21ee11751b29ef2ebec98d01524b04ac81ffd42c21e67f1cf96442500dc8f5df7a9b52e65afc7c85c54238a2b3e666c21626090d1e667b0148c39','birth_city','scrypt:32768:8:1$dA3zpYUNC8hTlBGI$4feaf0413bc52b8c62c74cdad957bf217be12af1580b3db9079a4d4d054763623c9669b41d07ef493cf364082cc573e6622d6dd7f0852f86aa0993dbc6f9a960',NULL,'elmauser',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL);
INSERT INTO "users" VALUES(6,'sja','atienza','sja.shanahjoyatienza@gmail.com','scrypt:32768:8:1$Gh3UMeq5i4pU7Hkp$854f66a884c59be8a64538feeeac9575ec8cb1f99472ad60ec5aebc76d868920f7baf67297ef45aa63d52aaf18dad5ce0f7260dff01387f15bd482ddff9bc11a','user','2026-11-15 01:54:42','2026-11-15 01:54:42','v1.0','mother_maiden','scrypt:32768:8:1$sCNSQxrwDFgKwO5N$c03be5c8b48651a738c900e8a42c8feee50d3ad70528966f5d2d0210d66d3a3388c5e9f62f653bfe367e709ce2f0c24bbef2b020a8fd9650fb00bde5040704b4','first_pet','scrypt:32768:8:1$ort2kw0YWWZkUGGK$fb3227034e8e6c81246110aa7d7b58a8b98e24bfa7a3e0370adcd6780c1e1da4608d11c4d11da3218c52d25b6df1e7cea9c42f7db0d105c0b46113cfd3225d9c','birth_city','scrypt:32768:8:1$sPOqyuCuWiFoE1lj$d5bdbac2e77e6b6d96e796d086dbda054c269542601bee2eb3f3555f45ac74a772949bffa154e980453cf8b5e87d4a87f382104500355ba955ab252d20e06c66',NULL,'shanahjoy',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,'2026-11-20 12:11:11',NULL,NULL,NULL,NULL,NULL,0,0,NULL);
INSERT INTO "users" VALUES(23,'Demo','User One','demo1@example.com','scrypt:32768:8:1$2rACLLe4vBDjRpO3$27baec10632fd50bada8354b424abf026c105d24996d1f0a55b921e89882c9e4d8de0c963ac182f133468104dec018b021ce7cab125d9c494ff515517e7143a5','user','2026-11-25 03:35:16','2026-11-25 03:35:16','v1.0','mother_maiden','scrypt:32768:8:1$sCNSQxrwDFgKwO5N$c03be5c8b48651a738c900e8a42c8feee50d3ad70528966f5d2d0210d66d3a3388c5e9f62f653bfe367e709ce2f0c24bbef2b020a8fd9650fb00bde5040704b4','first_pet','scrypt:32768:8:1$ort2kw0YWWZkUGGK$fb3227034e8e6c81246110aa7d7b58a8b98e24bfa7a3e0370adcd6780c1e1da4608d11c4d11da3218c52d25b6df1e7cea9c42f7db0d105c0b46113cfd3225d9c','birth_city','scrypt:32768:8:1$sPOqyuCuWiFoE1lj$d5bdbac2e77e6b6d96e796d086dbda054c269542601bee2eb3f3555f45ac74a772949bffa154e980453cf8b5e87d4a87f382104500355ba955ab252d20e06c66','241-00901','demo_user1',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,'2026-11-25 03:35:16',NULL,NULL,'U/WT48NXugDDAoP4eyYHkCSZ/QKlv/te2SwVafO9Dtg=','79c2973407c41411ee4c7402c1824202d0477270272424a461a5c330bb2cf332',NULL,0,0,NULL);
INSERT INTO "users" VALUES(24,'Demo','User Two','demo2@example.com','scrypt:32768:8:1$WUnKkG3DOlTM3dqv$453901a52c2b19d9b4c9366a952c5968bac1c5d254104767f87383f579f4ed65671c9d46499bac3bb2e3feca0f60c36782a34a79b999b3b27768926988fca4e7','user','2026-11-25 03:35:16','2026-11-25 03:35:16','v1.0','mother_maiden','scrypt:32768:8:1$sCNSQxrwDFgKwO5N$c03be5c8b48651a738c900e8a42c8feee50d3ad70528966f5d2d0210d66d3a3388c5e9f62f653bfe367e709ce2f0c24bbef2b020a8fd9650fb00bde5040704b4','first_pet','scrypt:32768:8:1$ort2kw0YWWZkUGGK$fb3227034e8e6c81246110aa7d7b58a8b98e24bfa7a3e0370adcd6780c1e1da4608d11c4d11da3218c52d25b6df1e7cea9c42f7db0d105c0b46113cfd3225d9c','birth_city','scrypt:32768:8:1$sPOqyuCuWiFoE1lj$d5bdbac2e77e6b6d96e796d086dbda054c269542601bee2eb3f3555f45ac74a772949bffa154e980453cf8b5e87d4a87f382104500355ba955ab252d20e06c66','241-00902','demo_user2',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,'2026-11-25 03:35:16',NULL,NULL,'nHecdfgHSYVVIZcERquB7ONO4q346bIArsYHTwIEmOY=','33ac1e16e563edab6825099bcd0c70143fbb3e3dbf5e61c00ca52c068783ba66',NULL,0,0,NULL);
CREATE TABLE venue_reviews (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        reservation_id INTEGER NOT NULL UNIQUE,
        user_id INTEGER NOT NULL,
        venue_key TEXT NOT NULL,
        venue_name TEXT NOT NULL,
        stars INTEGER NOT NULL,
        review TEXT,
        created_at TEXT DEFAULT CURRENT_TIMESTAMP
    );
CREATE INDEX idx_user_time ON login_attempts (username, attempted_at);
CREATE INDEX idx_ip_time   ON login_attempts (ip_address, attempted_at);
CREATE UNIQUE INDEX idx_users_id_number ON users (id_number);
CREATE UNIQUE INDEX idx_users_username ON users (username);
CREATE UNIQUE INDEX idx_users_email ON users (email);
CREATE UNIQUE INDEX idx_users_ref_hash ON users (ticket_reference_hash);
CREATE INDEX idx_log_time ON activity_log (created_at);
CREATE INDEX idx_log_type ON activity_log (event_type);
CREATE INDEX idx_log_ip ON activity_log (ip_address);
CREATE INDEX idx_resort_requests_user ON resort_requests (user_id, id);
CREATE INDEX idx_notifications_user ON notifications (user_id, id);
CREATE INDEX idx_reviews_user ON venue_reviews (user_id, id);
CREATE INDEX idx_reviews_venue ON venue_reviews (venue_key, id);
DELETE FROM "sqlite_sequence";
INSERT INTO "sqlite_sequence" VALUES('lab_users',54);
INSERT INTO "sqlite_sequence" VALUES('users',24);
INSERT INTO "sqlite_sequence" VALUES('password_history',28);
INSERT INTO "sqlite_sequence" VALUES('activity_log',382);
INSERT INTO "sqlite_sequence" VALUES('otps',83);
INSERT INTO "sqlite_sequence" VALUES('alert_events',6);
INSERT INTO "sqlite_sequence" VALUES('ip_blocks',2);
INSERT INTO "sqlite_sequence" VALUES('security_flags',30);
INSERT INTO "sqlite_sequence" VALUES('resort_requests',16);
INSERT INTO "sqlite_sequence" VALUES('notifications',25);
INSERT INTO "sqlite_sequence" VALUES('venue_reviews',1);
COMMIT;
