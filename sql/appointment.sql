/*
 Navicat Premium Data Transfer

 Source Server         : MySql
 Source Server Type    : MySQL
 Source Server Version : 80037
 Source Host           : localhost:3306
 Source Schema         : appointment

 Target Server Type    : MySQL
 Target Server Version : 80037
 File Encoding         : 65001

 Date: 18/02/2025 20:34:58
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for admin
-- ----------------------------
DROP TABLE IF EXISTS `admin`;
CREATE TABLE `admin`  (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '管理员ID',
  `name` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '名称',
  `password` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '密码',
  `type` tinyint NOT NULL COMMENT '管理员类型，0表示全局管理员，1表示子管理员',
  `is_del` tinyint NOT NULL DEFAULT 0 COMMENT '是否删除，0表示未删除，1表示已删除',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '最后修改时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `name_index`(`name` ASC) USING BTREE,
  INDEX `type_index`(`type` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '管理员表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of admin
-- ----------------------------
INSERT INTO `admin` VALUES ('99003881-8033-4949-b2f2-f0730f2df839', '桐灵梦', '123456a@', 0, 0, '2024-01-24 15:34:19', '2025-01-24 15:34:28');

-- ----------------------------
-- Table structure for appointment
-- ----------------------------
DROP TABLE IF EXISTS `appointment`;
CREATE TABLE `appointment`  (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '预约ID',
  `appointment_time` datetime NOT NULL COMMENT '预约时间',
  `appointment_content` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '预约事项',
  `user_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '用户ID',
  `user_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '预约人姓名',
  `user_id_card` varchar(18) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '预约人身份证',
  `user_phone` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '预约人手机号',
  `user_company` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '预约人单位',
  `professor_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '专家ID',
  `is_del` tinyint NOT NULL DEFAULT 0 COMMENT '是否删除，0表示未删除，1表示已删除',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '最后修改时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `user_id_index`(`user_id` ASC) USING BTREE,
  INDEX `professor_id_index`(`professor_id` ASC) USING BTREE,
  INDEX `user_name_index`(`user_name` ASC) USING BTREE,
  CONSTRAINT `appointment_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `appointment_ibfk_2` FOREIGN KEY (`professor_id`) REFERENCES `professor` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '预约表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of appointment
-- ----------------------------
INSERT INTO `appointment` VALUES ('097bf4a3-7fe7-4093-bde8-f539adf8bb67', '2024-09-24 15:55:34', '网络技术应用', 'a6cb18c3-17fe-4603-90b3-5f8513191f95', '蓝砚', '210114195009260761', '13982479968', '萍乡学院', '0520a441fe5caea0163912545cbf4b7b', 0, '2024-09-20 15:55:34', '2025-02-17 13:59:07');
INSERT INTO `appointment` VALUES ('0fa1f1b7-01db-4dde-a7e9-dae97ef24e5c', '2024-04-24 15:55:29', '研发研讨会', 'a6cb18c3-17fe-4603-90b3-5f8513191f95', '蓝砚', '210114195009260761', '13982479968', '萍乡学院', '6ba92894-d3cb-45dd-8ce5-e918773aed96', 0, '2024-04-20 15:55:29', '2025-01-24 16:36:18');
INSERT INTO `appointment` VALUES ('21b5214690e28ab6ca9800502931ab34', '2025-02-19 19:10:00', '地方撒', '8100e5f8-fcb2-4163-aab1-a8c114ce3496', 'test', '371324198404020015', '13245678912', '算法上', '0520a441fe5caea0163912545cbf4b7b', 0, '2025-02-18 19:35:15', '2025-02-18 19:35:15');
INSERT INTO `appointment` VALUES ('37be3551-f41d-417f-89e2-c8b2118fa3ff', '2024-05-24 15:55:30', '通信技术的应用', 'a6cb18c3-17fe-4603-90b3-5f8513191f95', '蓝砚', '210114195009260761', '13982479968', '萍乡学院', '8bf511f9-f79c-4b5e-bd69-9061867a5439', 0, '2024-05-22 15:55:30', '2025-01-24 16:36:18');
INSERT INTO `appointment` VALUES ('3ea23160-1617-4d69-a0e6-96ed6793ff96', '2024-07-24 15:55:32', 'AI算法对社会的冲击', 'a6cb18c3-17fe-4603-90b3-5f8513191f95', '蓝砚', '210114195009260761', '13982479968', '萍乡学院', 'c58a99d8-2bf9-4588-a4b7-920ecc097e98', 0, '2024-05-24 15:55:32', '2025-01-24 16:36:18');
INSERT INTO `appointment` VALUES ('40458123-02da-4d3f-bdd0-859316658438', '2024-01-18 15:55:17', 'AI算法未来应用方向', '8100e5f8-fcb2-4163-aab1-a8c114ce3496', '桐灵梦', '37110220190624732X', '15247266717', '萍乡学院', 'c58a99d8-2bf9-4588-a4b7-920ecc097e98', 0, '2024-01-10 15:55:17', '2025-01-24 16:36:18');
INSERT INTO `appointment` VALUES ('59cadb3e-8dba-4497-b66c-ec5dd46ba047', '2024-01-24 15:55:28', '赶尸文化的起源', 'a6cb18c3-17fe-4603-90b3-5f8513191f95', '蓝砚', '210114195009260761', '13982479968', '萍乡学院', '5d7fba73-bccf-44d7-b7f1-f5f02a9b9e1c', 0, '2024-01-18 15:55:28', '2025-01-24 16:36:18');
INSERT INTO `appointment` VALUES ('6d0a8397-a31c-42bd-8703-45c0684cee97', '2024-01-13 15:55:15', '新年文化在明朝民间的发展', '8100e5f8-fcb2-4163-aab1-a8c114ce3496', '桐灵梦', '37110220190624732X', '15247266717', '萍乡学院', 'b0eb6018-47cb-4b70-9ac0-e007a7075e0b', 0, '2024-01-11 15:55:15', '2025-01-24 16:36:18');
INSERT INTO `appointment` VALUES ('75092c54-f566-49f9-a03d-32ed7778afa2', '2024-01-09 15:55:26', '黑客技术防范', '8100e5f8-fcb2-4163-aab1-a8c114ce3496', '桐灵梦', '37110220190624732X', '15247266717', '萍乡学院', 'ead6e07b-2e89-4634-872f-d8a052698481', 0, '2024-01-01 15:55:26', '2025-01-24 16:36:18');
INSERT INTO `appointment` VALUES ('7b891c29-c025-4112-b33d-2b2a371b2a90', '2024-08-24 15:55:33', '计算机科学总体架构', 'a6cb18c3-17fe-4603-90b3-5f8513191f95', '蓝砚', '210114195009260761', '13982479968', '萍乡学院', 'd45d00cd-3642-428f-a470-13ce970d82d8', 0, '2024-08-18 15:55:33', '2025-01-24 16:36:18');
INSERT INTO `appointment` VALUES ('8940ff8ff30353d4fefb35ad2cea1b09', '2025-02-19 19:51:00', 'wqeqwe', '8100e5f8-fcb2-4163-aab1-a8c114ce3496', 'test', '450204198908230321', '13245678912', 'sad', '0520a441fe5caea0163912545cbf4b7b', 0, '2025-02-18 19:51:42', '2025-02-18 19:51:42');
INSERT INTO `appointment` VALUES ('94c16bf2-7582-4b46-bff5-837cc672f23c', '2024-01-19 15:55:12', '研发讨论会', '8100e5f8-fcb2-4163-aab1-a8c114ce3496', '桐灵梦', '37110220190624732X', '15247266717', '萍乡学院', '6ba92894-d3cb-45dd-8ce5-e918773aed96', 0, '2024-01-11 15:55:12', '2025-01-24 16:36:18');
INSERT INTO `appointment` VALUES ('97a8c289-ec1c-45bf-b827-adce4ac74498', '2024-01-15 15:55:08', '讨论丧葬习俗的传承与发展', '8100e5f8-fcb2-4163-aab1-a8c114ce3496', '桐灵梦', '37110220190624732X', '15247266717', '萍乡学院', '5d7fba73-bccf-44d7-b7f1-f5f02a9b9e1c', 0, '2024-01-10 15:55:08', '2025-01-24 16:36:18');
INSERT INTO `appointment` VALUES ('9b4ee53087a36c18232ab29b4b7b135b', '2025-02-19 20:22:00', 'fdasfsa', '8100e5f8-fcb2-4163-aab1-a8c114ce3496', 'test', '450204198908230321', '13245678912', 'dsaf', 'fdcf73b049e6d5f8a54b52c22e5d556c', 0, '2025-02-18 20:27:18', '2025-02-18 20:27:18');
INSERT INTO `appointment` VALUES ('a75b28c57a083e636033d062083bddb4', '2025-02-19 19:41:00', 'rewrw', '8100e5f8-fcb2-4163-aab1-a8c114ce3496', 'test', '450204198908230321', '13245678912', 'wer', '24b063d5f785c11b07a2b420d3f88d40', 0, '2025-02-18 19:42:24', '2025-02-18 19:42:24');
INSERT INTO `appointment` VALUES ('afbb8c3d-63a8-48fc-ba57-c7d3ee94f8e4', '2024-01-12 15:55:25', '网络技术硬件升级计划', '8100e5f8-fcb2-4163-aab1-a8c114ce3496', '桐灵梦', '37110220190624732X', '15247266717', '萍乡学院', 'e2b06065-e376-4e30-b139-e5e7d482f4fa', 0, '2024-01-07 15:55:25', '2025-01-24 16:36:18');
INSERT INTO `appointment` VALUES ('b4c3121d-5920-4850-a670-b3b74ffb283d', '2024-01-27 15:55:24', '研讨会', '8100e5f8-fcb2-4163-aab1-a8c114ce3496', '桐灵梦', '37110220190624732X', '15247266717', '萍乡学院', 'd45d00cd-3642-428f-a470-13ce970d82d8', 0, '2024-01-18 15:55:24', '2025-01-24 16:36:18');
INSERT INTO `appointment` VALUES ('bfb13742-e206-474c-941d-00eecb49b2f3', '2024-02-24 15:55:27', '有关唐朝西域开发讨论', '8100e5f8-fcb2-4163-aab1-a8c114ce3496', '桐灵梦', '37110220190624732X', '15247266717', '萍乡学院', 'f52ed107-7740-4aca-bcab-4fb3c4efbe95', 0, '2024-02-22 15:55:27', '2025-01-24 16:36:18');
INSERT INTO `appointment` VALUES ('c95ef297-4919-4c6f-ac9b-e54dc3c1df16', '2024-10-24 15:55:35', '黑客技术安全防范', 'a6cb18c3-17fe-4603-90b3-5f8513191f95', '蓝砚', '210114195009260761', '13982479968', '萍乡学院', 'ead6e07b-2e89-4634-872f-d8a052698481', 0, '2024-10-19 15:55:35', '2025-01-24 16:36:18');
INSERT INTO `appointment` VALUES ('c9870038-654b-463b-8028-d5178b7eee1a', '2024-03-24 15:55:27', '职业病缓解方法', '8100e5f8-fcb2-4163-aab1-a8c114ce3496', '桐灵梦', '37110220190624732X', '15247266717', '萍乡学院', '2dfe173b-6dd4-4b90-87b6-ee25d7b31f33', 0, '2024-03-21 15:55:27', '2025-01-24 16:36:18');
INSERT INTO `appointment` VALUES ('d24adb62-1b55-4a7d-9ea3-76cf891121d3', '2024-06-24 15:55:31', '明代民间文化氛围与主题', 'a6cb18c3-17fe-4603-90b3-5f8513191f95', '蓝砚', '210114195009260761', '13982479968', '萍乡学院', 'b0eb6018-47cb-4b70-9ac0-e007a7075e0b', 0, '2024-06-18 15:55:31', '2025-01-24 16:36:18');
INSERT INTO `appointment` VALUES ('dc7bee1e-2d95-4a41-b82e-52ba42bbe1e8', '2024-01-21 15:55:06', '求医', '8100e5f8-fcb2-4163-aab1-a8c114ce3496', '桐灵梦', '37110220190624732X', '15247266717', '萍乡学院', '2dfe173b-6dd4-4b90-87b6-ee25d7b31f33', 0, '2024-01-19 15:55:06', '2025-01-24 16:36:18');
INSERT INTO `appointment` VALUES ('ec6d3b80-3c4b-440e-b1e4-f4d27f2d588a', '2024-01-16 15:55:14', '通信技术的发展', '8100e5f8-fcb2-4163-aab1-a8c114ce3496', '桐灵梦', '37110220190624732X', '15247266717', '萍乡学院', '8bf511f9-f79c-4b5e-bd69-9061867a5439', 0, '2024-01-15 15:55:14', '2025-01-24 16:36:18');
INSERT INTO `appointment` VALUES ('f429ced7-b176-448f-9c16-b19c090ac57a', '2024-11-24 15:55:36', '秦与汉在文化制度的传承与发展', 'a6cb18c3-17fe-4603-90b3-5f8513191f95', '蓝砚', '210114195009260761', '13982479968', '萍乡学院', 'f52ed107-7740-4aca-bcab-4fb3c4efbe95', 0, '2024-11-17 15:55:36', '2025-01-24 16:36:18');

-- ----------------------------
-- Table structure for area
-- ----------------------------
DROP TABLE IF EXISTS `area`;
CREATE TABLE `area`  (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '领域ID，由MyBatis-plus自动生成，UUID',
  `area` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '领域名称',
  `area_display_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '领域展示图片路径',
  `is_del` tinyint NOT NULL DEFAULT 0 COMMENT '是否删除，0表示未删除，1表示已删除',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间，自动设置',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '最后修改时间，自动更新',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `area_unique_index`(`area` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '领域表，存储不同的领域信息' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of area
-- ----------------------------
INSERT INTO `area` VALUES ('0a312bd1-e988-4db7-8270-7f76b19af808', '传统习俗', NULL, 0, '2022-01-22 15:49:22', '2025-01-24 17:31:18');
INSERT INTO `area` VALUES ('274bb2e9-3a9d-4cf7-93a3-e7670d568134', '计算机科学', NULL, 0, '2022-01-22 15:49:22', '2025-01-24 17:31:18');
INSERT INTO `area` VALUES ('3e7a94fc-0585-4c8a-b975-03c77ee09b71', 'AI算法', NULL, 0, '2022-01-22 15:49:22', '2025-01-24 17:31:18');
INSERT INTO `area` VALUES ('5c6fed25-494b-4150-8752-e8ec293129b1', '医疗', NULL, 0, '2022-01-22 15:49:22', '2025-01-24 17:31:18');
INSERT INTO `area` VALUES ('7f7232af-2d1a-4583-8ea5-a900a39e8583', '研发', NULL, 0, '2022-01-22 15:49:22', '2025-01-24 17:31:18');
INSERT INTO `area` VALUES ('8281af38-c815-439c-8c22-5e2774ffc217', '黑客技术', NULL, 0, '2022-01-22 15:49:22', '2025-01-24 17:31:18');
INSERT INTO `area` VALUES ('a1316fe4-0e75-4836-a109-43b54eac692f', '明代民间文化', NULL, 0, '2022-01-22 15:49:22', '2025-01-24 17:31:18');
INSERT INTO `area` VALUES ('b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', '历史', NULL, 0, '2022-01-22 15:49:22', '2025-01-24 17:31:18');
INSERT INTO `area` VALUES ('b8e8cac7-8891-4018-9c1c-a71c173c1aa2', '网络技术', NULL, 0, '2022-01-22 15:49:22', '2025-01-24 17:31:18');
INSERT INTO `area` VALUES ('c647c198-cd13-4834-b97f-d159e991092f', '通信', NULL, 0, '2022-01-22 15:49:22', '2025-01-24 17:31:18');

-- ----------------------------
-- Table structure for comment
-- ----------------------------
DROP TABLE IF EXISTS `comment`;
CREATE TABLE `comment`  (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '评论ID',
  `rating` tinyint NOT NULL COMMENT '评分，0代表好评，1代表差评',
  `content` varchar(400) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '评论内容',
  `user_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '用户ID',
  `professor_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '专家ID',
  `appointment_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '预约ID',
  `is_del` tinyint NOT NULL DEFAULT 0 COMMENT '是否删除，0表示未删除，1表示已删除',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '最后修改时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `user_id_index`(`user_id` ASC) USING BTREE,
  INDEX `professor_id_index`(`professor_id` ASC) USING BTREE,
  INDEX `appointment_id_index`(`appointment_id` ASC) USING BTREE,
  CONSTRAINT `comment_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `comment_ibfk_2` FOREIGN KEY (`professor_id`) REFERENCES `professor` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `comment_ibfk_3` FOREIGN KEY (`appointment_id`) REFERENCES `appointment` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '评论表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of comment
-- ----------------------------
INSERT INTO `comment` VALUES ('05ffde55-0fab-400a-a1e1-710dda503187', 0, '态度温和，知识渊博，下次还来。', '8100e5f8-fcb2-4163-aab1-a8c114ce3496', '6ba92894-d3cb-45dd-8ce5-e918773aed96', '94c16bf2-7582-4b46-bff5-837cc672f23c', 0, '2024-01-21 15:55:12', '2025-01-24 16:49:54');
INSERT INTO `comment` VALUES ('19ab42e9-2405-4de0-b42e-880169b258ab', 0, '态度温和，知识渊博，下次还来。', '8100e5f8-fcb2-4163-aab1-a8c114ce3496', '8bf511f9-f79c-4b5e-bd69-9061867a5439', 'ec6d3b80-3c4b-440e-b1e4-f4d27f2d588a', 0, '2024-01-17 15:55:14', '2025-01-24 16:49:54');
INSERT INTO `comment` VALUES ('27611680-3a0a-4d08-b872-b6f85e2b1b7e', 0, '态度温和，知识渊博，下次还来。', '8100e5f8-fcb2-4163-aab1-a8c114ce3496', 'f52ed107-7740-4aca-bcab-4fb3c4efbe95', 'bfb13742-e206-474c-941d-00eecb49b2f3', 0, '2024-02-25 15:55:27', '2025-01-24 16:49:54');
INSERT INTO `comment` VALUES ('3020bf74-1274-44b1-9e82-a7df1c9a0719', 0, '态度温和，知识渊博，下次还来。', 'a6cb18c3-17fe-4603-90b3-5f8513191f95', '8bf511f9-f79c-4b5e-bd69-9061867a5439', '37be3551-f41d-417f-89e2-c8b2118fa3ff', 0, '2024-05-25 15:55:30', '2025-01-24 16:49:54');
INSERT INTO `comment` VALUES ('3f401484-993c-42d7-953c-b72ddca6e972', 0, '态度温和，知识渊博，下次还来。', '8100e5f8-fcb2-4163-aab1-a8c114ce3496', 'e2b06065-e376-4e30-b139-e5e7d482f4fa', 'afbb8c3d-63a8-48fc-ba57-c7d3ee94f8e4', 0, '2024-01-15 15:55:25', '2025-01-24 16:49:54');
INSERT INTO `comment` VALUES ('51e565be-3eee-4d8b-9b38-bb69898f8b0f', 0, '态度温和，知识渊博，下次还来。', '8100e5f8-fcb2-4163-aab1-a8c114ce3496', 'ead6e07b-2e89-4634-872f-d8a052698481', '75092c54-f566-49f9-a03d-32ed7778afa2', 0, '2024-01-12 15:55:26', '2025-01-24 16:49:54');
INSERT INTO `comment` VALUES ('57bc00fb-60f2-488a-9331-849678645022', 0, '态度温和，知识渊博，下次还来。', 'a6cb18c3-17fe-4603-90b3-5f8513191f95', '5d7fba73-bccf-44d7-b7f1-f5f02a9b9e1c', '59cadb3e-8dba-4497-b66c-ec5dd46ba047', 0, '2024-01-25 15:55:28', '2025-01-24 16:49:54');
INSERT INTO `comment` VALUES ('725fe491-2396-491b-bc92-93f7c62b0f9c', 0, '态度温和，知识渊博，下次还来。', '8100e5f8-fcb2-4163-aab1-a8c114ce3496', '2dfe173b-6dd4-4b90-87b6-ee25d7b31f33', 'dc7bee1e-2d95-4a41-b82e-52ba42bbe1e8', 0, '2024-01-23 15:55:06', '2025-01-24 16:49:54');
INSERT INTO `comment` VALUES ('7d048924-99fe-46ec-9da7-7e8037554527', 0, '态度温和，知识渊博，下次还来。', 'a6cb18c3-17fe-4603-90b3-5f8513191f95', 'f52ed107-7740-4aca-bcab-4fb3c4efbe95', 'f429ced7-b176-448f-9c16-b19c090ac57a', 0, '2024-11-27 15:55:36', '2025-01-24 16:49:54');
INSERT INTO `comment` VALUES ('80e3388b-5bc0-4b0d-97c6-5f1d51c1e43c', 0, '态度温和，知识渊博，下次还来。', 'a6cb18c3-17fe-4603-90b3-5f8513191f95', 'd45d00cd-3642-428f-a470-13ce970d82d8', '7b891c29-c025-4112-b33d-2b2a371b2a90', 0, '2024-08-26 15:55:33', '2025-01-24 16:49:54');
INSERT INTO `comment` VALUES ('92d45c57-f049-49b5-8e74-cfdcdf2d7d16', 0, '态度温和，知识渊博，下次还来。', '8100e5f8-fcb2-4163-aab1-a8c114ce3496', '5d7fba73-bccf-44d7-b7f1-f5f02a9b9e1c', '97a8c289-ec1c-45bf-b827-adce4ac74498', 0, '2024-01-18 15:55:08', '2025-01-24 16:49:54');
INSERT INTO `comment` VALUES ('9a9e380b-33b3-4179-ab01-5360ebcb7a79', 1, '态度不耐烦，知识渊博，希望耐心一点。', 'a6cb18c3-17fe-4603-90b3-5f8513191f95', 'b0eb6018-47cb-4b70-9ac0-e007a7075e0b', 'd24adb62-1b55-4a7d-9ea3-76cf891121d3', 0, '2024-06-26 15:55:31', '2025-01-24 16:49:54');
INSERT INTO `comment` VALUES ('a01b238e-4fa9-4d7c-adff-abfbe74dd5f1', 0, '态度温和，知识渊博，下次还来。', 'a6cb18c3-17fe-4603-90b3-5f8513191f95', 'c58a99d8-2bf9-4588-a4b7-920ecc097e98', '3ea23160-1617-4d69-a0e6-96ed6793ff96', 0, '2024-07-25 15:55:32', '2025-01-24 16:49:54');
INSERT INTO `comment` VALUES ('a6e63899-0932-479a-b32e-757b844f3ea6', 0, '态度温和，知识渊博，下次还来。', '8100e5f8-fcb2-4163-aab1-a8c114ce3496', 'b0eb6018-47cb-4b70-9ac0-e007a7075e0b', '6d0a8397-a31c-42bd-8703-45c0684cee97', 0, '2024-01-15 15:55:15', '2025-01-24 16:49:54');
INSERT INTO `comment` VALUES ('ba4822bf-9a41-4014-8661-6b8244458900', 1, '态度不耐烦，知识渊博，希望耐心一点。', '8100e5f8-fcb2-4163-aab1-a8c114ce3496', 'c58a99d8-2bf9-4588-a4b7-920ecc097e98', '40458123-02da-4d3f-bdd0-859316658438', 0, '2024-01-20 15:55:17', '2025-01-24 16:49:54');
INSERT INTO `comment` VALUES ('c8f57a68-1db6-4ca4-af5f-d0ab3e7455f8', 0, '态度温和，知识渊博，下次还来。', 'a6cb18c3-17fe-4603-90b3-5f8513191f95', 'ead6e07b-2e89-4634-872f-d8a052698481', 'c95ef297-4919-4c6f-ac9b-e54dc3c1df16', 0, '2024-10-27 15:55:35', '2025-01-24 16:49:54');
INSERT INTO `comment` VALUES ('d15f9d39-90b0-4f10-9527-9513db7a0b92', 0, '态度温和，知识渊博，下次还来。', '8100e5f8-fcb2-4163-aab1-a8c114ce3496', 'd45d00cd-3642-428f-a470-13ce970d82d8', 'b4c3121d-5920-4850-a670-b3b74ffb283d', 0, '2024-01-29 15:55:24', '2025-01-24 16:49:54');
INSERT INTO `comment` VALUES ('d5fb27c3-faf6-4e79-ab53-62b6df9bb403', 0, '态度温和，知识渊博，下次还来。', '8100e5f8-fcb2-4163-aab1-a8c114ce3496', '2dfe173b-6dd4-4b90-87b6-ee25d7b31f33', 'c9870038-654b-463b-8028-d5178b7eee1a', 0, '2024-03-28 15:55:27', '2025-01-24 16:49:54');
INSERT INTO `comment` VALUES ('d97bb807-279f-48b5-8822-d1d51834948f', 0, '态度温和，知识渊博，下次还来。', 'a6cb18c3-17fe-4603-90b3-5f8513191f95', 'e2b06065-e376-4e30-b139-e5e7d482f4fa', '097bf4a3-7fe7-4093-bde8-f539adf8bb67', 0, '2024-09-25 15:55:34', '2025-01-24 16:49:54');
INSERT INTO `comment` VALUES ('fcc0f198-93be-4d3c-80ec-025e83ef1c74', 0, '态度温和，知识渊博，下次还来。', 'a6cb18c3-17fe-4603-90b3-5f8513191f95', '6ba92894-d3cb-45dd-8ce5-e918773aed96', '0fa1f1b7-01db-4dde-a7e9-dae97ef24e5c', 0, '2024-04-25 15:55:29', '2025-01-24 16:49:54');

-- ----------------------------
-- Table structure for log
-- ----------------------------
DROP TABLE IF EXISTS `log`;
CREATE TABLE `log`  (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '预约日志ID',
  `appointment_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '预约ID',
  `auditing_status` tinyint NOT NULL COMMENT '审核状态，0表示申请，1表示申请通过，2表示申请拒绝',
  `is_del` tinyint NOT NULL DEFAULT 0 COMMENT '是否删除，0表示未删除，1表示删除',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '最后修改时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `appointment_id_index`(`appointment_id` ASC) USING BTREE,
  CONSTRAINT `log_ibfk_1` FOREIGN KEY (`appointment_id`) REFERENCES `appointment` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '预约日志表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of log
-- ----------------------------
INSERT INTO `log` VALUES ('02738b61d7cd28e5e73c2a7f4f26c786', '9b4ee53087a36c18232ab29b4b7b135b', 2, 0, '2025-02-18 20:27:42', '2025-02-18 20:27:42');
INSERT INTO `log` VALUES ('1041b2b3-3b82-4d06-8f11-195dfc42a9b4', '75092c54-f566-49f9-a03d-32ed7778afa2', 0, 0, '2024-01-01 15:55:26', '2025-01-24 16:56:38');
INSERT INTO `log` VALUES ('145f4cad-1124-419a-b38c-712ef6cc6933', 'c9870038-654b-463b-8028-d5178b7eee1a', 0, 0, '2024-03-21 15:55:27', '2025-01-24 16:56:38');
INSERT INTO `log` VALUES ('19645f39-c997-42ad-b88a-aefd9b43bd68', 'c9870038-654b-463b-8028-d5178b7eee1a', 2, 0, '2024-03-22 15:55:27', '2025-01-24 16:56:38');
INSERT INTO `log` VALUES ('1a528b7a-5ade-4dc0-8f77-69da1ca23ee5', 'b4c3121d-5920-4850-a670-b3b74ffb283d', 0, 0, '2024-01-18 15:55:24', '2025-01-24 16:56:38');
INSERT INTO `log` VALUES ('1d8d5377-ebdc-4d38-9efd-9477f3ffa518', '0fa1f1b7-01db-4dde-a7e9-dae97ef24e5c', 1, 0, '2024-04-21 15:55:29', '2025-01-24 16:56:38');
INSERT INTO `log` VALUES ('2ccdb045-e41f-478b-82be-bbd93310e1f8', 'dc7bee1e-2d95-4a41-b82e-52ba42bbe1e8', 0, 0, '2024-01-19 15:55:06', '2025-01-24 16:56:38');
INSERT INTO `log` VALUES ('2ed855ea-fa68-4b7e-8247-c073e386e6a5', '40458123-02da-4d3f-bdd0-859316658438', 0, 0, '2024-01-10 15:55:17', '2025-01-24 16:56:38');
INSERT INTO `log` VALUES ('319a68d7-bd8c-455c-a22f-5259d7f6b1d0', 'bfb13742-e206-474c-941d-00eecb49b2f3', 0, 0, '2024-02-22 15:55:27', '2025-01-24 16:56:38');
INSERT INTO `log` VALUES ('3a3f65fe-83af-4aee-82f8-95e47dfb78d0', '097bf4a3-7fe7-4093-bde8-f539adf8bb67', 0, 0, '2024-09-20 15:55:34', '2025-01-24 16:56:38');
INSERT INTO `log` VALUES ('42d2fd28-4487-4c15-a79a-d95c50db1833', '7b891c29-c025-4112-b33d-2b2a371b2a90', 0, 0, '2024-08-18 15:55:33', '2025-01-24 16:56:38');
INSERT INTO `log` VALUES ('5323f11a-0fc1-42a3-a234-5b83416d6ad3', 'afbb8c3d-63a8-48fc-ba57-c7d3ee94f8e4', 1, 0, '2024-01-08 15:55:25', '2025-01-24 16:56:38');
INSERT INTO `log` VALUES ('543d128e-255a-4138-9782-3a3621556445', '59cadb3e-8dba-4497-b66c-ec5dd46ba047', 0, 0, '2024-01-18 15:55:28', '2025-01-24 16:56:38');
INSERT INTO `log` VALUES ('54440a93-81ff-49a9-b067-5caba50c764b', 'afbb8c3d-63a8-48fc-ba57-c7d3ee94f8e4', 0, 0, '2024-01-07 15:55:25', '2025-01-24 16:56:38');
INSERT INTO `log` VALUES ('5abd61f2b044cc2edbcceb3264fd85d9', '8940ff8ff30353d4fefb35ad2cea1b09', 1, 0, '2025-02-18 19:58:34', '2025-02-18 19:58:34');
INSERT INTO `log` VALUES ('645c1ee1-6a03-4448-a88a-1e7f86cfae8b', 'b4c3121d-5920-4850-a670-b3b74ffb283d', 2, 0, '2024-01-19 15:55:24', '2025-01-24 16:56:38');
INSERT INTO `log` VALUES ('687eb86a-b2f3-402f-b397-d1df35974356', 'dc7bee1e-2d95-4a41-b82e-52ba42bbe1e8', 2, 0, '2024-01-20 15:55:06', '2025-01-24 16:56:38');
INSERT INTO `log` VALUES ('6938f638-05c9-4b26-a796-d1322dcd7cf4', 'c95ef297-4919-4c6f-ac9b-e54dc3c1df16', 0, 0, '2024-10-19 15:55:35', '2025-01-24 16:56:38');
INSERT INTO `log` VALUES ('7b0edd01-65b3-4244-a188-4b053f8408bd', '94c16bf2-7582-4b46-bff5-837cc672f23c', 1, 0, '2024-01-12 15:55:12', '2025-01-24 16:56:38');
INSERT INTO `log` VALUES ('84bc9b11-2836-4259-b11c-1b918737ce45', '3ea23160-1617-4d69-a0e6-96ed6793ff96', 0, 0, '2024-05-24 15:55:32', '2025-01-24 16:56:38');
INSERT INTO `log` VALUES ('87d942b33225f47d0cdbdeb90a1cbf51', '8940ff8ff30353d4fefb35ad2cea1b09', 0, 0, '2025-02-18 19:51:42', '2025-02-18 19:51:42');
INSERT INTO `log` VALUES ('8faf74df8097c8473d66b464c7488750', '9b4ee53087a36c18232ab29b4b7b135b', 0, 0, '2025-02-18 20:27:18', '2025-02-18 20:27:18');
INSERT INTO `log` VALUES ('923d938b-360b-40b4-bcc9-e5ea405d2ef2', '6d0a8397-a31c-42bd-8703-45c0684cee97', 1, 0, '2024-01-12 15:55:15', '2025-01-24 16:56:38');
INSERT INTO `log` VALUES ('941effd0-f4a6-4861-b07f-162e8b8d0d89', 'd24adb62-1b55-4a7d-9ea3-76cf891121d3', 0, 0, '2024-06-18 15:55:31', '2025-01-24 16:56:38');
INSERT INTO `log` VALUES ('944d7b0f-7e91-4d8d-a59d-65875ee95e4c', '75092c54-f566-49f9-a03d-32ed7778afa2', 1, 0, '2024-01-02 15:55:26', '2025-01-24 16:56:38');
INSERT INTO `log` VALUES ('a1711bca-7776-45e0-a987-82f51ea903bd', 'c95ef297-4919-4c6f-ac9b-e54dc3c1df16', 2, 0, '2024-10-20 15:55:35', '2025-01-24 16:56:38');
INSERT INTO `log` VALUES ('a1ad4688-bf16-405d-bff4-6d87a523fed9', '3ea23160-1617-4d69-a0e6-96ed6793ff96', 1, 0, '2024-05-25 15:55:32', '2025-01-24 16:56:38');
INSERT INTO `log` VALUES ('a5a0f693-e661-462b-9e6e-07aba82b4496', 'f429ced7-b176-448f-9c16-b19c090ac57a', 2, 0, '2024-11-18 15:55:36', '2025-01-24 16:56:38');
INSERT INTO `log` VALUES ('a7227b3a-63bf-46cc-993f-3907b6fef75e', '6d0a8397-a31c-42bd-8703-45c0684cee97', 0, 0, '2024-01-11 15:55:15', '2025-01-24 16:56:38');
INSERT INTO `log` VALUES ('a9952ef1-69d5-4da3-a0c5-92a9be56b352', 'f429ced7-b176-448f-9c16-b19c090ac57a', 0, 0, '2024-11-17 15:55:36', '2025-01-24 16:56:38');
INSERT INTO `log` VALUES ('afb4730c-957f-4284-8a7b-4dbafdd07ff1', '94c16bf2-7582-4b46-bff5-837cc672f23c', 0, 0, '2024-01-11 15:55:12', '2025-01-24 16:56:38');
INSERT INTO `log` VALUES ('be4c43c4-12a3-4534-91ff-fb72c86dcc4f', '59cadb3e-8dba-4497-b66c-ec5dd46ba047', 1, 0, '2024-01-19 15:55:28', '2025-01-24 16:56:38');
INSERT INTO `log` VALUES ('ccf1d822-37b8-4435-8002-288abfccfa20', '7b891c29-c025-4112-b33d-2b2a371b2a90', 1, 0, '2024-08-19 15:55:33', '2025-01-24 16:56:38');
INSERT INTO `log` VALUES ('d194cfa3-9f6f-4446-9a11-6471da46656f', 'd24adb62-1b55-4a7d-9ea3-76cf891121d3', 2, 0, '2024-06-19 15:55:31', '2025-01-24 16:56:38');
INSERT INTO `log` VALUES ('d7d5ae6a-f932-4587-bf37-b8adf162921f', 'ec6d3b80-3c4b-440e-b1e4-f4d27f2d588a', 0, 0, '2024-01-15 15:55:14', '2025-01-24 16:56:38');
INSERT INTO `log` VALUES ('da798c17-4b1f-4ab7-80ac-9cceb30061ae', 'bfb13742-e206-474c-941d-00eecb49b2f3', 2, 0, '2024-02-23 15:55:27', '2025-01-24 16:56:38');
INSERT INTO `log` VALUES ('db6ca0a8-70da-4f51-b470-fdd6b215ccc6', '37be3551-f41d-417f-89e2-c8b2118fa3ff', 0, 0, '2024-05-22 15:55:30', '2025-01-24 16:56:38');
INSERT INTO `log` VALUES ('dc3f39bb-d049-4248-80ea-a53421f1c9a9', '37be3551-f41d-417f-89e2-c8b2118fa3ff', 1, 0, '2024-05-23 15:55:30', '2025-01-24 16:56:38');
INSERT INTO `log` VALUES ('ed7de8ea-f24d-4514-abc2-fff9369c7ad7', '97a8c289-ec1c-45bf-b827-adce4ac74498', 1, 0, '2024-01-11 15:55:08', '2025-01-24 16:56:38');
INSERT INTO `log` VALUES ('f2071527-d46a-4796-86f3-168515c52cd2', 'ec6d3b80-3c4b-440e-b1e4-f4d27f2d588a', 2, 0, '2024-01-16 15:55:14', '2025-01-24 16:56:38');
INSERT INTO `log` VALUES ('f25fa1be-2eb5-4196-a00e-70ac40a2c180', '40458123-02da-4d3f-bdd0-859316658438', 1, 0, '2024-01-11 15:55:17', '2025-01-24 16:56:38');
INSERT INTO `log` VALUES ('f43bc900-acd0-46d6-b45d-7ac5d5c91d45', '0fa1f1b7-01db-4dde-a7e9-dae97ef24e5c', 0, 0, '2024-04-20 15:55:29', '2025-01-24 16:56:38');
INSERT INTO `log` VALUES ('fe46c673-e63a-48f2-bc7e-20622c18538e', '97a8c289-ec1c-45bf-b827-adce4ac74498', 0, 0, '2024-01-10 15:55:08', '2025-01-24 16:56:38');

-- ----------------------------
-- Table structure for professor
-- ----------------------------
DROP TABLE IF EXISTS `professor`;
CREATE TABLE `professor`  (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '专家ID',
  `name` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '专家的名字',
  `price` decimal(6, 2) NOT NULL COMMENT '预约专家的价格',
  `area_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '专家的领域id',
  `avatar_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '头像路径',
  `phone` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '专家的手机号',
  `description` varchar(400) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '专家的描述',
  `is_del` tinyint NOT NULL DEFAULT 0 COMMENT '是否删除,0表示未删除，1表示已删除',
  `status` tinyint NOT NULL DEFAULT 0 COMMENT '专家状态,0表示启用，1表示禁用\r\n',
  `source` tinyint NOT NULL DEFAULT 0 COMMENT '专家来源,0表示手动添加，1表示批量添加\r\n',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '最后修改时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `phone_unique`(`phone` ASC) USING BTREE,
  INDEX `name_index`(`name` ASC) USING BTREE,
  INDEX `status_index`(`status` ASC) USING BTREE,
  INDEX `area_ibfk_1`(`area_id` ASC) USING BTREE,
  CONSTRAINT `area_ibfk_1` FOREIGN KEY (`area_id`) REFERENCES `area` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '专家表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of professor
-- ----------------------------
INSERT INTO `professor` VALUES ('0021507ae5e8e9187bc99223f158c9dd', '蔡詩涵', 325.78, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '19844034073', 'PUF4WNrWyI', 0, 0, 0, '2004-06-23 17:32:19', '2025-02-17 11:07:17');
INSERT INTO `professor` VALUES ('0059c02053d65ccc38c6b5d6ab20db4a', '吴詩涵', 437.62, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '75516775646', 'amty1LyIGh', 0, 0, 0, '2017-09-06 10:43:39', '2025-02-17 11:07:17');
INSERT INTO `professor` VALUES ('0060657931947332951bd1af239fa74c', '袁子异', 437.77, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '18714373147', 'Z3Lfi46HtU', 0, 0, 0, '2008-12-04 14:19:18', '2025-02-17 11:07:17');
INSERT INTO `professor` VALUES ('00768bfdc4fc8ee0422d06a14274f5eb', '邓子异', 136.99, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '76070658792', 'SVmb21C41Z', 0, 0, 0, '2014-01-19 19:42:27', '2025-02-17 11:07:17');
INSERT INTO `professor` VALUES ('00aa61538715db95e3e78e8b32484acd', '龚安琪', 165.81, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '14153732734', 'CEfd7YbZyn', 0, 0, 0, '2019-11-12 20:05:55', '2025-02-17 11:07:17');
INSERT INTO `professor` VALUES ('00f949c4885c23ca8913b249bc1bc65c', '钟致远', 464.73, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '13649610433', '20n2YSygMf', 0, 0, 0, '2024-03-01 21:55:47', '2025-02-17 11:07:17');
INSERT INTO `professor` VALUES ('013e0440393d81b8ad4a13334cf57145', '吴安琪', 106.63, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '17441441533', '3Tjhbll15j', 0, 0, 0, '2019-12-03 20:15:36', '2025-02-17 11:07:17');
INSERT INTO `professor` VALUES ('014ce48e887489705c48ebc82bd12f97', '王岚', 268.31, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '18807336731', 'EyKpqn0vkS', 0, 0, 0, '2006-01-02 09:43:19', '2025-02-17 11:07:17');
INSERT INTO `professor` VALUES ('014eca3e95a11972faa8da16934d8b4a', '汤睿', 248.98, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '17950817336', 'VwVQpPzYvM', 0, 0, 0, '2006-07-06 14:14:02', '2025-02-17 11:07:17');
INSERT INTO `professor` VALUES ('01510af9a218682c9c8a6656aaa5c5c7', '曹睿', 492.10, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '16797115902', 'nUtRWRyT2N', 0, 0, 0, '2017-06-11 13:52:16', '2025-02-17 11:07:17');
INSERT INTO `professor` VALUES ('019db415e15c3df26be4f19c5c8f06a3', '程云熙', 173.82, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '18872498651', '7hKpxPAQv4', 0, 0, 0, '2008-09-07 02:03:49', '2025-02-17 11:07:17');
INSERT INTO `professor` VALUES ('01b9bc2466cb5f1a89f402b650aa2fcd', '侯睿', 166.57, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '17037353800', 'Sp4BTmWrs0', 0, 0, 0, '2022-02-26 00:38:08', '2025-02-17 11:07:17');
INSERT INTO `professor` VALUES ('01db29896ff51a306ab5b2213c212d65', '程嘉伦', 444.56, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '2048074206', 'yF9NVCAy7x', 0, 0, 0, '2012-05-27 13:01:10', '2025-02-17 11:07:17');
INSERT INTO `professor` VALUES ('02627d7d1103e04392469c57faacc9fc', '龚震南', 201.46, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '7556906179', 'VSEFmwna9g', 0, 0, 0, '2024-12-29 21:45:58', '2025-02-17 11:07:17');
INSERT INTO `professor` VALUES ('026b06a8dfb3c39871109751c3ac2ff7', '邱云熙', 188.84, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '76045374662', 'jypaghiT9F', 0, 0, 0, '2016-04-06 05:55:56', '2025-02-17 11:07:17');
INSERT INTO `professor` VALUES ('03057e744fe63e90e3eb37da8c46eec8', '魏云熙', 486.64, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '76035958620', 'oF5a2Gn1YK', 0, 0, 0, '2024-02-03 05:14:00', '2025-02-17 11:07:17');
INSERT INTO `professor` VALUES ('03134b18a33af10102978bcdeeedf30f', '袁致远', 377.03, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '17199551824', '0ICMt5DEIP', 0, 0, 0, '2010-08-27 03:08:11', '2025-02-17 11:07:17');
INSERT INTO `professor` VALUES ('035be2910ca058c49479b0d2969a165a', '田致远', 297.40, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '17738575085', 'oWeR0FeB28', 0, 0, 0, '2016-04-30 21:57:43', '2025-02-17 11:07:17');
INSERT INTO `professor` VALUES ('038cb8b840d4eda12f2f61e94c73e1c5', '曹致远', 254.57, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '75502047176', 'aHGJdeP6g8', 0, 0, 0, '2015-01-31 17:44:31', '2025-02-17 11:07:17');
INSERT INTO `professor` VALUES ('03c823337b52d1fb40a0608507f87a7b', '于嘉伦', 199.39, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '13394375231', 'a2AURDmNNO', 0, 0, 0, '2014-07-20 19:02:59', '2025-02-17 11:07:17');
INSERT INTO `professor` VALUES ('0415a69765a9be8f929a6cce8a2e61bd', '秦震南', 311.22, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '1041090401', 'L1LOZq5dWG', 0, 0, 0, '2018-04-16 02:31:33', '2025-02-17 11:07:17');
INSERT INTO `professor` VALUES ('04309131da017bd40fca5659f48b67d2', '孔云熙', 101.27, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '14146244606', 'xIVBepeX35', 0, 0, 0, '2021-10-20 11:53:42', '2025-02-17 11:07:17');
INSERT INTO `professor` VALUES ('04322c3f27ba1aac592a74fbabae40b5', '田子异', 174.18, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '15805276685', 'AwjPz6ZaQK', 0, 0, 0, '2021-06-09 23:55:51', '2025-02-17 11:07:17');
INSERT INTO `professor` VALUES ('0458c4c3d85443969bd03ba8e1611329', '叶子韬', 462.36, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '13499190381', 'UYyEG17R9Z', 0, 0, 0, '2020-07-18 17:10:45', '2025-02-17 11:07:17');
INSERT INTO `professor` VALUES ('047c58c05396d6889d7b1bacf070c2c4', '史秀英', 417.84, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '76991504796', 'x81ZPImxZT', 0, 0, 0, '2006-11-07 14:28:45', '2025-02-17 11:07:17');
INSERT INTO `professor` VALUES ('04ca74eb93ff64907c280466badcddff', '汤詩涵', 340.30, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '16806051782', 'Qo97XYTaD0', 0, 0, 0, '2000-06-18 10:24:05', '2025-02-17 11:07:17');
INSERT INTO `professor` VALUES ('0520a441fe5caea0163912545cbf4b7b', '李震南', 456.26, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '17605137792', 'io2KaSRcUR', 0, 0, 0, '2003-06-24 00:26:24', '2025-02-17 13:12:10');
INSERT INTO `professor` VALUES ('0523bb15dd47a2d9bc5481dbd25570ef', '唐詩涵', 269.46, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '13814015485', 'BNsNTHpZF9', 0, 0, 0, '2001-07-15 06:11:34', '2025-02-17 11:07:17');
INSERT INTO `professor` VALUES ('056482983870823d9db4657e6d3b60b4', '魏嘉伦', 384.74, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '16126433786', '2JDO4uY9go', 0, 0, 0, '2021-12-09 22:39:23', '2025-02-17 11:07:17');
INSERT INTO `professor` VALUES ('058d8d1e40913963138a0130c4935219', '武子韬', 137.72, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '2073990086', 'u8wqBRFfoX', 0, 0, 0, '2001-04-04 04:54:18', '2025-02-17 11:07:17');
INSERT INTO `professor` VALUES ('063724d35b2b4d2dc34a7fb928d08634', '薛睿', 335.61, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '18829098591', 'nTsYaah1zA', 0, 0, 0, '2009-04-21 03:04:02', '2025-02-17 11:07:17');
INSERT INTO `professor` VALUES ('0668fa344714db76efd5b3eb1c8bb718', '程晓明', 365.45, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '15027229033', 'iPGpIK20yK', 0, 0, 0, '2009-06-05 17:12:21', '2025-02-17 11:07:17');
INSERT INTO `professor` VALUES ('0697cb5955a5b75d77fed96416acb16f', '任安琪', 450.32, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '2158614489', '7Q18zFNci9', 0, 0, 0, '2002-05-10 01:56:44', '2025-02-17 11:07:17');
INSERT INTO `professor` VALUES ('070b7ecfe82dc3401fd2bf528308bd9d', '龚岚', 257.48, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '18083185211', 'sLzfy0LE6U', 0, 0, 0, '2000-04-10 12:58:51', '2025-02-17 11:07:17');
INSERT INTO `professor` VALUES ('0719ae6db4f92fc321c04e457b8bec0c', '吴嘉伦', 370.14, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '18612675820', '48J4izHGds', 0, 0, 0, '2002-02-21 11:53:05', '2025-02-17 11:07:17');
INSERT INTO `professor` VALUES ('0721c9f4dd92600c19d3621f9e91bf83', '张晓明', 279.66, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '14222290726', 'cyiqNfBeSq', 0, 0, 0, '2010-02-14 07:45:37', '2025-02-17 11:07:17');
INSERT INTO `professor` VALUES ('07ad5f9634a379a4a5e8f661893fdc49', '丁杰宏', 151.88, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '210324962', 'W9SQHeomNm', 0, 0, 0, '2019-06-30 13:11:04', '2025-02-17 11:07:17');
INSERT INTO `professor` VALUES ('07ee4c4f086f134de8fcc89b53fff7f9', '常震南', 197.16, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '1053593863', 'sTAxYA7HUg', 0, 0, 0, '2008-07-06 12:57:52', '2025-02-17 11:07:17');
INSERT INTO `professor` VALUES ('08077c6c61ff42cfff20b0b3118eec31', '崔云熙', 372.37, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '7691615431', 'T9HlXri5zb', 0, 0, 0, '2022-03-23 14:19:03', '2025-02-17 11:07:17');
INSERT INTO `professor` VALUES ('080ff1c649c56d74dbbf7ddde2d17edb', '曹詩涵', 262.61, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '76921354640', 'TIpJsq0cZd', 0, 0, 0, '2014-11-16 14:43:57', '2025-02-17 11:07:17');
INSERT INTO `professor` VALUES ('088c0353b9a7bcedef36a229d3017a60', '戴子韬', 226.24, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '7602848949', 'nMNIeeYYce', 0, 0, 0, '2023-11-27 00:45:11', '2025-02-17 11:07:17');
INSERT INTO `professor` VALUES ('089e5a6e2cd66e722f2455bb06b5d0c2', '叶宇宁', 347.28, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '15585028027', 'PxtqPoFRWh', 0, 0, 0, '2020-11-12 07:09:34', '2025-02-17 11:07:17');
INSERT INTO `professor` VALUES ('08f6fbd46691561693d612491025e6f5', '贺震南', 459.02, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '216748515', 'f7IUp0bCke', 0, 0, 0, '2025-02-11 22:24:20', '2025-02-17 11:07:17');
INSERT INTO `professor` VALUES ('096f469717268ff4cd941e49b10ebd8b', '林睿', 349.80, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '75516306990', 'iTUd9qBUz9', 0, 0, 0, '2019-03-04 03:31:03', '2025-02-17 11:07:17');
INSERT INTO `professor` VALUES ('09cfc80205d5cfc5e7ab85c905c7bb74', '史震南', 141.97, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '18788142946', 'J2pvMNj1C8', 0, 0, 0, '2017-01-06 09:46:53', '2025-02-17 11:07:17');
INSERT INTO `professor` VALUES ('09daae4135bd2ed28fb6f98f4d1b43f2', '何詩涵', 193.57, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '15593005433', 'tkHLURGC7o', 0, 0, 0, '2003-11-16 23:29:05', '2025-02-17 11:07:17');
INSERT INTO `professor` VALUES ('0a175d30b381e901d5208a0cfd43481d', '程子韬', 259.15, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '15777167223', 'XIcE0Ph1sY', 0, 0, 0, '2024-08-29 01:33:40', '2025-02-17 11:07:17');
INSERT INTO `professor` VALUES ('0a4ab4f81155322b2f13f2fe1c4e6d6c', '陆子异', 333.62, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '76937129499', 'KbZ6P8yvD8', 0, 0, 0, '2023-03-20 23:45:53', '2025-02-17 11:07:17');
INSERT INTO `professor` VALUES ('0a6b31b056d5a4e28253475d8221045d', '黄璐', 405.73, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '14807920104', 'NMrKxkZ1bQ', 0, 0, 0, '2018-01-10 07:30:48', '2025-02-17 11:07:17');
INSERT INTO `professor` VALUES ('0a8443df78b732fa22cfeea2b69aa781', '方晓明', 239.14, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '19977275921', 'EGKxuLjADD', 0, 0, 0, '2009-07-25 15:04:59', '2025-02-17 11:07:17');
INSERT INTO `professor` VALUES ('0a9af88ddb4c9abb41cb2427a47302d0', '邹晓明', 362.27, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '18159030624', 'Q611FJFRtk', 0, 0, 0, '2011-03-24 13:52:08', '2025-02-17 11:07:17');
INSERT INTO `professor` VALUES ('0aa5b6b9aa62469c78891111df6762a5', '郭宇宁', 299.40, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '7559980364', 'ZiGecNsoSI', 0, 0, 0, '2005-04-20 20:36:43', '2025-02-17 11:07:17');
INSERT INTO `professor` VALUES ('0ac5de3352797ecc63d9d275dfe58407', '苏嘉伦', 222.41, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '7694779486', 'nmvRVuxHkg', 0, 0, 0, '2012-04-15 06:08:25', '2025-02-17 11:07:17');
INSERT INTO `professor` VALUES ('0ae52cf269b11f76c22842b9f4d5275d', '秦云熙', 466.80, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '2897398962', 'Nzj25l3muF', 0, 0, 0, '2024-03-13 03:04:21', '2025-02-17 11:07:17');
INSERT INTO `professor` VALUES ('0b56641c37de55d0060bbb4f1437eec2', '袁宇宁', 325.28, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '16034637671', '9hFvA47dm3', 0, 0, 0, '2023-08-11 06:34:35', '2025-02-17 11:07:17');
INSERT INTO `professor` VALUES ('0b669be2d2b7e6536fc897879b42f3d1', '杜杰宏', 466.39, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '19825725935', 'uu7RbFnPsc', 0, 0, 0, '2008-06-14 08:15:42', '2025-02-17 11:07:17');
INSERT INTO `professor` VALUES ('0beba13307081c080c458668c5f0d6f1', '蒋晓明', 354.70, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '13200354645', 'epTsWx7DV3', 0, 0, 0, '2023-07-04 03:19:21', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('0cc81f44fcdc24051fa6aa6797d8451b', '刘云熙', 337.02, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '2132377960', '2jwIiziu9U', 0, 0, 0, '2022-07-08 05:02:04', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('0d08f4296ffeeecd3da7ed0d4088e085', '林睿', 295.03, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '2830399533', 'XtfSQNjcZG', 0, 0, 0, '2009-02-22 11:52:14', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('0d15ba2d7660dd5a11560fac72c8d4d6', '谭安琪', 354.08, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '18471581557', 'WFniXlBdVq', 0, 0, 0, '2020-03-23 17:51:58', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('0d760a65bf45d3bc7f8cb058316fde0c', '余子韬', 349.39, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '18254035057', 'F6LoiCLOqO', 0, 0, 0, '2016-10-03 01:15:34', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('0dc2408f378ece561a99d043dedb34c7', '谭宇宁', 328.19, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '2131355073', 'kHhdTtFDLI', 0, 0, 0, '2011-09-10 04:30:57', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('0e0de9140599551c05dd18001bc01f2a', '龙安琪', 229.20, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '19494402524', '5L7Nco32MC', 0, 0, 0, '2001-09-16 04:17:41', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('0e1a680c996e4c3afd85350b51d15421', '何子韬', 482.78, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '1062027293', 'Y2zn3KzW9F', 0, 0, 0, '2015-12-19 03:31:36', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('0ef1c7506c0f3825d490dde55f3dd566', '蒋杰宏', 358.16, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '7551093439', 'kK4MipZXHf', 0, 0, 0, '2007-09-24 03:03:33', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('0f0f5a5745ae6357aa2a6ecf36970741', '蒋晓明', 497.26, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '14784392576', '8MGDfxuGnz', 0, 0, 0, '2007-01-10 15:44:42', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('0f4cc3ea0f491864b5ccd030091193f8', '潘致远', 248.70, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '15451843000', 'bkNdE0L8cm', 0, 0, 0, '2024-07-16 10:59:00', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('0f4dd4920408473594b23b66edbfc9e8', '吴子韬', 351.48, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '15871072005', 'OhgB070Kag', 0, 0, 0, '2003-09-30 12:51:22', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('0f87f90cbe5f4a97678bf4687f565ca4', '莫宇宁', 104.07, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '14250673401', 'XB1KKrtE4G', 0, 0, 0, '2014-08-24 13:45:57', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('0fb2180abb6681304e186e56471181a9', '赵云熙', 178.97, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '1002413485', 'pleX9BxAHN', 0, 0, 0, '2008-11-24 10:40:24', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('0fb6371ea32bb8fa6455a55cdfbedb6a', '马杰宏', 258.04, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '7552537128', 'NqKJsI0GbX', 0, 0, 0, '2022-11-08 08:34:43', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('0fbd34dbd4b0e3dce48d58293ec7f798', '孔杰宏', 329.45, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '17484968956', 'jEZYExJlIy', 0, 0, 0, '2024-03-15 14:23:15', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('1116b94b4d2c552d29e3b18b5aec5782', '杜秀英', 448.66, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '13247924211', 'IslrVqpkCr', 0, 0, 0, '2009-12-07 02:22:16', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('11173b089b3eb29c3eb2211e74ec66e3', '孔安琪', 126.23, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '18833591647', 'xfpoJepjHx', 0, 0, 0, '2002-01-26 19:56:41', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('1138e4dacf395a1d1a450f9454448616', '尹震南', 218.78, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '2882438639', 'cKqTPCYzz7', 0, 0, 0, '2019-02-12 04:28:42', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('1161982ccb3d0d9480f7f64737cc19e7', '黄子韬', 463.53, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '13453768897', 'G1f7p5J86D', 0, 0, 0, '2015-06-18 15:34:22', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('1173a43645d94482f98779b5daa8ef92', '唐秀英', 178.78, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '13712671395', '5oXM3xYK4S', 0, 0, 0, '2023-01-08 02:54:54', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('11aeb391cdf879d996ef199923db7e66', '林震南', 308.43, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '2894447998', 'm51lqUoy3H', 0, 0, 0, '2012-07-02 13:46:37', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('11b5c2e732402722a5f89ac4ae77486b', '韩詩涵', 270.22, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '7602168786', 'RI1yjZyQtK', 0, 0, 0, '2004-05-09 02:21:01', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('11c6533220d0698f6bdaf995f4877899', '唐詩涵', 107.93, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '17329200634', 'QWYGLvL64c', 0, 0, 0, '2015-04-14 01:25:30', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('11d08cf0f89996e1c1306befda36cee2', '向震南', 449.96, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '18027101931', 'Y5oIMNpyVW', 0, 0, 0, '2000-03-01 14:31:10', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('12c02aee36189fbf9419be4f95c444b5', '江詩涵', 235.87, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '19376880539', 'JlCj51P7B7', 0, 0, 0, '2012-12-06 01:02:25', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('12d3eb9cecec0b06666428dc27a06ab3', '林秀英', 244.61, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '7606006680', 'M40rTr6Iwg', 0, 0, 0, '2012-03-11 08:24:19', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('130f47b95f8db4726f26b118149c7955', '郝安琪', 377.35, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '19645876487', '639VNPZHfG', 0, 0, 0, '2007-07-03 16:03:41', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('132665aba268208c4005b1096216a4b6', '姜岚', 234.41, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '19785995685', 'rQUqGx4xWk', 0, 0, 0, '2005-06-10 09:58:02', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('134f00d8aa9240f613c7cba229f65391', '邓杰宏', 211.53, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '2105663921', 'JBjnDCh6CR', 0, 0, 0, '2022-05-12 07:27:12', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('1362e81cc683934a850933f7d6668b52', '崔云熙', 136.32, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '7609680632', 'yWxAo581Vn', 0, 0, 0, '2007-12-01 20:22:30', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('1382bea346ffc174cf67a31c8ceab853', '陈秀英', 250.65, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '7696093043', 'dwZK9cqmCd', 0, 0, 0, '2007-12-15 00:29:19', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('13c0b48c4189665050c05a008f476494', '姚璐', 272.82, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '76005099095', 'cwG0KBtZjC', 0, 0, 0, '2018-10-24 20:39:32', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('13ceaf752f3cb0327d98fb28031df586', '高嘉伦', 130.38, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '14293150247', 'KJ4Eb9o5YX', 0, 0, 0, '2001-08-17 14:12:53', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('13ef24acbdf6e5ac0abab395ab1ebfa4', '秦子异', 359.65, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '15303713222', 'yG9JkxPdDa', 0, 0, 0, '2009-10-25 15:10:08', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('14134cfd805aed80aacdc27b16b84e6b', '顾致远', 117.13, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '14334416271', 'cKlxXyz0VI', 0, 0, 0, '2004-05-10 19:50:04', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('142393cf8d3a543e46f44b7f664b77ea', '阎詩涵', 464.77, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '13546205479', 'ssfWmkRsLG', 0, 0, 0, '2022-06-03 00:29:42', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('1456202b40b3b2548d844a2f9cc152cf', '钱宇宁', 130.20, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '2100658105', '5kNwvX697k', 0, 0, 0, '2003-10-29 06:03:48', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('146502cd93623f2668c5664757ad03e2', '孙宇宁', 104.77, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '76046375873', 'JfVBJ22EIU', 0, 0, 0, '2006-11-27 08:50:57', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('148c75c1e144322a19dbe242e6c57d48', '武璐', 444.21, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '14232951061', 'EBmOjuevZw', 0, 0, 0, '2010-12-02 17:07:12', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('14fc3d7c5d3d481b7dcad876a23587bf', '郑秀英', 387.91, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '17950814879', 'IBRsYcQEHk', 0, 0, 0, '2006-09-20 13:07:59', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('1528e8af47faf7403725a47a2f5947b5', '阎云熙', 190.80, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '13977025441', '7tnNuQ5fWI', 0, 0, 0, '2018-06-16 03:23:14', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('155b1f5b74b5f3f1c2e020012ccef593', '王致远', 146.71, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '284470774', 'rxhflUDJsG', 0, 0, 0, '2017-01-21 09:13:47', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('156fed438ae9c3845ca5dcff4909e099', '唐宇宁', 300.85, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '101138477', 'I0bzzhC5BU', 0, 0, 0, '2020-08-16 06:43:57', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('15bd4d964c681ede58bbcb3f43614b5c', '秦震南', 494.22, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '19914773344', '5ZqXnjbY2D', 0, 0, 0, '2006-03-04 22:32:47', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('15fb67263ce725ed1aca644d7fdf53db', '石晓明', 323.55, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '208337258', 'uUHj0Bz1u8', 0, 0, 0, '2003-01-30 15:00:24', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('16099e172b9be3e6ea1b2c797795606b', '黄宇宁', 275.40, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '2199698847', 'fUyndpu1mg', 0, 0, 0, '2016-08-31 06:46:49', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('1635e9e867b68b5541d3632bbdaded15', '秦睿', 401.11, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '2153502977', 'el64Z1RfM3', 0, 0, 0, '2006-10-25 12:57:26', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('17008c7e6fafd3ff0d7934d363c7fe61', '程子异', 124.21, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '14538007763', 'xnt7etISas', 0, 0, 0, '2018-12-03 11:41:55', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('177301811d520f998e92e8745254e1e3', '方云熙', 179.58, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '76995506394', 'M8EuE0ntIL', 0, 0, 0, '2013-10-03 23:51:29', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('1774c4d6092f1aa1e0e630864bdbf895', '段震南', 132.78, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '1077885392', 'hm2f5rmVWO', 0, 0, 0, '2017-10-12 00:55:49', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('177ba469d39601643975cbda98fe7822', '卢晓明', 478.81, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '19220997418', 'gfYDqPSlak', 0, 0, 0, '2021-12-07 18:50:19', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('1781dde17e8e47d644261312548d6fec', '阎嘉伦', 404.80, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '16038044721', 'Jbp8Nd9PsJ', 0, 0, 0, '2004-04-12 21:25:15', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('18435ef4fc16ff605f29bac2c0b70014', '胡子异', 217.32, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '15535752899', '3rwp4SlZed', 0, 0, 0, '2004-03-22 03:51:17', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('1847ed8d85d0eec25a2bed0b623474dc', '曾杰宏', 192.23, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '2133110644', 'ernOO1oRdS', 0, 0, 0, '2022-03-25 05:24:59', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('1891fc3d7be36520e471c9871b420d0b', '陈震南', 272.79, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '76977699920', 'T9BWGvufOJ', 0, 0, 0, '2004-01-04 20:40:59', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('190063c5d7dcc7c73c8998488f3649bb', '杜宇宁', 164.09, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '13736330967', 'M5GKGTH8Wv', 0, 0, 0, '2001-08-28 14:10:48', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('1921d57952805af7fb6bd3b22438b474', '方睿', 128.21, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '7553058900', '4iNsq8nBhZ', 0, 0, 0, '2006-02-22 02:00:42', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('1a243104f6eb1e41048276905426f5d0', '秦云熙', 430.13, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '75578839091', 'Q2pmdVGZOW', 0, 0, 0, '2024-08-28 09:10:11', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('1a7fb7ac0cc28d64fe628f19719aed86', '韩云熙', 346.12, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '7694063746', 'xBX7tQFo3J', 0, 0, 0, '2011-01-06 04:57:13', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('1a99e6c52f676cfbc973c3e3d0f7cfca', '薛睿', 327.38, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '75520209439', 'X9PCfupqYy', 0, 0, 0, '2015-06-23 06:13:44', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('1aabcd85f03d1f0564bbca63a6353fcb', '范子异', 390.13, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '76094418042', '0YqzhZ8nA6', 0, 0, 0, '2006-06-01 07:55:54', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('1aad675533debb5ea523f1e0418796b1', '崔云熙', 418.81, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '285095618', 'uhT2f5r2ty', 0, 0, 0, '2001-02-05 12:34:39', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('1ae8d8bf43d5d7a4d8b9f64ee23ea8f4', '顾云熙', 141.49, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '17283036186', 'AQ6T53aNJ9', 0, 0, 0, '2010-01-24 21:42:29', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('1af448f6753852b63fc5e347e202a2a4', '许致远', 172.99, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '13251364343', 's793CbiI9g', 0, 0, 0, '2008-12-28 03:17:14', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('1c09c28da15eefbd996fa7ecac13646a', '毛致远', 119.62, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '19071876364', 'Sek1m4uHvm', 0, 0, 0, '2012-11-03 20:04:56', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('1c0c200aff805024ee434c776f6da614', '郭嘉伦', 135.75, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '18660492097', 'EIHq8ZySVU', 0, 0, 0, '2025-01-27 12:21:51', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('1c0d428e55d2b0c82569d6dcd85576a3', '尹宇宁', 499.51, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '19465963537', 'p5cVzz4peH', 0, 0, 0, '2018-09-16 17:18:36', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('1c25065ae245bef7f8c48911e3df26c5', '戴杰宏', 182.95, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '1038047818', 'n2YE2TsnQy', 0, 0, 0, '2022-03-13 12:58:34', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('1c6ed755751d52125f3070154e583033', '高致远', 385.15, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '15009483334', 'jvQGNFcbzS', 0, 0, 0, '2009-11-15 03:20:55', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('1c8bd5b79aad9ff4df3358d634906d51', '冯嘉伦', 295.11, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '13310460248', 'qAC3jabjkk', 0, 0, 0, '2018-11-21 14:45:21', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('1ca49d5b662729b99b263130506d5135', '邵宇宁', 487.41, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '14637713506', 'T5rJSF3Lwn', 0, 0, 0, '2023-12-16 00:58:15', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('1cc737f8ea02283c40aad55d94ab072f', '郭宇宁', 445.26, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '13324039967', 'LAcIHYIsKb', 0, 0, 0, '2019-10-26 18:23:29', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('1d634529aa9a58662edc11cd1417ccf1', '林睿', 258.73, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '213635744', '1q3uUaC4sC', 0, 0, 0, '2005-01-10 23:41:24', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('1d6c034ab381d0ca6f48332f58d08d4c', '杜子韬', 212.11, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '7607988564', 'pw5SNr3izh', 0, 0, 0, '2013-10-10 13:26:03', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('1d8c2f771dd66bcaed76b1b17bc734c5', '赵睿', 123.45, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '2179035701', '3hox8r2Cb3', 0, 0, 0, '2001-08-17 21:27:52', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('1dcfa6b01d67806e2501d7cf07cf17c5', '田嘉伦', 108.66, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '19435775651', 'l4VdmsBvvk', 0, 0, 0, '2018-06-12 14:35:11', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('1e084aac9e237fda70059b81bf30d1a9', '邹岚', 195.34, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '19842066228', 'bLZNmsrqap', 0, 0, 0, '2023-04-18 08:26:08', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('1ee0f39b405b1e08adcbc676d71cc5a4', '蒋致远', 369.13, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '16688000314', 'zWq68vYipW', 0, 0, 0, '2012-12-07 18:52:41', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('1f4ee2e905153c0c1a9c0cb1d706ea47', '孙璐', 370.16, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '18206024456', 'wqXMvM0lDX', 0, 0, 0, '2015-11-10 05:32:45', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('1f643b794c40827227246e290abd889b', '张秀英', 493.37, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '7552427854', 'kzctpktFad', 0, 0, 0, '2018-04-08 02:55:50', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('2054528167317573278f28107022adc3', '金岚', 187.71, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '104948243', 'hjjeCdxlh5', 0, 0, 0, '2018-06-20 22:18:46', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('205b78f824373dd271bd4ba7b54d5b44', '魏安琪', 471.73, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '2887934192', '6QGczDzBjh', 0, 0, 0, '2006-07-31 10:42:05', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('20a724ae5e426c39ba2de3da9b1c8d30', '薛杰宏', 432.49, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '14635714338', 'uURpyK9CtI', 0, 0, 0, '2006-10-14 14:32:50', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('20c8cb5cac4f03fd622917816f959700', '宋璐', 447.01, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '75599457701', '4E5qdIzGRa', 0, 0, 0, '2024-01-10 20:15:06', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('20d730ae3422495cd4ce16b187f66779', '贾岚', 114.03, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '18970201516', 'v54Kz4WtnR', 0, 0, 0, '2007-07-21 23:53:22', '2025-02-17 11:07:18');
INSERT INTO `professor` VALUES ('20e7b53f2528aea43a528efcd2a488ee', '熊秀英', 138.72, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '16051944903', 'eKRVXITW6h', 0, 0, 0, '2011-04-21 08:36:16', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('210478a2bcf0ff515b84936dc6e4681c', '高睿', 430.13, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '76005974597', 'XouzMxRUaP', 0, 0, 0, '2010-05-21 20:25:57', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('21051dbc73943477506f205cb89c489b', '段嘉伦', 354.32, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '17668712318', 'ph7ylnb3BJ', 0, 0, 0, '2015-01-16 07:38:13', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('2123822c7e3efe8f7fd5a1c8795724bb', '杜震南', 232.40, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '19005349288', 'nhSkQ3QGq5', 0, 0, 0, '2015-02-10 22:24:32', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('2128ae5ef06c9a6d8e9bebe887f9ce36', '汤璐', 473.32, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '15025114815', 'cJR4jzWlvy', 0, 0, 0, '2009-07-09 18:01:17', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('21c8414813ee21ff5dd209b5e05cb0a6', '彭云熙', 212.28, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '1093247037', 'D8rjopSkcT', 0, 0, 0, '2009-09-25 03:11:07', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('21d799fbd4e87f90c0becfc501f55845', '段睿', 391.56, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '13744267379', 'DrDP737ysD', 0, 0, 0, '2009-11-20 17:48:03', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('21f75e10f6bd3fb7329606aea9347103', '姚嘉伦', 380.83, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '7606460630', '3HO9tySuos', 0, 0, 0, '2004-10-13 06:26:50', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('2206e2b9efe5e85cd3c3756d6b0cd044', '宋詩涵', 124.68, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '17906978601', 'hIlARrADGQ', 0, 0, 0, '2013-09-18 15:16:25', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('221fc6969ae60f4555f90ca4b18e4aa7', '萧岚', 495.64, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '76071493109', 's6MZScyvfO', 0, 0, 0, '2010-12-19 00:35:21', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('2247e97e78c4cbee7b9b268abee5fee2', '李璐', 395.20, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '1014918228', 'VPRTxwqPtT', 0, 0, 0, '2011-02-14 23:30:51', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('2290e497cc8b360efda6a3e8e7e78c2a', '孟杰宏', 155.37, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '17686565849', 'TTEoi59IVN', 0, 0, 0, '2013-10-08 18:36:00', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('22a2beb588972d1a4f72fb100a13a032', '唐致远', 362.36, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '2041006103', 'umjHZuz8F3', 0, 0, 0, '2004-09-29 08:48:01', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('237933857c0a6720cb37b7b6c50ed0d9', '黎岚', 446.21, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '76054982632', 'U70ll824HX', 0, 0, 0, '2009-04-23 17:46:21', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('23797d62c2d0423d07c0b6b7136003f1', '孔安琪', 170.35, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '285107098', '9uh4IOqqe5', 0, 0, 0, '2020-08-24 21:58:34', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('23c1690a328225e27f0d8964ac7d72ab', '叶睿', 111.80, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '18479299566', 'QZL0Jods5V', 0, 0, 0, '2015-12-13 20:34:51', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('23db0bffee8de5c867a15225472d8bc5', '秦宇宁', 357.26, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '16425584123', 'E7YLkKf8wo', 0, 0, 0, '2014-02-07 22:57:46', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('24186199fc70b1c7ae6926d5b13270bc', '吴致远', 209.73, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '14013461489', '44J3pJZySE', 0, 0, 0, '2019-11-10 20:25:30', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('24b063d5f785c11b07a2b420d3f88d40', '杜子异', 402.14, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '2028689988', '41yzaZVcG5', 0, 0, 0, '2007-06-02 14:22:31', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('24eff7e921bf7b8bef5bdc11d9eaf254', '冯杰宏', 252.31, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '15675819851', 'XotTeDXJ6H', 0, 0, 0, '2008-09-03 19:41:35', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('257fe0a77056eb9c66435e3730249f4d', '龚嘉伦', 220.40, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '16454231939', 'Pt8izzBhke', 0, 0, 0, '2005-03-30 04:28:24', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('25d64894fe74689537ea7e9672c896d0', '夏睿', 326.84, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '18048836636', 'kaNmLkRafs', 0, 0, 0, '2002-10-09 17:09:35', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('2622a494b90afe76873eedadde6e3944', '许云熙', 334.61, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '7559401754', '6gSntA0mty', 0, 0, 0, '2015-05-01 06:19:55', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('263f43a81b90a7ff6b1db6abaeed0674', '龙秀英', 154.15, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '219631999', 'cqbdvPGbXc', 0, 0, 0, '2014-08-03 09:59:33', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('26760ba8428aea6ada754628be6e1b62', '萧詩涵', 169.35, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '14714524858', 'tbo16oX8L8', 0, 0, 0, '2011-04-18 22:45:17', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('269082e7671abf2d6ad400f89184374b', '邱晓明', 434.75, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '75585272521', 'waJK9WQIcu', 0, 0, 0, '2004-08-26 13:02:58', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('26db02e58e616c0be18da80ba390ce01', '高睿', 109.90, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '7696938344', 'BBUAj6GZZj', 0, 0, 0, '2009-02-24 17:48:42', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('26e94a6980991b6947af0dc9e0052e7f', '江致远', 291.94, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '215828970', '53QwpVlnVy', 0, 0, 0, '2025-01-23 20:47:55', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('2748b8f2983c211706c176fdb7bc53c4', '薛嘉伦', 277.23, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '7691118610', 'TOUg9aopQc', 0, 0, 0, '2024-10-15 00:42:36', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('27aa166b3a8c3a2d172ddf49abc07273', '邱詩涵', 285.47, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '7697258615', 'TNmWd5Df6m', 0, 0, 0, '2013-09-26 09:38:54', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('283cf202c8142bc7f882ba13bb9d716a', '宋詩涵', 295.38, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '17177964598', 'gZWy6sZV19', 0, 0, 0, '2007-05-06 09:08:58', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('28abfc4aa6ad53c187a1f21cbe1e4fad', '汪岚', 245.66, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '212416257', 'S0XwT0C1Tt', 0, 0, 0, '2024-08-20 21:22:12', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('28c523e2370b99fc2d169d6b7af2a027', '莫睿', 230.85, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '15447126757', 'ktTBqiEevr', 0, 0, 0, '2018-05-03 05:28:27', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('28d715102528957bf941f6625919cb01', '程嘉伦', 479.09, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '2076088501', 'OIIX10u7VW', 0, 0, 0, '2006-10-11 01:20:05', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('29a55695b59ba9f3593e658413495adc', '邱詩涵', 164.33, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '19740443211', 'OalqNbCSfG', 0, 0, 0, '2019-07-10 21:36:04', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('2a2f589d4019059bab48cc39c50c8943', '林宇宁', 276.63, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '7690961074', 'N9cLhraTyS', 0, 0, 0, '2016-03-04 19:50:44', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('2a9c33f6463cb6a22082d898758ac5bc', '邹晓明', 347.62, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '19937665332', 'i0TnIjgZOM', 0, 0, 0, '2002-03-09 14:32:38', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('2ab5d00c3ec43979031545f75eea774c', '梁詩涵', 428.28, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '14239807012', '4c2ANhWjSl', 0, 0, 0, '2022-11-20 18:01:05', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('2b1702db34e69cf6b09f54d838693d87', '钱嘉伦', 298.10, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '2033736942', 'nKGiqpsoMH', 0, 0, 0, '2019-02-05 15:37:17', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('2b4b2594bd7bf230e37953b50640e9ca', '曾璐', 441.86, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '17394503682', 'MTlLpRpgv2', 0, 0, 0, '2024-04-21 20:37:44', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('2b6c8a02b0c6b4f94b740732690f3973', '姚璐', 106.03, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '216498626', 'YN0bJWkAgL', 0, 0, 0, '2013-08-16 15:10:50', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('2b7d253d834e1d57f2f0c480cc040a50', '方震南', 394.97, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '2822102381', 'd0FAvf0CLR', 0, 0, 0, '2015-01-17 05:00:02', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('2bd804a51f39621129b894de5bbc98ab', '侯秀英', 343.59, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '7692680873', 'tpyg6jWOzU', 0, 0, 0, '2003-04-07 19:18:31', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('2c0aba919dd3e2a02e51d0757cfc1f48', '唐宇宁', 229.72, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '282522136', 'ISz4MNZmlG', 0, 0, 0, '2004-09-25 22:20:28', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('2c5d1b6e9b3e1059eec8a2d8e8f0d07f', '向子异', 117.55, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '200501627', 'ztvqRdTwkr', 0, 0, 0, '2023-10-25 01:25:56', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('2c858a8e4c25850b553f6637e923a5d2', '莫安琪', 237.89, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '15899812312', 'cq69EGSbxQ', 0, 0, 0, '2022-10-30 01:48:19', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('2ca85b1dd397fc038ee33c0cf92de1ae', '吕嘉伦', 145.37, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '13234459134', 'pzWCKGz4lD', 0, 0, 0, '2004-06-13 15:21:45', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('2cb9b3f1bfa6f45f0182fd2317a6e757', '余岚', 299.28, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '7605068912', '5dn9mIItLS', 0, 0, 0, '2002-03-02 10:37:33', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('2cba274acc37e6e026d9d230dcaa5a0f', '许秀英', 327.94, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '7600593274', 'Yc2V5uIICI', 0, 0, 0, '2015-09-13 05:54:39', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('2ceff7178aaf746b16b7814fe8bce0e7', '石岚', 264.66, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '2819860789', 'qZOOCgwDj5', 0, 0, 0, '2018-01-09 20:16:27', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('2d423364aa59d9062b96e86a17eeebe7', '叶嘉伦', 484.33, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '75576030062', '1cdXnEagpY', 0, 0, 0, '2001-11-04 13:34:07', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('2d5997f9889013378e5beb6b4c008ca2', '蔡岚', 150.78, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '2068460946', 'K7XA5deZdT', 0, 0, 0, '2005-04-13 10:58:58', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('2d970899b2156f909a3c4ff995376e88', '许安琪', 183.42, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '76939584361', '1HCeoK528b', 0, 0, 0, '2007-10-11 08:17:34', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('2dd9b62d0b1e5394c0a01549bfea70e5', '夏嘉伦', 358.21, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '14762164137', 'GucGQ4kkQu', 0, 0, 0, '2002-02-01 12:14:23', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('2df515127f22682f3c0954d63d2a0584', '袁杰宏', 329.64, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '18466038160', 'wDmNLiMQbD', 0, 0, 0, '2002-06-13 03:39:33', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('2dfe173b-6dd4-4b90-87b6-ee25d7b31f33', '运建国', 80.00, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '15279264873', NULL, 0, 0, 0, '2022-01-22 15:49:22', '2025-01-24 17:30:48');
INSERT INTO `professor` VALUES ('2e8129394ad5f780c60f52c4a3371bc6', '丁宇宁', 310.50, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '76974220930', 'fZVoUoq1EZ', 0, 0, 0, '2022-08-31 15:30:45', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('2f4395130508e3ad3c9f4096e8dc094c', '范子韬', 289.15, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '75501865566', 'MrrEg4J5fu', 0, 0, 0, '2021-08-14 09:24:43', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('2fe4808e034ab03bedce5aba3ab8d188', '傅岚', 100.02, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '219381078', 'bSMW8aL8ia', 0, 0, 0, '2024-08-07 17:08:09', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('30aaa05d109303ca10461ed2eb9b2b92', '周秀英', 492.86, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '19752712638', 'TAWoNL9Wxu', 0, 0, 0, '2013-01-21 12:17:35', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('30b909df68309e78f2a3e53302a9445a', '龙詩涵', 257.07, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '17314666971', 'FIGFDYdMgA', 0, 0, 0, '2019-06-17 11:40:51', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('311a6f4ecd7c1bd3bf3f95cbb8bf38cc', '林岚', 347.41, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '17617138681', 'TDo85rUGtz', 0, 0, 0, '2006-01-20 00:02:16', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('3167c45f30522eb7b6de1f1a37ca3fe8', '陶璐', 179.03, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '211148506', 'pjUBGHJ2Gl', 0, 0, 0, '2002-04-05 11:20:22', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('3180644a435f1026088e1af7ee9dbcbf', '魏杰宏', 189.40, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '13188020463', 'a0fcXIG0Ma', 0, 0, 0, '2019-10-10 17:30:49', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('31ceb3e9fcc1218f954ccf57aef02f41', '向致远', 397.64, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '14716746472', 'j13T6JkVmv', 0, 0, 0, '2003-07-04 01:20:22', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('328a8a6bd0db2c23e65a1ef1eed8d893', '韦璐', 273.60, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '7553547769', 'YRGX67RA2n', 0, 0, 0, '2009-08-20 19:07:01', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('334fa5217b3e7ad0db4cba9b537840eb', '汤震南', 103.69, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '7553795384', 'HLbgc54VWv', 0, 0, 0, '2020-12-14 14:03:08', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('33f6e8611aafc15a99cb79fb497aac62', '侯杰宏', 378.77, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '7551576774', 'Wwm1nKqAVR', 0, 0, 0, '2007-10-01 03:27:09', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('33f80aee2ca5938154940643709655ac', '邹致远', 121.53, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '7692264704', '4KrCNeb9dG', 0, 0, 0, '2010-04-12 02:43:34', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('33ff7c14d2c5b33bd30d4b078e2678fb', '尹震南', 347.69, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '15196130006', 'jImxTh06YK', 0, 0, 0, '2020-03-17 16:58:24', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('3451a18068fdb9e90e70760f5b1759ae', '孟震南', 315.82, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '17474568930', 'mxS7wsjg8I', 0, 0, 0, '2000-08-16 21:38:29', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('34b387263a3f6e1296b8921447c820ee', '韩璐', 161.94, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '75525920666', 'FfEKA9cnqd', 0, 0, 0, '2001-08-11 20:34:30', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('352245b59a4abb149c898948682421a9', '郝宇宁', 320.08, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '102268905', 'smBALzQZ1W', 0, 0, 0, '2024-01-30 23:53:10', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('353f77b389dd8ee180f6bfc688cedf74', '丁子异', 254.03, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '17860902610', 'NydFUUC1fI', 0, 0, 0, '2011-12-26 06:59:11', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('354274816c1049e8f71f382fdbe8dcef', '龙秀英', 404.07, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '19805543988', 'k7QnVg6P55', 0, 0, 0, '2007-07-01 19:42:30', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('356e5fe6550a529c3cf671b00ed54812', '陈子韬', 238.39, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '16819350434', 'ARSYQODBsf', 0, 0, 0, '2008-08-15 11:31:28', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('3584442374bc9256a8686abfba01c554', '林秀英', 462.26, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '17559171222', 'MWzzTUutVl', 0, 0, 0, '2023-08-22 10:56:42', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('35f2707a33878a027c0936339dc6c7a3', '严詩涵', 219.60, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '14190137950', 'j9JbBDeql2', 0, 0, 0, '2006-08-30 02:24:57', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('361e98d36680df40081c3c321e3d9631', '谢安琪', 221.08, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '101333522', 'r8FtrlYn62', 0, 0, 0, '2007-08-09 11:48:15', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('362af8ba80bae716ec0875749a095a2b', '苏宇宁', 166.27, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '2805266068', 'VrYWrTqVKE', 0, 0, 0, '2015-12-02 12:22:31', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('3679f87c69c4ad22b2b8237e347ee5ae', '宋致远', 157.37, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '13352401447', 'pVQJyfpYEh', 0, 0, 0, '2010-03-30 08:30:09', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('36ab53662c282a081ffcef722608aa75', '吕子韬', 384.86, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '15841299585', '0cB3VnAigi', 0, 0, 0, '2008-09-19 06:12:31', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('36c82c66dc080d26d30feb0994a8e2ce', '吴宇宁', 301.49, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '19714857566', 'NuEHfpjiX3', 0, 0, 0, '2010-12-24 21:52:24', '2025-02-17 11:07:19');
INSERT INTO `professor` VALUES ('36e283f7933b63cd79aa984d220f80c6', '赵嘉伦', 249.18, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '7556558895', 'auda6KKg0v', 0, 0, 0, '2017-02-23 19:20:01', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('3708616f0f7cec823f93190c0247fef9', '贾詩涵', 229.14, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '286149838', 'SnzXMnFLZb', 0, 0, 0, '2014-02-23 18:30:48', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('37d28e59c751b21237a43ef565cac85b', '程睿', 252.76, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '2091621094', '6GSmB2WjP7', 0, 0, 0, '2021-10-20 01:47:36', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('381a1b311358bc25138865f4d3186af6', '金震南', 374.49, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '211063633', 'FwsKPcllVK', 0, 0, 0, '2019-09-29 22:57:03', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('38dd19c7c99f91c9d2795948e5df7d77', '韩秀英', 296.33, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '16018556527', 'KpHkoI87xf', 0, 0, 0, '2019-10-11 10:03:22', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('38fdd9c9aadf651ddd7b6d358a7601e3', '朱安琪', 149.35, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '2053482874', 'z4RBqx5tZ8', 0, 0, 0, '2018-08-21 01:22:17', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('38ffdfa282c7f8121010a0ea5a9e4d76', '余安琪', 338.08, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '15642103195', 'uKM1ngkGa0', 0, 0, 0, '2017-07-14 08:54:58', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('391b0a7c17ce0ed2251ac5fa56a7016d', '张安琪', 323.95, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '288910491', 'n2yKh16DDf', 0, 0, 0, '2000-08-09 07:44:41', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('3961e96c18060c0e64e4954be799a91a', '何杰宏', 392.34, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '17564194164', '9UuKVlPaqZ', 0, 0, 0, '2010-01-01 11:34:07', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('397c4f54a37b9e5a01640aba9f8645c3', '李璐', 144.72, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '2883073079', 'lNE91gZpA5', 0, 0, 0, '2016-08-17 21:42:08', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('39c7b2e270676e8acb9bbdd4af1c17ca', '曹震南', 367.04, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '217131910', 'xejuuQfunE', 0, 0, 0, '2019-06-05 16:41:26', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('3a063afc696bce813993ab19fc47bb2d', '谭璐', 146.72, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '1022066893', '6Tk3i91cKr', 0, 0, 0, '2022-01-05 16:38:48', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('3a5cfb3c2259500b9f14a456c561709d', '姚云熙', 197.02, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '14976668882', 'aVAQruDtzP', 0, 0, 0, '2006-08-25 00:32:37', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('3a63ce1287784cbb15d3ab1b4297d816', '叶杰宏', 481.65, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '16702739921', 'X0W7CocP6e', 0, 0, 0, '2024-02-19 01:58:24', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('3a8b849fb20ae0b4d8c6cda1b80aa44e', '郑詩涵', 359.36, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '17324917261', '8NukocfCDA', 0, 0, 0, '2013-06-29 10:29:39', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('3b54df788e7131c25990e4feb0b29992', '吕杰宏', 309.30, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '109465149', 'AgMd2ZEhfr', 0, 0, 0, '2007-09-06 06:08:26', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('3b8b32775e2a3cfdc8ca8a3bfd41523e', '姜秀英', 329.68, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '107337718', 'wSwnjAJSoI', 0, 0, 0, '2020-10-18 17:08:57', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('3ba29db59e96636c92c62234263939b5', '韩璐', 276.04, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '76933061649', '2CCwpUHIji', 0, 0, 0, '2002-03-15 01:27:23', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('3bb3c3f0d583d995a2ac8ce736ee177a', '段宇宁', 274.10, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '2118881989', '098zkaW3cH', 0, 0, 0, '2017-05-05 22:21:04', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('3bf7d61f1f0dfc4c28705d4ffe0b7026', '曹璐', 274.92, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '14092116660', '9ThUCEDKuY', 0, 0, 0, '2001-11-20 13:12:11', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('3c5c0e442d825bd9e80c8eda8f8a4b88', '萧璐', 378.66, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '75548733667', 'oGm89yIZwt', 0, 0, 0, '2008-12-28 19:54:25', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('3c6ca0729134e8cadaff80a8e8e51873', '黎子韬', 276.23, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '76925151158', 'btTOUtRjwo', 0, 0, 0, '2009-12-13 23:32:22', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('3cb3f5bb812e6f49e614fead45bdca21', '姜杰宏', 315.02, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '76930481144', 'htOqAkWkQC', 0, 0, 0, '2010-02-04 03:54:35', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('3cddcb41989ddd86a7a1deb2c6994aca', '尹秀英', 469.02, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '14652324759', 'vpPJnrjO3B', 0, 0, 0, '2007-04-24 21:48:11', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('3ce8e9555f4fa72ad37bf6ee836560b4', '熊岚', 260.53, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '212530165', 'TDgAkNXFfj', 0, 0, 0, '2020-10-02 05:30:01', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('3d7041096e61527ea00dcdebcc503025', '蒋秀英', 104.33, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '13258157736', 'YLxXinFGFn', 0, 0, 0, '2001-02-02 09:58:38', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('3e5210f062432ef671215756dcb9d569', '马震南', 454.83, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '2198398845', 'wwLaAawav7', 0, 0, 0, '2018-01-30 13:15:40', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('3e79c4db60d960607eeae8718c3a2889', '韦子韬', 131.49, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '16170857907', 'oFrTZ7I0J9', 0, 0, 0, '2017-11-30 05:10:56', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('3eb7ecc32644f849b7135de7ef5f967b', '夏安琪', 322.09, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '19875857034', 'eWF1Tv4LRi', 0, 0, 0, '2014-09-08 10:42:27', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('3f48f5052d0f6483362a3aa2eb1aeb29', '郭岚', 198.69, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '106986954', 'dwjOulqB0u', 0, 0, 0, '2003-07-13 12:51:00', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('3f7f29a49f88a3a3bcab178a659d4919', '韩岚', 435.81, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '13495364144', '3dOaIybXDq', 0, 0, 0, '2005-01-01 17:19:33', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('3fb2a6b0f8d527bf6a1f3557f1bfeb88', '江詩涵', 337.26, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '13767541406', 'fuV5CqhEo2', 0, 0, 0, '2013-01-10 07:45:30', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('3fb6d7de08436489b59f8502fa0ea5fa', '苏宇宁', 449.12, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '17079000162', 'vLrpxDKhAj', 0, 0, 0, '2024-03-14 02:36:42', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('3fe97258954583324f74157f3f916d8d', '张睿', 169.94, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '76087177777', 'Q0nUSCmt0n', 0, 0, 0, '2023-03-17 17:48:14', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('3ff65cab72185bcee710afd6afd988e9', '林杰宏', 130.29, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '283867383', '0ocp2MIeDH', 0, 0, 0, '2001-11-04 10:18:59', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('400812c31efb50d53ae56e470d634133', '段秀英', 200.86, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '16928401899', '52ApoURAvq', 0, 0, 0, '2016-03-15 23:00:44', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('40338f8b2d531d4d16cbc1c98aca935d', '郑震南', 199.42, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '17821516649', 'KIRUqxZFVl', 0, 0, 0, '2009-06-18 11:00:00', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('404ec8f621d04f5e8752ba91e8436b6f', '董晓明', 246.72, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '18043717291', 'MpfBMnlhra', 0, 0, 0, '2014-09-29 05:59:36', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('40a56fa7656ec123c831c31cbd3017ea', '蒋嘉伦', 177.23, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '283260397', 'jSZSKF2uiP', 0, 0, 0, '2007-11-11 17:57:37', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('40d73ac824e69b9410dfb8884b52ec94', '罗詩涵', 374.64, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '280999594', '6IuNsqa8Ca', 0, 0, 0, '2021-01-07 21:22:49', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('40fd3b1d9d5c36ae95eb7ca4705085a4', '高杰宏', 126.51, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '283956529', 'CO53l3Pum6', 0, 0, 0, '2010-02-20 06:06:06', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('415a0f0ceba0e9b9dd949969c2e6f936', '严嘉伦', 226.48, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '16422270598', 'gmSXbCeHEH', 0, 0, 0, '2020-09-04 20:51:08', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('4167ede4e414630f6af2e507e0233400', '马秀英', 357.59, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '76975379925', 'bFmsleYQlp', 0, 0, 0, '2000-06-14 00:40:03', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('41868ca14cd0a81054eeba465c4fcc10', '苏睿', 140.58, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '76003496909', 'SZT1CU2ADp', 0, 0, 0, '2009-12-22 06:35:56', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('41c5df6db9928a48dac6b76a5c3d4feb', '吕震南', 398.85, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '14399846465', 'kBKiyLH9FR', 0, 0, 0, '2019-08-18 15:51:19', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('4220efbf1f1e7569aa0e9558710f02ac', '唐璐', 457.40, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '208080636', 'xXNxnvTEqe', 0, 0, 0, '2008-09-21 23:06:47', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('4240bc8c63138f8529325eda4c867094', '方安琪', 150.98, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '15595924805', 'UMzZIR2NAa', 0, 0, 0, '2008-12-06 08:32:40', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('42460a60bbcab76fa2467cb734663545', '韦杰宏', 440.79, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '7604994191', 'RXdRkgLUoq', 0, 0, 0, '2018-09-17 19:44:25', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('42608aede6d1e9eea90ffa002841e177', '沈安琪', 465.44, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '13865361244', 'E5DXz3zjFI', 0, 0, 0, '2024-12-12 16:38:24', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('42620c81cc4a14e5d77d999b3018f7a2', '蒋子韬', 109.39, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '19603313575', 'JNoeqUejVg', 0, 0, 0, '2018-06-24 10:44:21', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('427fbd06855fb1d98d901ebd31e789c3', '张岚', 200.80, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '14840704618', 'EcjxxYhsLY', 0, 0, 0, '2000-11-01 00:51:24', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('428298aa23ee15426776c7ee053832fd', '钱岚', 336.80, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '14405289975', 'IQQdD9jO9I', 0, 0, 0, '2016-01-23 21:13:40', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('42861ff21fc4c886730ae541069a3d6c', '武杰宏', 221.97, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '76029061732', 'yLvEW1ZjJp', 0, 0, 0, '2023-03-11 16:49:18', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('431b4889d984fb4670666db048bc49f5', '金子异', 160.96, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '16130615346', 'b2yqYchco1', 0, 0, 0, '2019-05-14 01:22:03', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('4396699b14016daf09d62c9918675e80', '叶睿', 426.57, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '18264521855', 'NHzWTZ6YZi', 0, 0, 0, '2015-03-05 14:51:08', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('43cd09b8ee940732be6a522de22158fb', '郭云熙', 369.83, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '7558211831', '7F5r1PW0IT', 0, 0, 0, '2013-12-11 23:34:35', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('445732e75803b1232807ec750b6b99d8', '廖岚', 201.51, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '15526920856', 'N2JJopmUNX', 0, 0, 0, '2022-11-05 05:59:43', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('445f1d2abea0f56d2e4a2e6371681ffd', '胡璐', 461.54, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '13773101985', 'NT5D5Z8ghm', 0, 0, 0, '2015-12-16 14:48:10', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('446618f4a8f551dd154f23e747a9b552', '邓晓明', 116.33, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '2808637407', '9ymBVkiWyu', 0, 0, 0, '2019-07-08 08:13:15', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('44b8d5641ac68c63c8ee5be4fbd79050', '魏晓明', 470.87, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '18577118822', 'lbXpKzvV5W', 0, 0, 0, '2023-06-20 14:48:41', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('455a5f9f3fbc72aa39e7af09e8669498', '严宇宁', 318.69, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '19446079747', 'XfeLq68mfl', 0, 0, 0, '2006-07-07 16:03:23', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('46112f84529f54ad70978f5cadbb6fff', '秦睿', 336.32, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '16655440783', 'dvCPdYQY1D', 0, 0, 0, '2005-06-27 00:57:01', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('46e84181e84e3ceeb33a85775e36f11f', '丁睿', 197.71, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '18288578991', 'BowZO0H9Ox', 0, 0, 0, '2023-07-28 04:17:43', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('477996ead03e23dea2180f547094f062', '侯杰宏', 324.81, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '2820648184', 'qyPBHG2H5X', 0, 0, 0, '2001-09-04 11:35:47', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('47c3c79f4034944b9c8df83b693a5475', '黄璐', 328.10, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '7556745949', 'xO7SV0OGrH', 0, 0, 0, '2012-08-05 00:31:39', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('48069899f937d1593a2126cefbc689fe', '段杰宏', 247.32, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '15408635707', 'g2YNbpt3Qx', 0, 0, 0, '2015-11-04 09:40:51', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('480c1ad4e1fc569208dd3eb1aa90b59d', '吕晓明', 247.59, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '75511714813', 'PcPCZntAKK', 0, 0, 0, '2021-04-03 14:55:47', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('48324a46dae5e6e59c2d1e4a4786c0ec', '姚嘉伦', 373.87, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '2827057842', 'GdVxAtxKgP', 0, 0, 0, '2021-04-26 11:32:05', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('483cbe852d0e415cf82fe0b98b9833eb', '崔杰宏', 377.25, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '17670404141', 'NT8ioavoGo', 0, 0, 0, '2012-06-07 18:54:22', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('485a9299b665a5fb79a38a407cf2e54a', '张子异', 390.79, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '2177185711', 'K7vjWdX6lb', 0, 0, 0, '2021-10-02 12:03:46', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('487aec7189e884cb5ee0108488dc674f', '黎晓明', 433.85, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '14706860634', 'cBRprvCkuE', 0, 0, 0, '2005-11-24 00:12:39', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('48be8ccea056225766c42ca26d3ab410', '戴子韬', 253.36, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '14001050110', '96gl9pdRn0', 0, 0, 0, '2007-11-20 16:05:47', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('48c9cb1d972a147e5ea7a9019bc3f722', '彭杰宏', 326.42, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '18982704108', 'GPwZc0jgDP', 0, 0, 0, '2006-05-28 08:17:46', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('494594992604ceb3b0b96c703af41f60', '董詩涵', 376.55, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '15524586277', 'Uef8VB0I91', 0, 0, 0, '2013-10-09 11:03:16', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('494bcd24ffa93f5757378ec6cf41d43c', '向詩涵', 175.89, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '2890175529', 'Zg0MIVedta', 0, 0, 0, '2007-07-20 15:35:40', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('49defc3d419655f65a35232c4cffd544', '宋云熙', 474.22, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '2105716509', '5s1velb2Ay', 0, 0, 0, '2010-12-01 00:16:59', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('4a35d99b474501b1acf9943b93bf427b', '江詩涵', 444.79, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '7695958854', 'prDnYZAjiD', 0, 0, 0, '2007-04-25 12:37:40', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('4b25b60d9c933ae842406d00961636fc', '雷宇宁', 287.87, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '16956752905', '13KVFAge4R', 0, 0, 0, '2001-07-18 00:04:10', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('4b40e134c837df04fd70cacdca1d3564', '邓安琪', 426.49, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '100355336', 'gTl6MSakZ3', 0, 0, 0, '2017-09-09 02:21:42', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('4b7e2c13e4d16bdf24843a7027b157ef', '黎晓明', 339.80, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '14775726285', 'oev7GcPyg3', 0, 0, 0, '2001-04-28 19:58:16', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('4b941b0af7e5d95ce8307f9e2f2b47c0', '段致远', 127.29, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '7605486800', 'DnxDrjBggY', 0, 0, 0, '2006-12-25 18:33:25', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('4bee4dfd149c88a852f562897d6f3135', '尹晓明', 428.47, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '16273234112', 'PH9z5ssVZ3', 0, 0, 0, '2017-02-27 02:52:26', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('4bf7afafe5e81f047c96045384136da8', '邓岚', 296.43, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '76930019592', 'Uxr8xz3uG0', 0, 0, 0, '2004-03-06 00:40:32', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('4bfe8b4ec351945b929d580ee3d758f1', '曾詩涵', 444.32, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '13138947961', 'MDVfjO3bcn', 0, 0, 0, '2009-08-06 16:29:23', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('4c22b708206dfd465d155bbeaf403987', '吕云熙', 161.73, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '19046215052', 'fiHT439nGS', 0, 0, 0, '2019-11-30 10:26:46', '2025-02-17 11:07:20');
INSERT INTO `professor` VALUES ('4c385ddb3fe185aaeb054486b4c26b7b', '曾晓明', 238.46, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '13337567861', 'hA8dReISrk', 0, 0, 0, '2018-04-26 03:11:12', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('4c7cc6a5e93228cf26e93be1c9837ad8', '罗詩涵', 235.84, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '2175525715', 'ZJRlHT0PHz', 0, 0, 0, '2001-12-24 19:33:12', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('4cd405db170e39fa28b1e82fe9c06bc4', '田子异', 298.58, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '75556316946', 'ZE89doHuMa', 0, 0, 0, '2003-07-22 06:06:44', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('4ce3163df1c9574c6ed1c09aa88b61a9', '刘震南', 174.34, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '17922318517', 'EdgxoO8d2V', 0, 0, 0, '2021-03-13 08:00:48', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('4d1937096fcaa2760ffea339d27765d9', '何晓明', 384.36, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '7556126263', 'LBubmHX8iI', 0, 0, 0, '2016-07-16 08:30:09', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('4d4aa5bb8a39a5bf388b2efe675d935b', '金晓明', 423.17, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '15875619123', 'LjaDLtMWNO', 0, 0, 0, '2023-09-09 08:32:13', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('4d85548035c23b83c3e4461fc86db688', '卢杰宏', 425.74, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '18301946151', 'N35e0fty5u', 0, 0, 0, '2018-12-16 04:10:25', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('4d99a131d4c955d8390d887b45a83a9e', '郝致远', 156.93, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '7694897858', '2bbigJwTV4', 0, 0, 0, '2010-05-21 20:18:19', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('4dea73545f92f6b4eac195b587716826', '汤宇宁', 155.78, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '19647729060', 'Cgxzphe51j', 0, 0, 0, '2011-05-28 14:31:05', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('4e3590b24d3bf4940b822486a8958043', '丁秀英', 357.32, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '19415468309', 'Ax8tyRi2B7', 0, 0, 0, '2012-12-29 23:44:41', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('4f174a0fe1ae73567c13c58c8d8147f4', '黎杰宏', 318.27, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '1013334174', '7teVZBjmcx', 0, 0, 0, '2001-05-09 10:14:02', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('4f2b4325830b19a9a7693fbdf95d85fb', '韩秀英', 416.64, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '13496709505', 'aFYc4x88yM', 0, 0, 0, '2015-09-03 23:00:17', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('4f45695497010bc0ecdd8dba343b0e81', '武杰宏', 453.11, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '14861219989', '1WkXyKTVAS', 0, 0, 0, '2011-12-07 09:22:09', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('4fe2afbe8bdd73e4dc97e3dc2ed668de', '李嘉伦', 252.58, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '76925040690', 'CbQXrcukO5', 0, 0, 0, '2008-12-03 06:59:13', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('4ff33e5d3a944f715a3620b6513a0b35', '邹晓明', 280.30, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '14559383937', 'p9GLBwTbcd', 0, 0, 0, '2011-01-07 15:48:16', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('50211604dc6f2e12f4bc39ec5e6ba257', '刘致远', 189.21, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '17212784340', '07Uwnd2DBA', 0, 0, 0, '2024-09-13 07:16:35', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('514c3d671c4d4f0dbd224c31d3b54e2f', '汪震南', 129.26, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '19113536610', '4obpevlPS8', 0, 0, 0, '2013-10-31 04:42:23', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('51c9e4a8232c2eebe0fb63bb95b23757', '贾晓明', 365.59, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '76937173723', '1R0TeQY415', 0, 0, 0, '2018-08-23 20:39:54', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('521120098c52ce4f8dd2c70cf9c1e79d', '胡安琪', 119.15, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '18315565799', 'WBmwQ2EeYA', 0, 0, 0, '2014-08-22 20:31:30', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('523b0529bd4611054c0fbd240a06b618', '孙璐', 157.93, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '16838207676', 'NvQysCzumA', 0, 0, 0, '2000-04-08 21:53:13', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('5252b07e2bc1cbbc4bb7537c2410cb92', '戴致远', 479.07, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '15015108596', 'H2Auxb5pF8', 0, 0, 0, '2018-07-05 20:42:24', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('5309b4aa5fe986640950ca3883dfb697', '朱秀英', 287.25, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '1095201432', 'klth6ndjnE', 0, 0, 0, '2004-08-13 03:43:15', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('53621f9a80c5dca8fb4c8a9d02ebb234', '侯晓明', 469.93, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '19886289961', '5yAnCXB4B8', 0, 0, 0, '2007-11-13 02:07:03', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('53a05515fdf13a5886ecb3e919808fb1', '黄云熙', 307.48, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '18230203647', 'ciM8XDx5Jb', 0, 0, 0, '2002-05-06 14:18:20', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('5420a81481d9516af517e3a963f0ae8d', '潘嘉伦', 206.09, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '17656600900', 'poJEjG2hzm', 0, 0, 0, '2018-03-06 14:40:15', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('542670706192ebc14a538af5d36149ce', '何晓明', 447.17, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '15413318940', '0xMgiSs6B8', 0, 0, 0, '2011-02-03 23:10:36', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('54ee6e3de36a2660f1e364661a3aabfb', '范詩涵', 160.73, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '2122768461', 'IEeetaD9gi', 0, 0, 0, '2008-10-31 18:17:51', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('54ef40bdf3664c9aa7ff135bc1f7ef6d', '卢晓明', 468.79, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '19120584220', 'AaNNyOmiPv', 0, 0, 0, '2000-01-30 04:22:08', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('54f50fa2514a3fef07147f9b86567631', '王秀英', 302.93, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '1060924723', 'HHb8Dt6tA7', 0, 0, 0, '2007-07-13 08:17:36', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('55b93e2913209561553857ac96f89b09', '秦璐', 114.61, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '15647521517', 'bpzM8dvmTF', 0, 0, 0, '2022-11-11 15:50:20', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('563ad5258514bfeadb15551c52bb8f86', '何岚', 141.10, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '17857778969', 'Ynbyv0Nv9M', 0, 0, 0, '2018-04-26 03:25:08', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('5661197220d4dccaf1d5c6034b7b9f1e', '袁震南', 196.02, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '19369262640', 'zZgJhVXuvl', 0, 0, 0, '2020-06-20 08:58:36', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('5684ecd84b688b1d457b4b6f1489990b', '郑云熙', 385.72, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '212604118', 'EYpNDE6oKF', 0, 0, 0, '2017-12-28 14:50:17', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('569dab511298e2e9d59712085a4b4dd3', '叶宇宁', 424.80, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '14387506561', 'eXCBkFZ6wy', 0, 0, 0, '2018-01-15 13:42:00', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('56a3dbfdeb84fa902795d86e262ca732', '江子韬', 343.77, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '15370705237', 'gLVyFsH6an', 0, 0, 0, '2004-11-12 09:01:01', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('56d1ea4194956c72b57e941c3c31b2ce', '唐岚', 267.98, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '7550246702', 'CEj8FRXUAN', 0, 0, 0, '2001-07-13 16:33:53', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('57021bb57c7cee942c1acb8320af6f9c', '史睿', 444.00, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '2825737489', 'EZ6ijy3Hsd', 0, 0, 0, '2014-09-05 15:15:55', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('5710da77a14782ebfe66381421437504', '郭致远', 413.54, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '14571514400', 'BVqAZokK6I', 0, 0, 0, '2023-12-27 01:48:56', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('5746964b3d892f300d3fa40615555050', '孔子韬', 103.69, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '15420562060', 'kzBQQG5HDz', 0, 0, 0, '2002-08-28 03:06:55', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('57636301ce402f1e543340e2509efcfa', '武震南', 265.94, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '2074959758', 'qathrJbNfT', 0, 0, 0, '2007-09-20 00:00:50', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('578f319fdb4d8f757f722fc42ab47d59', '阎宇宁', 229.39, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '2896222885', 'cCFX3NoCtF', 0, 0, 0, '2018-03-06 13:41:40', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('57c5f4b2734f0a16cf7022a742a85f1b', '石宇宁', 416.63, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '1024837706', 'uC5wBlQtGL', 0, 0, 0, '2002-08-07 20:23:01', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('57da1caab44174acb422593eabc8f974', '侯子异', 133.63, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '7690730363', 'pe6OjJKNmF', 0, 0, 0, '2008-09-15 13:05:03', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('5818585098d4af61900392b2a60f0b0d', '顾云熙', 210.66, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '1005199305', 'FNtJBTPi6f', 0, 0, 0, '2010-05-13 20:09:16', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('5825a6f7d74bfa66c20398d54529b564', '钟晓明', 142.37, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '18583344187', '9suHEJSUOi', 0, 0, 0, '2000-01-26 02:27:15', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('5831bad6225745cfcd6091e4219d730a', '熊岚', 196.88, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '16667634048', 'MXZykKBQT3', 0, 0, 0, '2014-03-12 13:49:43', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('583a49c0e4fe92512ba70e867163918c', '汪杰宏', 487.84, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '76978095145', 'XbBxCfudfu', 0, 0, 0, '2006-03-26 11:28:50', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('5860b6f125dc165af5692cb74afcf74c', '向云熙', 189.21, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '2152126794', 'sOajK5krs6', 0, 0, 0, '2023-03-13 03:17:50', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('588ff7e37e85d60b6580d5328f24cb1b', '丁致远', 494.61, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '2053528505', 'ZueJCqST7p', 0, 0, 0, '2019-01-02 20:08:37', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('589d839a5fd230321a42afb46533ba96', '林詩涵', 112.46, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '7608874167', '3W4avAkmVQ', 0, 0, 0, '2014-11-15 16:36:58', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('58a2ce2239ffe68748eb14bd2db765e1', '冯子异', 496.05, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '14247217637', 'CNWhb7euLT', 0, 0, 0, '2012-01-08 06:18:44', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('58c20242112a642414cf40d47702d761', '段詩涵', 290.26, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '2117102251', 'k3DNAQJK03', 0, 0, 0, '2024-06-01 04:00:25', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('5990cf93f3a8025e3f51721a3c4fbb4f', '徐子韬', 411.66, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '75561887469', 'Q1STCPm496', 0, 0, 0, '2017-08-04 17:18:05', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('59c1d8b03336de597efa25663e071aed', '蒋震南', 365.51, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '207008327', 'bUKKKaT1We', 0, 0, 0, '2019-04-16 10:14:01', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('59d49e57dc95749073cddfc367690de0', '曹子韬', 134.09, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '7698689347', 'n10EOQZwKi', 0, 0, 0, '2023-03-26 20:58:15', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('59d8f0afaccbe2bea3ebc1d937e47cd5', '戴子异', 223.12, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '15147307005', 'BpHgDVD0o2', 0, 0, 0, '2005-03-24 19:51:10', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('5a4736417257456988042d687b231776', '郑子异', 439.58, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '1074245535', '1NsDRKdDhi', 0, 0, 0, '2024-01-04 19:16:13', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('5a619b6e66d33c6ac24cff4c273937fc', '常宇宁', 489.07, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '19783082877', 'yRUGDri6vZ', 0, 0, 0, '2017-01-06 17:34:55', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('5a812e03ada12ef6cc874b8658765158', '顾震南', 403.04, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '17277527591', 'yu3RYPrbIA', 0, 0, 0, '2014-02-04 16:27:29', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('5ae69fcb17224df8195c63ceb16cfdc5', '孙詩涵', 371.95, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '18435199108', 'V31Bl9Yeqx', 0, 0, 0, '2020-03-27 17:23:33', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('5b9ed9709c78cb5212d69140814a08c9', '余詩涵', 275.52, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '14644478069', 'DFODACx6Xl', 0, 0, 0, '2004-08-14 18:37:27', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('5bb4d9dfc1200a011c48892b273b05ee', '薛子韬', 232.73, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '7690222626', 'wnjxTdatMc', 0, 0, 0, '2008-04-27 18:16:16', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('5be10ab56b2ed934132906c3f9e98717', '冯致远', 282.40, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '1009865310', 'mOlR87oFB8', 0, 0, 0, '2002-12-17 16:29:06', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('5bfe1a8a00fdeb9cca02b76152ba7511', '戴岚', 367.41, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '76042198488', 'MMyFfGMYqp', 0, 0, 0, '2009-03-16 13:28:55', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('5c43d3157b389591e7c781387ddd3be0', '段岚', 480.63, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '14868328851', 'XixcgUoVHn', 0, 0, 0, '2001-02-20 13:16:46', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('5ca01a607509406a6801e01371ca61bc', '傅宇宁', 161.75, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '2192932712', 'F5l2GovD5Z', 0, 0, 0, '2001-11-25 05:24:44', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('5d20c6ae9636335c7a27d431a7099b15', '石岚', 494.26, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '282914443', 'dz3ZplT51y', 0, 0, 0, '2009-10-06 18:15:04', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('5d4588c61572144480b327fe3e3d935f', '钟致远', 261.73, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '15373787989', 'H5ni3pvD1r', 0, 0, 0, '2002-10-20 11:35:07', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('5d7fba73-bccf-44d7-b7f1-f5f02a9b9e1c', '仉治涛', 75.00, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '15238695818', NULL, 0, 0, 0, '2022-01-22 15:49:22', '2025-01-24 17:30:48');
INSERT INTO `professor` VALUES ('5e0c87ee6834ced26cd461bd6e44f5e7', '徐致远', 285.27, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '1084272036', 'DpkZyZNKRW', 0, 0, 0, '2010-01-04 18:04:37', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('5e221a5ef7ef1a06cdf5b29fd165c9ce', '邓睿', 482.59, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '7552839824', 'QFI3WMcaUr', 0, 0, 0, '2000-02-17 08:26:19', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('5e31fe5b55a0ef0f98ebd0d35a04a963', '卢詩涵', 434.68, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '2068197592', 'BocuhyPE4O', 0, 0, 0, '2020-01-19 02:43:13', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('5eaf410b2baec99222f825df52b3a298', '姚震南', 158.35, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '17991812076', 'Ve4XRXPnhi', 0, 0, 0, '2017-07-02 12:56:37', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('5ec5dbc75c0e13d4b80ad984b457f48f', '郭晓明', 383.10, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '18303390278', 'ikvM77CMu9', 0, 0, 0, '2021-05-29 03:39:18', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('5ee19ec71f09337daf44f53af8ddbd55', '黄杰宏', 120.70, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '16103524423', 'Fu6VPJQ300', 0, 0, 0, '2009-11-08 13:59:37', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('5f043c52b742b7c1c14ff4f1483fa294', '吕詩涵', 205.86, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '204853413', 'Dk1ogayIhV', 0, 0, 0, '2006-04-06 12:31:49', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('5f699c6c39419cb5768757d7940a55cf', '方安琪', 176.41, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '19785251881', 'bWxuICsiEV', 0, 0, 0, '2002-01-20 01:49:27', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('5f8c612bd15f888378714dfc7ff4c879', '毛子异', 274.87, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '76995337074', 'dopCfJR92j', 0, 0, 0, '2001-12-01 09:45:49', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('5f996c519529963badb58f6fa1799b8f', '阎睿', 150.90, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '76970873987', 'h1poKWRRXu', 0, 0, 0, '2005-01-28 10:33:33', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('604d50997abfa194d7aa23240910dc6d', '侯詩涵', 181.69, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '7555575143', '7yz9KWcRWn', 0, 0, 0, '2003-04-19 11:14:54', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('606eb3112885892be380d1c50d55c0cf', '贾子异', 433.83, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '13821957079', '2YgAnvGWrH', 0, 0, 0, '2003-05-01 13:05:46', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('60ccd045aa8601f9825eb943c323dae9', '丁云熙', 208.62, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '17856228911', 'v4etDPrXBW', 0, 0, 0, '2012-04-07 19:31:24', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('60ecaf47e0c71b8d729c8aa8af99e46e', '方嘉伦', 176.79, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '7559070540', '6RjlEuUbTw', 0, 0, 0, '2018-05-02 11:12:34', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('613d7fe0aa9ea27f594056c24145a1ac', '薛杰宏', 314.03, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '76002167016', 'rjnBJdYkkB', 0, 0, 0, '2015-01-28 15:59:45', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('61873897186f4cd560191da683b137fc', '潘詩涵', 184.99, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '17107038601', 'OFxN49tkeW', 0, 0, 0, '2002-11-26 19:08:10', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('61b8f3a3859f2e7ede9b6be7444cb3a0', '韦晓明', 140.95, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '13360066277', 'KcXqCT1MVc', 0, 0, 0, '2005-06-21 18:39:18', '2025-02-17 11:07:21');
INSERT INTO `professor` VALUES ('61e3e8f56fa72fb339bbc3dcdeb62739', '顾震南', 121.29, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '13656365886', 'k6i9kkF4QT', 0, 0, 0, '2017-12-13 18:05:45', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('625cf9190d27c33478d6654ee354a365', '吴詩涵', 248.66, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '19142461577', 'e7LWWutl1z', 0, 0, 0, '2016-11-06 21:13:35', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('62a19804937b9173537a25cced540528', '叶嘉伦', 184.77, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '15861739994', '98w7ajlWdV', 0, 0, 0, '2014-12-28 07:06:59', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('62ad0536b55ba3f4a459f97fa8ea41c8', '杨杰宏', 337.86, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '283789278', 'qfEfInOx54', 0, 0, 0, '2002-02-07 05:14:07', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('62cbfc4b6bdb33752bcff8b4f750671d', '方震南', 391.84, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '18793274993', 'ksqTvVAhc0', 0, 0, 0, '2017-06-03 22:57:06', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('62ebb5bab85a13c0e9e36b8d5457d4fb', '段晓明', 324.97, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '13747970718', 'IAHGxEDMlt', 0, 0, 0, '2009-07-25 13:13:42', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('6347f73a263d7f8317fb68b8dd81b9bd', '林詩涵', 483.21, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '200162917', 'EPzQhqv2DE', 0, 0, 0, '2002-07-04 11:53:07', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('635923ec488f93266f7022130bab21f5', '唐詩涵', 340.97, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '2897770857', 'G2n41Y58dn', 0, 0, 0, '2009-09-16 16:12:35', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('6451899958968e63151f301a707ad913', '戴岚', 137.58, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '76013571136', 'NQ5OStF9xM', 0, 0, 0, '2004-11-24 08:22:59', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('64b15c57ee1eece644a48dd34385de83', '于安琪', 101.48, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '2047073766', 'gnK6Yu2eBH', 0, 0, 0, '2001-06-18 07:51:37', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('6519a934d876e3dfd5d279acc06af43f', '周秀英', 284.48, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '16822461118', 'keKe1jEryP', 0, 0, 0, '2004-04-25 00:14:45', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('654f7756d11ea71f659beb3ac5ce0048', '于子异', 213.88, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '14658982191', 'vkFx5AbX1h', 0, 0, 0, '2008-04-17 18:13:28', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('657b70e7487a9cc82d0aeef7943921f6', '何致远', 275.72, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '2830010047', 'GpgTpIiQYr', 0, 0, 0, '2015-02-26 20:49:05', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('659a544575c200d3fc72dfc9ee7ddca1', '龙子异', 321.19, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '14388105144', 'iv7S5SOMZm', 0, 0, 0, '2015-11-29 21:16:28', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('6630d08de28811046f88eae268759b14', '韩晓明', 470.63, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '285008279', 'BDZTGdLDOT', 0, 0, 0, '2008-10-12 17:31:23', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('6678a30c238cafe9f7a36bb8f3cabfe7', '唐震南', 157.84, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '15377024379', '5am3UTxy6n', 0, 0, 0, '2006-01-05 10:38:01', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('66fb6c5b8f5637955f0e2db463b19854', '陶嘉伦', 137.55, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '18065349100', 'JLtY0RQTfQ', 0, 0, 0, '2004-04-08 14:57:35', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('679ffee4a351284f23eebd3d117fcd4a', '熊璐', 212.13, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '217706649', 'cuij5qL6lA', 0, 0, 0, '2006-08-29 20:28:49', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('67f2ce4e26925de10c832f1a44bad564', '吕宇宁', 451.69, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '75506387389', '7RYAqKeB3j', 0, 0, 0, '2008-03-06 18:41:44', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('685b89a131cdb1962c147b1a23cbedd6', '郝震南', 428.03, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '14737238245', 'qqyKrw2TQq', 0, 0, 0, '2016-01-01 09:02:49', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('686598f6bc061f0ea50c8c374639c1e9', '侯子异', 302.15, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '285311951', 'HTFvKVv7DA', 0, 0, 0, '2019-06-08 15:48:49', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('6874c027e9846cd56355a71e42ecf571', '袁璐', 388.40, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '2806694179', '4TyYr3EDW5', 0, 0, 0, '2024-09-14 05:35:02', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('687ee890a6732ff5755607bf3d2d2d0d', '陶睿', 202.86, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '2117133898', 'iKIre1l5jh', 0, 0, 0, '2003-10-30 15:54:46', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('68877cfe3c4bb2def2ee3f7dfb7091f1', '谢震南', 237.21, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '19418493054', 'AMv4ggNvNr', 0, 0, 0, '2013-07-14 16:16:01', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('68c872bc0f972ede88058ab2fbe19ae2', '韦宇宁', 461.22, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '284094292', 'HKZNMoWCIk', 0, 0, 0, '2009-12-22 18:20:47', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('68daffa17e36dd954c531e29fae4cdc5', '金安琪', 102.20, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '17765745438', 'qLZFDPGT5S', 0, 0, 0, '2004-07-10 13:48:56', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('698970c282604bfc811c507ea72c1ea8', '冯睿', 277.61, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '2064656854', 'zyQCgPmiMg', 0, 0, 0, '2003-02-06 14:30:57', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('69d9d03ef5c4618613804974da3b0995', '姚晓明', 488.66, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '2155678789', 'GXUVThSBp0', 0, 0, 0, '2024-02-17 02:32:42', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('6adf4d0b42cf1276bff17370b15c3e90', '杜云熙', 466.20, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '103002243', 'zk4HGgMLew', 0, 0, 0, '2010-06-26 23:49:12', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('6b79dad69491502e52687b9d0efffeac', '贺宇宁', 139.27, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '16271382401', '6zcMsSyn1O', 0, 0, 0, '2019-07-24 17:42:56', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('6b7b9bae30a72440ade4d70b3cc2361b', '郑子异', 486.44, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '7694833518', 'ZDBJ6NAAOT', 0, 0, 0, '2000-03-03 08:12:48', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('6b7c2b193b30e39463315417030a699a', '侯岚', 352.89, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '75505049060', 'pHDygCDmHi', 0, 0, 0, '2001-05-17 08:56:29', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('6ba92894-d3cb-45dd-8ce5-e918773aed96', '斋安琪', 134.00, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '13917729840', NULL, 0, 0, 0, '2022-01-22 15:49:22', '2025-01-24 17:30:48');
INSERT INTO `professor` VALUES ('6bb8fc76793999c2262865b32abf6f2c', '任安琪', 498.38, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '18597613615', 'EZRBMpe9gX', 0, 0, 0, '2004-05-09 12:13:55', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('6c4f946598b8695e18db31a6eb00cfcb', '袁晓明', 404.38, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '13955307228', 'c4kAyct3EO', 0, 0, 0, '2007-06-30 20:52:32', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('6c78d4021edc5310ca322a3ff5ea5cc9', '余震南', 213.55, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '18798646673', '8tYPV9dh7L', 0, 0, 0, '2012-06-06 15:43:40', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('6c89603df930598c7fe316ca95491d3a', '黄詩涵', 111.67, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '15598350016', 'RjxleY9GGs', 0, 0, 0, '2023-05-25 06:45:30', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('6cdfa2e1ecf150d282feac017ae5de22', '林宇宁', 140.64, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '75552402367', '7FUnz1QmHr', 0, 0, 0, '2024-01-19 04:06:50', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('6d39878474efa1814b1d11102b56f4be', '石杰宏', 187.72, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '7694080249', 'pzYu8KuzOE', 0, 0, 0, '2021-09-22 10:24:07', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('6d401f4dcb9dd424307751040833fa9c', '杜子异', 157.89, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '2108396487', '80x6RiOEEe', 0, 0, 0, '2004-08-18 15:34:21', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('6d97400e01b254d4b2316274b1d1dc9e', '汪致远', 385.15, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '17138274055', 'KRrZhuU7lW', 0, 0, 0, '2004-05-29 04:21:21', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('6da0188f25416a034d57ec1586352eb9', '谢岚', 188.72, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '16834634744', '8sFYE3UIab', 0, 0, 0, '2023-09-18 20:29:52', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('6dae3a93884b534d55c4e49791defc3f', '孔詩涵', 352.64, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '75571395221', 'DpPgCF0o5x', 0, 0, 0, '2016-05-02 00:02:30', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('6e04bcc18e41c2373f8008e3c2b53116', '黄子异', 458.96, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '13208715531', '5tdG3x8i73', 0, 0, 0, '2007-10-18 05:28:03', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('6e483953a09a14ee4dd7236b17b62553', '邵宇宁', 238.74, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '7557591991', 'pQVcKpEKgZ', 0, 0, 0, '2013-12-28 21:14:44', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('6e6a963522e49c3074873706f4b24cb5', '王云熙', 436.97, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '76984526435', 'SaVOCLTjc2', 0, 0, 0, '2002-03-13 19:18:53', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('6ee603c3a816c3554675201670b89739', '龙子异', 357.73, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '17448845857', 'oRuX6POGhi', 0, 0, 0, '2014-05-26 09:34:13', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('6f14a34586b1e04aae9e9b9d16ae5b12', '贾嘉伦', 326.09, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '16183245397', 'n9kVaXEeSz', 0, 0, 0, '2017-03-30 00:44:34', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('6f209ce1a6172d8b7a2258e32eb4fdc7', '尹子异', 156.84, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '2145373614', 'O7fQ51cvua', 0, 0, 0, '2003-07-12 02:02:09', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('6fe6334a8ef7e034e5e5465b50a3e9a9', '杨睿', 236.52, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '17004337976', '5KLCp5OdRG', 0, 0, 0, '2015-06-05 22:21:44', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('704f0dcf150b2645c0ccbf5a07b4c1f2', '贺璐', 439.95, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '7608901298', 'zvPscJA7a0', 0, 0, 0, '2017-07-20 11:16:23', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('7055e947ec9d58c6527eaa851df603a6', '武睿', 437.26, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '1039546710', 'Irm3W6Hvyz', 0, 0, 0, '2015-04-15 11:32:25', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('706ff5a140983c5b5ff2d9034b8759ca', '胡秀英', 287.01, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '2838983035', 'm3lHLfYVvL', 0, 0, 0, '2005-09-03 22:12:50', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('71105020cdbc9c5e915f3915b19018a1', '钱安琪', 414.20, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '2009228167', 'wGx7sS8SoT', 0, 0, 0, '2000-04-27 03:18:03', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('7213e0319370436d81f7c90660ab2a4f', '曾睿', 463.31, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '16822864822', 'z4L5JC3QvE', 0, 0, 0, '2024-10-17 00:49:37', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('72a495379c715491a217c44835868f36', '邓云熙', 372.65, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '2028632800', 'k2ZENi51Yw', 0, 0, 0, '2018-03-13 19:05:36', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('72f61a87280f9a42d4eb80e0caacc77d', '常安琪', 486.26, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '17754232749', '0ljiEOdvwD', 0, 0, 0, '2005-07-23 02:08:40', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('732073d13bc4dcdc5eae19aa792cb566', '秦子异', 460.69, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '16092804878', 'lTJQuUfQR0', 0, 0, 0, '2019-05-11 05:11:10', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('735b3ad4395d88be514227cdde9223cd', '范震南', 220.36, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '76990263563', 'kYO05oTdSd', 0, 0, 0, '2005-02-17 06:36:10', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('736e784fe0bb67d94c9a04012a20c14e', '郝子异', 373.38, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '2077396197', 'sZmqs231s4', 0, 0, 0, '2024-08-10 06:07:07', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('73ded1283ffff4f498b231c7710e9142', '叶璐', 335.14, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '16580245204', 'vJlZgPbsMU', 0, 0, 0, '2015-12-21 02:44:59', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('73f1815e041533453a3dd5f62a544e41', '阎杰宏', 429.52, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '75558547082', 'N7ELaZ7amK', 0, 0, 0, '2016-05-20 02:39:14', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('73fc6b98193e6e1efae794085ea90e24', '邹詩涵', 267.26, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '7603387307', 'PVJll1Clcf', 0, 0, 0, '2023-04-30 15:43:17', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('743064974015bfdaa1cc96eda4749329', '冯安琪', 338.34, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '16144680466', 'Zfz2EBECbp', 0, 0, 0, '2017-07-06 10:34:46', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('743797107ce877c28f00b8e54a1a9ca4', '曾云熙', 489.52, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '76003399634', 'oO1qhMK1Xs', 0, 0, 0, '2015-02-10 09:34:33', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('7464a499c80e598a0e6d968d6b3951aa', '沈震南', 373.44, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '2834788599', 'SZXvfxizuN', 0, 0, 0, '2013-02-11 02:19:40', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('7476a234cec9d14578ee13b47d49b6d6', '杜子异', 280.30, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '7602923697', '0EFIvA2hDI', 0, 0, 0, '2015-09-29 22:29:35', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('74ab849fe8b1b60c524915235124bfe7', '尹睿', 348.96, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '2170314288', 'RGk3ZSuRsh', 0, 0, 0, '2002-04-21 22:16:58', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('74ed9f6531fdd324b4a0a99c3b644a1e', '钱嘉伦', 199.49, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '16400838345', 'uo8pBa9Gpo', 0, 0, 0, '2017-08-28 17:16:07', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('74fde1ccfc76df5b7fa6f76e279ba380', '程云熙', 351.52, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '13714165274', 'f8dNYdjDjh', 0, 0, 0, '2014-08-12 03:22:16', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('751e025ba4034f110b7c228106bc743f', '阎璐', 351.58, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '17700434508', '560hd3D9LL', 0, 0, 0, '2010-01-08 10:28:57', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('7593ed2ff204454a33e0dba97f64142e', '于晓明', 260.28, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '17930359865', 'CADQvMwDx4', 0, 0, 0, '2020-08-06 14:26:50', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('75e3e6badf74ddbc7b48ca220e26a887', '高安琪', 232.82, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '17022391754', 'QcLNOgVv4k', 0, 0, 0, '2000-10-01 01:13:47', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('763816e646f834dad486b1a1a3b01e6f', '石岚', 451.12, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '17726371524', 'zPVlYddyF1', 0, 0, 0, '2023-06-27 16:40:51', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('76cf5692d05ad6d050c82402e4920536', '苏致远', 483.69, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '102507328', 'RfwUBy7hZF', 0, 0, 0, '2015-08-18 20:53:44', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('76d160cebc2e53bf08e649054a6e27dd', '江璐', 219.95, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '17419663815', 'yQDPUI0mZd', 0, 0, 0, '2003-10-02 19:23:42', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('77c6f325a60dd3fc74cd226f832cd939', '钱晓明', 366.32, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '18745427103', 'swbXdEIvxO', 0, 0, 0, '2019-05-16 04:30:27', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('780bbb2fd46d04e2727ca2b135ce4328', '唐璐', 357.21, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '7556412503', 'TxaYrbbmXg', 0, 0, 0, '2007-09-21 19:13:19', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('7819dfcaef1a4802e8a5b0cdad4b28bc', '阎秀英', 376.65, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '17416251179', 'eYlMDqjeNj', 0, 0, 0, '2007-06-16 21:17:49', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('783b24152515c3dc43dd813d623ede99', '周秀英', 444.95, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '76041715239', 'lysxqyNWOl', 0, 0, 0, '2021-07-25 00:43:44', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('788df43574cd19d682d58cff94d9a7ff', '韦子韬', 318.37, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '1098227984', 'M7EQqVxF8p', 0, 0, 0, '2014-05-01 22:17:32', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('78abf7a8140d1a2d494973f9591ea122', '熊云熙', 418.27, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '7691283929', 'nav0aBapZ2', 0, 0, 0, '2022-08-25 08:23:59', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('794e14ef2cd50d0110d7925f82e9532b', '田云熙', 479.49, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '76938290566', 'ppdKOGEPCF', 0, 0, 0, '2013-09-30 16:46:31', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('795e7bd1471e02e4659d8297db1a49a3', '余宇宁', 111.31, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '7698554117', 'WiOCBUvIzi', 0, 0, 0, '2009-08-12 11:29:56', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('797e5cd6033309c693b7b1f018a5c198', '江睿', 304.63, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '15066835977', '5JdXk8IOo8', 0, 0, 0, '2020-01-19 21:27:50', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('7a9bbe8f322eaeaee15b7519a0549a10', '黄安琪', 285.58, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '17002817182', '6woGWB9Zpx', 0, 0, 0, '2012-06-18 12:19:16', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('7abf77c85ceeb483935651ea8731aa50', '马云熙', 353.90, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '7606736567', 'nJ4WbgbDOS', 0, 0, 0, '2022-09-02 12:18:46', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('7af37fe1c0ffd883fd9fa4032bf8207a', '崔嘉伦', 408.76, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '13312648726', 'tZ6nmb0JFw', 0, 0, 0, '2008-10-15 17:03:27', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('7b52e42cfa68049884427a21e4955bef', '江岚', 132.34, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '7602912510', 'yWHRuFD6lj', 0, 0, 0, '2014-05-30 20:26:55', '2025-02-17 11:07:22');
INSERT INTO `professor` VALUES ('7c230bdd829b3a6b39b352c3a4f03bff', '薛詩涵', 300.40, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '18927164528', '9mtMTKkb0b', 0, 0, 0, '2005-11-23 06:46:45', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('7c350ebc191a136bd824adf80d12a74c', '何嘉伦', 439.12, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '2179071033', 'FNpB8qs00Z', 0, 0, 0, '2003-04-12 04:30:21', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('7c45c265f0f350636a12bc1aaaf61ca8', '傅杰宏', 454.72, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '18014141081', 'NO7uWXq60K', 0, 0, 0, '2019-03-21 00:24:07', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('7ca63dc782ba40973c655a3f595bef68', '黄嘉伦', 452.89, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '16473726663', 'nCBgA8D8pL', 0, 0, 0, '2024-12-15 06:45:45', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('7ca67e35e16af49c98450a7d7fd1b09a', '苏嘉伦', 249.73, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '13668949401', 'jB5tWg4Frc', 0, 0, 0, '2009-12-25 15:56:29', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('7dab8d9107a623e7fa0b0292798c04cf', '汤云熙', 195.22, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '7552389843', 'dsxaylA0m7', 0, 0, 0, '2009-09-22 20:13:36', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('7db3a339bf266b89bdb9a1a415e5d427', '韦嘉伦', 249.50, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '200286154', 'qsC3F1lYJn', 0, 0, 0, '2001-01-31 05:22:35', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('7e3299922fb628b0a08e2e09d3632f7d', '范嘉伦', 248.86, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '2860748681', 'yAcU8Na0Sm', 0, 0, 0, '2023-01-01 01:28:28', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('7e38226027a7f686fd705dbc805af87f', '黎杰宏', 147.38, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '2832035521', 'Uhmnq8U26a', 0, 0, 0, '2022-10-07 01:56:54', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('7e3d23203ebbbe5e8a88e15a2fc9e02d', '郝宇宁', 413.47, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '76915326380', 'ZlvWkmop4W', 0, 0, 0, '2019-02-22 05:28:16', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('7e41d711702ddfcb88a717c9be29371a', '陈杰宏', 195.79, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '76956613775', 'KC4lU2jYOq', 0, 0, 0, '2020-07-25 21:59:13', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('7e6ddd7e7d9ca580fd588112d60b51ee', '贾晓明', 316.06, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '2099512529', 'qBFq9wCM0G', 0, 0, 0, '2008-01-15 19:36:08', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('7e92970ef80a06781f6bd19d944648dd', '蔡嘉伦', 481.37, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '76018543748', '2z4NpyK7bv', 0, 0, 0, '2006-07-29 22:10:40', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('7eb5dc027af219a62fb64db3c56cc3bd', '丁晓明', 353.70, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '280821538', 'cNCimOkvoX', 0, 0, 0, '2014-12-02 18:19:20', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('7ebc86bf7ea8f72f1f3e995407a7108c', '张晓明', 320.26, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '13477082855', 'esLgXXgqYi', 0, 0, 0, '2019-08-30 00:15:50', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('7edd312fe4218b7a3a0c4456ae81368a', '汤宇宁', 205.74, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '14553728218', '2p8kz2T5lC', 0, 0, 0, '2015-02-24 00:35:26', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('7eeefe30c49d6f6751c331533065eee4', '夏璐', 106.77, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '18969002593', 'ROtovAc08N', 0, 0, 0, '2004-12-29 21:19:28', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('7f390807963fa82fc01de210943d0a2e', '郝震南', 335.33, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '13910090245', 'r7tfNrts3b', 0, 0, 0, '2016-02-07 18:08:41', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('7f94962b9770682d2b876b0f2095a1f8', '吴云熙', 301.56, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '76998132376', 'Gsatt2RBcR', 0, 0, 0, '2007-03-27 14:26:01', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('7fbd3cc06ce9a27f0dedb3a855f54b60', '姚云熙', 198.95, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '206542358', 'azDmkINUBc', 0, 0, 0, '2003-07-02 22:42:03', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('8074cea459d91b090c2e370e4b9bed59', '田秀英', 342.62, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '13791036423', 'Km58SWmCpJ', 0, 0, 0, '2001-08-29 21:23:30', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('80f8ad919331c9c272f4aab7d9cac745', '郝致远', 321.56, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '280872272', 'FikPQsFZCC', 0, 0, 0, '2003-11-07 20:49:53', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('810af7943eaadf842e91c864bef06c2c', '罗睿', 230.33, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '19408670155', 'Vnvhqx9HEa', 0, 0, 0, '2013-05-04 15:10:30', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('81845129c7e2c51b5e005e5112c29eed', '余安琪', 332.41, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '2803671830', 'eiCynMuM2g', 0, 0, 0, '2010-07-12 13:38:55', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('8190d928da01d6dd1063a77511914d17', '戴子异', 454.85, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '14547255274', 'ZeDpc25sAw', 0, 0, 0, '2023-04-15 20:23:29', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('81ebab03f1fcf6198648e12eb7ea68f7', '贾子韬', 130.01, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '13571053364', '5ihCCbAOch', 0, 0, 0, '2003-08-12 23:17:06', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('8208186dcd3cab01cdcaf5cd6348f7ac', '韩宇宁', 473.42, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '202651217', 'sxv3XPJ2pl', 0, 0, 0, '2002-03-13 12:05:48', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('8240b3fe98088ef5b1b303ffdf12d0cb', '蔡震南', 174.25, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '15203963852', 'BsDnsSPvkJ', 0, 0, 0, '2001-05-19 21:42:16', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('826176c78f244e03c7156efd989f8e72', '方晓明', 271.50, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '75542885624', '7DyGDV6Ws0', 0, 0, 0, '2005-12-21 00:15:14', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('826eedfb6b20d6eacf8cec737c5355e9', '薛秀英', 277.89, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '7690309892', 'fZpi2HHhHS', 0, 0, 0, '2016-01-28 05:16:54', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('829a30a1ba07d8e983975937b8af3f13', '杨詩涵', 426.80, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '14495106617', '8hLGWM0ryj', 0, 0, 0, '2004-06-01 15:36:57', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('829aceeadc68b5a85ceb938428f91502', '傅詩涵', 350.08, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '14263101373', '4kh4MnLM3W', 0, 0, 0, '2018-08-14 19:04:31', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('82a857d4544335341650ccd0e07c3a80', '秦宇宁', 128.57, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '14316883612', 'fLN0qmiQ0m', 0, 0, 0, '2021-11-22 21:01:27', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('82fc3d41d25bc7f3ef857bca490d1df9', '戴璐', 237.48, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '7556086686', 'Z5dpRM7K61', 0, 0, 0, '2015-10-12 14:02:27', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('8332bc2f6940c88cf53a4bfa54099a8f', '雷震南', 386.42, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '7554510498', 'LJ41HQ5yJr', 0, 0, 0, '2009-03-12 17:39:27', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('834d30c0164ef629daa063eaacccd97b', '许安琪', 440.86, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '13671546493', 'HAsvvPFJNM', 0, 0, 0, '2021-05-30 00:33:21', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('8360ec78260328424f54b4d864cba835', '王岚', 266.17, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '75526705216', '5WK0dSb0dP', 0, 0, 0, '2016-03-23 14:37:59', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('8395fde799665b9c4338ce6d2c198d3b', '傅睿', 396.58, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '76036257260', 'rpWLLp2UW3', 0, 0, 0, '2004-06-27 12:06:16', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('83a913ed9f8984c615d7880b0ff62047', '顾詩涵', 219.53, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '2875132894', 'JSv3D2ASfB', 0, 0, 0, '2002-04-18 11:16:25', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('83f6c18f2769cf646d1c22e3636f33ca', '郑云熙', 443.70, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '283693914', 'dRRGFVbK7V', 0, 0, 0, '2017-01-24 19:42:26', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('841da045cde45d6e5eca14b9b367b304', '夏岚', 424.35, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '2826990866', 'H6TCBzUUpU', 0, 0, 0, '2006-10-02 00:45:58', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('8421db894d7e146f4e63296117aa8e08', '赵詩涵', 171.70, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '17654059821', '6x7QN2f2XP', 0, 0, 0, '2019-04-07 04:00:56', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('854273a7a753d45c1d4b9d27111ec994', '钱岚', 389.76, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '2012870079', 'JeSrTId0Bq', 0, 0, 0, '2007-03-28 22:30:48', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('854a88800dcf515efd5a0d7a9172aa54', '谢子韬', 156.59, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '7691293250', 'CeigPrzznp', 0, 0, 0, '2001-10-05 09:29:18', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('859726341829164a596810e0b8e9e3bf', '丁安琪', 228.74, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '2150869023', 'NKztBmcS5j', 0, 0, 0, '2019-01-15 05:21:53', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('85d8f7ed215740c01de025e5eddd86ec', '王岚', 481.61, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '15691239557', 'vP6rvYgHqC', 0, 0, 0, '2014-03-25 09:27:13', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('86090c92f72abfda93a668d1711b4e7f', '孟晓明', 459.91, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '18352792587', 'Ecr4KDVClU', 0, 0, 0, '2000-06-25 13:14:39', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('868680510cd50167809e51c0aadc5ff7', '段睿', 137.56, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '13832262810', '2pnEP2BjNu', 0, 0, 0, '2012-07-30 12:55:50', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('870e696a3df89c0e5ef36c7380680604', '潘詩涵', 443.12, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '2181758304', 'HN4s7NElff', 0, 0, 0, '2011-07-27 12:34:12', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('871182fe07c7e09492d2e77e98852a37', '刘璐', 426.86, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '17651859886', 'VAxz5SuKTm', 0, 0, 0, '2012-11-23 21:20:09', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('8756e5f0a243b3e38b56d52134bc3402', '熊云熙', 115.04, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '13048664484', '3NoGRwCrlv', 0, 0, 0, '2015-02-06 22:30:06', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('875c41ad4b675eb83fb765ae86ccdab8', '孙岚', 184.73, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '17241861012', 'eMVjZOlWE9', 0, 0, 0, '2013-06-16 04:57:34', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('8789e9ba3cc6ae196c0bdcca7d1f46f3', '何睿', 288.89, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '109848262', 'pSp5h5hCcU', 0, 0, 0, '2019-05-28 15:57:51', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('87aa40424940bdba2f8fd5977ab79d78', '邹詩涵', 201.37, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '1036102059', 'ySDhW4Etpw', 0, 0, 0, '2001-10-06 23:40:52', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('87d97e35cb331a6292eff34ce8f57a0f', '孙詩涵', 416.83, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '17536133469', 'UfDp1M3dPU', 0, 0, 0, '2018-08-01 22:14:49', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('87daee26c02cad1f422c66f40bff04b5', '熊杰宏', 213.61, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '17343754646', 'cLFsRklgOk', 0, 0, 0, '2018-12-11 23:10:01', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('87e6648e604c7a195c0ac7e765ce854e', '石璐', 287.14, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '76997511700', '8D6FqIUNQB', 0, 0, 0, '2017-04-13 14:05:49', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('87e8dd5b7d97adc9e296934b19cde3d1', '夏晓明', 172.96, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '2029873380', 'HOnUEQfuVn', 0, 0, 0, '2004-01-26 18:35:54', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('880179baa280ee94cbbf74d93ebf77f0', '谭云熙', 236.08, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '13792261829', 'TyhePxnKBz', 0, 0, 0, '2002-10-14 01:37:23', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('88042d5446bf38e16acb6b34cff0ba55', '钱嘉伦', 170.28, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '19920256128', '9wgNpIaPoQ', 0, 0, 0, '2008-01-05 07:40:08', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('881e371181ae99c005a89854e8e212fe', '马秀英', 320.54, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '7691348947', 'chAOf0zVcX', 0, 0, 0, '2008-07-20 04:54:18', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('886b96cf99530d3058bcbfbb0197f2cf', '杜宇宁', 421.24, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '19228334231', 'g1yfrQjzY7', 0, 0, 0, '2017-03-27 02:33:59', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('888081d1c5c9d6f840a675e2a2b865ac', '周子异', 310.35, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '7603887799', 'PrZLLc3bUH', 0, 0, 0, '2002-06-28 01:59:43', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('897323b56865d57b618a5ee7c44bf00f', '范震南', 362.60, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '14401320162', 'VcrP88JHb1', 0, 0, 0, '2023-04-29 08:14:38', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('89f10016d14b18307806bfe779f939f4', '孟杰宏', 145.82, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '19387077695', 'Jpcs2sph0l', 0, 0, 0, '2017-07-31 07:11:45', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('8aabfccd7161749f7fc08692ad81df92', '郑秀英', 459.60, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '7694950717', 'eX63wsAzs6', 0, 0, 0, '2008-11-18 21:44:33', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('8b34de7cb05f28da0997b198c914370f', '石子韬', 382.68, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '210622946', 'dmGtKq5FW0', 0, 0, 0, '2017-05-08 17:59:36', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('8b39066431d56b090a4effa2b574a064', '何杰宏', 347.14, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '7691547365', 'X032AB2Vqh', 0, 0, 0, '2005-02-03 22:36:01', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('8b99960918a6dd25002df7ada928a233', '崔宇宁', 264.40, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '7603295945', 'vK7SQvuz4Z', 0, 0, 0, '2013-01-02 08:40:20', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('8bb8a34c56a022575a8c0d5ddf5edb0e', '尹子异', 361.51, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '15195457057', 'B9QnaXqZ6c', 0, 0, 0, '2008-06-27 05:15:40', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('8bbee3819166e70f9517021b9e8f61df', '孟岚', 320.03, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '19898792683', 'MIGTIb21CZ', 0, 0, 0, '2005-12-14 08:45:22', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('8bf511f9-f79c-4b5e-bd69-9061867a5439', '童静', 34.00, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '15243936890', NULL, 0, 0, 0, '2022-01-22 15:49:22', '2025-01-24 17:30:48');
INSERT INTO `professor` VALUES ('8c25ba54b4685b27e9a81107b27addb7', '孔安琪', 366.26, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '15595703911', 'H5BA6VfCcR', 0, 0, 0, '2016-05-27 20:05:30', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('8c86382330db7eedac86db473e26241c', '崔睿', 150.00, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '15876518779', 'T0vmwcIPaT', 0, 0, 0, '2015-11-23 17:02:39', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('8cb317fe3bee0e7b2b7b5ff320ee1c3f', '萧岚', 227.01, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '16559326436', 'YWJ5XYUd3F', 0, 0, 0, '2021-08-25 17:39:04', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('8d0a33346c0b76e105b1d7fe819e5bd3', '蔡致远', 249.68, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '19733485027', '76hrxsc2d7', 0, 0, 0, '2024-06-14 04:45:28', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('8d261dd4c6a25d29328197cfd2baafa1', '秦嘉伦', 496.60, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '16642834793', 'tht5CEQd4s', 0, 0, 0, '2012-07-16 15:50:58', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('8d5fcc72b80cc999a56507d02fee25a4', '李安琪', 278.92, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '19070579328', 'KL1we3ofjk', 0, 0, 0, '2015-05-14 15:31:25', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('8dba8560f19124bffa658960dfa0de9c', '赵秀英', 313.66, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '7555161901', 'HVyHLbvFsI', 0, 0, 0, '2022-04-03 20:49:30', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('8dde337ec4257edb43a52ef1b35edf0d', '邓宇宁', 375.99, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '13386794811', '0KSA4XNKyQ', 0, 0, 0, '2015-03-28 22:03:59', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('8def8ad75aae37f7a7ed49f8f82fc68d', '朱安琪', 219.65, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '13655066388', 'DE8GnDU6Q6', 0, 0, 0, '2020-09-24 22:38:59', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('8df0c33658a005de0df9e9fa963b663d', '丁秀英', 407.11, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '16451752430', 'Eh7RvKWCGl', 0, 0, 0, '2003-07-25 13:01:27', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('8e01408c7e74474c51e319ef7d2b6ecb', '严安琪', 159.37, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '75598062196', 'T1w86p4O3Z', 0, 0, 0, '2022-03-26 02:25:05', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('8e309c233482f6a49832fc5d4abb952f', '于震南', 260.53, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '7551153346', 'iBYnrde7nl', 0, 0, 0, '2005-07-29 22:55:17', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('8e610b85119c9b0a46fb4b7c21a1bc5d', '毛岚', 386.54, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '76071957779', '6T3bq2xh1h', 0, 0, 0, '2023-03-06 14:05:03', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('8e8f1c183bc64e943833cd6e855cf69e', '杜璐', 119.47, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '7556497632', 'sfjtjyzzLD', 0, 0, 0, '2007-05-30 12:21:45', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('8ed59563d32bc05c204b340f63413e8a', '武震南', 489.31, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '19453724567', 'SEaikT7vBa', 0, 0, 0, '2012-09-06 11:41:50', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('903450c1ef2d9157399052b6d15209bf', '贾杰宏', 288.71, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '76926357273', 'pcfRBdd2kn', 0, 0, 0, '2002-08-18 17:37:47', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('906775a3b737a7a3a60a28e90ff329aa', '龚璐', 292.03, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '76065716199', 'HsmA6HV1C4', 0, 0, 0, '2011-12-27 19:27:59', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('90d8a34d5ee041d699964f66048140a9', '曾璐', 130.39, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '76080277877', 'P1AlAh2gtO', 0, 0, 0, '2016-03-26 16:33:04', '2025-02-17 11:07:23');
INSERT INTO `professor` VALUES ('90e445620955d752185f7118a65c0b69', '彭宇宁', 195.74, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '19575581754', 'SNqFdYpus5', 0, 0, 0, '2015-09-12 21:48:20', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('910de0f318cef7dbf9c2c23df00013c2', '侯子异', 429.68, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '2810452323', 'Vj3VZ5MLWa', 0, 0, 0, '2019-07-09 00:19:25', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('91637cc713bd79206414c67971ea81ee', '曾杰宏', 316.86, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '7558692561', 'uXfFODyqmJ', 0, 0, 0, '2023-08-11 17:28:15', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('918c35b037e3f34781abe484e04346b7', '雷宇宁', 114.65, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '19575746414', 'BmlL0uA90y', 0, 0, 0, '2003-08-19 15:02:31', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('918fba1f3e64fc37026e5564c82c7515', '梁杰宏', 397.30, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '16965008663', 'dLsNd8qTeJ', 0, 0, 0, '2001-09-29 07:45:20', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('91a5777d2099e9aaa6bb01c42064084f', '崔璐', 105.41, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '76077229106', 'wFg45rjPLe', 0, 0, 0, '2007-10-15 04:51:37', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('91b86219669bbdb48e3cb8f85bc25867', '傅秀英', 219.48, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '76968426251', 'CqmO25Ndp1', 0, 0, 0, '2005-06-03 14:52:30', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('921f8de0fdaf6a79748304c51e374ff7', '龙致远', 165.10, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '75574770613', 'r76JY9yfnX', 0, 0, 0, '2022-10-31 14:49:38', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('9236375cea2f786894da61d26e01fd3b', '潘云熙', 225.31, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '16695255221', 'VNNl9BReWd', 0, 0, 0, '2007-11-22 13:26:50', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('9248c98b647ed2085f965f82ddfd9d46', '熊秀英', 194.86, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '7601201139', '8KyAFHRd8q', 0, 0, 0, '2013-11-14 10:14:35', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('92fac02352c4bfbbda81d8a3980c61be', '邹璐', 152.87, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '13667826627', '3KK3s2DLPz', 0, 0, 0, '2018-07-18 01:03:59', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('9375b7026bb54fb2fc82067588809916', '姚震南', 440.41, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '16095225718', 'CDRsF5aCaj', 0, 0, 0, '2021-03-20 07:19:23', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('9386b1c8f2e208e4b41cf7a265e46350', '陆秀英', 213.41, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '17701914114', 'VOMSykEJf6', 0, 0, 0, '2017-09-18 14:06:45', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('943fd9e977cfdd0594b725e3412f3dc1', '武睿', 414.64, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '15225987006', 'Z1vzcKUDbR', 0, 0, 0, '2018-10-02 15:05:36', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('947f7b5a3b2df4d904198f4a849e46b1', '谢宇宁', 294.16, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '7552165411', 'oi6B0Fz6uC', 0, 0, 0, '2017-06-26 12:53:05', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('95540cd5febc966f180b0a8d4c18204c', '杜晓明', 110.38, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '2048655080', '4rPHkq0h2L', 0, 0, 0, '2019-10-27 17:18:33', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('958b0c648adc3b7e88a3c6d09b788d5f', '李詩涵', 377.30, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '13538398957', 'wSRmoKDd78', 0, 0, 0, '2002-09-26 09:29:12', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('959d152789d72f23e00e5a8e23f62951', '金璐', 494.90, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '7558665924', 'KjQns1lxtJ', 0, 0, 0, '2024-01-12 12:38:49', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('9613af15873fc8370ad3cc5fcb011c79', '许子韬', 105.00, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '76091493818', 'UiUT2PFEms', 0, 0, 0, '2006-03-25 11:19:53', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('96ba2a99bd11bf844defeca3592ce0e8', '丁子异', 466.38, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '16468316946', 'IoYoLlaQMh', 0, 0, 0, '2008-04-13 02:53:34', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('96c5e29a53389c59279322663e6af81a', '吕璐', 333.19, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '15599768219', 'd5m4d2SEjo', 0, 0, 0, '2021-03-01 22:08:43', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('96e5cd3f5b5398134d9a4db612b2dcd1', '何杰宏', 471.96, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '2863447179', 'bmpMDfXc3q', 0, 0, 0, '2016-08-11 23:48:50', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('96e900d44fc4315db19ceded575ed808', '向云熙', 152.98, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '2145604782', 'Tgym7JyANl', 0, 0, 0, '2010-05-07 22:02:15', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('96f7b7bbe146a61fc8529fc2d2a1e10f', '韦云熙', 151.65, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '13291397121', 'ik9dfpo1Fl', 0, 0, 0, '2017-06-10 12:13:11', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('97d8b0e73ebdbe858a8fa7cf884ef7fd', '龙云熙', 464.03, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '15727048186', 'kEASWtrKYh', 0, 0, 0, '2010-10-06 23:14:20', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('98550d031d32cc5539a4ca7d5f6bc351', '郑安琪', 212.22, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '18487819220', 'sWYSR3IvxI', 0, 0, 0, '2005-11-30 12:48:47', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('98c6613e8119889d28df37cea56b83fe', '刘嘉伦', 353.96, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '218654816', 'QC7FjMCC5F', 0, 0, 0, '2001-08-26 08:14:32', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('994fc485156368427691e08796dc190b', '彭嘉伦', 184.03, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '7600797197', 'vuh7r0Pgot', 0, 0, 0, '2004-06-17 11:44:37', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('995595a1608d5448a64e6cb071666661', '戴詩涵', 153.30, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '17497822470', '72g1fTTZNL', 0, 0, 0, '2023-11-24 16:48:24', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('996aa75060c7a5522d783c3d855a5487', '赵岚', 317.71, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '75500874964', '1abKB998NI', 0, 0, 0, '2000-04-21 11:33:23', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('9994f1c2327a98b34cb437bc9a1ad778', '罗子韬', 396.48, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '16952019545', '2CHIbmcOq6', 0, 0, 0, '2016-11-23 23:12:53', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('99cd2c459c4e9c9e359c287608ce8f68', '杜秀英', 264.51, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '19608350963', 'rBb9CegD5r', 0, 0, 0, '2022-01-26 02:16:13', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('99d8e72d256517794453cdf9abbe0147', '邱宇宁', 276.38, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '76933359557', '29pv8woLsy', 0, 0, 0, '2024-08-31 13:35:31', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('99dfbfd3837f8bc955114845fb457a64', '张睿', 479.34, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '17567080194', 'M6Nl7IPbEc', 0, 0, 0, '2003-01-06 12:14:42', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('99fa08594bf9e30768d3f71488abb261', '钱詩涵', 287.13, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '284949924', 'ef5qAi6L1m', 0, 0, 0, '2017-12-05 00:10:23', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('9a3aa56cc34c0beeee9a178421e07e7f', '丁震南', 249.09, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '7553070330', 'tuWOl5ObG4', 0, 0, 0, '2014-08-06 15:03:41', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('9a4781107ebba0e4c4fb37013ffd0a88', '邓子异', 272.38, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '75527405779', 'ctdZY8D6TC', 0, 0, 0, '2007-03-26 22:14:29', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('9a79cdd497e1e2474e40c1af5b61a2b6', '蔡晓明', 205.66, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '15542261926', '8ZUffI9I2F', 0, 0, 0, '2011-05-28 01:05:56', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('9ab73699cf39c296054112a32f7da8a8', '徐嘉伦', 117.51, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '17447924251', 'maewCSafPO', 0, 0, 0, '2000-07-20 17:43:56', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('9aeae6f3792c372dbd25764399bb30f9', '邓震南', 290.87, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '7554636564', 'NEXXP9rjt5', 0, 0, 0, '2024-10-04 13:16:56', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('9b085f463dfa927b1400be500f79163c', '武震南', 425.60, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '18211188869', 'wFEFoYt4It', 0, 0, 0, '2000-12-11 05:40:52', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('9b6b369678bf91eda27081729a90f30c', '汤嘉伦', 478.88, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '19705300049', 'TLwGp1AYFa', 0, 0, 0, '2008-12-17 14:33:15', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('9b707ccf9b429e965d4465bae6289eae', '胡秀英', 112.09, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '7558188157', 'vmH1AjlvR1', 0, 0, 0, '2003-03-07 19:47:24', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('9b9976daa32e87c00753e37b186fc1e3', '胡致远', 129.61, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '19795252067', 'oQhg1Tbjgf', 0, 0, 0, '2021-12-14 23:55:37', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('9c64dbf2d41bccd409aa45a8dfe1fb38', '李璐', 207.45, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '107582170', 'AajKOdKJD5', 0, 0, 0, '2010-01-24 01:32:29', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('9cd26586d4e1508de4dd6aaa335e8975', '袁云熙', 326.20, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '219653289', 'kIDXVe8Js2', 0, 0, 0, '2005-04-12 21:48:26', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('9cddf871b9eaaf083f1e4d05bfb2299e', '廖璐', 125.54, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '14729497607', '5QBNs8eXJv', 0, 0, 0, '2014-08-14 23:31:47', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('9e150090e331ab48798196f7f3f42539', '丁秀英', 425.55, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '16401626855', '651WA19455', 0, 0, 0, '2001-03-25 23:15:48', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('9e36afbd0e291b374f97af8cd56fc62f', '毛子韬', 345.06, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '18227030691', 'OsN7YvbHnx', 0, 0, 0, '2002-10-19 18:30:22', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('9e498d3a64b2e03139da42afa7889277', '曹安琪', 276.86, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '17333264415', 'eYsUodsehz', 0, 0, 0, '2010-09-26 21:48:40', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('9e4c366f93a53f7d8020bcd4042d5eb7', '贺云熙', 270.92, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '15780413453', 'sjYPiZNBi5', 0, 0, 0, '2017-09-12 02:03:38', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('9ea48403a15d07cbfa0a11bf20243e7a', '顾杰宏', 367.16, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '14554803892', 'Op0Uz2Xa1R', 0, 0, 0, '2019-01-14 22:14:46', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('9f2b23b7370333a82cf38adab553aa34', '唐詩涵', 483.62, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '76950470010', 'YMq1ybKeLe', 0, 0, 0, '2004-02-12 03:43:22', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('9f3096aecf45e440f7c433c79508484f', '卢秀英', 193.94, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '288038012', 'ElWxAhGO1k', 0, 0, 0, '2019-09-13 08:34:35', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('9f40cdf4e1287f6483f92b1b62c9e0f5', '黄秀英', 278.40, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '16160755030', '48N71GwDex', 0, 0, 0, '2009-03-09 22:28:21', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('9f5e30589ef420cd4e4ecad6cc626a27', '江秀英', 170.08, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '7604073362', 'U4Ln4eGy64', 0, 0, 0, '2003-08-30 19:31:06', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('9fcdd9b1c5e6bed43573a81f25f6ea9f', '崔秀英', 266.94, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '7557650351', 'qtoz1cMR2Z', 0, 0, 0, '2003-04-10 21:08:16', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('a087cb326a898b4f1c6d8003e2915147', '陶秀英', 141.47, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '75553076777', 'LkiV6hLWBW', 0, 0, 0, '2017-05-26 11:44:16', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('a09af0e8ab12e1efbf9418254a575dfb', '潘致远', 250.41, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '7690536768', 'bot5S1G8LU', 0, 0, 0, '2022-08-10 20:22:39', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('a0b781522f9780c904b2eefaeeb5c20b', '姜詩涵', 159.33, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '18747732838', 'fnJVa5pjI1', 0, 0, 0, '2008-03-21 16:06:08', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('a0d73cd9863ea83edaba5aaf805cc625', '卢晓明', 471.63, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '280103017', 'a3verNYOXQ', 0, 0, 0, '2021-10-20 03:58:35', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('a0e6f6e029c84b4b5e7a7c1462661c98', '常安琪', 325.37, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '14252250681', 'VWxQ43fttD', 0, 0, 0, '2016-02-03 02:32:37', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('a12d27cf8c9fae3e98d3bc014920e51f', '程秀英', 195.15, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '17174985950', 'yqU1kWw6fn', 0, 0, 0, '2000-12-19 14:13:15', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('a16ab64978bceb3389d75cc91afd6082', '蔡嘉伦', 324.48, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '19710363506', '3RHspktSFC', 0, 0, 0, '2007-11-11 13:00:25', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('a181fdb28c564d44cd5dc0af187993f8', '阎安琪', 231.53, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '15730740164', 'tGZkb2aYOY', 0, 0, 0, '2003-01-13 10:13:07', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('a2398eae7909608fa12d8d18922c0c00', '严岚', 475.76, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '13633611797', 'fcUaBXzXb9', 0, 0, 0, '2020-11-24 15:02:02', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('a2a71fd314a7df8e16b6866af3690bdb', '金晓明', 147.30, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '219533171', 'vbsZvqjWc3', 0, 0, 0, '2023-11-22 06:04:56', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('a2e686b35c2bb16c29199fba41b243c9', '贾晓明', 291.81, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '1090027850', 'pJTmFqV3bb', 0, 0, 0, '2021-10-16 03:35:55', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('a32e5859889007aaaee44de4384c96f6', '毛震南', 243.12, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '19106722591', 'uSW5A469Db', 0, 0, 0, '2010-07-09 20:02:23', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('a39916f850b0fa039f51d692311945ec', '韩嘉伦', 361.21, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '17781364488', 'ed6X5asTUU', 0, 0, 0, '2006-03-22 18:41:43', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('a3acd61af25829b45454edde14c7c781', '崔睿', 254.29, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '15789451176', '1pNUC6OAZw', 0, 0, 0, '2009-05-15 14:48:25', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('a42f5ed67f93b0c8ba34b33b27a16b30', '任睿', 134.92, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '15023258252', 'uFlrb0lmpR', 0, 0, 0, '2018-09-27 10:27:41', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('a4696c273676c010534b56a1a736020b', '许安琪', 450.04, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '7552058521', 'DKdf2qxajU', 0, 0, 0, '2010-11-24 19:44:00', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('a49df808437a7da917cd397bded70f61', '黎致远', 456.86, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '7697123162', 'J0VzkGX2tI', 0, 0, 0, '2011-05-27 00:34:09', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('a4ad9314cfbb134d9ac4ab09ed36336a', '于嘉伦', 214.61, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '103446914', 'wXd0SgtbNa', 0, 0, 0, '2006-02-27 00:44:00', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('a5c22928a61d03801186a6e46ae6ebe4', '汪晓明', 229.34, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '15626407744', 'hPfDAT69Q2', 0, 0, 0, '2007-07-02 10:56:00', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('a5c437560461ff9886377313dfdecd3f', '董震南', 396.25, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '2082152984', 'Kb9CAiUhqi', 0, 0, 0, '2008-08-03 23:44:55', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('a6bfa6c75ed73c127f0282dcb5e64c69', '吕云熙', 159.44, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '105607728', 'dQdT7B69hC', 0, 0, 0, '2007-04-30 15:38:39', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('a6e30eefb4c9e03697320436cfb55e6a', '徐震南', 140.93, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '13577496640', 'PzKiRo3cr6', 0, 0, 0, '2018-03-09 15:06:35', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('a776f1b3b3df31407709306b1fb48709', '秦睿', 218.12, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '216200005', 'mypDxWlpcs', 0, 0, 0, '2016-03-10 13:35:15', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('a77d36de9fc8810cff02c36b33f8e0cc', '赵詩涵', 391.85, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '16321094736', 'TldF2jmJvm', 0, 0, 0, '2007-09-20 22:54:15', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('a7a6e6e41aaa8c3ab6ff4363ed8f03b5', '杨詩涵', 324.91, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '7605610777', 'tq7A6sE9Dl', 0, 0, 0, '2012-03-11 22:20:01', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('a80708542ce2f7c69f8186726d54f172', '汪致远', 498.66, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '2182380632', 'WQP987wEbc', 0, 0, 0, '2015-05-08 13:12:31', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('a82e6895868a09e9624723b325765089', '邱璐', 106.35, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '17291407886', 'opsJtH5qO7', 0, 0, 0, '2009-04-14 17:20:37', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('a867a52fbc71ca385b59e54c1a124a19', '林睿', 338.19, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '17982501984', 'PE3PTAULhu', 0, 0, 0, '2004-12-03 14:37:14', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('a87f63b121518002859a07d81f9827bf', '吕震南', 266.79, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '18764255096', 'C87SFnfEoQ', 0, 0, 0, '2013-04-04 17:46:36', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('a8d083d5bcaaafbb6ef0b617dfb7b012', '何震南', 309.84, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '76017555716', 'a3qQVogHdn', 0, 0, 0, '2010-08-29 14:38:58', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('a90052092722d46a4b62a186f661a771', '何睿', 358.08, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '15103309518', 'MUQdSb1Bmg', 0, 0, 0, '2017-09-02 12:52:24', '2025-02-17 11:07:24');
INSERT INTO `professor` VALUES ('a95d0d791a20705a294a745780464511', '谢安琪', 248.73, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '200380971', '3FjSO5DEDh', 0, 0, 0, '2012-08-28 00:56:23', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('a96e45975315d2b94763d4cc29902a39', '范子韬', 216.74, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '16071908159', 'XKXw5yme2j', 0, 0, 0, '2012-02-26 00:02:56', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('aac8788f6dea51e4595c9b243321f1e6', '黄岚', 486.78, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '289636636', 'Oi2zGdfc0s', 0, 0, 0, '2015-09-24 06:14:18', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('aad9801b9781dc994fcbff7b534c1bbe', '郭岚', 304.88, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '2008971517', 'iNMEvssIE7', 0, 0, 0, '2017-10-06 08:10:22', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('ab2842bd63ba04fdcf839f6863378433', '王岚', 391.58, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '7559151540', 'jpdlIwxcAE', 0, 0, 0, '2017-03-24 15:59:12', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('abacd5787e20aa61c5289134e711df54', '薛晓明', 381.17, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '7554154142', 'eqiSaMhINg', 0, 0, 0, '2018-06-04 13:31:43', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('abb072cc61b3e336d04bb14f0a511e91', '侯宇宁', 224.84, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '14091379541', 'brV8KRtKNh', 0, 0, 0, '2003-03-18 10:54:08', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('ac1ffdc76a3525715694404092cf80ff', '贾致远', 321.14, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '76969483562', 'rZty0EjHoc', 0, 0, 0, '2017-07-04 07:23:02', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('ac2acc2cfd7533be30794c95c3827813', '孔致远', 286.91, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '76072826456', 'BSykzyZHFc', 0, 0, 0, '2006-10-03 20:53:48', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('ad0b6ed1752534181bfc282b94f6660e', '严宇宁', 253.06, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '2173942520', 'SmNsDsygOs', 0, 0, 0, '2010-06-03 19:38:17', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('adab5fda64c049eb036cf555c1ba45b9', '田致远', 356.63, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '18015845529', '1Dra2q2xHz', 0, 0, 0, '2007-06-24 20:30:57', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('ade0495cc6eb9f482891b195540dfb36', '方子韬', 456.44, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '15138854304', 'T63ogiMtmr', 0, 0, 0, '2003-11-08 22:49:49', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('ae0bda9e9e224d25952bddd65645699a', '阎震南', 273.91, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '19066847168', '1GVOlwuM2w', 0, 0, 0, '2014-06-18 20:23:49', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('ae208b886c84fc5407277ec7f5acb4b6', '丁詩涵', 395.60, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '14236336387', '6fXEmqwZF1', 0, 0, 0, '2001-09-06 15:42:16', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('ae4659c0122b4dc8c0e1731a9c6f6cce', '傅睿', 400.73, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '2195984952', 'cN4qZR55aO', 0, 0, 0, '2014-06-21 19:34:27', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('ae76226de856d0694d94c2ab0b9146dd', '郭詩涵', 228.33, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '16556500132', 'jXa3TSFCSP', 0, 0, 0, '2007-06-25 04:49:59', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('aea84792c2fe1c71aed1e85d682e27b8', '毛杰宏', 150.48, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '15816008121', 'EIFpGvLZNI', 0, 0, 0, '2009-06-24 14:13:06', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('aed78bcddf75f6c5ca3264004c7b8382', '姚秀英', 488.96, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '2068012173', 'lobgU0S1lR', 0, 0, 0, '2019-07-08 07:24:11', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('aee8168f76f325bda3142eb407d8636e', '沈嘉伦', 330.79, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '7557243058', '6oPIpKreO4', 0, 0, 0, '2006-01-17 23:10:47', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('af30a685db3e9e115b9c1e3fc88967b2', '熊嘉伦', 200.60, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '17221367565', 'qOhlxedgq8', 0, 0, 0, '2023-08-18 02:56:31', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('af59a243803ed8ca51b854bac7ac52d8', '梁嘉伦', 117.15, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '16659427505', 'Ayk9nzcstz', 0, 0, 0, '2010-03-22 08:20:26', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('af60f2e0a8b618bd522b467ddf272d18', '唐宇宁', 135.27, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '287132051', '2wMnSVfKbv', 0, 0, 0, '2009-09-25 01:10:18', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('af7fa762b46d9ab36c84293cf72f8778', '于嘉伦', 127.40, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '7555879375', 'TBjw53F4BL', 0, 0, 0, '2024-08-02 21:31:06', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('afb7d61e6114be45be0bd0971a0982b5', '杜杰宏', 196.48, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '13969972792', 'oEaLzGigZW', 0, 0, 0, '2015-08-24 00:19:20', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('aff8e74d6ef45a32beedd55f32ed0697', '冯子韬', 180.46, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '76046417393', 'BSxIjMPMhy', 0, 0, 0, '2005-05-27 17:59:28', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('b05739ea51763af74d4a4ba4e59b578a', '陶致远', 405.85, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '217752565', '3OvzcGoovq', 0, 0, 0, '2006-09-25 18:55:16', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('b069e51a8f8b25af1dad00b5d82c1a87', '苏安琪', 337.35, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '2887159539', 'K9G3KuE8fA', 0, 0, 0, '2010-09-29 13:39:23', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('b0eb6018-47cb-4b70-9ac0-e007a7075e0b', '位语桐', 21.00, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '13974987943', NULL, 0, 0, 0, '2022-01-22 15:49:22', '2025-01-24 17:30:48');
INSERT INTO `professor` VALUES ('b0f5babbc5daf4ae988c45a746a2be2e', '龚秀英', 159.78, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '7609293266', 'ow8nokPGop', 0, 0, 0, '2018-02-11 11:56:28', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('b188ef80c07799f2674e5b90d2c3dea0', '卢睿', 239.22, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '15717864159', 'xBknVDULKq', 0, 0, 0, '2019-08-05 12:13:48', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('b1a0c02782231ccb742c9ad4299f0f1a', '张子异', 329.24, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '14282015153', 'ZjxKvjnZ5Y', 0, 0, 0, '2023-10-12 05:44:26', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('b1f4b2a3d4fb690bfbc3a519891025bd', '贺云熙', 444.12, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '15916529535', 'dm1sQ3hJ5u', 0, 0, 0, '2016-08-18 22:49:37', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('b2002d53415e9478838ebec8ca022762', '蒋安琪', 216.79, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '14489519347', 'PrprhWcprn', 0, 0, 0, '2015-03-31 10:59:40', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('b2139024b4461324ce359f93c16f3dee', '陶子异', 395.35, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '75537228569', 'Vpdrc88rt9', 0, 0, 0, '2003-11-05 19:06:40', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('b3d172195337051963be5aeef36a668b', '苏詩涵', 125.29, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '103825076', 'ADRZf4H9yu', 0, 0, 0, '2004-10-27 06:37:18', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('b436aa0560257660ac68d705ae1d19c5', '孟子异', 491.42, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '76022919188', 'fkwBmK8f5W', 0, 0, 0, '2001-05-09 20:17:34', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('b467668db4613cf4f5fced3a69cd30ec', '钟云熙', 451.46, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '18254513517', '53rGT5cmC9', 0, 0, 0, '2008-05-03 05:22:10', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('b49bd9bd32f3f777722fb7797176844e', '龚詩涵', 244.53, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '16720658273', '68Yl7nj623', 0, 0, 0, '2016-12-11 05:39:29', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('b4c33f7627f0beea1de6b026cbc6d5d4', '宋秀英', 137.99, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '1063352257', 'Gc8viB2iSh', 0, 0, 0, '2011-08-26 11:12:58', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('b4c6be1dccfcb91671389a2d6fd7e990', '叶安琪', 229.79, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '76088758494', 'yineNsoLLj', 0, 0, 0, '2013-11-24 21:22:30', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('b4caf681af71505410752ea0c8043838', '武詩涵', 418.35, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '14651286144', 'hS009Rjvt2', 0, 0, 0, '2007-02-26 19:11:40', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('b55bce734bff6165c3fbcf138ba63fa2', '贺致远', 277.77, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '286414129', 'pLCfbaBT9h', 0, 0, 0, '2021-10-30 04:01:43', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('b59428d94ecece8a935f3f042cbad220', '阎子异', 418.70, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '2066986578', 'm2hRc798Rz', 0, 0, 0, '2020-08-31 14:59:19', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('b5a9e081ed6c121915f42cf56d64ceee', '杜云熙', 259.71, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '207569908', 'KoI1wGrzaP', 0, 0, 0, '2007-06-29 10:37:47', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('b5d4245312e9192f0f074d6c949dfd3c', '孙岚', 411.70, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '15835832566', 'DUMHfjt1v6', 0, 0, 0, '2012-04-20 12:45:54', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('b6187e018ff290e53fece591075fa2db', '罗璐', 126.42, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '76074987823', 'xpPxPE4zmS', 0, 0, 0, '2008-04-14 01:41:44', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('b6e247beba56411925033ff232dfb051', '孙岚', 195.98, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '13300413200', 'PlyPll0OxJ', 0, 0, 0, '2011-07-05 23:04:57', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('b710f8401ba992691eab067da24754fa', '孟子韬', 162.21, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '2095617724', 'ZizVBaBVTy', 0, 0, 0, '2023-08-13 15:31:36', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('b72567f2d30829fdd55c53a702eb8adf', '王晓明', 122.39, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '76927487951', '4SOc1yLmjH', 0, 0, 0, '2020-07-10 04:07:27', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('b729924ea3016480055146afa7d6c09d', '韦岚', 132.00, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '2812364279', 'wCyHWbmlGV', 0, 0, 0, '2006-07-15 10:01:55', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('b77e383001ed91495ff22d0823af79b2', '郝宇宁', 401.86, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '19407384001', 'nrj3wWU1tL', 0, 0, 0, '2009-07-08 10:05:17', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('b7a53b21157e6785aa25d3767b660953', '贺安琪', 414.38, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '19438234620', 'lbldz75Iyf', 0, 0, 0, '2020-08-14 15:33:23', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('b873c87beca878f8ce597cb9251321fd', '陶睿', 143.62, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '18600041031', 'nKP25CbMVo', 0, 0, 0, '2002-02-10 00:02:58', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('b8c7f18429bc389a3688cad26f398a89', '萧宇宁', 190.03, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '16331065827', 'HC4rWhUWie', 0, 0, 0, '2002-02-18 04:15:17', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('b8ec4a01638cd9cc9cdbb0a691aff638', '丁詩涵', 106.09, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '219784158', 'GDsFwwqCp2', 0, 0, 0, '2003-02-28 08:26:29', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('b92755b663422d4307563de2336c46e5', '朱嘉伦', 354.45, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '7555326132', 'tMEgSAygGC', 0, 0, 0, '2020-10-25 21:38:27', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('b99c7803e7d4832805b18c94672aca09', '薛秀英', 410.19, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '17344622294', 'DgsTM2oXWD', 0, 0, 0, '2024-06-18 01:38:43', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('ba2823bd22cef849386c2610bf12bd84', '韩晓明', 125.42, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '2192629427', '59TZ0qtLHI', 0, 0, 0, '2005-11-25 10:42:43', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('ba39c08908e410ab36e59a9bc72dfe70', '向晓明', 355.25, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '76984842745', 'jkq29osPYC', 0, 0, 0, '2001-11-11 23:05:07', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('bacd81e8cd79629ea9eac3ebb4665b9b', '田子韬', 491.59, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '18529212461', 'nR4OKAhxv7', 0, 0, 0, '2005-02-08 14:42:19', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('bb75000d18ec2c8d9ab386041b11efa0', '李安琪', 178.63, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '17109656993', 'EhwfrcCq8m', 0, 0, 0, '2014-09-02 23:54:07', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('bb82b7388a05aab00086e74653bf4186', '罗璐', 442.07, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '2176191820', '9v8JkkFYxY', 0, 0, 0, '2023-09-19 09:36:20', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('bb88a47c043c60c2eeeece00f916fe41', '段岚', 101.79, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '13495782241', 'pPOkxnfclK', 0, 0, 0, '2018-12-11 01:08:24', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('bbc01a64928d4048a924f7c8f1d99e8e', '彭杰宏', 349.56, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '16273087043', 'WFK2kgxjKz', 0, 0, 0, '2017-05-08 20:52:55', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('bbf22dae08ee14d28b8d96b4546607eb', '龙子韬', 372.55, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '7603485567', 'JNhvGbWySc', 0, 0, 0, '2011-01-09 18:44:48', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('bc97162fcc173980c3344fa86c523a25', '曹睿', 320.01, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '2149349333', 'oZQlnghKr3', 0, 0, 0, '2012-01-23 14:11:57', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('bcbd46e1ba470907c33a851da9160408', '魏震南', 451.87, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '107982049', 'hmLqnJwsGi', 0, 0, 0, '2018-06-21 03:01:58', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('bce6ad0f28f56d710c086d04128a1302', '高睿', 158.46, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '2851334579', 'XNbpD7apJQ', 0, 0, 0, '2024-05-29 17:53:49', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('bd11d111cd218813d8335b364112d0a4', '袁晓明', 126.71, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '14854474612', 'wU4lWHZjeF', 0, 0, 0, '2022-03-21 21:59:56', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('bd6f209c2740e6ec5d6cb0ce99ef52af', '周子异', 495.54, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '19639554148', 'irON4wVNgd', 0, 0, 0, '2009-07-05 08:53:40', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('bd78784cace55d975ca1b081399be80b', '贺安琪', 403.43, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '1079266459', 'wR8g1DUwuj', 0, 0, 0, '2012-10-15 10:53:40', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('bd8c0c3d85d622705c8730de26d46e35', '高秀英', 312.91, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '15034926144', 'ur2aYnQ34B', 0, 0, 0, '2022-07-24 21:07:00', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('bdb04d64aa9528b4fa1d9b9044ec1f3c', '向云熙', 332.79, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '203408186', 'A33kixpbs5', 0, 0, 0, '2012-07-15 03:28:32', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('bdb87ee88cf527718c62736810ea9dac', '廖杰宏', 443.22, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '76011983225', 'KrZ5zqT5AQ', 0, 0, 0, '2014-02-06 05:56:43', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('bdff438559cdcf2221b6afb4abb54d39', '袁致远', 281.73, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '13877258348', 'vrxvZJzCMY', 0, 0, 0, '2016-01-24 01:25:34', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('befe368aa85a474b0c9b4cc274583f20', '高晓明', 422.90, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '16183558305', 'RoWW56B2qt', 0, 0, 0, '2019-09-01 04:19:34', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('bf3ee5c1b46aa0bf3ab7ff6ebc7671d9', '姜岚', 179.59, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '7694448239', 'tanildFceE', 0, 0, 0, '2014-06-20 16:47:37', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('bf42c246fe1c2357f24ee12633f08116', '张詩涵', 218.61, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '17561452810', 'pyuCQVoTUx', 0, 0, 0, '2009-03-29 10:28:44', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('bfa7dc9bcc6dbee8bab6d4db16d78988', '吴震南', 119.23, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '17152904674', '9au029GdqI', 0, 0, 0, '2008-05-25 15:07:13', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('bfdc3ddc536d1b3263f7f92097a0c695', '秦震南', 442.01, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '16509232291', 'PMQ1LeZIuF', 0, 0, 0, '2018-10-06 13:26:20', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('c02d925d92de21a3b59acbd1c4d31fe7', '孟詩涵', 156.31, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '210235462', 'ORu7kwdi73', 0, 0, 0, '2007-03-16 08:17:19', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('c0c0e939d7cf74975ae5e8e2254b2869', '莫子异', 212.85, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '17132874377', '9KDUbg4a97', 0, 0, 0, '2022-11-12 13:38:04', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('c0d608d8eb90d542721a65d61da2c951', '陈詩涵', 202.96, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '2805306377', 'jbDnmc7iXJ', 0, 0, 0, '2025-01-18 05:37:30', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('c0ef727d1e56be4378dc74d5953dc929', '姜子异', 234.64, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '287099814', 'gTLfirPKfh', 0, 0, 0, '2021-03-14 23:33:37', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('c143e8510b02a4a762992d0821064b4f', '周云熙', 405.97, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '7695495553', 'cLWN5yBGyK', 0, 0, 0, '2014-07-09 17:34:30', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('c211f7a1a9f7cb706b02ce75da347d9e', '钱晓明', 358.26, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '2103887391', 'xWMNifBdF6', 0, 0, 0, '2017-07-24 07:05:28', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('c24dc22b6542bf687af0ff50b8989d14', '吕晓明', 207.08, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '19840521061', 'uevvLmhcxf', 0, 0, 0, '2008-01-05 20:12:30', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('c24ef6d3e0c86a1959956d57ac9c474e', '毛宇宁', 426.25, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '76010056743', 'KtpYHmZyg7', 0, 0, 0, '2009-03-18 18:23:15', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('c322eb3abe3713ffe7ffb733e8d858bf', '姚晓明', 453.05, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '13778521593', 'tPNgHHggys', 0, 0, 0, '2013-02-12 20:52:32', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('c34b0b6359298b6d80f5a2db9bcf5cb2', '谢子异', 354.07, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '18471069278', 'wPdSOvQGTa', 0, 0, 0, '2008-07-14 08:36:34', '2025-02-17 11:07:25');
INSERT INTO `professor` VALUES ('c360d483cd9d6aa92ad5ab29ff523f94', '傅子韬', 429.85, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '18987624923', 'SqufARHM3u', 0, 0, 0, '2018-01-20 16:14:19', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('c396821eac259aaabcd3e303c2ccb5c8', '韦震南', 215.03, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '18692430302', 'W1fGiZpYvh', 0, 0, 0, '2008-04-12 08:46:44', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('c3dbb6d1e2919d9dfe0269dce15e9300', '侯安琪', 135.16, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '76914387896', 'JzPgBzaQbd', 0, 0, 0, '2000-01-11 16:50:20', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('c433342e1f42654e3c71df07925a06a6', '魏岚', 127.49, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '14315674394', 'fp32F74u1w', 0, 0, 0, '2003-02-08 00:41:10', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('c4415d191aecadca7e29cc6eddab02f5', '蒋璐', 182.99, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '16670533723', 'YwkySNVzGp', 0, 0, 0, '2008-03-12 16:43:21', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('c4557482533aa5b6fdf128c6d83f613a', '何秀英', 452.14, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '17508449444', 'cmiQoluBxU', 0, 0, 0, '2000-10-01 14:11:36', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('c4618951a610b8af882f21e982f79a98', '汤晓明', 431.20, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '2098953963', 'ak9pEPm5nu', 0, 0, 0, '2005-08-15 02:11:58', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('c4690b7fcdacab9caba78f624c449e76', '袁睿', 286.74, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '7550403880', 'VmClvD5BSl', 0, 0, 0, '2000-04-02 05:34:45', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('c476597b093ef01f85db4f13bd7118e5', '戴嘉伦', 401.84, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '18774575996', 'WbKeEFHcZ0', 0, 0, 0, '2016-12-09 04:44:30', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('c4c3de72df7ce0289e931cd7a7681624', '刘震南', 204.73, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '17631896283', 'ckR3knTWLM', 0, 0, 0, '2001-12-27 17:35:23', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('c54bf6aaaa7e04b16d428c738070ff4a', '苏璐', 477.05, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '13414944251', 'ZnaoItJ7MW', 0, 0, 0, '2001-11-01 00:03:03', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('c55b9179f0114c3890b66ed1881ebd07', '姚震南', 243.32, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '16795112003', 'Rgg0lZLgpH', 0, 0, 0, '2021-11-23 13:08:43', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('c58a99d8-2bf9-4588-a4b7-920ecc097e98', '渠婷', 23.00, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '13919315025', NULL, 0, 0, 0, '2022-01-22 15:49:22', '2025-01-24 17:30:48');
INSERT INTO `professor` VALUES ('c5f3fb7bdd4903e239cfbcd0a18d9721', '贺岚', 285.27, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '204097652', 'fLh0q6ZbAm', 0, 0, 0, '2015-09-04 02:09:38', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('c63c89dd1e9c697953d5cd21f6212a45', '贺致远', 343.71, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '16631113783', '8SwSyt38au', 0, 0, 0, '2015-03-10 01:45:13', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('c63da6fe469ac1ef41516545b68b8f1b', '吴云熙', 113.13, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '7550503151', '7XhaugGN8d', 0, 0, 0, '2023-09-17 02:05:19', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('c64fe66a81dd1002caf0a45b932e5892', '刘子异', 292.06, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '7558606460', 'KgvhpkQ734', 0, 0, 0, '2017-03-12 09:58:58', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('c651bd400f7f15bed98aa7d1b5556965', '丁安琪', 107.50, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '19020340581', 'YxctOLAxie', 0, 0, 0, '2022-07-03 02:53:51', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('c65fd4c8654a0ccad3ac2b1cb04b0a98', '袁云熙', 317.54, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '2009567188', 'LMeAWIE8Gz', 0, 0, 0, '2021-05-11 21:26:51', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('c6a93ecd6a5cf9eb4f12ea549d003f7b', '罗安琪', 232.53, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '76095788274', 'G9GSYUBAfj', 0, 0, 0, '2019-07-14 18:53:58', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('c6b8d0b782435f4c7f6192a6853d73e0', '江宇宁', 370.34, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '13969584977', 'jtKsgYiD5v', 0, 0, 0, '2015-07-03 16:18:56', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('c6cbe5f47efc48a75466ddad0e7e87e6', '贺璐', 450.11, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '2161820337', 'egDcyL92EI', 0, 0, 0, '2005-10-17 01:54:04', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('c71c0b9ece38bf8346a04442a709717b', '赵睿', 156.71, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '16914904962', '34AZRyyyHj', 0, 0, 0, '2006-05-08 17:26:53', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('c79a44ab451de540e82d42fc1fae1db9', '程子异', 161.52, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '76980915919', 'Ul784VMhYl', 0, 0, 0, '2022-05-31 13:08:26', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('c7bc371151dec628527be483852c655a', '陈晓明', 406.29, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '17221012425', 'n1m4A9ziqb', 0, 0, 0, '2003-04-22 23:32:45', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('c81741b279ba19eb24953b5bc6f2f6de', '曹致远', 255.47, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '17181817635', 'd3rucgrMhj', 0, 0, 0, '2016-01-16 10:45:43', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('c83a7dae402b0dc0b5bc0ec71996a417', '侯璐', 372.83, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '1058443470', 'HKim1Uybfj', 0, 0, 0, '2024-07-19 16:00:16', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('c8917110c6e80fd176b4e660c18a258b', '罗璐', 279.59, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '19551961976', 'ez6nhE3J54', 0, 0, 0, '2021-01-12 00:02:09', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('c8c98ad77989903b0681adb98b875d66', '傅云熙', 287.65, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '14506437004', 'GPgSxKi8HV', 0, 0, 0, '2001-10-20 15:32:37', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('c916b27cae41a04631979be919dbc3ba', '金子异', 313.70, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '17194594522', 'WMh38bCnnr', 0, 0, 0, '2005-12-02 08:13:44', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('c948242c9a425ea2ec0768de71018b34', '向子韬', 404.91, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '16440019782', 'beopGpovE6', 0, 0, 0, '2022-11-03 00:10:07', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('c9495a456365f092447f160a0fc45851', '余秀英', 152.78, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '2005041395', 'j0uXBoE68F', 0, 0, 0, '2011-07-09 23:22:36', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('c9b4305687cef2f0dada83dc001de2e7', '萧子韬', 417.04, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '76994418945', '4OHXphpGyz', 0, 0, 0, '2011-04-06 13:11:33', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('c9ede8c1f7919365e9b731944c3c7a2a', '秦子韬', 265.71, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '13532706462', 'kIu2fvWcy3', 0, 0, 0, '2019-12-05 02:09:40', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('ca2dc80ac0a50f6dd0b7dd887fe25637', '汤璐', 260.36, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '16725136597', 'AuLFIJxo82', 0, 0, 0, '2015-10-11 21:33:36', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('ca605da50c7b9f870c5e39247151170e', '邓致远', 278.82, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '17396898649', 'Ugz3ik1tBL', 0, 0, 0, '2024-06-28 18:26:36', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('cb16117804dc0b6b48ab1a39427d0c4a', '袁宇宁', 350.37, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '13576281512', 'nswBUK6si9', 0, 0, 0, '2003-06-18 23:12:20', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('cb2fa41db4f8b943fb0911640b07a6b1', '黄致远', 334.04, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '76920085149', 'Rm1CbS4Tgf', 0, 0, 0, '2010-12-10 04:50:19', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('cb58341c0d61c5a3c2e052fe001b1c94', '梁睿', 226.55, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '19973637849', 'RqfHzFh6HE', 0, 0, 0, '2004-11-28 06:20:33', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('cc0fdf2473899501198b356c03c04954', '马詩涵', 218.28, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '200585883', 'QR9sMB5n1W', 0, 0, 0, '2000-07-29 08:22:49', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('cc833e9dd5386593753e08b4f913f9c5', '朱嘉伦', 420.34, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '15526500891', '5EkO63rZw6', 0, 0, 0, '2001-10-06 05:01:30', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('cc8b1275266e615f2baf118a3d2e04f3', '任致远', 263.73, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '218408811', 'U7qrhZTnb8', 0, 0, 0, '2024-11-04 12:35:07', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('ccc2e0bee9304c618d19cb7e8ee60abd', '韦睿', 342.05, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '16686421723', 'W7lXLXxzLY', 0, 0, 0, '2023-04-04 16:35:54', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('cd62e752617f4dc9c22b2ac788a2c1ef', '黎致远', 261.75, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '17210988185', '21AuD2ZPjD', 0, 0, 0, '2006-06-18 14:07:50', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('cd6a991237514794a308d0bcf4e8f8e0', '郑詩涵', 470.01, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '17058441285', 'Rd0hB3nNH2', 0, 0, 0, '2019-10-28 02:15:44', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('ce19d38e7b7d87396a7f3c267808c7b1', '陆秀英', 203.38, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '14446650329', '4NpD84jDKN', 0, 0, 0, '2007-12-10 23:18:18', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('ce2075ba5b82bf4caae4b0252cea93f7', '郑秀英', 253.02, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '15300036997', 'HrW231ukef', 0, 0, 0, '2024-06-18 06:58:03', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('ce45d9841fc6cbf4c9b3370361233ee7', '阎嘉伦', 443.52, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '15717263834', 'oeejY8oK9f', 0, 0, 0, '2013-10-10 10:00:54', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('cea43eb9f2ff8cf339e9d5e9aeddff20', '孟岚', 165.17, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '13531610517', '1GK6d1ueYQ', 0, 0, 0, '2008-02-17 17:44:59', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('cea7cd6bb488d7d2796223e71dfdb6da', '苏致远', 377.85, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '13973967513', 'oiIPBVhyel', 0, 0, 0, '2010-02-25 10:25:47', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('cecfe7e39ee423cbc3505898967097ce', '周晓明', 183.04, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '7553789077', 'rspGqBt5bV', 0, 0, 0, '2021-11-11 18:15:21', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('ced8fe2428289e49f1e8b1d1606caa5a', '陈嘉伦', 275.67, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '16776082143', 'mxt8yLFXW9', 0, 0, 0, '2004-05-06 17:57:55', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('cf3574e61390eb2025cbe854212f4f23', '史璐', 401.72, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '2106137444', '0XPnNxuxex', 0, 0, 0, '2021-01-06 19:50:47', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('cfc07b4e4acf14d1ef120f9478938835', '于嘉伦', 338.69, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '75544520973', 'SUaE5DHNqv', 0, 0, 0, '2020-10-23 07:50:35', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('cff6575eb9ea9f9c5d48fb0706b85cac', '陶宇宁', 299.83, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '19505567560', 'AVlPGCDTDC', 0, 0, 0, '2014-05-31 01:19:44', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('d037c3e1c38b76a38c555769567421bb', '王嘉伦', 366.47, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '7601040111', 'EB2mPM98m6', 0, 0, 0, '2007-03-12 14:57:28', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('d0b66074fe4f553129915b9fb5723f62', '常安琪', 408.70, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '2087700062', 'D6N9I1jWCY', 0, 0, 0, '2001-11-11 09:12:25', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('d0d54c17ed5dfc3cc5a2ebe196fe1bf3', '萧子韬', 226.56, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '16203821470', 'J8kN93wZJU', 0, 0, 0, '2019-08-25 11:18:32', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('d158ab2b7798f630cbe7de1cdca2fcdf', '余璐', 128.38, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '100436748', 'orTrOKhXnY', 0, 0, 0, '2015-04-17 09:09:28', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('d15da5a49d52a486aceb5667f6120726', '廖云熙', 129.27, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '213019716', 'wvDjHoXL7n', 0, 0, 0, '2014-11-07 21:34:40', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('d183e8c72daddc66ffd1bf544c4d8a2f', '孙璐', 222.76, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '15671108050', '78Q00Jy8BO', 0, 0, 0, '2015-05-16 03:12:45', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('d183f0f6ca5a5019d27966f7e65e0e41', '卢云熙', 303.32, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '206050486', 'Kr0UOTGXqZ', 0, 0, 0, '2000-11-26 14:02:18', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('d1a955be013abb135e64334e41d2b491', '陈岚', 280.95, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '18164465417', 'nDxuCtOGAV', 0, 0, 0, '2001-10-11 18:24:39', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('d1ee3b5e5da8a210390c58647ce8eab6', '郭子韬', 215.08, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '76038119603', 'N8ZV4SOY0A', 0, 0, 0, '2017-05-02 13:18:03', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('d1eed53f0ddd7069678e1ddd8f89decc', '杨云熙', 108.22, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '19899358347', 'bz8MhKE99y', 0, 0, 0, '2009-09-22 17:11:45', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('d299872530f8d011f12f244b0ec64455', '蔡子异', 462.93, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '7698405451', 'yhICrA9dhI', 0, 0, 0, '2021-12-20 09:37:38', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('d2eeb9b621268d0aa7e92b5fb033c370', '常璐', 269.81, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '13472397843', 'dxVU0Rcujx', 0, 0, 0, '2014-10-15 12:37:41', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('d37e3b3a389e30add012aad93a4b32c2', '江睿', 224.83, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '19821522210', 'hAUdjv8cMo', 0, 0, 0, '2008-09-21 15:29:14', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('d37e458237648df21d2a6bdbfe5ee883', '杜秀英', 211.90, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '19602234405', '59aXNaNGRE', 0, 0, 0, '2000-08-10 08:11:56', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('d3ab6296fa40917add5c5a4e27d8bf00', '钟云熙', 194.20, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '15987804928', '1gylbs92jH', 0, 0, 0, '2008-11-21 22:08:12', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('d3d27adca8960e25ae9acdf0e1a34103', '史詩涵', 416.50, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '15281524197', 'xdW4c5yoPz', 0, 0, 0, '2022-12-19 12:25:48', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('d45d00cd-3642-428f-a470-13ce970d82d8', '陶智杰', 99.00, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '13776869629', NULL, 0, 0, 0, '2022-01-22 15:49:22', '2025-01-24 17:30:48');
INSERT INTO `professor` VALUES ('d4c8c1a1a07a18eadd8437d5adb87bd3', '侯詩涵', 217.72, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '105531654', '6A2PKbEl89', 0, 0, 0, '2017-01-13 14:55:03', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('d583415afa72add67b088b10a56ea557', '邱子异', 431.12, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '17159983257', 'nSi0qMmwKe', 0, 0, 0, '2023-09-08 03:14:41', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('d5ba4471f7130cca46ad355827764236', '夏嘉伦', 474.36, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '13802070037', 'VwtqXOejGC', 0, 0, 0, '2003-08-03 10:28:07', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('d5bc7cb86c00d25cd4186aea06126ef1', '沈岚', 154.63, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '7551100626', 'MgLURTWwKl', 0, 0, 0, '2006-06-10 10:13:00', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('d650f02ab7e13205f311dd1683f08aef', '杨宇宁', 191.63, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '103185055', 'JcAv0oNoFD', 0, 0, 0, '2003-02-20 20:28:34', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('d686cc86126e141f134bee02aca9053f', '陈震南', 323.83, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '16462369123', 'jwwmPf8TWs', 0, 0, 0, '2021-01-03 06:23:36', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('d692695f6322dd5952f36e494e2d6b3b', '江子韬', 271.06, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '13778386606', 'UwqsAth43E', 0, 0, 0, '2001-02-17 08:03:52', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('d6c791d122e0ca2d6611cc128290cfd4', '丁璐', 415.53, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '2813377342', 'fJgVC1CEeb', 0, 0, 0, '2008-03-09 18:08:23', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('d6e971c0589fb8b8c3651aa414b55969', '陆秀英', 466.50, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '2097999434', 'EfT7NUciMv', 0, 0, 0, '2003-10-16 21:39:23', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('d713084e582297e56835ab97cad95b71', '杜詩涵', 158.19, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '18289328687', '8ZfDMYqeyl', 0, 0, 0, '2019-08-01 04:55:40', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('d734cb98094b4c2c57d4d2f1d39f3175', '卢嘉伦', 173.74, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '16671758173', 'Ep1LOq2xFF', 0, 0, 0, '2012-08-10 15:49:38', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('d74c201d553f588a8e9cba797fd743f0', '杜云熙', 127.95, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '19005776108', 'HySl0JAqZ5', 0, 0, 0, '2018-11-13 21:12:39', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('d773a854a60c375a54542c6503a82457', '廖震南', 417.86, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '17591482074', '9hX5Ned1eH', 0, 0, 0, '2023-07-06 08:00:18', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('d798b4ffba93a87037ae0fbd74b492c0', '钱秀英', 153.13, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '7606048706', 'wUpznDvysQ', 0, 0, 0, '2000-05-14 10:01:00', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('d7d8044d74573f8f0602aa924baeb085', '莫秀英', 233.91, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '104859669', '6TIjrkCegg', 0, 0, 0, '2015-09-13 20:19:32', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('d7fdd892d7feb0a6cbdd7052a77aaab7', '阎震南', 242.26, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '18845651668', 'Z5JZUrORqW', 0, 0, 0, '2013-01-13 13:28:14', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('d8325d057275d4256135a21bd7db7b41', '杨詩涵', 103.14, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '2849584065', 'z4FRwfkzNV', 0, 0, 0, '2011-12-13 07:51:21', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('d8df976f216ed3421d9ced96773c7a22', '贾安琪', 458.10, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '17857345272', 'OtiQZTm4cF', 0, 0, 0, '2014-02-09 05:03:01', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('d8e2ac8a2fd70416bf600698058ba6b6', '钱云熙', 352.33, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '13393730897', 'LUYylKhee6', 0, 0, 0, '2011-03-22 16:59:01', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('d928104bb4efecb414dfc4d82b2aff10', '魏璐', 493.66, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '17630952102', 'XiJqKpKQ2A', 0, 0, 0, '2001-01-14 15:38:01', '2025-02-17 11:07:26');
INSERT INTO `professor` VALUES ('d994249345b3c56c00b5a859c6e1e042', '毛岚', 330.97, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '212490492', 'uAZEwqYzfd', 0, 0, 0, '2015-06-07 20:47:27', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('d9bb9006e3c86975256b53d4ce28450e', '王云熙', 296.82, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '15668972644', 'HUjVgzgCpa', 0, 0, 0, '2021-03-10 02:48:09', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('da7b2be6ac12b3aaec37414a0952b68d', '陶宇宁', 208.63, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '18274490496', 'xCIm5G2HjO', 0, 0, 0, '2016-11-15 20:18:46', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('daeed1d362c9bb25409159144781b31b', '陶嘉伦', 350.93, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '19134646487', 'ctRqkibfXx', 0, 0, 0, '2005-05-26 22:25:44', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('db3e09c719d8b6e521abe8965448f511', '高睿', 422.31, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '7601149558', 'MXfuZElskP', 0, 0, 0, '2017-01-01 04:48:04', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('db3f4bc77b8b31ea51981a1bd0e92f41', '周璐', 332.36, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '18100238115', 'TmUweFqdKC', 0, 0, 0, '2011-04-05 21:07:18', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('db7d858df17d1c2981e30567c47a2ec5', '傅安琪', 414.47, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '15793010011', 'yxr8n8OuuV', 0, 0, 0, '2018-06-09 08:27:20', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('dbae97f83267dcdce3cf4ceb78170079', '苏嘉伦', 470.80, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '216848153', 'vYP03vbpTS', 0, 0, 0, '2004-10-17 22:19:59', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('dc153e396a81a0ae6e8b712b65692de7', '卢致远', 471.47, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '15416121125', 'tomCPttTRH', 0, 0, 0, '2003-03-13 23:23:13', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('dca1e3626d9c989a97685268f1f44c73', '贺致远', 287.14, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '7553129504', 'x5krenWzPQ', 0, 0, 0, '2009-02-20 01:04:27', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('dd09adef1892f40354cffa143e7e7446', '龙安琪', 350.56, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '13223639359', 'Hmp08f2hIR', 0, 0, 0, '2023-01-25 04:26:51', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('de106af1715eef635c625378b876453d', '程詩涵', 103.59, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '2160845242', 'Rf5tZWZ0gP', 0, 0, 0, '2013-04-05 21:57:49', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('de1a00520abbde41d03b3849d589931f', '侯嘉伦', 185.14, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '15823099690', 'ZRMGdPZjf6', 0, 0, 0, '2009-01-06 16:58:35', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('df10152b8c49a65b03101a0f36f7d220', '韦秀英', 107.56, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '75503750367', 'lGDofSsFvI', 0, 0, 0, '2019-02-03 18:34:17', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('df407d85f56183c9e50878ee1b7ff5c6', '崔震南', 333.19, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '14623602234', 'ogVmw5hIpJ', 0, 0, 0, '2024-12-20 14:34:53', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('df4ea20bb03eda401ab1a949be076e1c', '陶致远', 225.80, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '16405500794', 'TSEmH59BB8', 0, 0, 0, '2012-08-29 21:46:30', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('df64ecc54aefbc65d2ba842075890958', '刘宇宁', 341.39, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '2166730569', '42BHBvUtIi', 0, 0, 0, '2011-07-05 05:04:53', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('e061517ee01dd2fc8ae26794613ded2a', '孟嘉伦', 190.12, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '19520547162', 'e2vcP0K4Sw', 0, 0, 0, '2012-08-16 09:54:42', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('e0bd723b157e099e5b8eee00a607a756', '蔡安琪', 138.13, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '15581920704', 'GLoiIQHLGr', 0, 0, 0, '2019-12-19 10:24:46', '2025-02-18 20:02:55');
INSERT INTO `professor` VALUES ('e0f5ba78c28685b76c7231879bae8296', '黄宇宁', 396.68, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '7603316140', 'LGzf5YZqwB', 0, 0, 0, '2024-07-11 06:51:25', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('e11a4665558e6d447a5537cfa951de91', '汪子韬', 262.09, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '13706932888', 'Mf7yglgiSS', 0, 0, 0, '2021-06-02 21:56:10', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('e12f5b6b157233231566663806c9a8d6', '侯震南', 334.97, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '16572768613', '1LCa5f3osv', 0, 0, 0, '2022-11-08 20:34:04', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('e1bfa758da4f3fc336a35123e36778c9', '龙子韬', 161.81, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '7695575657', '8GOca3WQwq', 0, 0, 0, '2001-03-26 16:41:04', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('e205b00a60e284f2c9b1baf9ffbdcf56', '薛睿', 189.59, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '15817393584', 'WeRyGcyCVK', 0, 0, 0, '2017-04-28 08:05:05', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('e239cf533cbad3d1f7f7e35d3430fe6b', '徐璐', 372.62, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '13903585222', 'NHFi7Ytb5V', 0, 0, 0, '2015-10-01 11:28:16', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('e261720933a815b3912f5c93df684dcf', '马宇宁', 220.34, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '210677030', 'Hy1iF2LjX8', 0, 0, 0, '2011-03-29 12:02:26', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('e296e442f14b3967026e5c5e0a6484a0', '韩子韬', 204.70, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '2027128826', '49P2Y1fvjq', 0, 0, 0, '2017-10-24 01:05:03', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('e2b06065-e376-4e30-b139-e5e7d482f4fa', '桐婷婷', 78.00, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '13714243673', NULL, 0, 0, 0, '2022-01-22 15:49:22', '2025-01-24 17:30:48');
INSERT INTO `professor` VALUES ('e2b3aa5f69067b8bffa5a7bd69101fb6', '朱震南', 199.99, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '19407039590', 'pZsXiiHxBM', 0, 0, 0, '2000-03-11 16:15:21', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('e2e3fe604361c3ab4a29adafeb04c234', '高晓明', 405.34, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '17893558933', 'jHveEydxky', 0, 0, 0, '2015-06-11 05:58:20', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('e31e5cf634d0450d2b856dfc21164226', '邓子异', 121.06, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '15845543974', 'GJiipgBjmD', 0, 0, 0, '2001-08-20 23:32:31', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('e362bb47dd2d609dcd022c3312ac7d64', '梁宇宁', 429.73, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '7606087462', 'OutOAcC5XM', 0, 0, 0, '2018-10-01 01:01:24', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('e3bc978f5484fc497762ce7f6bef2971', '叶岚', 358.14, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '76097096349', 'WovYAP9Rcr', 0, 0, 0, '2023-05-16 21:02:40', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('e3e9bfafec4aaf072fd40b5e4881d984', '林杰宏', 480.85, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '207285224', 'w2IU77ELIp', 0, 0, 0, '2001-01-27 01:22:13', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('e40635a17d4e85118e56be1daad8ecf3', '王晓明', 454.19, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '2095722119', '94tg3sm2OB', 0, 0, 0, '2010-02-27 18:38:51', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('e45ad751fad3973c6d27ac4107c4b4a5', '陆璐', 283.56, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '14178791076', 'vyzGkkQueE', 0, 0, 0, '2013-11-18 12:04:32', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('e47c5907ce7dcfcbb22a1c301e5b2b6b', '田致远', 193.25, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '100079457', 'tJj32XSP2x', 0, 0, 0, '2012-10-11 23:20:33', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('e482d7c507151c0d0de8cfc2cbc88a0a', '傅岚', 463.70, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '2007031642', 'rOI5HN9lD4', 0, 0, 0, '2006-02-13 13:01:17', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('e4a0fdf9baa29b671e7d041d0afc5e83', '严晓明', 311.18, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '1018958799', 'pGMSQQPTdw', 0, 0, 0, '2021-09-12 17:58:33', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('e55223fd55df32194a8d24ba34147911', '宋秀英', 125.45, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '13512528960', 'KtPylmWyQN', 0, 0, 0, '2004-09-06 07:57:24', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('e580faa61d617c4729316aba0f776a1a', '江睿', 306.10, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '285988673', 'nyEeH6jldT', 0, 0, 0, '2019-08-27 12:11:29', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('e5c2b405de063b333baa3af11b9ea19b', '崔安琪', 343.64, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '15647800215', '2KJHHypxFF', 0, 0, 0, '2018-06-28 13:00:03', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('e5d260492d7cd7747f248de6055d7309', '廖安琪', 287.87, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '76943482922', '91sSNZ65UE', 0, 0, 0, '2002-08-09 18:23:58', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('e5eb6b0d19082fddd480160684987dc2', '尹震南', 145.34, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '2877152262', '59BjIqdcxr', 0, 0, 0, '2012-11-02 10:35:09', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('e5f30a49367580507f7938d79eb5cde4', '蒋秀英', 137.11, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '76069807262', 'QuIGPJCBCF', 0, 0, 0, '2019-03-29 14:31:55', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('e60787535b0504ec4f1dc84469b0a14d', '钟晓明', 254.16, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '13695791029', 'v3Nni30oK6', 0, 0, 0, '2022-04-10 05:44:08', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('e62106f22e7b3c6c55fe302925536fe4', '曹宇宁', 327.57, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '17294144053', '4exkLcYRyW', 0, 0, 0, '2004-02-19 01:09:20', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('e6479efca4d40bae4f00cfc4ebc0ddc5', '吕詩涵', 472.19, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '16116292514', 'ekDzHxlk6F', 0, 0, 0, '2021-10-20 12:42:27', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('e67b5ddb99b98923231a4029965d5e8b', '余秀英', 227.81, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '2839945291', 'E13NCMlpZx', 0, 0, 0, '2009-03-03 14:42:55', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('e70af656e973bdb6afa00cb97d85e4f0', '郭震南', 312.15, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '209652318', 'TxURGD0ovl', 0, 0, 0, '2007-03-15 18:04:46', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('e78f1116f1b9adf603a2e7c6b733b5e0', '任璐', 214.06, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '7601506458', 'SGdjKfvSHw', 0, 0, 0, '2014-09-03 06:23:23', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('e7cd557206bcfb426fbde63807087a0f', '邓宇宁', 246.82, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '76009876149', 'LyPQzM78vK', 0, 0, 0, '2015-11-29 11:15:25', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('e82468724d1f4ab015584462d8baf5de', '姜睿', 281.86, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '14678547800', 'nBspqNEPta', 0, 0, 0, '2018-09-19 02:49:53', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('e82bebd4bf452b0e1bd89c8638867661', '刘嘉伦', 151.47, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '19230016352', '67S3UMgRdZ', 0, 0, 0, '2015-06-05 12:49:13', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('e8ef9bbf3a9673adcdf289b79ccf4336', '许岚', 403.26, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '16148023175', 'T5ltiCZlg8', 0, 0, 0, '2022-10-04 06:13:03', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('e912cbeb9b1fffbfc07a2ffe14d2b038', '邵杰宏', 145.90, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '76994417010', 'gqsdoRIvga', 0, 0, 0, '2019-09-26 22:15:58', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('e947943302cec535412ada949f735a09', '蒋璐', 360.46, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '18491332389', 'T49ySTYhYo', 0, 0, 0, '2024-01-22 06:48:49', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('e962eb449f41c28e9efda068b84d0ca1', '江嘉伦', 341.91, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '14948566873', '2gMeauRFcR', 0, 0, 0, '2015-08-13 02:47:26', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('e9b79fb984571f384217af9436b6d279', '许睿', 389.55, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '7609071482', 'zTTsa0FlHb', 0, 0, 0, '2001-12-31 15:58:57', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('ea10917e161030d0bfeb7bca5d7cfc93', '范子韬', 360.31, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '15037250057', 'md6xMFrMKa', 0, 0, 0, '2008-07-29 12:50:52', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('eaa6386a2968aadd86c0e1438475c2dd', '赵璐', 108.91, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '17547227338', 'wkO2ItlQig', 0, 0, 0, '2017-08-23 17:33:58', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('eacda23a5fc65d1b50e8bd7f5eeca1c5', '李子异', 462.86, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '14331655599', 'BDx30eAuHj', 0, 0, 0, '2021-08-08 01:17:03', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('ead6e07b-2e89-4634-872f-d8a052698481', '师海燕', 56.00, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '13977524585', NULL, 0, 0, 0, '2022-01-22 15:49:22', '2025-01-24 17:30:48');
INSERT INTO `professor` VALUES ('eb998d7dcb5692c12f0fad5b8e381a77', '陶子韬', 459.89, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '15073867655', 'tWGlwPvouj', 0, 0, 0, '2004-07-01 08:10:59', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('ec5eb99922cad818631108b015b70ca7', '萧云熙', 236.44, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '17676929820', 'DpNBRYXu3r', 0, 0, 0, '2014-01-30 03:32:41', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('ecaa1a25d9c1b9dc6eaa9c3ffe5266f4', '梁安琪', 292.25, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '7602851730', 'Uj2yosZxG6', 0, 0, 0, '2019-08-19 07:21:37', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('ecc4fd4ac9635ef8331e5726f8bb42ed', '高嘉伦', 393.16, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '1025245015', '24YUBV1G2Z', 0, 0, 0, '2014-06-05 14:39:07', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('ecedb58692a350d6785b4124e71e72c5', '谭晓明', 239.27, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '16349195680', 'qXb5F3kBAm', 0, 0, 0, '2021-01-06 09:34:32', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('ecf8805c983fee8b482fcb30fb2337c2', '朱睿', 183.96, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '18223280945', '1CP6uN6HKp', 0, 0, 0, '2012-03-27 03:06:41', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('ee7136687ed0d3718833411114dc5a55', '黎嘉伦', 284.25, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '7603512370', 'uJ2jF6S4By', 0, 0, 0, '2002-06-08 18:48:01', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('ee8b82aaa92211926f28fa900dc01a68', '袁子韬', 332.32, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '7604186368', 'aznj4L04FX', 0, 0, 0, '2014-01-05 18:43:25', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('eee4e7b0317fa28a7c2dc18c10d9548f', '魏嘉伦', 421.06, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '17177547627', 'Q6hh9Ufa9S', 0, 0, 0, '2015-09-23 01:44:33', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('eeed1ad5a94b2e1715d5928293a197ca', '陈云熙', 349.82, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '215164672', 'GKP4EP5xkZ', 0, 0, 0, '2020-07-16 14:03:34', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('ef364b557f3c5864835b216d30cee8f9', '胡杰宏', 359.65, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '7691336562', 'H3n5WCXaQG', 0, 0, 0, '2006-07-01 20:10:53', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('ef3eea1cefae157a2a00a0b66c53734c', '孔致远', 238.34, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '214071538', 'dwyLK9H22D', 0, 0, 0, '2007-05-08 08:27:19', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('ef62e8a268caef58ceb51772bccb12ce', '莫嘉伦', 257.78, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '18402046848', 'ZxskqmUJSV', 0, 0, 0, '2006-03-13 00:30:38', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('ef742d8e48365be84c447449fe347e3c', '潘震南', 190.13, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '7601161949', 'ZrrulBq4qL', 0, 0, 0, '2013-06-12 09:52:33', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('ef76fccf3d7e3828c6789ac44b40e6af', '沈璐', 480.42, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '7691485407', 'PXT591NSn2', 0, 0, 0, '2018-12-26 11:31:11', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('ef7ec4505e68bdb2c7b20ba7f47b42d7', '范云熙', 348.15, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '7699900420', 'YyWGJv2c9P', 0, 0, 0, '2019-04-22 03:54:26', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('ef9567c7589583202915a6aaed499de5', '姜宇宁', 109.99, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '13569357670', 'Ul1kshjEEA', 0, 0, 0, '2000-11-20 15:42:36', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('efdc618ddf535ba68d83e4b4af011e1a', '姚云熙', 278.35, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '16902829019', '1cDmBETctN', 0, 0, 0, '2000-05-08 10:21:40', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('f00cc1354b5f85b498cc6ca424439f43', '向秀英', 237.99, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '2891502425', 'p8vDZXGXEm', 0, 0, 0, '2000-01-04 15:00:58', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('f03474569aebcd4e99df9649648915ff', '石璐', 108.39, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '18296017615', 'wbNt93kqUX', 0, 0, 0, '2009-01-24 21:47:33', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('f0eecbd1b12619280110a3fe2bc2816e', '邱安琪', 209.46, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '15448246009', '0MXUjpeaBe', 0, 0, 0, '2002-04-05 09:18:08', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('f124bb48bd9330dc1ae5988961fb0234', '莫震南', 219.60, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '2874314446', 'bhrzD0keRY', 0, 0, 0, '2012-08-08 23:14:03', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('f166c56d7fd59fc363cd406bd281c87a', '丁云熙', 337.62, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '14084549186', 'CpGjSQfbH7', 0, 0, 0, '2015-05-16 01:44:34', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('f1909d65e07ac245d4ff65ca24192042', '任致远', 420.33, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '15171472095', 'IltcmBcV7S', 0, 0, 0, '2007-11-06 17:35:39', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('f1cb435086c46e1fd17c46166a51e653', '冯子异', 187.64, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '1014925682', 'ylXIlJ4iWs', 0, 0, 0, '2019-03-01 17:39:47', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('f1cce1e81e7e7d58d2dfecb179d41e09', '江致远', 242.87, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '15008597221', '57McYuBZY8', 0, 0, 0, '2007-07-09 14:39:23', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('f1f0913a028ab176665f2103cd33e82c', '龚杰宏', 186.08, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '100596707', 'JK5sxSb0MH', 0, 0, 0, '2011-07-09 17:07:22', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('f20035292eb647a0d9e1529840a21b40', '雷致远', 208.23, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '208077960', 'cZF8wtagTI', 0, 0, 0, '2020-02-29 20:23:27', '2025-02-17 11:07:27');
INSERT INTO `professor` VALUES ('f20919ba21d0666c0f13684c22314dc3', '石璐', 198.09, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '13468257094', 'seSp1X9YXo', 0, 0, 0, '2012-01-22 14:47:12', '2025-02-17 11:07:28');
INSERT INTO `professor` VALUES ('f27b20859e9fed149cc7b36a6040764e', '蔡致远', 239.37, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '212400456', 'dOa0s9dI9T', 0, 0, 0, '2019-02-24 16:17:17', '2025-02-17 11:07:28');
INSERT INTO `professor` VALUES ('f2886c450cc9f9d0dc60ac0e745e0c23', '潘宇宁', 171.90, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '16091023317', 'XhE5GmfqKK', 0, 0, 0, '2011-02-06 17:27:01', '2025-02-17 11:07:28');
INSERT INTO `professor` VALUES ('f2a507aae856e1cd55a151ee27adceac', '杜子异', 104.33, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '13424222551', '7oeR0Sxq9q', 0, 0, 0, '2022-05-31 05:32:45', '2025-02-17 11:07:28');
INSERT INTO `professor` VALUES ('f2b216a2bb9e66e3ef70d7feb8f2e076', '蒋安琪', 264.43, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '19829874801', 'DbFkSHZNp8', 0, 0, 0, '2013-05-03 17:33:43', '2025-02-17 11:07:28');
INSERT INTO `professor` VALUES ('f2b9545617f4cdd198a97aa654c759eb', '郝睿', 147.41, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '76033600239', 'jkUYZaRyW1', 0, 0, 0, '2014-10-12 17:08:19', '2025-02-17 11:07:28');
INSERT INTO `professor` VALUES ('f2d0d1afa648a8a7e66d84b1dd005578', '傅子异', 329.86, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '14855213777', 'peicBDXOqp', 0, 0, 0, '2007-02-07 22:19:57', '2025-02-17 11:07:28');
INSERT INTO `professor` VALUES ('f33ae17c389495fb4694158007bcf707', '秦子韬', 141.77, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '2845175994', '2Ei2uy6xF0', 0, 0, 0, '2002-11-03 08:03:31', '2025-02-17 11:07:28');
INSERT INTO `professor` VALUES ('f3541bc94d66c16553bbaec9eb186e91', '史晓明', 491.46, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '18779112710', 'AxtJ9L1LPQ', 0, 0, 0, '2023-06-28 07:00:54', '2025-02-17 11:07:28');
INSERT INTO `professor` VALUES ('f359e702a6a327b5eda3689e60c943cd', '郑嘉伦', 452.25, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '17925257482', 'UPw19UmNZL', 0, 0, 0, '2015-07-06 02:33:36', '2025-02-17 11:07:28');
INSERT INTO `professor` VALUES ('f41d43cada716c0a8920bef0f4eb8e3b', '顾嘉伦', 225.42, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '207507801', 'Dwzr8KcQ8s', 0, 0, 0, '2024-08-08 14:10:17', '2025-02-17 11:07:28');
INSERT INTO `professor` VALUES ('f4a4f4330d57262f402920cb9ca66a9c', '黎致远', 399.96, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '15854378462', 'h9Yj3nLwN0', 0, 0, 0, '2023-10-25 00:14:38', '2025-02-17 11:07:28');
INSERT INTO `professor` VALUES ('f4aeae9e16b7590855270bc7bf883ab1', '许致远', 128.54, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '2090055735', 'o8H2dtoahX', 0, 0, 0, '2014-08-02 18:21:14', '2025-02-17 11:07:28');
INSERT INTO `professor` VALUES ('f5019dac3f0705932a0f33bac5a0215d', '宋宇宁', 340.78, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '15522314189', 'KuujC1Bctb', 0, 0, 0, '2001-11-14 14:39:37', '2025-02-17 11:07:28');
INSERT INTO `professor` VALUES ('f52ed107-7740-4aca-bcab-4fb3c4efbe95', '商雅鑫', 47.00, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '13725363155', NULL, 0, 0, 0, '2022-01-22 15:49:22', '2025-01-24 17:30:48');
INSERT INTO `professor` VALUES ('f554d6e8c22b271b2131f2d462a03424', '廖致远', 451.31, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '1071242580', 'JD0MGjWzNE', 0, 0, 0, '2017-08-08 18:46:50', '2025-02-17 11:07:28');
INSERT INTO `professor` VALUES ('f5922ca763552c82c854dd9de37943f0', '曾震南', 425.46, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '218302334', 'MeIXre1JXq', 0, 0, 0, '2012-11-13 01:21:34', '2025-02-17 11:07:28');
INSERT INTO `professor` VALUES ('f5b0889d006ee12dfc47cdf26611f664', '郝子韬', 267.32, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '7695813199', 'u2WhBkjjqw', 0, 0, 0, '2015-02-25 15:40:07', '2025-02-17 11:07:28');
INSERT INTO `professor` VALUES ('f5c5d46c971aeb0d9b8586a615e016ab', '侯宇宁', 346.90, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '18007130778', 'ZWv0ArvWzL', 0, 0, 0, '2009-09-01 22:39:56', '2025-02-17 11:07:28');
INSERT INTO `professor` VALUES ('f60252e9e84b4f8c54da610a9ea30e96', '郭致远', 196.40, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '19698747809', '334CzeQwde', 0, 0, 0, '2008-04-11 03:37:35', '2025-02-17 11:07:28');
INSERT INTO `professor` VALUES ('f6356d9025dd6c39cff3d7b5cdbbef8d', '吴璐', 365.45, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '15121549789', 'vPbnauVSLG', 0, 0, 0, '2001-01-02 21:55:50', '2025-02-17 11:07:28');
INSERT INTO `professor` VALUES ('f645cd896957eb81fe23044fcd3e7e3c', '黄子韬', 281.57, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '13872429335', 'SLZUmt9rEi', 0, 0, 0, '2019-11-01 15:03:55', '2025-02-17 11:07:28');
INSERT INTO `professor` VALUES ('f665862b7eadc05e892f04064749c44c', '汤震南', 372.95, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '2876048339', 'NoTY2sY4OP', 0, 0, 0, '2012-02-27 19:57:30', '2025-02-17 11:07:28');
INSERT INTO `professor` VALUES ('f6955a2b53d400bdf28aaa66923e58c7', '尹岚', 387.62, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '17407141061', '1ar5fdIWjO', 0, 0, 0, '2004-10-03 09:02:00', '2025-02-17 11:07:28');
INSERT INTO `professor` VALUES ('f698b186c1a5acde5abccf9955484e79', '孟子异', 133.11, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '15630568780', 'LMgXxAeFmK', 0, 0, 0, '2022-11-05 05:03:05', '2025-02-17 11:07:28');
INSERT INTO `professor` VALUES ('f6d1bb0fb99a9fa6e5e6bbeb4c533b28', '卢嘉伦', 358.36, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '19873301721', '2sEj5d66w5', 0, 0, 0, '2005-07-20 01:33:00', '2025-02-17 11:07:28');
INSERT INTO `professor` VALUES ('f701a99e213594e963ae0b0ab963402e', '吕安琪', 156.67, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '100198613', 'J6JXoQRajf', 0, 0, 0, '2016-06-22 04:24:33', '2025-02-17 11:07:28');
INSERT INTO `professor` VALUES ('f7238cf39f0594c9fe2ef004c789f700', '汪子异', 149.26, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '7551699287', 'W6Cw6lO2rQ', 0, 0, 0, '2006-05-03 12:06:04', '2025-02-17 11:07:28');
INSERT INTO `professor` VALUES ('f7c8018aff5d1553c612731a503df707', '董睿', 237.38, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '76021835621', 'jTZSVmc0nU', 0, 0, 0, '2019-09-13 08:43:37', '2025-02-17 11:07:28');
INSERT INTO `professor` VALUES ('f7dfcb04cc83c8a57e321a1920d9d369', '邱安琪', 316.85, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '16246488734', 'SUxSn0tQWc', 0, 0, 0, '2003-05-13 18:08:43', '2025-02-17 11:07:28');
INSERT INTO `professor` VALUES ('f7ea97a12582a119ab1d7d301a4a7ed7', '孙安琪', 315.92, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '17216326965', 'vwxExA0HEw', 0, 0, 0, '2020-03-21 15:38:19', '2025-02-17 11:07:28');
INSERT INTO `professor` VALUES ('f84925c032052981d4a42ab1ef1a9100', '陆岚', 238.00, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '16616188374', 'dbvas7Uu7c', 0, 0, 0, '2023-05-22 17:32:53', '2025-02-17 11:07:28');
INSERT INTO `professor` VALUES ('f85dc1c4efa23781e676621902871ccd', '许致远', 243.70, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '17932401912', 'SZF3f228Na', 0, 0, 0, '2014-08-11 08:23:01', '2025-02-17 11:07:28');
INSERT INTO `professor` VALUES ('f874a406aa3655d8defb87c125cf8aa6', '黎震南', 327.31, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '18894860984', 'rpJt5gGXsH', 0, 0, 0, '2013-05-10 08:11:37', '2025-02-17 11:07:28');
INSERT INTO `professor` VALUES ('f8fa842cbf12f9c66306dd6d5c84d7c9', '梁璐', 142.56, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '15704151564', 'kiWx6idQcK', 0, 0, 0, '2010-07-15 03:24:14', '2025-02-17 11:07:28');
INSERT INTO `professor` VALUES ('f96b211930a3c71bf20493e273ad08ec', '何杰宏', 285.95, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '19809911435', 'vDrxZC4kBH', 0, 0, 0, '2009-09-10 14:35:33', '2025-02-17 11:07:28');
INSERT INTO `professor` VALUES ('f98a501fedd82da8d5894cb26c2fd3b9', '阎子韬', 324.10, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '2165953412', 'fAi8N71qsa', 0, 0, 0, '2015-11-26 03:58:16', '2025-02-17 11:07:28');
INSERT INTO `professor` VALUES ('f9985fc57aa161103599fcee3554b5b7', '邱宇宁', 266.71, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '19140469604', 'uMxRrSXTd4', 0, 0, 0, '2023-11-30 06:53:21', '2025-02-17 11:07:28');
INSERT INTO `professor` VALUES ('f9ced4c9657aa56d8c470a90ec722c43', '吕致远', 276.67, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '216844673', 'FhLmHmqkZY', 0, 0, 0, '2020-06-19 12:51:17', '2025-02-17 11:07:28');
INSERT INTO `professor` VALUES ('f9d1421736ba2d34e2c0d44e1ebca5e8', '史宇宁', 338.69, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '16693378416', 'aDpdXqAF3E', 0, 0, 0, '2006-12-18 10:35:57', '2025-02-17 11:07:28');
INSERT INTO `professor` VALUES ('f9ee3d48068545eddae4efd61f259bce', '孔璐', 243.60, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '19385123567', '0Ww6N3dxU8', 0, 0, 0, '2024-07-25 14:07:04', '2025-02-17 11:07:28');
INSERT INTO `professor` VALUES ('fa4f1db3e4558fb2bb63e69c8a5b69b8', '莫嘉伦', 236.70, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '14074225613', 'LkwgSHqu0F', 0, 0, 0, '2013-08-18 08:11:24', '2025-02-17 11:07:28');
INSERT INTO `professor` VALUES ('fa691de4a0fb22f26a195f4c20a315b8', '马云熙', 197.73, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '14459502473', 'vFayyDMvDZ', 0, 0, 0, '2009-12-13 23:46:26', '2025-02-17 11:07:28');
INSERT INTO `professor` VALUES ('facaedc84ab4262ad5e804d72c99a3f0', '程云熙', 458.28, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '284752296', 'RWO31TaWQS', 0, 0, 0, '2007-06-04 18:06:29', '2025-02-17 11:07:28');
INSERT INTO `professor` VALUES ('faed9cbe568d72129a5ac308e57b2074', '萧嘉伦', 159.94, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '75586082530', 'fPkIkoalpC', 0, 0, 0, '2005-04-11 16:32:22', '2025-02-17 11:07:28');
INSERT INTO `professor` VALUES ('fb06d67ac969fd52c7bfda65a8a95256', '余云熙', 463.80, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '14893631769', 'iMRTmhG8xL', 0, 0, 0, '2016-01-21 00:12:07', '2025-02-17 11:07:28');
INSERT INTO `professor` VALUES ('fb20451d902d9c7652745500b808e3a9', '梁晓明', 291.60, '5c6fed25-494b-4150-8752-e8ec293129b1', NULL, '284546456', 'S5VNQQ9dFB', 0, 0, 0, '2020-04-14 13:26:02', '2025-02-17 11:07:28');
INSERT INTO `professor` VALUES ('fb3c112b54a3f55382e7c782ab5ef3b2', '陆宇宁', 190.77, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '19054824291', 'NDHgqsZvvg', 0, 0, 0, '2010-10-26 01:25:32', '2025-02-17 11:07:28');
INSERT INTO `professor` VALUES ('fb943649b7adcc2b353ae640452febeb', '陶安琪', 427.11, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '7694709213', '03rVDWTp2Q', 0, 0, 0, '2006-06-14 23:16:34', '2025-02-17 11:07:28');
INSERT INTO `professor` VALUES ('fbab8bf2a73e1db16751386ad1977fa6', '赵杰宏', 410.24, '7f7232af-2d1a-4583-8ea5-a900a39e8583', NULL, '19355621986', 'a0dwoD7jaL', 0, 0, 0, '2015-12-25 08:35:35', '2025-02-17 11:07:28');
INSERT INTO `professor` VALUES ('fbc318de65b9c02e444b2f40fdb4125c', '向震南', 477.77, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '100174800', 'YLAKgn15xn', 0, 0, 0, '2021-12-07 03:37:46', '2025-02-17 11:07:28');
INSERT INTO `professor` VALUES ('fc0a51150ccc545c0c612894a717a74c', '姚睿', 179.94, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '19278288783', 'EeQVLQRVIO', 0, 0, 0, '2013-06-16 03:06:50', '2025-02-17 11:07:28');
INSERT INTO `professor` VALUES ('fcc8186aaeb12ce776686210be4be930', '武致远', 366.22, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '76065323279', 'PKwXe5GAHg', 0, 0, 0, '2023-04-04 16:11:42', '2025-02-17 11:07:28');
INSERT INTO `professor` VALUES ('fcd5dc0fb6dfc2e2288a3e8ac4dc8c9f', '孟嘉伦', 201.05, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', NULL, '18451536048', 'Td8xz69pcV', 0, 0, 0, '2023-11-24 23:43:14', '2025-02-17 11:07:28');
INSERT INTO `professor` VALUES ('fd58f43c8c2faab27eeff3d6271a100f', '彭詩涵', 487.49, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '16943033305', '41p1lEZxK8', 0, 0, 0, '2006-08-27 02:19:00', '2025-02-17 11:07:28');
INSERT INTO `professor` VALUES ('fdb533c810e9fb431f99b1f51c9b261e', '魏宇宁', 268.23, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '15385393139', 'fdI5kBaVbf', 0, 0, 0, '2023-10-11 17:33:43', '2025-02-17 11:07:28');
INSERT INTO `professor` VALUES ('fdb8a695b72ed364176c56e7e5c6ee9e', '李震南', 222.47, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '282403811', '8Civ0f8vWb', 0, 0, 0, '2014-03-10 11:55:39', '2025-02-17 11:07:28');
INSERT INTO `professor` VALUES ('fdcf73b049e6d5f8a54b52c22e5d556c', '蔡安琪', 420.29, 'a1316fe4-0e75-4836-a109-43b54eac692f', NULL, '13281596607', 'X9dgAjzloe', 0, 0, 0, '2014-01-10 19:40:18', '2025-02-18 20:04:25');
INSERT INTO `professor` VALUES ('fdd0d6da79c38613fb7b34bd0a15e4a8', '蔡宇宁', 157.58, '3e7a94fc-0585-4c8a-b975-03c77ee09b71', NULL, '2079975823', 'iEXiBu4W6Q', 0, 0, 0, '2002-04-01 08:18:02', '2025-02-17 11:07:28');
INSERT INTO `professor` VALUES ('fe0272b103546008cb027ce3ed27dd5c', '崔宇宁', 100.24, '8281af38-c815-439c-8c22-5e2774ffc217', NULL, '2846102514', 'TQoj3ZESTi', 0, 0, 0, '2000-11-15 20:20:28', '2025-02-17 11:07:28');
INSERT INTO `professor` VALUES ('fe24bbfc231e40eab7c838bb0ee5fcdb', '黎宇宁', 324.26, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', NULL, '17639208429', 'nVbHA770gT', 0, 0, 0, '2006-08-01 17:22:46', '2025-02-17 11:07:28');
INSERT INTO `professor` VALUES ('fe372d85e38fdaadce28b6440937d138', '彭子异', 383.92, 'c647c198-cd13-4834-b97f-d159e991092f', NULL, '16896956133', 'I1c0ipcWO7', 0, 0, 0, '2021-01-08 19:06:40', '2025-02-17 11:07:28');
INSERT INTO `professor` VALUES ('fe475e6351523da4ae184a8959bb7b50', '萧杰宏', 466.91, '0a312bd1-e988-4db7-8270-7f76b19af808', NULL, '17728055903', '0MsQ2WKdJ7', 0, 0, 0, '2000-08-06 13:25:20', '2025-02-17 11:07:28');
INSERT INTO `professor` VALUES ('fe64745cfc54bc7ee9f7602572310a41', '顾詩涵', 243.61, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', NULL, '1096457210', 'gONerc8jXD', 0, 0, 0, '2000-05-28 23:53:32', '2025-02-17 11:07:28');
INSERT INTO `professor` VALUES ('fe7dcb100dd7b38bc68be2bade2eb1d2', '廖詩涵', 205.45, '7f7232af-2d1a-4583-8ea5-a900a39e8583', 'https://video.zzi.net/Baby', '2088361622', 'wQjhTTQkM0', 0, 0, 0, '2014-10-02 16:45:48', '2006-03-05 20:36:51');
INSERT INTO `professor` VALUES ('fe92a83f47efe717c87941463baba805', '孙震南', 493.46, 'a1316fe4-0e75-4836-a109-43b54eac692f', 'http://drive.tszhinmeng8.co.jp/HealthBabyCare', '17649130307', 'RZiThAZYUk', 0, 0, 0, '2008-07-10 11:19:13', '2011-07-13 21:30:35');
INSERT INTO `professor` VALUES ('fe9504fc577348bed3e4131efa3364b8', '叶晓明', 238.33, '8281af38-c815-439c-8c22-5e2774ffc217', 'https://www.changshih.biz/VideoGames', '14453764964', 'Q51fJgNf2f', 0, 0, 0, '2012-06-20 08:02:13', '2002-10-12 00:42:40');
INSERT INTO `professor` VALUES ('fed3911ab099465d3954df5f3b518de2', '杜云熙', 199.96, '0a312bd1-e988-4db7-8270-7f76b19af808', 'http://drive.olsraymond97.jp/Handcrafts', '15520926717', '9OwuX0nBPb', 0, 0, 0, '2002-08-25 14:55:39', '2013-12-24 17:21:41');
INSERT INTO `professor` VALUES ('ff136f85cb733d6a66c10a8a14a96a76', '于秀英', 165.53, 'a1316fe4-0e75-4836-a109-43b54eac692f', 'http://video.nwilliams.info/ToolsHomeDecoration', '7556232281', 'fGz1iyYoFY', 0, 0, 0, '2003-11-23 11:03:31', '2009-02-15 10:01:01');
INSERT INTO `professor` VALUES ('ff1d8d619d7fc230afe5eaa1c02d5058', '戴杰宏', 212.44, 'c647c198-cd13-4834-b97f-d159e991092f', 'http://auth.xuzhe.com/MusicalInstrument', '7695722993', 'YILxmk8sDA', 0, 0, 0, '2006-06-28 22:47:58', '2009-04-23 01:46:43');
INSERT INTO `professor` VALUES ('ff788fd15f4cff7dd52ce0962a2e5ae6', '杨宇宁', 131.18, 'b8e8cac7-8891-4018-9c1c-a71c173c1aa2', 'http://www.he2.com/CollectiblesFineArt', '75569424700', 'CxLQmzrLnj', 0, 0, 0, '2014-07-31 07:50:47', '2000-09-26 15:08:44');
INSERT INTO `professor` VALUES ('ffabd8c36a915920261411305bc56cfb', '韦詩涵', 160.55, 'b317064d-c0e8-4cbb-a6a1-fc4257ea0f0d', 'https://www.nakayamam.info/MusicalInstrument', '7696556838', 'Ya11iqd8Zu', 0, 0, 0, '2006-11-26 17:06:31', '2017-11-20 02:43:01');
INSERT INTO `professor` VALUES ('ffe1281e9cd0e58b2dfd4895bb1cfd3b', '周秀英', 217.03, '0a312bd1-e988-4db7-8270-7f76b19af808', 'http://video.jessicanichols.us/MusicalInstrument', '1026627417', 'eqBZgUsHv4', 0, 0, 0, '2005-03-08 08:23:42', '2016-05-08 20:14:09');
INSERT INTO `professor` VALUES ('fff58721a421d53aebeed9d27e6f3a8a', '高秀英', 227.45, '274bb2e9-3a9d-4cf7-93a3-e7670d568134', 'https://image.fushing501.info/Beauty', '13766940911', '6Mp417W33u', 0, 0, 0, '2017-03-30 18:55:57', '2018-03-04 06:20:58');

-- ----------------------------
-- Table structure for user
-- ----------------------------
DROP TABLE IF EXISTS `user`;
CREATE TABLE `user`  (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '用户ID',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '用户名',
  `phone` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '用户手机号',
  `company` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '用户的单位',
  `avatar_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '用户头像路径',
  `id_card` varchar(18) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '用户身份证',
  `is_del` tinyint NOT NULL DEFAULT 0 COMMENT '是否删除，0表示未删除，1表示已删除',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '最后修改时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `phone_unique`(`phone` ASC) USING BTREE,
  INDEX `name_index`(`name` ASC) USING BTREE,
  INDEX `id_card_index`(`id_card` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '用户表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of user
-- ----------------------------
INSERT INTO `user` VALUES ('8100e5f8-fcb2-4163-aab1-a8c114ce3496', 'test', '13245678912', '萍乡学院', NULL, '37110220190624732X', 0, '2023-01-25 15:29:38', '2025-02-16 16:34:03');
INSERT INTO `user` VALUES ('a6cb18c3-17fe-4603-90b3-5f8513191f95', '蓝砚', '13982479968', '萍乡学院', NULL, '210114195009260761', 0, '2024-01-01 15:24:43', '2025-01-24 16:36:09');

SET FOREIGN_KEY_CHECKS = 1;
