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
INSERT INTO "activity_log" VALUES(383,'CSRF_REJECTED','',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','login','2026-11-25 05:38:12');
INSERT INTO "activity_log" VALUES(384,'OTP_SENT','',6,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','purpose=login','2026-11-25 05:38:49');
INSERT INTO "activity_log" VALUES(385,'OTP_SENT','',6,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','purpose=login','2026-11-25 05:39:57');
INSERT INTO "activity_log" VALUES(386,'OTP_SENT','',6,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','purpose=login','2026-11-25 05:44:04');
INSERT INTO "activity_log" VALUES(387,'LOGIN_SUCCESS','shanahjoy',6,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','session created','2026-11-25 05:44:30');
INSERT INTO "activity_log" VALUES(388,'CSRF_REJECTED','',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','register','2026-11-25 06:10:50');
INSERT INTO "activity_log" VALUES(389,'LOGIN_FAILED','sjaatienza',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','','2026-11-25 06:14:04');
INSERT INTO "activity_log" VALUES(390,'OTP_SENT','',25,'127.0.0.1','Python-urllib/3.14','purpose=register','2026-11-25 06:18:30');
INSERT INTO "activity_log" VALUES(391,'REGISTERED','shantest99',25,'127.0.0.1','Python-urllib/3.14','','2026-11-25 06:18:30');
INSERT INTO "activity_log" VALUES(392,'OTP_SENT','',26,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','purpose=register','2026-11-25 06:31:27');
INSERT INTO "activity_log" VALUES(393,'REGISTERED','shanahjoy',26,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','','2026-11-25 06:31:27');
INSERT INTO "activity_log" VALUES(394,'ACCOUNT_VERIFIED','shanahjoy',26,'0.0.0.0','admin-fix','email corrected from typo; account activated by admin','2026-11-25 06:36:41');
INSERT INTO "activity_log" VALUES(395,'CSRF_REJECTED','',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','otp_resend','2026-11-25 06:39:52');
INSERT INTO "activity_log" VALUES(396,'OTP_SENT','',27,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','purpose=register','2026-11-25 06:45:08');
INSERT INTO "activity_log" VALUES(397,'REGISTERED','shanahjoyatienza',27,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','','2026-11-25 06:45:08');
INSERT INTO "activity_log" VALUES(398,'OTP_SENT','',27,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','purpose=register','2026-11-25 06:49:13');
INSERT INTO "activity_log" VALUES(399,'ACCOUNT_VERIFIED','sj.shanahjoyatienza@gmail.com',27,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','','2026-11-25 06:50:03');
INSERT INTO "activity_log" VALUES(400,'OTP_SENT','',27,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','purpose=login','2026-11-25 06:50:40');
INSERT INTO "activity_log" VALUES(401,'LOGIN_SUCCESS','shanahjoyatienza',27,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','session created','2026-11-25 06:51:10');
INSERT INTO "activity_log" VALUES(402,'OTP_SENT','',27,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','purpose=login','2026-11-25 07:02:03');
INSERT INTO "activity_log" VALUES(403,'LOGIN_SUCCESS','shanahjoyatienza',27,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','session created','2026-11-25 07:02:35');
INSERT INTO "activity_log" VALUES(404,'OTP_SENT','',1,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','purpose=login','2026-11-25 07:04:14');
INSERT INTO "activity_log" VALUES(405,'LOGIN_SUCCESS','admin',1,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','session created','2026-11-25 07:04:37');
INSERT INTO "activity_log" VALUES(406,'ADMIN_VIEWED_DASHBOARD','Admin Eventra',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','','2026-11-25 07:04:37');
INSERT INTO "activity_log" VALUES(407,'LOGIN_FAILED','shanah.atienza@gmail.com',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','','2026-11-25 07:06:28');
INSERT INTO "activity_log" VALUES(408,'LOGIN_FAILED','shanah.atienza@gmail.com',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','','2026-11-25 07:06:43');
INSERT INTO "activity_log" VALUES(409,'RESET_REQUESTED','shanahjoyatienza',27,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','','2026-11-25 07:07:42');
INSERT INTO "activity_log" VALUES(410,'OTP_SENT','',27,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','purpose=reset','2026-11-25 07:08:27');
INSERT INTO "activity_log" VALUES(411,'PASSWORD_CHANGED','shanahjoyatienza',27,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','','2026-11-25 07:09:35');
INSERT INTO "activity_log" VALUES(412,'ALERT_EMAIL_SENT','shanahjoyatienza',27,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','Your password was changed','2026-11-25 07:09:35');
INSERT INTO "activity_log" VALUES(413,'OTP_SENT','',27,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','purpose=login','2026-11-25 07:10:18');
INSERT INTO "activity_log" VALUES(414,'LOGIN_SUCCESS','shanahjoyatienza',27,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','session created','2026-11-25 07:10:38');
INSERT INTO "activity_log" VALUES(415,'RESET_REQUESTED','demo_user1',23,'127.0.0.1','Python-urllib/3.14','','2026-11-25 07:17:20');
INSERT INTO "activity_log" VALUES(416,'LOGIN_FAILED','demo_user1',23,'127.0.0.1','Python-urllib/3.14','','2026-11-25 07:17:21');
INSERT INTO "activity_log" VALUES(417,'RESET_REQUESTED','demo_user1',23,'127.0.0.1','Python-urllib/3.14','','2026-11-25 07:20:57');
INSERT INTO "activity_log" VALUES(418,'RESET_REQUESTED','demo_user1',23,'127.0.0.1','Python-urllib/3.14','','2026-11-25 07:21:55');
INSERT INTO "activity_log" VALUES(419,'RESET_REQUESTED','demo_user1',23,'127.0.0.1','Python-urllib/3.14','','2026-11-25 07:23:00');
INSERT INTO "activity_log" VALUES(420,'RESET_REQUESTED','demo_user1',23,'127.0.0.1','Python-urllib/3.14','','2026-11-25 07:28:29');
INSERT INTO "activity_log" VALUES(421,'LOGIN_FAILED','demo_user1',23,'127.0.0.1','Python-urllib/3.14','','2026-11-25 07:28:31');
INSERT INTO "activity_log" VALUES(422,'RESET_REQUESTED','demo_user1',23,'127.0.0.1','Python-urllib/3.14','','2026-11-25 07:29:34');
INSERT INTO "activity_log" VALUES(423,'OTP_SENT','',23,'127.0.0.1','Python-urllib/3.14','purpose=reset','2026-11-25 07:29:36');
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
INSERT INTO "otps" VALUES(46,1,'login','scrypt:32768:8:1$wnVWfcgyebXXZAJq$a1727db35f591ef73e6dde80a6a323202be155b5d1b1350017e065a7c60563bd045ab31f6abf168581609f6b53764c2c7783728ec58e4a3fc956fe2f1ca821a3','2026-11-23 20:38:08',0,1,0,'2026-11-23 20:35:08','2026-11-23 20:35:08');
INSERT INTO "otps" VALUES(47,1,'login','scrypt:32768:8:1$CfY9MRRbPxSKnCGi$ac5e864c2b62a61f9c7d6315d796586ce04fe9076dab63ae758ac67828155308252d9c8b3dc708a05246d47b2e3aa72e588ce8e6762ec04624b1819a459c90a6','2026-11-23 20:39:59',0,1,0,'2026-11-23 20:36:59','2026-11-23 20:36:59');
INSERT INTO "otps" VALUES(48,1,'login','scrypt:32768:8:1$6qmu1VjRmE8DLga9$0245c9e0f3b033c79b76dfa2714b0b98536472767844dca014da4931919a4118f468043a272dad4daaf21147fa6e112b8b0b457140337cd40bcb52e888cf4e67','2026-11-23 20:58:14',0,1,0,'2026-11-23 20:55:15','2026-11-23 20:55:15');
INSERT INTO "otps" VALUES(50,1,'login','scrypt:32768:8:1$ckyGcX2caRNj7VFu$9f60e554434a575cd41a9727afc3a0561cb48264c8225e5a9ba282e0f95475207e353887da65fd1ad74646c8c557c3a01f1fbbf9ef1680e1b9fe5b9b0088fa58','2026-11-23 21:13:06',0,1,0,'2026-11-23 21:10:07','2026-11-23 21:10:07');
INSERT INTO "otps" VALUES(52,1,'login','scrypt:32768:8:1$woNsPYs0ibIQjDEq$b113cd181c70e91fc3f2960d09877c3a0db1123f8d8c47a789a2bd73ea0f0bd6e3898cc8785e9bee79e0520797b842ada63a87ac443d4e7688a0373f4449e1d6','2026-11-23 21:16:50',0,1,0,'2026-11-23 21:13:51','2026-11-23 21:13:51');
INSERT INTO "otps" VALUES(53,1,'login','scrypt:32768:8:1$JW7UYqqwYxteuJVq$7684503732479f6c617f868e684b7839de212d0cd72b71121ad4e92a85c7775bef6e4af7cb5b83409af5391d9691d52c7248cad234a5b69063d48b6224960267','2026-11-24 17:39:30',0,1,0,'2026-11-24 17:36:31','2026-11-24 17:36:31');
INSERT INTO "otps" VALUES(54,1,'login','scrypt:32768:8:1$GfLjxDoNWoDvRjtY$3ab61d741a4d7c56e7fcce3d9f7e9cd021eef73a740c9ad10711bc7b7ac2e20333a81d512e7d1fa7cc00f5a58d69c6ddd7d3ead7e571b8afc094db1ec165a951','2026-11-24 17:40:47',0,1,0,'2026-11-24 17:37:47','2026-11-24 17:37:47');
INSERT INTO "otps" VALUES(58,1,'login','scrypt:32768:8:1$QwQxlwo6UXjqGRiY$a8a47751db87a818032284acb29500139c756459069ac64ddf696617bef5da72dc80a7ee066a6df179a04213bb0715983c186bb1657e67ad232c63c77940a223','2026-11-24 18:13:55',0,1,0,'2026-11-24 18:10:55','2026-11-24 18:10:55');
INSERT INTO "otps" VALUES(60,1,'login','scrypt:32768:8:1$Ojlz6wCmiX9sV3L9$85a84384b1f890aaf580b0389e613147aa753ab3dea6b489b84f165e8f16f774e3e078db4e10f7a308c56bbe89f6602e58b3b1e3725fef285809b33cfeef5234','2026-11-24 18:51:21',0,1,0,'2026-11-24 18:48:21','2026-11-24 18:48:21');
INSERT INTO "otps" VALUES(62,1,'login','scrypt:32768:8:1$slrYgwQwb7ULKH7O$4e2b5828c464d9c4163f523cf37772e6f7525e10bf1f42b432d4561521a9d5690320cfdfcd8c8463f5bdbc725c97633ccd592c9cd02c8a46cafd68d837fdde82','2026-11-24 18:54:21',0,1,0,'2026-11-24 18:51:21','2026-11-24 18:51:21');
INSERT INTO "otps" VALUES(63,1,'login','scrypt:32768:8:1$ySoCnkf27do4lKRI$5b3b5ceec09b01f5dc25dbfd0be49737344e1f094b08070dfb7b82f514177e5aca44920b6ea645d4617265f6d06d594c27919031a4eec6803495c89752cc84ab','2026-11-24 19:20:27',0,1,0,'2026-11-24 19:17:28','2026-11-24 19:17:28');
INSERT INTO "otps" VALUES(65,1,'login','scrypt:32768:8:1$ht2ECXwjL5BmzVRB$134803e356c8b2c4bdc77eafa32558d12eccb3109aec42eb4ea6114e204c6099a4ec1400bb6ddf2049819aa11c23e921fe332d1aae550c27d7f822e15e32ec83','2026-11-24 19:24:43',0,1,0,'2026-11-24 19:21:43','2026-11-24 19:21:43');
INSERT INTO "otps" VALUES(68,1,'login','scrypt:32768:8:1$Mkkvkp5W5E8uFijz$2b2b10b604afea15a3211662172fa099dd405ed928e4acf15a190381d0037ef573aead9826bd94b13793ef4938df997383754b2572591201309b5ffaf77da542','2026-11-24 19:44:39',0,1,0,'2026-11-24 19:41:39','2026-11-24 19:41:39');
INSERT INTO "otps" VALUES(69,1,'login','scrypt:32768:8:1$ejiwNoJVCVFKWARw$793f63c86e99e8145a07a4aef027884380a17af115ebf7b7ec1791503cdb632bf6b3c91f57dc268073afe0ae6917d2d58a07d411c6f57e2f13eab02c47e60184','2026-11-24 19:45:42',0,1,0,'2026-11-24 19:42:42','2026-11-24 19:42:42');
INSERT INTO "otps" VALUES(70,1,'login','scrypt:32768:8:1$FQJia42pNPyvc1Jz$0fe46d1ca68b67d8b2799c07f465dbf5dca27e63cb0f1164f0b14674e190888fe8a0ef055c05e0701010c7ff6b70df561b32328684861cf84d89aa500a736bd3','2026-11-24 19:47:01',0,1,0,'2026-11-24 19:44:01','2026-11-24 19:44:01');
INSERT INTO "otps" VALUES(89,27,'register','scrypt:32768:8:1$vIGr8aBBZW8kgfyD$1475944544fdc3bcbf145fc15edbc68b038ccd06dc68d5746335d02ee4faf00f79d7ccde1815b4572fcfd850b75cf642f8b481cb3e708c7df15c1654e3a231d9','2026-11-25 06:48:08',0,1,0,'2026-11-25 06:45:08','2026-11-25 06:45:08');
INSERT INTO "otps" VALUES(90,27,'register','scrypt:32768:8:1$q0uxfSHYUe3YDrwb$06fecf1473784c35fdc3078f043e6fa46678ab16e583350238fa009674a60f4af627f841d4f46ad404f2ba504b89774112209435bd029bfb614fddf44979fd51','2026-11-25 06:52:13',0,1,0,'2026-11-25 06:49:13','2026-11-25 06:49:13');
INSERT INTO "otps" VALUES(91,27,'login','scrypt:32768:8:1$Nie0jv68zDT2RDqj$ca32a083abfb38c239ead13970161832ff9d88ad3f93a3309a1e8ef51eea1b722482df5d0a9a8f6ca9259d181acefaf3e53873d210f35ea001a428ce42d684a6','2026-11-25 06:53:39',0,1,0,'2026-11-25 06:50:39','2026-11-25 06:50:39');
INSERT INTO "otps" VALUES(92,27,'login','scrypt:32768:8:1$dZghNPpipjYtHBot$d166e9927adbdb080cf30f613f889110a0052f7769d61df41670b41c37f3e753c379a6f5ca8c9402d1ace4a6114944606d868c4d829a841840dd60f5ad7b3e3d','2026-11-25 07:05:02',0,1,0,'2026-11-25 07:02:03','2026-11-25 07:02:03');
INSERT INTO "otps" VALUES(93,1,'login','scrypt:32768:8:1$LuBTOdkT6X3p4D4s$905711233d425410d595172ce00fb78aba6c266f04d9bc05bad470c2bf8fc9f5abcc5e3e8f7abd2465e08f831cbe252630c14a2092e13a575527797d809a639b','2026-11-25 07:07:13',0,1,0,'2026-11-25 07:04:14','2026-11-25 07:04:14');
INSERT INTO "otps" VALUES(94,27,'reset','scrypt:32768:8:1$lqDaF7vGsFFPLpjx$a9b4333de484019c24a1780a318e39bdbd379c4c774797e9bda3098a3a89eb617a7c8b9f6a39ce210b0f807b1cf818e5c0e4d706307edb3174bd8b64bdf7bda0','2026-11-25 07:11:27',0,1,0,'2026-11-25 07:08:27','2026-11-25 07:08:27');
INSERT INTO "otps" VALUES(95,27,'login','scrypt:32768:8:1$2s14eCbbIxfy3LJ2$d038cbf3756e28c8519c730c63fb483ee08495cbefc8eeb2bf981cd5d72c56d8714aaf00792940385d201e6ee6ed1cb90b6e3fe68ae17558c27399a04087e46b','2026-11-25 07:13:17',0,1,0,'2026-11-25 07:10:18','2026-11-25 07:10:18');
INSERT INTO "otps" VALUES(96,23,'reset','scrypt:32768:8:1$1SKcVWIsFukr1Qux$dc1f60024558bea340abbc4ec0c89e4533a80a640f608bcebf7dc60727addc8bc86a2a2dbc4c2ea3f7578f3ffabba97da12f4a4fbd6e46aeae8db4a12a2bb553','2026-11-25 07:25:02',0,1,0,'2026-11-25 07:22:02','2026-11-25 07:22:02');
INSERT INTO "otps" VALUES(97,23,'reset','scrypt:32768:8:1$iNcg4GK6w4ngw1t9$bd6639f4f2324741cbc413ee4163d348c8b08e67c3c29430c5f460248d31c9d0c9a81f584c6429c9b2851144fb69afaddc5bd9631756ed53d8e0c95c8033048c','2026-11-25 07:32:36',0,0,0,'2026-11-25 07:29:36','2026-11-25 07:29:36');
CREATE TABLE password_history (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        user_id INTEGER NOT NULL,
        password_hash TEXT NOT NULL,
        created_at TEXT DEFAULT CURRENT_TIMESTAMP
    );
INSERT INTO "password_history" VALUES(16,1,'scrypt:32768:8:1$PwoyMJQZY68jq2CD$a52764048e26167e6538acc9fafaba12ac8d13ac7b819ca1ef9868d255f9d8458df2fe1011f976dbcbaa1f4d8c44efccdb17f5da2d2dc99b179f8c3d15ab3e85','2026-11-20 12:14:03');
INSERT INTO "password_history" VALUES(27,23,'scrypt:32768:8:1$2rACLLe4vBDjRpO3$27baec10632fd50bada8354b424abf026c105d24996d1f0a55b921e89882c9e4d8de0c963ac182f133468104dec018b021ce7cab125d9c494ff515517e7143a5','2026-11-25 03:35:17');
INSERT INTO "password_history" VALUES(28,24,'scrypt:32768:8:1$WUnKkG3DOlTM3dqv$453901a52c2b19d9b4c9366a952c5968bac1c5d254104767f87383f579f4ed65671c9d46499bac3bb2e3feca0f60c36782a34a79b999b3b27768926988fca4e7','2026-11-25 03:35:18');
INSERT INTO "password_history" VALUES(30,26,'scrypt:32768:8:1$cC6yFuWI5d8IyQRs$80f243c7c11823995a6d68f0100bcc7ae2c55fff31e548e5f91e7b0b3611875fdd636051e2cfaac759b0285fb6449ad81f44513e15d2c4f1bf26f05a30969d54','2026-11-25 06:31:27');
INSERT INTO "password_history" VALUES(31,27,'scrypt:32768:8:1$DIponHNL6pYNeIW2$09ad0fe5b6b9676adaae4ed8152aab7cc22c83dc45622c5654a27911f348b28a4202b4885c108b41cac2fe999d7a920091fa524c25232f84ea8fc637e4ec983f','2026-11-25 06:45:08');
INSERT INTO "password_history" VALUES(32,27,'scrypt:32768:8:1$xTsWlbhnLEddwjGf$216705b3999e4b2f5ea255911a4a768a96fc129f81ba7ca255ec5c27e1b8be197e97518fcd26982f4b897341fdbafdceed8fe16a372a3c47f08551e4da27448a','2026-11-25 07:09:34');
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
INSERT INTO "sessions" VALUES('TYSymfcjI2g0Fhxm-pJOnHi9PNOzCcE6TVyZ13QjHgY','{"captcha_login": "9", "captcha_q_login": "2 + 7 = ?", "captcha_admin": "0", "captcha_q_admin": "5 - 5 = ?", "captcha_register": "7", "captcha_q_register": "8 - 1 = ?", "captcha_forgot": "18", "captcha_q_forgot": "9 + 9 = ?", "csrf": "B3eTVI3Pr4VwF9RkohWH_KWWBGNdpTnhlVNxY1TQ6FE"}',1.795457585760272979e+09,1.795458065760272979e+09);
INSERT INTO "sessions" VALUES('FLNNQJnaC2lSXj58k0zomI_eeQVJzrmhZDHg7YeGaAQ','{"captcha_login": "4", "captcha_q_login": "1 + 3 = ?", "captcha_admin": "2", "captcha_q_admin": "5 - 3 = ?", "captcha_register": "14", "captcha_q_register": "9 + 5 = ?", "captcha_forgot": "1", "captcha_q_forgot": "2 - 1 = ?", "csrf": "d_jn-RQfnxKH50IDxxjH-j_om4knaQ2fDqfbvimpAyQ"}',1.795463027829373599e+09,1.795463507829373599e+09);
INSERT INTO "sessions" VALUES('F9qMb2Tf1rZP1wPqv67_2OZn11m9PVqIv5GcO3tkOQA','{"captcha_login": "1", "captcha_q_login": "9 - 8 = ?", "captcha_admin": "5", "captcha_q_admin": "4 + 1 = ?", "captcha_register": "2", "captcha_q_register": "4 - 2 = ?", "captcha_forgot": "12", "captcha_q_forgot": "9 + 3 = ?", "csrf": "LqYamP6spGWDmAOdrvhDCuwQSDePQyKYTW_nt9wqWCk"}',1.7954630282846272e+09,1.7954635082846272e+09);
INSERT INTO "sessions" VALUES('YUAfymTPlJaDMU3Dj2vgvNY_XMuDjcykFDihJgq7vn0','{"captcha_login": "1", "captcha_q_login": "3 - 2 = ?", "captcha_admin": "8", "captcha_q_admin": "1 + 7 = ?", "captcha_register": "0", "captcha_q_register": "5 - 5 = ?", "captcha_forgot": "15", "captcha_q_forgot": "7 + 8 = ?", "csrf": "hvfo3gu2DB3AyWB8BIiGGWQNTiD8aHsElmxplAjHyls"}',1.795463028534580946e+09,1.795463508534580946e+09);
INSERT INTO "sessions" VALUES('myfe7mQXaHhnbdAMYBVuPdGqpXpFNv6OJ2_crqip9Rw','{"captcha_login": "2", "captcha_q_login": "6 - 4 = ?", "captcha_admin": "7", "captcha_q_admin": "6 + 1 = ?", "captcha_register": "10", "captcha_q_register": "8 + 2 = ?", "captcha_forgot": "5", "captcha_q_forgot": "9 - 4 = ?", "csrf": "NhzGWBvScZ_qDtbIP1OUNvcwprxVR_cBKAN0GcK3QYQ"}',1.795463028728136777e+09,1.795463508728136777e+09);
INSERT INTO "sessions" VALUES('fgDLKidaJF5IvAh-ycjdYvhPGgNDXcnpl2khgnTj_bI','{"captcha_login": "2", "captcha_q_login": "3 - 1 = ?", "captcha_admin": "0", "captcha_q_admin": "7 - 7 = ?", "captcha_register": "0", "captcha_q_register": "2 - 2 = ?", "captcha_forgot": "3", "captcha_q_forgot": "7 - 4 = ?", "csrf": "byar53lQYBYEbxe-bKBNKXqp_SMu5e5rkz2CfOqlLAw"}',1.795463029088889599e+09,1.795463509088889599e+09);
INSERT INTO "sessions" VALUES('LPUnwRfKhE20bqGZsOL6YWKFYan4SbCcSDKZyIg6768','{"captcha_login": "4", "captcha_q_login": "9 - 5 = ?", "captcha_admin": "2", "captcha_q_admin": "9 - 7 = ?", "captcha_register": "4", "captcha_q_register": "6 - 2 = ?", "captcha_forgot": "13", "captcha_q_forgot": "9 + 4 = ?", "csrf": "xbZh2Z4Ow0WR8Px_qwRoANCoUj25XquQw1ZODgWqER0"}',1.795464534963796854e+09,1.795465014963796854e+09);
INSERT INTO "sessions" VALUES('tOlE2eQ2GAF3eE5IEjgiwVXIsR6lHI7vL79fkgTmIJo','{"captcha_login": "12", "captcha_q_login": "5 + 7 = ?", "captcha_admin": "13", "captcha_q_admin": "6 + 7 = ?", "captcha_register": "9", "captcha_q_register": "7 + 2 = ?", "captcha_forgot": "10", "captcha_q_forgot": "8 + 2 = ?", "csrf": "9outzcfnU1jSVbMJWABBVteEzunhChwF52wsVH20rQE"}',1.795465529442373038e+09,1.795466009442373038e+09);
INSERT INTO "sessions" VALUES('8_cn3PKCchH4qocsVou_c2V4EpRHv-_8bBFysPXrphY','{"flashes": [{"message": "Please log in to access your dashboard.", "category": "error"}]}',1.79546552963996911e+09,1.79546600963996911e+09);
INSERT INTO "sessions" VALUES('0c5gzkb6yUzdbm2LnLsI84aAaCmXt9LcV5sPsrKmOTI','{"captcha_login": "16", "captcha_q_login": "7 + 9 = ?", "captcha_admin": "5", "captcha_q_admin": "2 + 3 = ?", "captcha_register": "11", "captcha_q_register": "4 + 7 = ?", "captcha_forgot": "0", "captcha_q_forgot": "8 - 8 = ?", "csrf": "Z_lJLr6nM7hqXfk7EfMAkCugQ7bueoBfqy4yNXiRrbk"}',1.795465723387188435e+09,1.795466203387188435e+09);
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
INSERT INTO "sessions" VALUES('aZy239a_J4plE2yF3b7jkv-nD4lB53CxWbU1M-Maq94','{"csrf": "L2yGG6fgQl3dqswfFWi0dcECfOqoAelcN8T2M_7O_l8"}',1.795573355635167598e+09,1.795573835635167598e+09);
INSERT INTO "sessions" VALUES('i1C3T850sES-CHY_NIOquNogAyfYkPrnj7vbTanUBAE','{"captcha_login": "10", "captcha_q_login": "7 + 3 = ?", "captcha_admin": "7", "captcha_q_admin": "9 - 2 = ?", "captcha_register": "5", "captcha_q_register": "6 - 1 = ?", "captcha_forgot": "12", "captcha_q_forgot": "6 + 6 = ?", "csrf": "JbLYn3KqoifrarLNvuQaetEpTp9rsX8BNh_CzxOqjYA", "last_login_username": "'' or ''1''=''1", "login_failed": 1}',1.795573359862798452e+09,1.795573839862798452e+09);
INSERT INTO "sessions" VALUES('t-WAbDyPBOSXXfjvbOf1TzhS1orR8H_WWZb_bk8YNlw','{"csrf": "JyZ5EbsMEY36Mn04iBUtUZo7F9PT6LTDWL2wCRQLhv0"}',1.795573357702188492e+09,1.795573837702188492e+09);
INSERT INTO "sessions" VALUES('-PJLVT1tx8bgxPyPJ5x4R2BI0RyHHZmiV59-2YU3Lds','{"captcha_login": "5", "captcha_q_login": "2 + 3 = ?", "captcha_admin": "10", "captcha_q_admin": "2 + 8 = ?", "captcha_register": "9", "captcha_q_register": "7 + 2 = ?", "captcha_forgot": "2", "captcha_q_forgot": "9 - 7 = ?", "csrf": "etpS6nDt2u1CZE2wWUYTJsm6fM3v8QzCzMS4kx7Y0Us"}',1.795573359692841053e+09,1.795573839692841053e+09);
INSERT INTO "sessions" VALUES('dYTGV2a8sSYoyLWlsdV4nbgwe7jC_Yd7bWwPW1V0YB0','{"captcha_login": "H3GEF", "captcha_q_login": "H3GEF", "captcha_admin": "CVKVP", "captcha_q_admin": "CVKVP", "captcha_register": "JZ85T", "captcha_q_register": "JZ85T", "captcha_forgot": "YRCN3", "captcha_q_forgot": "YRCN3", "csrf": "UDrYav_SyyGh4bZZI8860FStKcmg9Nhcsd63sPSrkBE"}',1.795576073180857419e+09,1.795576553180857419e+09);
INSERT INTO "sessions" VALUES('hW50t1P5meaxht2ogs2HOR6BAR43cxmtABw0NXKyKVc','{"captcha_login": "AJWHZ", "captcha_q_login": "AJWHZ", "captcha_admin": "4RFGN", "captcha_q_admin": "4RFGN", "captcha_register": "TDLZT", "captcha_q_register": "TDLZT", "captcha_forgot": "KAQMS", "captcha_q_forgot": "KAQMS", "csrf": "bbQ6rDBw9XLuhoejl79AVWpBQ4dRL6z-tRW5WTr1H6w"}',1.795577046741731643e+09,1.795577526741731643e+09);
INSERT INTO "sessions" VALUES('r2y2yE1U7n_F9Jcl_rYT79SX0gGZo3EtBadLGGrcQ0g','{"captcha_login": "2M8N9", "captcha_q_login": "2M8N9", "captcha_admin": "49QZY", "captcha_q_admin": "49QZY", "captcha_register": "7P32P", "captcha_q_register": "7P32P", "captcha_forgot": "QXKQ9", "captcha_q_forgot": "QXKQ9", "csrf": "oy3I1vzfDvf_BXExFEaHaScVIFDFeI4lzABHHzyop2w"}',1.795578104914500713e+09,1.795578584914500713e+09);
INSERT INTO "sessions" VALUES('rnA5S31zdx1G293M9COEfSsYaLanC-JEFLvYnabZ1lQ','{"captcha_login": "7LT3A", "captcha_q_login": "7LT3A", "captcha_admin": "AT789", "captcha_q_admin": "AT789", "captcha_register": "6WPS3", "captcha_q_register": "6WPS3", "captcha_forgot": "3FM84", "captcha_q_forgot": "3FM84", "csrf": "EktxsUuJwpBV8AJgj7kDtHOy3H8J-1b3DZV4Wqa2VnY"}',1.795587302856079102e+09,1.795587782856079102e+09);
INSERT INTO "sessions" VALUES('TwLa4H3EJ4-wiUtaIHI-bedoAqXmOqzpEQfftlBSiiY','{"captcha_login": "57AQJ", "captcha_q_login": "57AQJ", "captcha_admin": "6LKFU", "captcha_q_admin": "6LKFU", "captcha_register": "M5WMD", "captcha_q_register": "M5WMD", "captcha_forgot": "YKAQY", "captcha_q_forgot": "YKAQY", "csrf": "Ni3q3Hdp42eupAIETM0JxU2cv2ni27tUGaLViHXQv4s"}',1.795587345081654071e+09,1.795587825081654071e+09);
INSERT INTO "sessions" VALUES('DvA87z-AnPGn2IFmxUJ0AIo43WqjcdFSmMZf7lcOgdU','{"captcha_login": "K5YZS", "captcha_q_login": "K5YZS", "captcha_admin": "78SBS", "captcha_q_admin": "78SBS", "captcha_register": "8USGU", "captcha_q_register": "8USGU", "captcha_forgot": "TLBXF", "captcha_q_forgot": "TLBXF", "csrf": "MIDbQ5joEy_wSpZwYo8S7S0XsyLH8fbaSiJPX5IbdG0"}',1.795587398122841119e+09,1.795587878122841119e+09);
INSERT INTO "sessions" VALUES('nJfoPwQQjKOEsyNkRtG_VmcahJUI7z3e_si8KrKfbbA','{"captcha_login": "VF7NM", "captcha_q_login": "VF7NM", "captcha_admin": "Y7WMT", "captcha_q_admin": "Y7WMT", "captcha_register": "", "captcha_q_register": "3R5LM", "captcha_forgot": "S5DYS", "captcha_q_forgot": "S5DYS", "csrf": "6rBMnUmRuwkif2qK3fEDtADB5iHUZ5Hi57cZiy0XEow", "form_errors": {"province": "Province must be in Title Case."}, "form_values": {"id_number": "9999-0099", "first_name": "Juan", "middle_name": "", "last_name": "Dela Cruz", "name_extension": "", "extension_other": "", "birthdate": "1998-05-15", "purok": "Purok 1", "barangay": "Poblacion", "city": "Butuan", "province": "Agusan del Norte", "country": "Philippines", "zip": "8600", "email": "sja.shanahjoyatienza+test3@gmail.com", "username": "shantest88", "ticket_type": "VIP", "event_date": "2026-12-20", "ticket_reference": "1234-5679", "special_requests": "Window seat, please.", "security_q1": "Q1", "security_q2": "Q4", "security_q3": "Q6", "age": 28}, "active_tab": "register"}',1.795587468648030757e+09,1.795587948648030757e+09);
INSERT INTO "sessions" VALUES('C2cnz8GWQZrV0Ph22_YoDJ8wVHFFlMVsej1nYZJCxX0','{"captcha_login": "CVJTH", "captcha_q_login": "CVJTH", "captcha_admin": "AS2NF", "captcha_q_admin": "AS2NF", "captcha_register": "6XRPL", "captcha_q_register": "6XRPL", "captcha_forgot": "VXZYY", "captcha_q_forgot": "VXZYY", "csrf": "kyiuGbbP1sxA-iGdUxDjLNVtn9rY2j0T8HxzYscGZbw"}',1.795588637771493673e+09,1.795589117771493673e+09);
INSERT INTO "sessions" VALUES('4_fSzzFfGbuvMEfSJbRzg29IB15LknB2YikOsF66B-E','{"captcha_login": "2KJKN", "captcha_q_login": "2KJKN", "captcha_admin": "A234M", "captcha_q_admin": "A234M", "captcha_register": "WG965", "captcha_q_register": "WG965", "captcha_forgot": "Q5HAN", "captcha_q_forgot": "Q5HAN", "csrf": "3mznGNwMAmEHtOAHZjQXrQULAQ8csQoTeLccywn8pDs"}',1.795588872072122813e+09,1.795589352072122813e+09);
INSERT INTO "sessions" VALUES('4jGdN2F0Nb4UjbzcDaDmnQCLokx9Qn3nb9db3oCPM-w','{"captcha_login": "8GYWD", "captcha_q_login": "8GYWD", "captcha_admin": "85GGY", "captcha_q_admin": "85GGY", "captcha_register": "H5Y4R", "captcha_q_register": "H5Y4R", "captcha_forgot": "NC3HJ", "captcha_q_forgot": "NC3HJ", "csrf": "0qKNj_q5jZYJych1zRNTl33MQ0v7lFTRTIU3AF1eM2Y"}',1.795590992821449279e+09,1.795591472821449279e+09);
INSERT INTO "sessions" VALUES('wyeTnwIVwTgkrNwICo-PF8RUN0wpUxumZFjeG4KxSOM','{"captcha_login": "YU26T", "captcha_q_login": "YU26T", "captcha_admin": "DRRVQ", "captcha_q_admin": "DRRVQ", "captcha_register": "GRQJA", "captcha_q_register": "GRQJA", "captcha_forgot": "M6HNT", "captcha_q_forgot": "M6HNT", "csrf": "WUQdiQ8kMj9FZLJjrxrhcWEfOQsy9DlYTwOdCNjrgrM", "pwreset_stage": "question", "pwreset_user_id": 23, "pwreset_username": "demo_user1", "pwreset_questions": ["Q1", "Q4", "Q6"], "pwreset_chosen": "Q1", "flashes": [{"message": "One or more answers are incorrect.", "category": "error"}]}',1.795591041606645822e+09,1.795591521606645822e+09);
INSERT INTO "sessions" VALUES('KJz38smL-KhHLvXhJadWz8hDHasqP3xALJZZZt_svFM','{"captcha_login": "2ELEQ", "captcha_q_login": "2ELEQ", "captcha_admin": "HZRT8", "captcha_q_admin": "HZRT8", "captcha_register": "P3EJZ", "captcha_q_register": "P3EJZ", "captcha_forgot": "5837R", "captcha_q_forgot": "5837R", "csrf": "k2zhU8ekLe5uzNytv1TecyEmRlu1flORvhfRa6HOIwk"}',1.795591129770387888e+09,1.795591609770387888e+09);
INSERT INTO "sessions" VALUES('FNG4rcuyb8-TJl1q8V3Euo-zmf25dGqMjj0OHjBtBy0','{"captcha_login": "3DV5N", "captcha_q_login": "3DV5N", "captcha_admin": "BL2R6", "captcha_q_admin": "BL2R6", "captcha_register": "CZ69X", "captcha_q_register": "CZ69X", "captcha_forgot": "4TCGM", "captcha_q_forgot": "4TCGM", "csrf": "rGLZIPqz6Ge-2nWzlnqqxeOr-131Pe-nrJhEj37_2bw"}',1.795591215777601719e+09,1.795591695777601719e+09);
INSERT INTO "sessions" VALUES('uUOozKvoc9f7rKnVHneLaMWvJYYaxzrzvztyMZ7iGkM','{"captcha_login": "THN6S", "captcha_q_login": "THN6S", "captcha_admin": "K6BB9", "captcha_q_admin": "K6BB9", "captcha_register": "RDMQ9", "captcha_q_register": "RDMQ9", "captcha_forgot": "Y3EPB", "captcha_q_forgot": "Y3EPB", "csrf": "Nhp7r2dt4Ec33EKIyBrhj6byzJ5WMD4XAjZEPVNu1LE", "pwreset_stage": "question", "pwreset_user_id": 23, "pwreset_username": "demo_user1", "pwreset_questions": ["mother_maiden", "first_pet", "birth_city"]}',1.795591257807119369e+09,1.795591737807119369e+09);
INSERT INTO "sessions" VALUES('IuMn3dZoVAHGa3TXXpYvY0mYQybyttrPUCknxaFahxs','{"captcha_login": "JUSJ4", "captcha_q_login": "JUSJ4", "captcha_admin": "ZACJ7", "captcha_q_admin": "ZACJ7", "captcha_register": "AXRCD", "captcha_q_register": "AXRCD", "captcha_forgot": "JKMWM", "captcha_q_forgot": "JKMWM", "csrf": "iqAI9_UOsahumNesyIiS7O9ccnaBtmZZbn8WnfCcuuQ", "pwreset_stage": "question", "pwreset_user_id": 23, "pwreset_username": "demo_user1", "pwreset_questions": ["mother_maiden", "first_pet", "birth_city"], "pwreset_chosen": "MOTHER_MAIDEN", "form_errors": {"security_q": "Please choose one of your registered questions."}, "flashes": [{"message": "Please answer your security questions and verify the OTP first.", "category": "error"}]}',1.795591324801653147e+09,1.795591804801653147e+09);
INSERT INTO "sessions" VALUES('sFNg-UVYjNXZXsm5A10BUt43C5wDV51W3oL1-3L3iTA','{"captcha_login": "YLR98", "captcha_q_login": "YLR98", "captcha_admin": "82829", "captcha_q_admin": "82829", "captcha_register": "MW9JJ", "captcha_q_register": "MW9JJ", "captcha_forgot": "", "captcha_q_forgot": "DSEKE", "csrf": "zZVqV7yc20G2bc7V4nOnYjadM0RyTK9i3us3Jcw7Y9w", "pwreset_stage": "question", "pwreset_user_id": 23, "pwreset_username": "demo_user1", "pwreset_questions": ["mother_maiden", "first_pet", "birth_city"], "pwreset_chosen": "FIRST_PET", "form_errors": {"security_q": "Please choose one of your registered questions."}}',1.795591381191147089e+09,1.795591861191147089e+09);
INSERT INTO "sessions" VALUES('23uX2UAfmTlR0pE1TnROZT2GLbtMPKV-oYBURLQk-aA','{"captcha_login": "CLXAF", "captcha_q_login": "CLXAF", "captcha_admin": "5RVM6", "captcha_q_admin": "5RVM6", "captcha_register": "XK7J4", "captcha_q_register": "XK7J4", "captcha_forgot": "R24ZH", "captcha_q_forgot": "R24ZH", "csrf": "MaBMFaLXDe-rz2_DRbKihJVsO7pPzxRZfd3EwasthyI"}',1.795591624295883179e+09,1.795592104295883179e+09);
INSERT INTO "sessions" VALUES('op7hOWu4MrJi0aOk2S2SRecCMvC2j_JVCrCmlvp_HpU','{"captcha_login":"FJSAC","captcha_q_login":"FJSAC","captcha_admin":"AZ7RS","captcha_q_admin":"AZ7RS","captcha_register":"V8M9D","captcha_q_register":"V8M9D","captcha_forgot":"DRHBD","captcha_q_forgot":"DRHBD","csrf":"932Kh-c4xRTT_PTHhrMK36lO89Ia5abrIh9JUVpL7ig"}',1.795591670108886004e+09,1.795592150021326066e+09);
INSERT INTO "sessions" VALUES('CHpB8ZGN6sy1XAofyvhfmRU_Q67nreDD6Gov8cwdjQE','{"captcha_login": "Z5ZTP", "captcha_q_login": "Z5ZTP", "captcha_admin": "3D8JG", "captcha_q_admin": "3D8JG", "captcha_register": "MBLSQ", "captcha_q_register": "MBLSQ", "captcha_forgot": "", "captcha_q_forgot": "ECV3V", "csrf": "VpLsKcBGLhvRol4Ui4I-BA03z3dtf651jD_RHwFC8SA", "pwreset_stage": "question", "pwreset_user_id": 23, "pwreset_username": "demo_user1", "pwreset_questions": ["mother_maiden", "first_pet", "birth_city"], "pwreset_chosen": "first_pet", "flashes": [{"message": "One or more answers are incorrect.", "category": "error"}]}',1.795591711500597239e+09,1.795592191500597239e+09);
INSERT INTO "sessions" VALUES('2v3KzVoEK3SEm_dnHqqxl1AeiB0uyXk8fLosHUoiDUU','{"captcha_login": "MKM3B", "captcha_q_login": "MKM3B", "captcha_admin": "GVW79", "captcha_q_admin": "GVW79", "captcha_register": "V6L5V", "captcha_q_register": "V6L5V", "captcha_forgot": "MVQVL", "captcha_q_forgot": "MVQVL", "csrf": "4LJwueQk5-6KLIvCGTBsyz3TrFfuCMlEjhbxxU-SCjA", "pwreset_stage": "question", "pwreset_user_id": 23, "pwreset_username": "demo_user1", "pwreset_questions": ["mother_maiden", "first_pet", "birth_city"], "pwreset_otp_ok": true}',1.795591780608950376e+09,1.795592260608950376e+09);
CREATE TABLE users (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            first_name TEXT NOT NULL,
            last_name TEXT NOT NULL,
            email TEXT UNIQUE NOT NULL,
            password_hash TEXT NOT NULL,
            role TEXT NOT NULL DEFAULT 'user',
            created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        , consent_at TIMESTAMP, consent_version TEXT, security_q1 TEXT, security_a1 TEXT, security_q2 TEXT, security_a2 TEXT, security_q3 TEXT, security_a3 TEXT, id_number TEXT, username TEXT, middle_name TEXT, name_extension TEXT, extension_other TEXT, birthdate TEXT, age INTEGER, purok TEXT, barangay TEXT, city TEXT, province TEXT, country TEXT, zip TEXT, is_active INTEGER NOT NULL DEFAULT 1, verified_at TEXT, ticket_type TEXT, event_date TEXT, ticket_reference_enc TEXT, ticket_reference_hash TEXT, special_requests TEXT, failed_attempts INTEGER NOT NULL DEFAULT 0, lockout_tier INTEGER NOT NULL DEFAULT 0, locked_until TEXT);
INSERT INTO "users" VALUES(1,'Admin','Eventra','admin@eventra.com','scrypt:32768:8:1$PwoyMJQZY68jq2CD$a52764048e26167e6538acc9fafaba12ac8d13ac7b819ca1ef9868d255f9d8458df2fe1011f976dbcbaa1f4d8c44efccdb17f5da2d2dc99b179f8c3d15ab3e85','admin','2026-11-12 08:05:08',NULL,NULL,NULL,'s',NULL,'s',NULL,'s',NULL,'admin',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,'2026-11-25 07:26:56',NULL,NULL,NULL,NULL,NULL,0,0,NULL);
INSERT INTO "users" VALUES(2,'Test','User','test@test.com','scrypt:32768:8:1$CR4NiFZ6JsWqxccB$5952cec8f0057752d16f245aa204c9c60729f397c7e11cb524be93a092fb882191dcc7571aa2751f39ec96a85b51a85bc74cdf28a00d56956dca48df943fffc9','user','2026-11-12 08:07:17',NULL,NULL,NULL,'s',NULL,'s',NULL,'s',NULL,'testuser',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL);
INSERT INTO "users" VALUES(3,'sam','sam','sam@gmail.com','scrypt:32768:8:1$RpqRxChCqO2z0dlk$f34e6d3b7215ed6b10dbd7a29a6379b1726b9cb2588ae99987e39849bd8a77b42a43293720fb5d861642dea5005f0b7ab629e4debb477504a4fc3330e723501a','user','2026-11-12 08:09:37',NULL,NULL,NULL,'s',NULL,'s',NULL,'s',NULL,'samuser',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL);
INSERT INTO "users" VALUES(4,'shanah','joy','shanah@gmail.com','scrypt:32768:8:1$AKKvIWUCr18njfMH$7185b81869e145dad54b8a8afeb93d85ec46fe2916a9c31a3f99479f105acbf45e3d5a7ba8d4d0eaf6a39e8da9d3b1c2b8e6be339886ef4ae83d2d7b69df597d','user','2026-11-15 01:18:36','2026-11-15 01:18:36','v1.0','mother_maiden','s','birth_city','s','first_school','s',NULL,'shanahuser',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL);
INSERT INTO "users" VALUES(5,'elma','elma','elma@gmail.com','scrypt:32768:8:1$WVNzLswaA79ay6oA$ae5c06ae0912f754ad275e487bd69bb347f48197309dc8aa55ddf2ea4f5ce08f69145c6341a3f7dd66917e98b7202858a59b7b4cedefa04a829138d7f73ddc2f','user','2026-11-15 01:30:32','2026-11-15 01:30:32','v1.0','mother_maiden','s','first_pet','s','birth_city','s',NULL,'elmauser',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL);
INSERT INTO "users" VALUES(23,'Demo','User One','demo1@example.com','scrypt:32768:8:1$2rACLLe4vBDjRpO3$27baec10632fd50bada8354b424abf026c105d24996d1f0a55b921e89882c9e4d8de0c963ac182f133468104dec018b021ce7cab125d9c494ff515517e7143a5','user','2026-11-25 03:35:16','2026-11-25 03:35:16','v1.0','mother_maiden','s','first_pet','s','birth_city','s','241-00901','demo_user1',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,'2026-11-25 03:35:16',NULL,NULL,'U/WT48NXugDDAoP4eyYHkCSZ/QKlv/te2SwVafO9Dtg=','79c2973407c41411ee4c7402c1824202d0477270272424a461a5c330bb2cf332',NULL,2,0,NULL);
INSERT INTO "users" VALUES(24,'Demo','User Two','demo2@example.com','scrypt:32768:8:1$WUnKkG3DOlTM3dqv$453901a52c2b19d9b4c9366a952c5968bac1c5d254104767f87383f579f4ed65671c9d46499bac3bb2e3feca0f60c36782a34a79b999b3b27768926988fca4e7','user','2026-11-25 03:35:16','2026-11-25 03:35:16','v1.0','mother_maiden','s','first_pet','s','birth_city','s','241-00902','demo_user2',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,'2026-11-25 03:35:16',NULL,NULL,'nHecdfgHSYVVIZcERquB7ONO4q346bIArsYHTwIEmOY=','33ac1e16e563edab6825099bcd0c70143fbb3e3dbf5e61c00ca52c068783ba66',NULL,0,0,NULL);
INSERT INTO "users" VALUES(26,'Shanah Joy','Atienza','shanahjoy.archive@example.com','scrypt:32768:8:1$cC6yFuWI5d8IyQRs$80f243c7c11823995a6d68f0100bcc7ae2c55fff31e548e5f91e7b0b3611875fdd636051e2cfaac759b0285fb6449ad81f44513e15d2c4f1bf26f05a30969d54','user','2026-11-25 06:31:27','2026-11-25 06:31:25','v1.0','Q1','s','Q4','s','Q6','s','1234-1234','shanahjoy','Candole','','','2006-08-13',20,'PUROK 6 A BALANGHAI','Libertad','Butuan City','Agusan Del Norte','Philippines','8600',1,'2026-11-25 06:36:39','General Admission','2027-01-05','VEAg6cVEtfW5YzIEKMfGw/DKp8nDoaSSILtOg64u2nE=','b93d37ecfd49a4a3131a797a6f33b0af88046ffd8fb1f0186b82abe3b97c2088','',0,0,NULL);
INSERT INTO "users" VALUES(27,'Shanah Joy','Atienza','sj.shanahjoyatienza@gmail.com','scrypt:32768:8:1$xTsWlbhnLEddwjGf$216705b3999e4b2f5ea255911a4a768a96fc129f81ba7ca255ec5c27e1b8be197e97518fcd26982f4b897341fdbafdceed8fe16a372a3c47f08551e4da27448a','user','2026-11-25 06:45:08','2026-11-25 06:45:06','v1.0','Q1','s','Q4','s','Q6','s','4567-7654','shanahjoyatienza','Candole','','','2006-08-13',20,'Purok 6 A Balanghai','Libertad','Butuan City','Agusan Del Norte','Philippines','8600',1,'2026-11-25 06:50:03','General Admission','2027-01-01','FeNlwXYv6K2DC4+iUmBpGIdDoXnxqe906qDA07knsx4=','170bd8a4d359ada14beecc2cd5af8ee698f8aed638f784ddc22fa3ebc39999a7','',0,0,NULL);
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
INSERT INTO "sqlite_sequence" VALUES('users',27);
INSERT INTO "sqlite_sequence" VALUES('password_history',32);
INSERT INTO "sqlite_sequence" VALUES('activity_log',423);
INSERT INTO "sqlite_sequence" VALUES('otps',98);
INSERT INTO "sqlite_sequence" VALUES('alert_events',6);
INSERT INTO "sqlite_sequence" VALUES('ip_blocks',2);
INSERT INTO "sqlite_sequence" VALUES('security_flags',30);
INSERT INTO "sqlite_sequence" VALUES('resort_requests',16);
INSERT INTO "sqlite_sequence" VALUES('notifications',25);
INSERT INTO "sqlite_sequence" VALUES('venue_reviews',1);
COMMIT;
