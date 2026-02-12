-- security database init script

CREATE DATABASE IF NOT EXISTS `security`;
USE `security`;

-- member 테이블
DROP TABLE IF EXISTS `member_member_role_list`;
DROP TABLE IF EXISTS `member`;

CREATE TABLE `member` (
  `email`      varchar(255) NOT NULL,
  `pw`         varchar(255) DEFAULT NULL,
  `nickname`   varchar(255) DEFAULT NULL,
  `social`     bit(1)       NOT NULL,
  `created_at` datetime(6)  DEFAULT NULL,
  `updated_at` datetime(6)  DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

INSERT INTO `member` (`email`, `nickname`, `pw`, `social`, `created_at`, `updated_at`) VALUES
  ('user0@naver.com', 'user0', '$2a$10$Kowmkfqcr6TnJ/FG2PaCg..TXtxiwLxzlrGZhtfT1IliRyZ/nA8Ku', 0, NOW(), NOW()),
  ('user1@naver.com', 'user1', '$2a$10$pHrKhLVm1HkLAOORRTP6xews2KFBCgSXpNZxUlXAJKVXB2z60bUJS', 0, NOW(), NOW()),
  ('user2@naver.com', 'user2', '$2a$10$gYeoUhIUT.OcCfdVc2jsGO4NrKA752CvDdAGYKhPryLcikleh2wfy', 0, NOW(), NOW()),
  ('user3@naver.com', 'user3', '$2a$10$vVpRw/geECO7V9m79hitauqoryu9pzFhHIr6FZ5O2GqTUjGdg7iaq', 0, NOW(), NOW()),
  ('user4@naver.com', 'user4', '$2a$10$oADz44ptkPWY7Ob4AWzJpe7xSJM77BE.lbfFLSfJ/dVR1vHyk5USq', 0, NOW(), NOW()),
  ('user5@naver.com', 'user5', '$2a$10$3AX1HUU0Z2V4eqoh0ejujuBKiKw1RiriC5hBguRhKDfDiM1jFXc8.', 0, NOW(), NOW()),
  ('user6@naver.com', 'user6', '$2a$10$4yMZ8r1Oc0ZKJZ22tIE3hOUMK56tLsFPNV2VTeJgjv5x2Wl.0291G', 0, NOW(), NOW()),
  ('user7@naver.com', 'user7', '$2a$10$3TjYCnTCKCgYanDABJorMecgZY/A8.bdVqorzvSUOTcjCRIpwz/Iu', 0, NOW(), NOW()),
  ('user8@naver.com', 'user8', '$2a$10$k2ja3sOujUcE0b8aGfTy8uR.W2c6EDgOiKBibSq4Go.0JzGrGRZlG', 0, NOW(), NOW()),
  ('user9@naver.com', 'user9', '$2a$10$StlBo8M2jSkhzaM7oYTk0umt3cgzKModn5uSiRtreDkWad51Rovz.', 0, NOW(), NOW());

-- member_member_role_list 테이블 (role: 0=USER, 1=MANAGER, 2=ADMIN)
CREATE TABLE `member_member_role_list` (
  `member_email`      varchar(255) NOT NULL,
  `member_role_list`  tinyint DEFAULT NULL,
  KEY `FK2cojwm6nbbasi0xkedqjjagap` (`member_email`),
  CONSTRAINT `FK2cojwm6nbbasi0xkedqjjagap` FOREIGN KEY (`member_email`) REFERENCES `member` (`email`),
  CONSTRAINT `member_member_role_list_chk_1` CHECK ((`member_role_list` BETWEEN 0 AND 2))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

INSERT INTO `member_member_role_list` (`member_email`, `member_role_list`) VALUES
  -- user0~4: USER only
  ('user0@naver.com', 0),
  ('user1@naver.com', 0),
  ('user2@naver.com', 0),
  ('user3@naver.com', 0),
  ('user4@naver.com', 0),
  -- user5~7: USER + MANAGER
  ('user5@naver.com', 0), ('user5@naver.com', 1),
  ('user6@naver.com', 0), ('user6@naver.com', 1),
  ('user7@naver.com', 0), ('user7@naver.com', 1),
  -- user8~9: USER + MANAGER + ADMIN
  ('user8@naver.com', 0), ('user8@naver.com', 1), ('user8@naver.com', 2),
  ('user9@naver.com', 0), ('user9@naver.com', 1), ('user9@naver.com', 2);
