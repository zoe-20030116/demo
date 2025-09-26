/*
 Navicat Premium Data Transfer

 Source Server         : mysql
 Source Server Type    : MySQL
 Source Server Version : 50731
 Source Host           : localhost:3306
 Source Schema         : design_douban_book

 Target Server Type    : MySQL
 Target Server Version : 50731
 File Encoding         : 65001

 Date: 20/04/2025 14:11:10
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for auth_group
-- ----------------------------
DROP TABLE IF EXISTS `auth_group`;
CREATE TABLE `auth_group`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `name`(`name`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of auth_group
-- ----------------------------

-- ----------------------------
-- Table structure for auth_group_permissions
-- ----------------------------
DROP TABLE IF EXISTS `auth_group_permissions`;
CREATE TABLE `auth_group_permissions`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `auth_group_permissions_group_id_permission_id_0cd325b0_uniq`(`group_id`, `permission_id`) USING BTREE,
  INDEX `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm`(`permission_id`) USING BTREE,
  CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of auth_group_permissions
-- ----------------------------

-- ----------------------------
-- Table structure for auth_permission
-- ----------------------------
DROP TABLE IF EXISTS `auth_permission`;
CREATE TABLE `auth_permission`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `auth_permission_content_type_id_codename_01ab375a_uniq`(`content_type_id`, `codename`) USING BTREE,
  CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 33 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of auth_permission
-- ----------------------------
INSERT INTO `auth_permission` VALUES (1, 'Can add log entry', 1, 'add_logentry');
INSERT INTO `auth_permission` VALUES (2, 'Can change log entry', 1, 'change_logentry');
INSERT INTO `auth_permission` VALUES (3, 'Can delete log entry', 1, 'delete_logentry');
INSERT INTO `auth_permission` VALUES (4, 'Can view log entry', 1, 'view_logentry');
INSERT INTO `auth_permission` VALUES (5, 'Can add permission', 2, 'add_permission');
INSERT INTO `auth_permission` VALUES (6, 'Can change permission', 2, 'change_permission');
INSERT INTO `auth_permission` VALUES (7, 'Can delete permission', 2, 'delete_permission');
INSERT INTO `auth_permission` VALUES (8, 'Can view permission', 2, 'view_permission');
INSERT INTO `auth_permission` VALUES (9, 'Can add group', 3, 'add_group');
INSERT INTO `auth_permission` VALUES (10, 'Can change group', 3, 'change_group');
INSERT INTO `auth_permission` VALUES (11, 'Can delete group', 3, 'delete_group');
INSERT INTO `auth_permission` VALUES (12, 'Can view group', 3, 'view_group');
INSERT INTO `auth_permission` VALUES (13, 'Can add user', 4, 'add_user');
INSERT INTO `auth_permission` VALUES (14, 'Can change user', 4, 'change_user');
INSERT INTO `auth_permission` VALUES (15, 'Can delete user', 4, 'delete_user');
INSERT INTO `auth_permission` VALUES (16, 'Can view user', 4, 'view_user');
INSERT INTO `auth_permission` VALUES (17, 'Can add content type', 5, 'add_contenttype');
INSERT INTO `auth_permission` VALUES (18, 'Can change content type', 5, 'change_contenttype');
INSERT INTO `auth_permission` VALUES (19, 'Can delete content type', 5, 'delete_contenttype');
INSERT INTO `auth_permission` VALUES (20, 'Can view content type', 5, 'view_contenttype');
INSERT INTO `auth_permission` VALUES (21, 'Can add session', 6, 'add_session');
INSERT INTO `auth_permission` VALUES (22, 'Can change session', 6, 'change_session');
INSERT INTO `auth_permission` VALUES (23, 'Can delete session', 6, 'delete_session');
INSERT INTO `auth_permission` VALUES (24, 'Can view session', 6, 'view_session');
INSERT INTO `auth_permission` VALUES (25, 'Can add book list', 7, 'add_booklist');
INSERT INTO `auth_permission` VALUES (26, 'Can change book list', 7, 'change_booklist');
INSERT INTO `auth_permission` VALUES (27, 'Can delete book list', 7, 'delete_booklist');
INSERT INTO `auth_permission` VALUES (28, 'Can view book list', 7, 'view_booklist');
INSERT INTO `auth_permission` VALUES (29, 'Can add user', 8, 'add_user');
INSERT INTO `auth_permission` VALUES (30, 'Can change user', 8, 'change_user');
INSERT INTO `auth_permission` VALUES (31, 'Can delete user', 8, 'delete_user');
INSERT INTO `auth_permission` VALUES (32, 'Can view user', 8, 'view_user');

-- ----------------------------
-- Table structure for auth_user
-- ----------------------------
DROP TABLE IF EXISTS `auth_user`;
CREATE TABLE `auth_user`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `password` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `last_login` datetime(6) NULL DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `first_name` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `last_name` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `email` varchar(254) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `username`(`username`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of auth_user
-- ----------------------------
INSERT INTO `auth_user` VALUES (1, 'pbkdf2_sha256$390000$AhztWndo0hStEvAIDrrfZc$KG9aBMYR03fK5bDspPEOVkDv/L3knW4N9pBv++y5dv8=', '2024-11-29 05:58:53.793697', 1, 'admin', '', '', '666666@qq.com', 1, 1, '2024-11-29 05:58:41.973498');
INSERT INTO `auth_user` VALUES (2, 'pbkdf2_sha256$216000$4OsIvVS8XOU6$mQB7tv/CuShKCphZzHfeCvMu5WR0eyo0Z14pW+yiw6U=', '2024-12-21 13:31:49.192774', 1, '1', '', '', '', 1, 1, '2024-12-15 06:16:17.738342');

-- ----------------------------
-- Table structure for auth_user_groups
-- ----------------------------
DROP TABLE IF EXISTS `auth_user_groups`;
CREATE TABLE `auth_user_groups`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `auth_user_groups_user_id_group_id_94350c0c_uniq`(`user_id`, `group_id`) USING BTREE,
  INDEX `auth_user_groups_group_id_97559544_fk_auth_group_id`(`group_id`) USING BTREE,
  CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of auth_user_groups
-- ----------------------------

-- ----------------------------
-- Table structure for auth_user_user_permissions
-- ----------------------------
DROP TABLE IF EXISTS `auth_user_user_permissions`;
CREATE TABLE `auth_user_user_permissions`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq`(`user_id`, `permission_id`) USING BTREE,
  INDEX `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm`(`permission_id`) USING BTREE,
  CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of auth_user_user_permissions
-- ----------------------------

-- ----------------------------
-- Table structure for booklist
-- ----------------------------
DROP TABLE IF EXISTS `booklist`;
CREATE TABLE `booklist`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `bookId` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `tag` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `cover` varchar(2555) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `author` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `press` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `year` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `pageNum` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `price` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `rate` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `startList` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `summary` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `detailLink` varchar(2555) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `createTime` varchar(2555) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `comment_len` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `commentList` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `bookId`(`bookId`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of booklist
-- ----------------------------
INSERT INTO `booklist` VALUES (1, '9787572608582', '小说', '长安的荔枝', 'https://img3.doubanio.com/view/subject/s/public/s34327482.jpg', '马伯庸', ' 湖南文艺出版社 ', ' 2022-10 ', '224', '45', '8.5', '[44.4, 45.3, 9.6, 0.6, 0.2]', '大唐天宝十四年，长安城的小吏李善德突然接到一个任务：要在贵妃诞日之前，从岭南运来新鲜荔枝。荔枝“一日色变，两日香变，三日味变”，而岭南距长安五千余里，山水迢迢，这是个不可能完成的任务，可为了家人，李善德决心放手一搏：“就算失败，我也想知道，自己倒在距离终点多远的地方。” 《长安的荔枝》是马伯庸备受好评的历史小说。 唐朝诗人杜牧的一句“一骑红尘妃子笑，无人知是荔枝来”一千多年来引发了人们的无限遐想，但鲜荔枝的保鲜时限仅有三天，这场跨越五千余里的传奇转运之旅究竟是如何达成的，谁让杨贵妃在长安吃到了来自岭南的鲜荔枝？作者马伯庸就此展开了一场脑洞非常大的想象。 沿袭马伯庸写作一贯以来的时空紧张感，不仅让读者看到了小人物的乱世生存之道，也感受到了事在人为的热血奋斗。随书附赠“荔枝鲜转运舆图”。 ★ 编辑推荐 唐朝诗人杜牧的一句“一骑红尘妃子笑，无人知是荔枝来”... 大唐天宝十四年，长安城的小吏李善德突然接到一个任务：要在贵妃诞日之前，从岭南运来新鲜荔枝。荔枝“一日色变，两日香变，三日味变”，而岭南距长安五千余里，山水迢迢，这是个不可能完成的任务，可为了家人，李善德决心放手一搏：“就算失败，我也想知道，自己倒在距离终点多远的地方。” 《长安的荔枝》是马伯庸备受好评的历史小说。 唐朝诗人杜牧的一句“一骑红尘妃子笑，无人知是荔枝来”一千多年来引发了人们的无限遐想，但鲜荔枝的保鲜时限仅有三天，这场跨越五千余里的传奇转运之旅究竟是如何达成的，谁让杨贵妃在长安吃到了来自岭南的鲜荔枝？作者马伯庸就此展开了一场脑洞非常大的想象。 沿袭马伯庸写作一贯以来的时空紧张感，不仅让读者看到了小人物的乱世生存之道，也感受到了事在人为的热血奋斗。随书附赠“荔枝鲜转运舆图”。 ★ 编辑推荐 唐朝诗人杜牧的一句“一骑红尘妃子笑，无人知是荔枝来”惹得世人艳羡杨贵妃上千年，但其中的荔枝是如何从五千余里外的岭南运送到长安城的，却鲜有史书详细记载，脑洞大开的马伯庸以此为蓝本构建了一个大唐社畜李善德拼尽全力做项目的故事，虽是历史小说，读者却能从中看到自己的生活影子，大城市买房落脚、职场情商博弈、不得已的违规逾矩等，小人物的挣扎是那么相似。一项将鲜荔枝运逾千里之距的艰难差事，以微观人事折射大唐宏观社会。 这部口碑非常好的历史小说只花了11天写就，小说刚一连载就获得了广大读者的好评，被数万人点评为神作，推荐值高达96%。微博、抖音、小红书和今日头条，海量读者自发评论和衍生二创。 本书小开本双封设计，随书附赠“荔枝鲜转运舆图”折页插图一张。 ★ 媒体推荐 马伯庸把他对历史的熟稔与现实关怀结合在一起，使得文笔能直击人的内心。写的是古人，却经常让我们看到自己。这部《长安的荔枝》就是如此。 ——陕西师范大学历史文化学院教授 于赓哲', 'https://book.douban.com/subject/36104107/', '2025-04-20 13:20:50', '232797', '[{\"userName\": \"\\u9047\\u5230\\u56f0\\u96be\\u7761\\u5927\\u89c9\", \"start\": 2, \"bookId\": 0, \"userId\": 3, \"createTime\": \"2022-10-18\", \"content\": [\"\\u6691\\u5047\\u770b\\u7684 \\u770b\\u5230\\u8fd9\\u4e2a\\u4e2d\\u5e74\\u7537\\u4eba\\u63cf\\u5199\\u4ed6\\u5e74\\u8f7b\\u7684\\u65f6\\u5019\\u59bb\\u5b50\\u5c11\\u5973\\u7684\\u4f53\\u9999\\u548c\\u8eab\\u8eaf\\u7684\\u65f6\\u5019\\u771f\\u7684\\u89c2\\u611f\\u4e0d\\u8212\\u670d\\uff0c\\u5305\\u62ec\\u90a3\\u4e2a\\u5c11\\u6c11\\u5c11\\u5973\\u2026\\u2026\\u4e2d\\u5e74\\u7537\\u4eba\\u4f60\\u4eec\\u7684yy\\u771f\\u7684\\u4ece\\u672a\\u505c\\u6b62\\uff0c\\u65e0\\u8bba\\u5728\\u4ec0\\u4e48\\u9898\\u6750\\u4e0a\\u90fd\\u653e\\u4e0d\\u4e0b\\u8fd9\\u79cd\\u7f57\\u66fc\\u8482\\u514b\\u5462\\u2026\\u2026\"], \"use\": 140, \"location\": \"\\u52a0\\u62ff\\u5927\"}, {\"userName\": \"\\u75d8\\u75d8\\u7684\\u9752\\u6625\", \"start\": 3, \"bookId\": 0, \"userId\": 29, \"createTime\": \"2022-11-10\", \"content\": [\"\\u770b\\u7740\\u603b\\u89c9\\u5f97\\u66f4\\u50cf\\u7535\\u5f71\\u8349\\u7a3f\"], \"use\": 106, \"location\": \"\\u5317\\u4eac\"}, {\"userName\": \"\\u6d77\\u4e0a\", \"start\": 5, \"bookId\": 0, \"userId\": 49, \"createTime\": \"2024-04-18\", \"content\": [\"\\u4e00\\u6c14\\u5475\\u6210\\uff0c\\u8bfb\\u5f97\\u6211\\u70ed\\u8840\\u6cb8\\u817e\\u53c8\\u4e00\\u7247\\u51b0\\u51c9\\u3002\"], \"use\": 178, \"location\": \"\\u6c5f\\u82cf\"}, {\"userName\": \"\\u53f6\\u7eb8\\u541b\", \"start\": 4, \"bookId\": 0, \"userId\": 90, \"createTime\": \"2023-07-25\", \"content\": [\"\\u770b\\u5b8c\\u89c9\\u5f97\\u201c\\u4e00\\u9a91\\u7ea2\\u5c18\\u5983\\u5b50\\u7b11\\u201d\\u771f\\u662f\\u4e00\\u573a\\u95f9\\u5267\\uff0c\\u5b98\\u573a\\u91cc\\u7684\\u5c14\\u865e\\u6211\\u8bc8\\uff0c\\u591a\\u5c11\\u4eba\\u524d\\u7ee7\\u540e\\u8d74\\u7d2f\\u6b7b\\u9014\\u4e2d\\u3002\\u770b\\u5230\\u628a\\u4e09\\u5341\\u4ea9\\u8354\\u679d\\u8001\\u6811\\u5168\\u780d\\u4e86\\uff0c\\u6700\\u540e\\u53ea\\u6709\\u4e24\\u7fc1\\u6210\\u529f\\u9001\\u8fbe\\u65f6\\uff0c\\u672c\\u852c\\u679c\\u4ece\\u4e1a\\u4eba\\u5458\\u771f\\u662f\\u5fc3\\u75db\\u554a\\u3002\\u8fd9\\u672c\\u5c0f\\u8bf4\\u6709\\u70b9\\u9ed1\\u8272\\u5e7d\\u9ed8\\u7684\\u610f\\u601d\\uff0c\\u611f\\u89c9\\u5f88\\u9002\\u5408\\u5f71\\u89c6\\u5316\\u3002\"], \"use\": 182, \"location\": \"\\u9655\\u897f\"}, {\"userName\": \"\\u6211\\u662f\\u534a\\u4e2a\\u5927\\u5934\", \"start\": 3, \"bookId\": 0, \"userId\": 85, \"createTime\": \"2022-12-13\", \"content\": [\"\\u4e00\\u672c\\u5c0f\\u5c0f\\u7684\\u4e66\\uff0c\\u5f88\\u5feb\\u5c31\\u8bfb\\u5b8c\\u300221\\u4e16\\u7eaa\\u7684\\u4eca\\u5929\\uff0c\\u56fd\\u4f01\\u5de5\\u4f5c\\u7684\\u672c\\u4eba\\u5bf9\\u674e\\u5584\\u5fb7\\u7684\\u7ecf\\u5386\\u611f\\u540c\\u8eab\\u53d7\\u3002\"], \"use\": 591, \"location\": \"\\u4e0a\\u6d77\"}]');
INSERT INTO `booklist` VALUES (2, '9787572610912', '小说', '太白金星有点烦', 'https://img9.doubanio.com/view/subject/s/public/s34544956.jpg', '马伯庸', ' 湖南文艺出版社 ', ' 2023-6 ', '276', '45', '9.0', '[61.7, 31.7, 5.8, 0.5, 0.2]', '太白金星李长庚最近有点烦。 天庭和西天联合推出了“西天取经”的重大项目，他受命策划九九八十一难，确保唐僧能安全走完流程，平稳取经成佛。老神仙本以为一切尽在掌控中，谁知天大的麻烦才刚刚开始：费用报销、工作汇报、人事安排、各路大仙塞来的条子、各地妖怪暗藏的心思，捋不出的千头万缕，做不完的琐碎繁杂……当大闹天宫的真相重新浮出水面，牵扯出无数因果，李长庚发觉自己成就金仙的道路越加渺茫。 【编辑推荐】 这是每一个成年人应该重读的西游故事。 太白金星李长庚最近有点烦。天庭和西天联合推出了“西天取经”的重大项目，他受命策划九九八十一难，确保项目无虞。老神仙本以为一切尽在掌控中，谁知天大的麻烦才刚刚开始。 项目过程中，如何报销活动费用？如何写工作汇报？如何平衡不同上级的诉求？如何应对突发状况？如何解决人事纠纷？一系列问题在不改变经典著作《西游记》结局的基础上展开了丰... 太白金星李长庚最近有点烦。 天庭和西天联合推出了“西天取经”的重大项目，他受命策划九九八十一难，确保唐僧能安全走完流程，平稳取经成佛。老神仙本以为一切尽在掌控中，谁知天大的麻烦才刚刚开始：费用报销、工作汇报、人事安排、各路大仙塞来的条子、各地妖怪暗藏的心思，捋不出的千头万缕，做不完的琐碎繁杂……当大闹天宫的真相重新浮出水面，牵扯出无数因果，李长庚发觉自己成就金仙的道路越加渺茫。 【编辑推荐】 这是每一个成年人应该重读的西游故事。 太白金星李长庚最近有点烦。天庭和西天联合推出了“西天取经”的重大项目，他受命策划九九八十一难，确保项目无虞。老神仙本以为一切尽在掌控中，谁知天大的麻烦才刚刚开始。 项目过程中，如何报销活动费用？如何写工作汇报？如何平衡不同上级的诉求？如何应对突发状况？如何解决人事纠纷？一系列问题在不改变经典著作《西游记》结局的基础上展开了丰富有趣的职场生态，即便李长庚锦囊无数，也不免常常陷入焦虑。 都说神仙要“超脱因果，太上忘情”，都说不要在职场里动感情，太白金星却说，“很多人间执念我们无法理解，但不代表那些痛苦就不存在。”即使得了“仙”“佛”之号，依旧抛不下一个人字，有人，就有抛不下的牵挂、因果与苦乐得失。 打碎无意义的追逐，才是真的得道。 延续《长安的荔枝》小开本双封设计，随书附10张著名画家施晓颉所绘创意插图。 【媒体推荐】 地下取经队伍降妖除魔百般威武，天上神界仙界各怀心思斗智斗勇。现代视角另类演绎西游故事，就算成仙也得讲究职场智慧。 ——《收获》杂志', 'https://book.douban.com/subject/36328704/', '2025-04-20 13:20:51', '124816', '[{\"userName\": \"\\u534a\\u751f\\u4e0d\\u719f\", \"start\": 4, \"bookId\": 1, \"userId\": 81, \"createTime\": \"2024-05-03\", \"content\": [\"\\u884c\\u6587\\u6d41\\u7545\\u3002\\u6700\\u641e\\u7b11\\u7684\\u662f\\u725b\\u90ce\\u7ec7\\u5973\\u88ab\\u7f5a\\u6bcf\\u5e74\\u76f8\\u4f1a\\u4e00\\u6b21\\uff0c\\u5929\\u4e0a\\u4e00\\u65e5\\uff0c\\u4eba\\u95f4\\u4e00\\u5e74\\uff0c\\u4e8e\\u662f\\u7ec7\\u5973\\u6bcf\\u5929\\u51c6\\u70b9\\u4e0b\\u73ed\\u53bb\\u89c1\\u8001\\u516c\\uff0c\\u7b11\\u6b7b\\u3002\"], \"use\": 531, \"location\": \"\\u6cb3\\u5357\"}, {\"userName\": \"\\u6127\\u53f2\\u6c0f\", \"start\": 5, \"bookId\": 1, \"userId\": 21, \"createTime\": \"2023-07-08\", \"content\": [\"\\u6211\\u53bb\\u5730\\u4e0b\\u4e00\\u8d9f\\uff0c\\u54ea\\u6015\\u641c\\u904d\\u6574\\u4e2a\\u5730\\u5e9c\\uff0c\\u4e5f\\u8981\\u5bfb\\u56de\\u516d\\u8033\\u7684\\u9b42\\u9b44\\u3002\\u5b83\\u53ea\\u6709\\u9b42\\u9b44\\uff0c\\u6211\\u53ea\\u6709\\u8eaf\\u58f3\\uff0c\\u6b63\\u597d\\u8fd8\\u5b83\\u4e00\\u6bb5\\u56e0\\u679c\"], \"use\": 459, \"location\": \"\\u4e2d\\u56fd\\u9999\\u6e2f\"}, {\"userName\": \"\\u4e54\\u5cf0\", \"start\": 4, \"bookId\": 1, \"userId\": 17, \"createTime\": \"2023-10-01\", \"content\": [\"\\u786e\\u5b9e\\u8be5\\u9a6c\\u4f2f\\u5eb8\\u53d1\\u8d22\\u3002\"], \"use\": 984, \"location\": \"\\u56db\\u5ddd\"}, {\"userName\": \"kachikaLingling\", \"start\": 4, \"bookId\": 1, \"userId\": 19, \"createTime\": \"2024-04-22\", \"content\": [\"\\u4f53\\u5236\\u5185\\u793e\\u755c\\u770b\\u5f97\\u6211\\u597d\\u7d2f\\u2026\\u611f\\u89c9\\u5728\\u52a0\\u73ed\"], \"use\": 148, \"location\": \"\\u56db\\u5ddd\"}, {\"userName\": \"\\u591a\\u52a0\\u829d\\u58eb\", \"start\": 5, \"bookId\": 1, \"userId\": 13, \"createTime\": \"2024-04-25\", \"content\": [\"\\u201c\\u4ed6\\u662f\\u88ab\\u9547\\u524d\\u6124\\u6012\\u7684\\u6211\\uff0c\\u6211\\u662f\\u6b7b\\u5fc3\\u540e\\u82df\\u6d3b\\u7684\\u4ed6\\u3002\\u201d\"], \"use\": 495, \"location\": \"\\u5c71\\u4e1c\"}]');
INSERT INTO `booklist` VALUES (3, '9787572616099', '小说', '食南之徒', 'https://img3.doubanio.com/view/subject/s/public/s34823157.jpg', '马伯庸', ' 湖南文艺出版社 ', ' 2024-4-1 ', '269', '56', '8.2', '[37.0, 47.8, 14.1, 0.9, 0.2]', '【内容简介】 最贪吃的大汉使者唐蒙， 来到了最会吃的南越之国。 这里食材丰富，简直就是饕餮之徒的梦想之地。然而，在美食背后，却涌动着南北对峙、族群隔阂、权位争斗、国策兴废……种种波谲云诡，竟比岭南食材的风味更加复杂。 这个懒散的大汉使者，身陷岭南的政争漩涡。他唯 一能信赖的伙伴，只有食物；唯一的破局之法，只有追求极致美食的心。 谁都没想到，那一缕微妙滋味，竟关乎大汉与南越国运，乃至于整个中华版图…… 【编辑推荐】 《食南之徒》是马伯庸2024年全新长篇历史小说。贪吃的汉使唐蒙来到饕餮圣地南越，没想到卷入南越宫廷的政争之中，南北对峙、族群隔阂、权位争斗、国策兴废……时局波谲云密，他能信赖的只有美食，能够破局的也只有那颗追求极致美食的心。更没人想到，唐蒙敏感的味觉竟然拓展了大汉对中华版图的认知…… 美食不会骗人，每个人在它面前，都会露出本性。 1.马伯庸... 【内容简介】 最贪吃的大汉使者唐蒙， 来到了最会吃的南越之国。 这里食材丰富，简直就是饕餮之徒的梦想之地。然而，在美食背后，却涌动着南北对峙、族群隔阂、权位争斗、国策兴废……种种波谲云诡，竟比岭南食材的风味更加复杂。 这个懒散的大汉使者，身陷岭南的政争漩涡。他唯 一能信赖的伙伴，只有食物；唯一的破局之法，只有追求极致美食的心。 谁都没想到，那一缕微妙滋味，竟关乎大汉与南越国运，乃至于整个中华版图…… 【编辑推荐】 《食南之徒》是马伯庸2024年全新长篇历史小说。贪吃的汉使唐蒙来到饕餮圣地南越，没想到卷入南越宫廷的政争之中，南北对峙、族群隔阂、权位争斗、国策兴废……时局波谲云密，他能信赖的只有美食，能够破局的也只有那颗追求极致美食的心。更没人想到，唐蒙敏感的味觉竟然拓展了大汉对中华版图的认知…… 美食不会骗人，每个人在它面前，都会露出本性。 1.马伯庸2024年全新长篇历史小说。 2.西汉“吃货”唐蒙出使南越，从“躺平”到“趟平”的故事。 3.一味不知原料的酱料，一枚原生北土的枣核，勾连出中华版图变迁的一段隐秘传奇，西南丝绸之路开拓史竟也由此展开。 4.知名画家施晓颉绘制封面，随书附赠五折六联全彩明信片插图。', 'https://book.douban.com/subject/36710597/', '2025-04-20 13:20:53', '40615', '[{\"userName\": \"\\u9e3f\\u9e23\", \"start\": 3, \"bookId\": 2, \"userId\": 95, \"createTime\": \"2024-05-06\", \"content\": [\"\\u9a6c\\u4f2f\\u5eb8\\u7075\\u6027\\u5341\\u8db3\\uff0c\\u4f46\\u7f3a\\u4e4f\\u4e00\\u70b9\\u8010\\u6027\\u3002\\u4ed6\\u4f1a\\u4e3a\\u4e00\\u4e2a\\u70b9\\u5b50\\u5174\\u594b\\uff0c\\u4f46\\u5f53\\u636e\\u6b64\\u5c55\\u5f00\\u4e00\\u6bb5\\u6545\\u4e8b\\u65f6\\uff0c\\u4f60\\u4f1a\\u660e\\u663e\\u611f\\u89c9\\u5230\\u4ed6\\u7684\\u6577\\u884d\\u548c\\u4e0d\\u8010\\u70e6\\u3002\\u662f\\u7684\\uff0c\\u9a6c\\u4f2f\\u5eb8\\u5176\\u5b9e\\u5e76\\u4e0d\\u559c\\u6b22\\u8bb2\\u6545\\u4e8b\\u3002\\u4ed6\\u6700\\u597d\\u7684\\u8fd8\\u662f\\u300a\\u592a\\u767d\\u91d1\\u661f\\u6709\\u70b9\\u70e6\\u300b\\u8fd9\\u79cd\\u901a\\u4f53\\u8f7b\\u76c8\\u3001\\u5145\\u6ee1\\u4e86\\u8111\\u6d1e\\u548c\\u73a9\\u7b11\\u7684\\u5c0f\\u8bf4\\u3002\"], \"use\": 200, \"location\": \"\\u6cb3\\u5317\"}, {\"userName\": \"tomsheep\", \"start\": 4, \"bookId\": 2, \"userId\": 11, \"createTime\": \"2024-05-25\", \"content\": [\"\\u9a6c\\u4f2f\\u5eb8\\u7684\\u201c\\u884c\\u6d3b\\u201d\\uff0c\\u4ed6\\u5df2\\u7ecf\\u53ef\\u4ee5\\u6279\\u91cf\\u751f\\u4ea7\\u8fd9\\u7c7b\\u5c0f\\u8bf4\\u4e86\\u2014\\u2014\\u4ece\\u5386\\u53f2\\u7684\\u53ea\\u8a00\\u7247\\u8bed\\u51fa\\u53d1\\uff0c\\u6784\\u5efa\\u4e00\\u4e2a\\u8111\\u6d1e\\uff08\\u67b8\\u9171\\u5546\\u8def\\u5e2e\\u52a9\\u5e73\\u5b9a\\u5357\\u8d8a\\uff09\\uff0c\\u56f4\\u7ed5\\u8fd9\\u4e2a\\u8111\\u6d1e\\u7f16\\u7ec7\\u4e00\\u7cfb\\u5217\\u60ac\\u7591\\u60c5\\u8282\\uff08\\u6b66\\u738b\\u4e4b\\u6b7b\\uff0c\\u67b8\\u9171\\u6765\\u5386\\uff09\\uff0c\\u8f85\\u4ee5\\u4e30\\u5bcc\\u7684\\u6742\\u5b66\\uff08\\u672c\\u4e66\\u7684\\u5730\\u7406\\u3001\\u690d\\u7269\\u3001\\u70f9\\u996a\\u7b49\\uff09\\uff0c\\u4ee5\\u53ca\\u8fd0\\u7528\\u81ea\\u5982\\u7684\\u5386\\u53f2\\u5f71\\u5c04\\u5b66\\uff08\\u756a\\u79ba\\u6545\\u4e8b\\uff0c\\u53f0\\u5317\\u73b0\\u72b6\\uff09\\uff0c\\u8ba9\\u5b83\\u53d8\\u6210\\u4e00\\u4e2a\\u6709\\u8da3\\u7684\\u6545\\u4e8b\\u3002\\u8fd9\\u79cd\\u6a21\\u5f0f\\u7684\\u4ea7\\u91cf\\u548c\\u8d28\\u91cf\\u90fd\\u4e0d\\u4f4e\\uff0c\\u4f46\\u6311\\u5254\\u4e00\\u70b9\\uff0c\\u6211\\u8fd8\\u662f\\u66f4\\u671f\\u5f85\\u9a6c\\u4eb2\\u738b\\u80fd\\u8df3\\u51fa\\u521b\\u4f5c\\u8212\\u9002\\u533a\\uff0c\\u5199\\u51fa\\u5267\\u60c5\\u548c\\u4eba\\u7269\\u90fd\\u66f4\\u9971\\u6ee1\\u7684\\u4f20\\u4e16\\u4e4b\\u4f5c\\uff08\\u518d\\u590d\\u8bfb\\u4e00\\u4e0b...\", \"\\u9a6c\\u4f2f\\u5eb8\\u7684\\u201c\\u884c\\u6d3b\\u201d\\uff0c\\u4ed6\\u5df2\\u7ecf\\u53ef\\u4ee5\\u6279\\u91cf\\u751f\\u4ea7\\u8fd9\\u7c7b\\u5c0f\\u8bf4\\u4e86\\u2014\\u2014\\u4ece\\u5386\\u53f2\\u7684\\u53ea\\u8a00\\u7247\\u8bed\\u51fa\\u53d1\\uff0c\\u6784\\u5efa\\u4e00\\u4e2a\\u8111\\u6d1e\\uff08\\u67b8\\u9171\\u5546\\u8def\\u5e2e\\u52a9\\u5e73\\u5b9a\\u5357\\u8d8a\\uff09\\uff0c\\u56f4\\u7ed5\\u8fd9\\u4e2a\\u8111\\u6d1e\\u7f16\\u7ec7\\u4e00\\u7cfb\\u5217\\u60ac\\u7591\\u60c5\\u8282\\uff08\\u6b66\\u738b\\u4e4b\\u6b7b\\uff0c\\u67b8\\u9171\\u6765\\u5386\\uff09\\uff0c\\u8f85\\u4ee5\\u4e30\\u5bcc\\u7684\\u6742\\u5b66\\uff08\\u672c\\u4e66\\u7684\\u5730\\u7406\\u3001\\u690d\\u7269\\u3001\\u70f9\\u996a\\u7b49\\uff09\\uff0c\\u4ee5\\u53ca\\u8fd0\\u7528\\u81ea\\u5982\\u7684\\u5386\\u53f2\\u5f71\\u5c04\\u5b66\\uff08\\u756a\\u79ba\\u6545\\u4e8b\\uff0c\\u53f0\\u5317\\u73b0\\u72b6\\uff09\\uff0c\\u8ba9\\u5b83\\u53d8\\u6210\\u4e00\\u4e2a\\u6709\\u8da3\\u7684\\u6545\\u4e8b\\u3002\\u8fd9\\u79cd\\u6a21\\u5f0f\\u7684\\u4ea7\\u91cf\\u548c\\u8d28\\u91cf\\u90fd\\u4e0d\\u4f4e\\uff0c\\u4f46\\u6311\\u5254\\u4e00\\u70b9\\uff0c\\u6211\\u8fd8\\u662f\\u66f4\\u671f\\u5f85\\u9a6c\\u4eb2\\u738b\\u80fd\\u8df3\\u51fa\\u521b\\u4f5c\\u8212\\u9002\\u533a\\uff0c\\u5199\\u51fa\\u5267\\u60c5\\u548c\\u4eba\\u7269\\u90fd\\u66f4\\u9971\\u6ee1\\u7684\\u4f20\\u4e16\\u4e4b\\u4f5c\\uff08\\u518d\\u590d\\u8bfb\\u4e00\\u4e0b\\uff0c\\u6211\\u89c9\\u5f97\\u300a\\u98ce\\u8d77\\u9647\\u897f\\u300b\\u662f\\u4e00\\u4e2a\\u6807\\u6746\\uff09\\uff0c\\u73b0\\u5728\\u7684\\u884c\\u6d3b\\u6d41\\u6c34\\u7ebf\\u75d5\\u8ff9\\u592a\\u91cd\\uff0c\\u4e3a\\u4e86\\u8fd9\\u70b9\\u918b\\uff08\\u8111\\u6d1e\\uff09\\u624d\\u5305\\u7684\\u997a\\u5b50\\uff08\\u6545\\u4e8b\\u548c\\u4eba\\u7269\\uff09\", \"(\", \")\"], \"use\": 90, \"location\": \"\\u5317\\u4eac\"}, {\"userName\": \"\\u53ef\\u7231\\u4e00\\u4e00\\u8036\", \"start\": 4, \"bookId\": 2, \"userId\": 30, \"createTime\": \"2024-04-30\", \"content\": [\"\\u76f8\\u8f83\\u4e8e\\u300a\\u592a\\u767d\\u91d1\\u661f\\u6709\\u70b9\\u70e6\\u300b\\u7684\\u60ca\\u8273\\uff0c\\u8fd9\\u672c\\u300a\\u98df\\u5357\\u4e4b\\u5f92\\u300b\\u867d\\u6545\\u4e8b\\u4ecd\\u65e7\\u5728\\u7ebf\\uff0c\\u4f46\\u5df2\\u7ecf\\u843d\\u5165\\u201c\\u7c7b\\u578b\\u7247\\u201d\\u7684\\u7aa0\\u81fc\\u4e86\\u3002\\u770b\\u65f6\\u602a\\u6000\\u7591\\u9a6c\\u4f2f\\u5eb8\\u6709\\u56e2\\u961f\\u4ee3\\u5199\\u7684\\uff0c\\u6545\\u4e8b\\u8d77\\u6e90\\u53ca\\u5185\\u6838\\u867d\\u4ecd\\u662f\\u9a6c\\u4eb2\\u738b\\u98ce\\u683c\\uff0c\\u4f46\\u8868\\u8fbe\\u8bed\\u8a00\\u6108\\u53d1\\u5de5\\u5320\\u6c14\\uff0c\\u8d77\\u627f\\u8f6c\\u5408\\u72b9\\u80dc\\u3001\\u97ad\\u8f9f\\u5165\\u91cc\\u5076\\u89c1\\uff0c\\u4f46\\u7f3a\\u5c11\\u4e86\\u8fc7\\u5f80\\u53d9\\u4e8b\\u98ce\\u683c\\u4e2d\\u6325\\u6d12\\u7684\\u7075\\u52a8\\u4e0e\\u610f\\u6c14\\u3002\\u624d\\u534e\\u4ecd\\u65e7\\uff0c\\u4ed6\\u662f\\u975e\\u5e38\\u5584\\u4e8e\\u8bb2\\u6545\\u4e8b\\u7684\\uff0c\\u5c24\\u5176\\u4ee5\\u9c9c\\u6d3b\\u7684\\u5c0f\\u4eba\\u7269\\u52fe\\u8fde\\u8d77\\u5927\\u65f6\\u4ee3\\uff0c\\u63ed\\u5f00\\u88ab\\u5b8f\\u5927\\u53d9\\u4e8b\\u6240\\u906e\\u853d\\u7684\\u8747\\u8425\\u72d7\\u82df\\uff0c\\u523b\\u753b\\u51fa\\u662f\\u5386\\u53f2\\u4e5f\\u662f\\u73b0\\u5728\\u5207\\u8eab\\u4e8e\\u6211\\u7b49\\u5c0f\\u4eba\\u7269\\u7684\\u4f17\\u751f\\u76f8\\uff1b\\u4f46\\u9b3c\\u7075\\u7cbe\\u602a\\u4e4b...\", \"\\u76f8\\u8f83\\u4e8e\\u300a\\u592a\\u767d\\u91d1\\u661f\\u6709\\u70b9\\u70e6\\u300b\\u7684\\u60ca\\u8273\\uff0c\\u8fd9\\u672c\\u300a\\u98df\\u5357\\u4e4b\\u5f92\\u300b\\u867d\\u6545\\u4e8b\\u4ecd\\u65e7\\u5728\\u7ebf\\uff0c\\u4f46\\u5df2\\u7ecf\\u843d\\u5165\\u201c\\u7c7b\\u578b\\u7247\\u201d\\u7684\\u7aa0\\u81fc\\u4e86\\u3002\\u770b\\u65f6\\u602a\\u6000\\u7591\\u9a6c\\u4f2f\\u5eb8\\u6709\\u56e2\\u961f\\u4ee3\\u5199\\u7684\\uff0c\\u6545\\u4e8b\\u8d77\\u6e90\\u53ca\\u5185\\u6838\\u867d\\u4ecd\\u662f\\u9a6c\\u4eb2\\u738b\\u98ce\\u683c\\uff0c\\u4f46\\u8868\\u8fbe\\u8bed\\u8a00\\u6108\\u53d1\\u5de5\\u5320\\u6c14\\uff0c\\u8d77\\u627f\\u8f6c\\u5408\\u72b9\\u80dc\\u3001\\u97ad\\u8f9f\\u5165\\u91cc\\u5076\\u89c1\\uff0c\\u4f46\\u7f3a\\u5c11\\u4e86\\u8fc7\\u5f80\\u53d9\\u4e8b\\u98ce\\u683c\\u4e2d\\u6325\\u6d12\\u7684\\u7075\\u52a8\\u4e0e\\u610f\\u6c14\\u3002\\u624d\\u534e\\u4ecd\\u65e7\\uff0c\\u4ed6\\u662f\\u975e\\u5e38\\u5584\\u4e8e\\u8bb2\\u6545\\u4e8b\\u7684\\uff0c\\u5c24\\u5176\\u4ee5\\u9c9c\\u6d3b\\u7684\\u5c0f\\u4eba\\u7269\\u52fe\\u8fde\\u8d77\\u5927\\u65f6\\u4ee3\\uff0c\\u63ed\\u5f00\\u88ab\\u5b8f\\u5927\\u53d9\\u4e8b\\u6240\\u906e\\u853d\\u7684\\u8747\\u8425\\u72d7\\u82df\\uff0c\\u523b\\u753b\\u51fa\\u662f\\u5386\\u53f2\\u4e5f\\u662f\\u73b0\\u5728\\u5207\\u8eab\\u4e8e\\u6211\\u7b49\\u5c0f\\u4eba\\u7269\\u7684\\u4f17\\u751f\\u76f8\\uff1b\\u4f46\\u9b3c\\u7075\\u7cbe\\u602a\\u4e4b\\u611f\\u4e0d\\u518d\\uff0c\\u4ed6\\u4e4b\\u524d\\u7684\\u4f5c\\u54c1\\u5df2\\u7136\\u5341\\u5206\\u5177\\u6709\\u753b\\u9762\\u611f\\uff0c\\u4f46\\u8fd9\\u672c\\u4e66\\u6216\\u8bb8\\u662f\\u4e3a\\u4e86\\u5f71\\u89c6\\u5316\\u76ee\\u7684\\u800c\\u4f5c\\u5427\\uff0c\\u65e0\\u8bba\\u5f62\\u5bb9\\u523b\\u753b\\u3001\\u8fd8\\u662f\\u60c5\\u8282\\u8f6c\\u6362\\u90fd\\u662f\\u8fc7\\u4e8e\\u89c6\\u89c9\\u5316\\u4e86\\uff0c\\u800c\\u7f3a\\u5c11\\u90a3\\u79cd\\u987b\\u5482\\u6478\\u4f53\\u5473\\u7684\\u6587\\u5b66\\u6027\\u3002\\u6240\\u4ee5\\u662f\\u4e2a\\u6108\\u53d1\\u5546\\u4e1a\\u5316\\u7684\\u5c0f\\u8bf4\\u5bb6\\uff0c\\u8bb2\\u5f97\\u597d\\u6545\\u4e8b\\uff0c\\u4f46\\u79bb\\u6587\\u5b66\\u5bb6\\u6108\\u53d1\\u8fdc\\u4e86\\u3002\\u6574\\u4f53\\u800c\\u8a00\\uff0c\\u8fd8\\u662f\\u5f88\\u559c\\u6b22\\uff0c\\u4e3a\\u80fd\\u770b\\u5230\\u597d\\u6545\\u4e8b\\u800c\\u5f00\\u5fc3\\uff01\", \"(\", \")\"], \"use\": 115, \"location\": \"\\u6e56\\u5357\"}, {\"userName\": \"\\u4fa0\\u5ba2\", \"start\": 5, \"bookId\": 2, \"userId\": 77, \"createTime\": \"2024-04-04\", \"content\": [\"\\u4ed6\\u603b\\u662f\\u80fd\\u5728\\u5386\\u53f2\\u7684\\u7f1d\\u9699\\u4e2d\\u8bb2\\u597d\\u6545\\u4e8b\\u3002\"], \"use\": 1397, \"location\": \"\\u56db\\u5ddd\"}, {\"userName\": \"\\u628a\\u5473\", \"start\": 3, \"bookId\": 2, \"userId\": 15, \"createTime\": \"2024-05-07\", \"content\": [\"\\u786e\\u5b9e\\u80fd\\u5199\\u3002\\u6211\\u6307\\u7684\\u662f\\u6548\\u7387\\u548c\\u901f\\u5ea6\\uff0c\\u800c\\u975e\\u5185\\u5bb9\\u3002\"], \"use\": 61, \"location\": \"\\u5b81\\u590f\"}]');
INSERT INTO `booklist` VALUES (4, '9787541160868', '小说', '素食者', 'https://img3.doubanio.com/view/subject/s/public/s33956462.jpg', '[韩] 韩江', ' 四川文艺出版社 ', ' 2021-9 ', '208', '48', '8.1', '[32.1, 48.6, 16.8, 1.8, 0.6]', '亚洲首位国际布克文学奖得主获奖作品 我在写作时，经常会思考这些问题：人类的暴力能达到什么程度；如何界定理智和疯狂；我们能在多大程度上理解别人。我希望《素食者》可以回答我的这些问题。我想通过《素食者》刻画一个誓死不愿加入人类群体的女性。 ——韩江在国家布克文学奖颁奖礼上的 致辞 编辑推荐： 1亚洲唯一布克国际 文学奖获奖作品 连续击败两位诺贝尔文学奖得主帕慕克和大江健三郎代表作《我脑袋里的怪东西》、《水死》、“那不勒斯四部曲”终曲《失踪的孩子》等154本全球热门佳作赢得桂冠 同时，这也是布克国际历史上第一次颁奖给单本书（之前都是颁给作者终生成就） 2 享誉全球的现象级杰作，锐利如刀锋，把整个人类社会推上靶场。 荣膺韩国最高文学奖李箱文学奖、全球售出43个国家和地区版权，累计销量突破600万册。《时代周刊》、《华尔街日报》、《经济学人》、《出版人周刊》等... 亚洲首位国际布克文学奖得主获奖作品 我在写作时，经常会思考这些问题：人类的暴力能达到什么程度；如何界定理智和疯狂；我们能在多大程度上理解别人。我希望《素食者》可以回答我的这些问题。我想通过《素食者》刻画一个誓死不愿加入人类群体的女性。 ——韩江在国家布克文学奖颁奖礼上的 致辞 编辑推荐： 1亚洲唯一布克国际 文学奖获奖作品 连续击败两位诺贝尔文学奖得主帕慕克和大江健三郎代表作《我脑袋里的怪东西》、《水死》、“那不勒斯四部曲”终曲《失踪的孩子》等154本全球热门佳作赢得桂冠 同时，这也是布克国际历史上第一次颁奖给单本书（之前都是颁给作者终生成就） 2 享誉全球的现象级杰作，锐利如刀锋，把整个人类社会推上靶场。 荣膺韩国最高文学奖李箱文学奖、全球售出43个国家和地区版权，累计销量突破600万册。《时代周刊》、《华尔街日报》、《经济学人》、《出版人周刊》等60家媒体年度图书。 3 韩国最具国际声誉作家代表作！诺贝尔文学奖热门候选 作为韩国文坛的中坚力量，韩江极有可能成为韩国当代作家斩获诺贝尔文学奖的重要人选。 ——诺贝尔文学奖得主、法国文坛领军人勒克莱齐奥 像《素食者》这样精彩描写性与疯狂的杰作，理应获得巨大的成功。 ——布克文学奖得主、当代英国文坛最具影响力的作家伊恩·麦克尤恩 4与《三体》并列选入十年十佳 2019年美国权威杂志《连线》将《素食者》选入10年来10本最佳类型小说之列，同时入选的还有诺贝尔文学奖得主石黑一雄的《被掩埋的巨人》和刘慈欣的《三体》。 5 女性写作巅峰之作 入选《纽约时报》21世纪15本重塑我们思想和写作的女性写作杰作书单 6 借阅人数超过《82年的金智英》 韩国国立中央图书馆于2017年1月至2021年4月针对全国845个图书馆的借阅数据进行了分析。 结果显示，《解忧杂货店》成为20-29岁人群最爱图书。 继《解忧杂货店》之后，《素食者 》超过话题图书 《82年生的金智英》夺得韩国原创文学借阅第一名，文学总借阅率第二名。 7韩国总统文在寅、BTS防弹少年团团长金南俊、red velvet金艺彬、GOT7朴珍荣、大势演员林秀晶真诚推荐 8改编电影入围圣丹斯电影节评审团大奖-世界电影单元-最佳剧情片 为了逃避来自丈夫、家庭、社会和人群的暴力，她决定变成一棵树 在英惠的丈夫郑先生的眼中，“病”前的英惠，是个再普通不过的女子：不高不矮的个头、不长不短的头发，相貌平平，着装一般，温顺、平淡、文静。正如他所希望的那样，英惠完美地扮演了平凡妻子的角色——料理家务，伺候丈夫，就像千千万万的传统妇女一样。 然而，一场噩梦之后，妻子却突然开始拒绝吃肉，拒绝为家人准备荤菜，甚至到最后，她开始拒绝自己的“人类”身份，把自己当成了一株植物，一株只需要阳光和水，谢绝任何食物和交流的植物。而随着她被动的反叛以越来越极端和可怕的形式表现出来，丑闻、虐待和疏远开始让她螺旋进入她的幻想空间。在精神和身体的完全蜕变中，她现在危险的努力将使英惠——不可能的、狂喜的、悲剧性的——远离她曾经为人所知的自我。 《素食者》以一种抒情却又撕裂的风格，将柔情和恐怖微妙地融为一体。揭示出强烈反抗对女主人公和她身边所有人的冲击。这本凝练、精美而又令人不安的书将长久萦绕于人心，甚至潜入读者的梦中。 ——国际布克文学奖主席博伊德·唐金 作为韩国文坛的中坚力量，韩江极有可能成为韩国当代作家斩获诺贝尔文学奖的重要人选。 ——诺贝尔文学奖得主、法国文坛领军人勒克莱齐奥 像《素食者》这样精彩描写性与疯狂的杰作，理应获得巨大的成功。 ——布克文学奖得主、当代英国文坛最具影响力的作家伊恩·麦克尤恩 这部小说里那种近乎于变态的诱惑，恰恰源自字里行间的画面诗意。它们暴力又情色，彷彿恶梦。读这本书的过程仿佛置身于充满了奇花异草的房间，浓浓的香味会扼住你的喉咙、让你睁大眼睛、震惊不已。 ——荷兰《阿姆斯特丹人杂志》 翻开这本书那你就准备好被切成薄片，被涂上颜色，被拍打，被爱抚，被撕成碎片，被震惊，摇摇欲坠吧！ ——美国小说家阿米莉亚·格雷', 'https://book.douban.com/subject/35534519/', '2025-04-20 13:20:55', '119212', '[{\"userName\": \"\\u559c\\u559c\", \"start\": 2, \"bookId\": 3, \"userId\": 44, \"createTime\": \"2021-09-24\", \"content\": [\"\\u6700\\u8fd1\\u8bfb\\u5230\\u7684\\u4e00\\u4e9b\\u5973\\u4f5c\\u5bb6\\u7684\\u4e66\\uff0c\\u90fd\\u662f\\u5728\\u4e66\\u5199\\u901a\\u8fc7\\u75af\\u766b\\u6216\\u5e7b\\u60f3\\u6765\\u53cd\\u6297\\u4e3b\\u4f53\\u56f0\\u5883\\u7684\\u5973\\u6027\\uff0c\\u60c5\\u8282\\u5927\\u591a\\u6d89\\u53ca\\u5e26\\u6709\\u5f3a\\u70c8\\u611f\\u5b98\\u523a\\u6fc0\\u7684\\u63cf\\u5199\\uff0c\\u5f53\\u8fd9\\u79cd\\u5199\\u4f5c\\u53d8\\u6210\\u4e00\\u79cd\\u5957\\u8def\\u540e\\uff0c\\u5982\\u679c\\u4e0d\\u662f\\u7279\\u522b\\u51fa\\u5f69\\uff0c\\u8bfb\\u8005\\u81ea\\u7136\\u4f1a\\u5ba1\\u7f8e\\u75b2\\u52b3\\u4e86\\u3002\\u8fd9\\u672c\\u4e66\\u91cc\\u7684\\u4e09\\u4e2a\\u6545\\u4e8b\\uff0c\\u50cf\\u662f\\u4e3a\\u4e86\\u51f8\\u663e\\u4e3b\\u9898\\u523b\\u610f\\u628a\\u6240\\u6709\\u7684\\u4f26\\u7406\\u60c5\\u8282\\u90fd\\u5b89\\u63d2\\u8fdb\\u53bb\\uff0c\\u7136\\u800c\\u53d9\\u8ff0\\u4e0d\\u5230\\u4f4d\\u5bfc\\u81f4\\u903b\\u8f91\\u4e0d\\u901a\\u987a\\uff0c\\u6bd4\\u5982\\u505a\\u68a6\\u548c\\u5403\\u7d20\\u7684\\u5173\\u7cfb\\u5f88\\u7275\\u5f3a\\uff0c\\u6811\\u6709\\u4ec0\\u4e48\\u9690\\u55bb\\u4e5f\\u6ca1\\u4ea4\\u5f85\\u6e05\\u695a\\uff0c\\u82f1\\u60e0\\u4ece\\u5403\\u7d20\\u5230\\u6700\\u540e\\u7684\\u7cbe\\u795e\\u5931\\u5e38\\u4e5f\\u6709\\u70b9\\u83ab\\u540d\\u5176\\u5999...\"], \"use\": 561, \"location\": \"\\u672a\\u77e5\"}, {\"userName\": \"Jaspersona\", \"start\": 5, \"bookId\": 3, \"userId\": 89, \"createTime\": \"2021-07-28\", \"content\": [\"\\u4f60\\u73b0\\u5728\\u4e0d\\u5403\\u8089\\uff0c\\u8fd9\\u4e16\\u754c\\u4e0a\\u7684\\u4eba\\u4eec\\u5c31\\u4f1a\\u5403\\u6389\\u4f60\"], \"use\": 3625, \"location\": \"\\u672a\\u77e5\"}, {\"userName\": \"\\u5f20\\u8eb2\\u8eb2\", \"start\": 5, \"bookId\": 3, \"userId\": 96, \"createTime\": \"2021-09-15\", \"content\": [\"\\u201c\\u7d20\\u98df\\u201d\\u8fc7\\u5ea6\\u5ba3\\u4f20\\u4e86\\u4e4b\\u540e\\uff0c\\u6253\\u52a8\\u6211\\u7684\\u53cd\\u800c\\u662f\\u59d0\\u59d0\\u7684\\u89d2\\u8272\\u3002\\u51b3\\u610f\\u8981\\u79bb\\u5f00\\u4eba\\u7c7b\\u793e\\u4f1a\\u7684\\u59b9\\u59b9\\u6d3b\\u5728\\u6bd4\\u8f83\\u8bd7\\u610f\\u7684\\u8bed\\u8a00\\u73af\\u5883\\u91cc\\uff0c\\u800c\\u63cf\\u5199\\u59d0\\u59d0\\u7684\\u90e8\\u5206\\u76f8\\u5bf9\\u90fd\\u662f\\u767d\\u63cf\\u5927\\u5b9e\\u8bdd\\uff0c\\u4eb2\\u5386\\u7236\\u4eb2\\u5bb6\\u66b4\\u767d\\u624b\\u521b\\u4e1a\\u517b\\u5bb6\\u517b\\u5b69\\u5b50\\u4f9b\\u623f\\u5b50\\u8fd8\\u8981\\u906d\\u53d7\\u8001\\u516c\\u7684\\u5a5a\\u5185\\u5f3a\\u5978\\uff0c\\u60f3\\u8981\\u81ea\\u6740\\u5374\\u629b\\u4e0d\\u4e0b\\u5e74\\u5e7c\\u7684\\u5b69\\u5b50\\u3002\\u59d0\\u59d0\\u662f\\u592a\\u8fc7\\u4e8e\\u771f\\u5b9e\\u7684\\u89d2\\u8272\\u4e86\\u3002\\u5f53\\u5979\\u9644\\u5728\\u59b9\\u59b9\\u8033\\u8fb9\\u8bf4\\u201c\\u8fd9\\u4e0d\\u8fc7\\u662f\\u4e2a\\u68a6\\u201d\\u65f6\\uff0c\\u5168\\u4e16\\u754c\\u7684\\u5973\\u4eba\\u90fd\\u8be5\\u9192\\u4e86\\u3002\"], \"use\": 2313, \"location\": \"\\u672a\\u77e5\"}, {\"userName\": \"\\u4e01\\u4e00\", \"start\": 0, \"bookId\": 3, \"userId\": 32, \"createTime\": \"2022-10-14\", \"content\": [\"\\u4e2d\\u56fd\\u4eba\\u53d1\\u660e\\u4e86\\u201c\\u5f00\\u679d\\u6563\\u53f6\\u201d\\u8fd9\\u4e2a\\u8bcd\\uff0c\\u4e13\\u95e8\\u5bf9\\u4ed8\\u4e0d\\u60f3\\u7ed3\\u5a5a\\u751f\\u5b69\\u5b50\\uff01\\u5984\\u60f3\\u53d8\\u6210\\u4e00\\u68f5\\u6811\\u7684\\u5973\\u4eba\\uff01~\"], \"use\": 276, \"location\": \"\\u6c5f\\u897f\"}, {\"userName\": \"\\u518d\\u5982\\u5176\\u8033\", \"start\": 1, \"bookId\": 3, \"userId\": 20, \"createTime\": \"2023-01-25\", \"content\": [\"\\u5973\\u6027\\u4e3b\\u4e49\\u8005\\u4e5f\\u4e0d\\u80fd\\u4ec0\\u4e48\\u90fd\\u4e0d\\u6311\\u3002\\u3002\\u3002\\u5199\\u6210\\u8fd9\\u6837\\u4e86\\u90fd\\u8981\\u5938\\u5417\\u3002\\u3002\\u3002\\u60f3\\u8868\\u8fbe\\u4e00\\u4e9b\\u4e1c\\u897f\\u4f46\\u662f\\u8fde\\u903b\\u8f91\\u901a\\u987a\\u7684\\u6545\\u4e8b\\u90fd\\u8bb2\\u4e0d\\u51fa\\u6765\\u3002\\u3002\\u3002\\u60f3\\u7684\\u5f88\\u591a\\u6587\\u5316\\u5f88\\u5c11\\uff0c\\u5199\\u51fa\\u4e86\\u4e2a\\u5404\\u79cd\\u5973\\u6743\\u601d\\u60f3\\u78b0\\u4e86\\u4e2a\\u8fb9\\u7684\\u56db\\u4e0d\\u50cf\\u2026\\u2026\\u63a5\\u53d7\\u4e86\\u897f\\u65b9\\u5973\\u6027\\u601d\\u60f3\\u53c8\\u60f3\\u548c\\u4e1c\\u4e9a\\u5973\\u6027\\u5904\\u5883\\u8054\\u7cfb\\u5728\\u4e00\\u8d77\\u2026\\u2026\\uff08and \\u5343\\u4e07\\u4e0d\\u8981\\u8bf4\\u4f5c\\u8005\\u7684\\u601d\\u60f3\\u66f4\\u63a5\\u8fd1\\u751f\\u6001\\u4e3b\\u4e49\\u5973\\u6027\\u4e3b\\u4e49\\u2026\\u2026\\u56e0\\u4e3a\\u6211\\u662f \\u6211\\u4e0d\\u80fd\\u63a5\\u53d7\\u8fd9\\u79cd\\u4fae\\u8fb1\\u2026\\u2026\\uff09\\u6700\\u540e\\u7528\\u201c\\u75af\\u766b\\u201d\\u6765\\u5305\\u88c5\\u8bf4\\u8fd9\\u5c31\\u662f\\u5973\\u6027\\u7684\\u75db\\u82e6\\uff0c\\u6240\\u6709\\u70c2\\u4f5c\\u8005\\u7684\\u901a\\u7528\\u5957\\u8def\\u3002\\uff08\\u5973\\u6027\\u4e3b\\u4e49\\u8005\\u4eec\\u2026\\u2026\\u5403\\u70b9\\u597d\\u7684\\u2026\\u2026\\u30102...\", \"\\u5973\\u6027\\u4e3b\\u4e49\\u8005\\u4e5f\\u4e0d\\u80fd\\u4ec0\\u4e48\\u90fd\\u4e0d\\u6311\\u3002\\u3002\\u3002\\u5199\\u6210\\u8fd9\\u6837\\u4e86\\u90fd\\u8981\\u5938\\u5417\\u3002\\u3002\\u3002\\u60f3\\u8868\\u8fbe\\u4e00\\u4e9b\\u4e1c\\u897f\\u4f46\\u662f\\u8fde\\u903b\\u8f91\\u901a\\u987a\\u7684\\u6545\\u4e8b\\u90fd\\u8bb2\\u4e0d\\u51fa\\u6765\\u3002\\u3002\\u3002\\u60f3\\u7684\\u5f88\\u591a\\u6587\\u5316\\u5f88\\u5c11\\uff0c\\u5199\\u51fa\\u4e86\\u4e2a\\u5404\\u79cd\\u5973\\u6743\\u601d\\u60f3\\u78b0\\u4e86\\u4e2a\\u8fb9\\u7684\\u56db\\u4e0d\\u50cf\\u2026\\u2026\\u63a5\\u53d7\\u4e86\\u897f\\u65b9\\u5973\\u6027\\u601d\\u60f3\\u53c8\\u60f3\\u548c\\u4e1c\\u4e9a\\u5973\\u6027\\u5904\\u5883\\u8054\\u7cfb\\u5728\\u4e00\\u8d77\\u2026\\u2026\\uff08and \\u5343\\u4e07\\u4e0d\\u8981\\u8bf4\\u4f5c\\u8005\\u7684\\u601d\\u60f3\\u66f4\\u63a5\\u8fd1\\u751f\\u6001\\u4e3b\\u4e49\\u5973\\u6027\\u4e3b\\u4e49\\u2026\\u2026\\u56e0\\u4e3a\\u6211\\u662f \\u6211\\u4e0d\\u80fd\\u63a5\\u53d7\\u8fd9\\u79cd\\u4fae\\u8fb1\\u2026\\u2026\\uff09\\u6700\\u540e\\u7528\\u201c\\u75af\\u766b\\u201d\\u6765\\u5305\\u88c5\\u8bf4\\u8fd9\\u5c31\\u662f\\u5973\\u6027\\u7684\\u75db\\u82e6\\uff0c\\u6240\\u6709\\u70c2\\u4f5c\\u8005\\u7684\\u901a\\u7528\\u5957\\u8def\\u3002\\uff08\\u5973\\u6027\\u4e3b\\u4e49\\u8005\\u4eec\\u2026\\u2026\\u5403\\u70b9\\u597d\\u7684\\u2026\\u2026\\u3010241014\\u3011\\u6211\\u9a82\\u7d20\\u98df\\u8005\\u53ea\\u662f\\u5355\\u7eaf\\u89c9\\u5f97\\u5199\\u7684\\u4e0d\\u597d\\uff0c\\u6211\\u89c9\\u5f97\\u5b83\\u5148\\u5b9a\\u601d\\u60f3\\u610f\\u4e49\\u540e\\u586b\\u5145\\u6545\\u4e8b\\uff0c\\u5012\\u4e0d\\u7528\\u4e0a\\u5347\\u5230\\u6c11\\u65cf\\u4e3b\\u4e49\\u3002\\u6211\\u8fd9\\u4eba\\u4e0d\\u600e\\u4e48\\u6837\\u5012\\u8fd8\\u633a\\u6311\\u3002\\u4e2d\\u6587\\u9ad8\\u8bed\\u5883\\u5374\\u5bb9\\u6613\\u903b\\u8f91\\u6df7\\u4e71\\uff0c\\u82f1\\u6587\\u4f4e\\u8bed\\u5883\\u4f46\\u662f\\u903b\\u8f91\\u76f4\\u63a5\\uff0c\\u8bed\\u8a00\\u662f\\u601d\\u60f3\\u7684\\u5de5\\u5177\\u4e0d\\u662f\\u4ec7\\u6068\\u7684\\u57ab\\u811a\\u77f3\\u3002\\u522b\\u501f\\u6211\\u7684\\u70b9\\u8bc4\\u4e0a\\u5347\\u5230\\u62a8\\u51fb\\u97e9\\u56fd\\u5973\\u6743\\u548c\\u6e32\\u67d3\\u6c11\\u65cf\\u4e3b\\u4e49\\u4ec7\\u6068\\u554a\\uff0c\\u6211\\u7eaf\\u5634\\u8d31\\uff0c\\u6211\\u4e5f\\u89c9\\u5f97\\u5f88\\u591a\\u4e2d\\u6587\\u5f97\\u5956\\u4f5c\\u54c1\\u5f88\\u5783\\u573e\\u3002\", \"(\", \")\"], \"use\": 201, \"location\": \"\\u56db\\u5ddd\"}]');
INSERT INTO `booklist` VALUES (5, '9787505758100', '小说', '恶女的告白', 'https://img9.doubanio.com/view/subject/s/public/s34917944.jpg', '[日] 叶真中显', ' 中国友谊出版公司 ', ' 2024-9 ', '296', '55', '8.4', '[39.0, 45.7, 13.4, 1.4, 0.5]', '1 日本社会派推理大师叶真中显新作 日本推理作家协会奖、《这本推理小说了不起》大奖、《周刊文春》年度推理小说榜、日本推理文学大奖新人奖、渡边淳一文学奖、吉川英治文学新人奖、书店大奖、大薮春彦奖获得者新作。 2 时隔十年，《绝叫》后，再写“恶女”的复仇与重生 这部作品以“性别歧视”“性暴力”为主题。不客气地说，现在的日本社会是为男性而创造的， 即所谓的“男权社会”。我本身就是男权既得利益者，无法置身事外。我想通过这部作品，重新审视这样的社会。——叶真中显 3 本作、作中作、作中作中作层层反转 不杀了他们，我就会被他们杀死 知晓一切的你，愿意成为我的共犯吗？ “太郎涨大的生殖器上有无数烫痕。之前的饲主用的是火烧，那我就试着把它切了吧。” 七年前文学编辑梨帆收到了一篇叫做《养狗》的投稿，小说充斥着残暴的施虐倾向和对男性的嫌恶。作品被评为“重口味、贬低男性”... 1 日本社会派推理大师叶真中显新作 日本推理作家协会奖、《这本推理小说了不起》大奖、《周刊文春》年度推理小说榜、日本推理文学大奖新人奖、渡边淳一文学奖、吉川英治文学新人奖、书店大奖、大薮春彦奖获得者新作。 2 时隔十年，《绝叫》后，再写“恶女”的复仇与重生 这部作品以“性别歧视”“性暴力”为主题。不客气地说，现在的日本社会是为男性而创造的， 即所谓的“男权社会”。我本身就是男权既得利益者，无法置身事外。我想通过这部作品，重新审视这样的社会。——叶真中显 3 本作、作中作、作中作中作层层反转 不杀了他们，我就会被他们杀死 知晓一切的你，愿意成为我的共犯吗？ “太郎涨大的生殖器上有无数烫痕。之前的饲主用的是火烧，那我就试着把它切了吧。” 七年前文学编辑梨帆收到了一篇叫做《养狗》的投稿，小说充斥着残暴的施虐倾向和对男性的嫌恶。作品被评为“重口味、贬低男性”而没有出版，作者也从此销声匿迹。 七年后，梨帆收到了当年那位神秘作家的第二篇投稿，故事从两位学生时代的老友重逢开始，立场不同的两人在对话产生了分歧，杀意越来越强烈。 “干脆杀了这个女人吧。” 随着剧情的推移梨帆惊奇地在小说主人公身上看到了自己的影子，更可怕的是，这部小说好像还和七年前那篇暴戾的《养狗》有着千丝万缕的联系…… 读者评论精选： 一种始终迷糊重重的感觉，一部虚构的小说，作为作中作，形成了故事的开端。它同时也孕育着一种悍强的力量，读者关心今后故事如何，忍不住往下读。小说包含了性别歧视、性别差异、厌恶男性等内容，完全不是看了开头能想象得到的故事展开。 感觉心神完全被吸引的一次读书体验。 在阅读了书店纷发的文章开头试读后，因为很在意而买了下来。作品中作中作的分量比我想象的要大，和主人公的人生奇妙地同步着，到了最后仿佛被覆盖了一样的存在感，一种梦幻般的、有点混乱的感觉。这种不可思议的感觉，希望其他读者也一定要体验一下。我想没有人的人生是没有后悔和迷茫的，也有过去的选择，让人想责怪是到底谁的错。希望有更多人意识到，即使现在不能完全挽回，自己也能把握住自己人生的缰绳。 过去我读过叶真中显先生写的3部小说，感觉和以前有些不一样，我很惊讶，但我由衷地觉得读了真好。根据读者的年龄和经验，也许会有难以理解的地方，但至少对于“正在度过下午的女性”来说，会有让人欲哭无泪的迫切感。我也是其中之一。对多惠和梨帆的某种共犯般的感情，连带着吞噬了我，将我救了出来。', 'https://book.douban.com/subject/36743030/', '2025-04-20 13:20:57', '23345', '[{\"userName\": \"\\u9ed1\\u571f\\u85cf\\u7740\\u79d8\\u5bc6\", \"start\": 3, \"bookId\": 4, \"userId\": 59, \"createTime\": \"2024-09-10\", \"content\": [\"\\u4e66\\u540d\\u6263\\u4e00\\u5206\\u3002\\u5c0a\\u91cd\\u4e0b\\u539f\\u540d\\u5427\\u2026\\u6ca1\\u5fc5\\u8981\\u4e3a\\u4e86\\u535a\\u773c\\u7403\\u786c\\u642c\\u4e0a\\u201c\\u6076\\u5973\\u201d\\u4e24\\u4e2a\\u5b57\\u3002 \\u4e66\\u7684\\u5185\\u5bb9\\u6211\\u603b\\u6709\\u79cd\\u201c\\u5dee\\u4e86\\u70b9\\u4ec0\\u4e48\\u7684\\u201d\\u611f\\u89c9\\u3002\"], \"use\": 1557, \"location\": \"\\u8fbd\\u5b81\"}, {\"userName\": \"Orange\\u661d\\u5c0f\\u718a\\ud83c\\udf4a\", \"start\": 4, \"bookId\": 4, \"userId\": 9, \"createTime\": \"2024-09-17\", \"content\": [\"\\u8bd1\\u540d\\u8981\\u662f\\u7ffb\\u8bd1\\u6210\\u201c\\u6f2b\\u957f\\u7684\\u5348\\u540e\\u201d\\u5c31\\u662f\\u795e\\u4f5c\\u4e86\"], \"use\": 471, \"location\": \"\\u4e0a\\u6d77\"}, {\"userName\": \"\\u674e\\u4e0d\\u6491\", \"start\": 0, \"bookId\": 4, \"userId\": 6, \"createTime\": \"2024-09-21\", \"content\": [\"\\u8bd1\\u540d\\u5dee\\u8bc4\\uff0c\\u8fd9\\u91cc\\u9762\\u5e76\\u65e0\\u201c\\u6076\\u5973\\u201d\\u3002\"], \"use\": 1146, \"location\": \"\\u5317\\u4eac\"}, {\"userName\": \"\\u84dd\\u6cb3\\u7684\\u98ce\\u513f\", \"start\": 4, \"bookId\": 4, \"userId\": 57, \"createTime\": \"2024-09-20\", \"content\": [\"\\u8c08\\u4e0d\\u4e0a\\u6709\\u591a\\u60ac\\u7591\\uff0c\\u662f\\u6bd4\\u8f83\\u7eaf\\u7cb9\\u7684\\u5973\\u6027\\u4e3b\\u4e49\\u5c0f\\u8bf4\\u3002\\u7f16\\u8f91\\u4e0e\\u6587\\u7a3f\\u5e76\\u8fdb\\u7684\\u53cc\\u7ebf\\u8bbe\\u8ba1\\u56ca\\u62ec\\u4e86\\u7d20\\u4eba\\u5199\\u4f5c\\u8005\\u591a\\u60e0\\u3001\\u7f16\\u8f91\\u68a8\\u5e06\\u4ee5\\u53ca\\u8fde\\u5e26\\u526f\\u7ebf\\u4eba\\u7269\\u98ce\\u5bab\\u534e\\u5b50\\u3001\\u4e9a\\u91cc\\u6c99\\u56db\\u4e2a\\u4eba\\u7684\\u5973\\u6027\\u56f0\\u5883\\uff0c\\u5206\\u522b\\u6307\\u5411\\u4e86\\u65e5\\u672c\\u4f20\\u7edf\\u5bb6\\u5ead\\u4e3b\\u5987\\u3001\\u65f6\\u4ee3\\u53d8\\u9769\\u4e0b\\u7684\\u804c\\u573a\\u5973\\u6027\\u3001\\u4e8b\\u4e1a\\u6210\\u529f\\u7684\\u5973\\u6027\\u4ee5\\u53ca\\u4e8b\\u4e1a\\u5931\\u8d25\\u7684\\u5973\\u6027\\uff0c\\u7ec6\\u7ec6\\u68b3\\u7406\\u4e0b\\u6765\\u4eba\\u7269\\u7684\\u5bf9\\u4ed7\\u6027\\u5f88\\u5f3a\\u3002\\u4f5c\\u8005\\u7528\\u5927\\u80c6\\u7684\\u7b14\\u89e6\\u5728\\u6587\\u4e2d\\u6587\\u91cc\\u57cb\\u4e0b\\u4f3c\\u771f\\u4f3c\\u5047\\u7684\\u8c0b\\u6740\\uff0c\\u4e00\\u6b65\\u6b65\\u62bd\\u4e1d\\u5265\\u8327\\u51fa\\u88ab\\u7537\\u6743\\u793e\\u4f1a\\u91cc\\u65e0\\u8bba\\u600e\\u4e48\\u8d70\\uff08\\u56f0\\u4e8e\\u5bb6\\u5eador\\u8fc8\\u5165\\u793e\\u4f1a\\uff09\\u90fd\\u8fdb\\u9000\\u7ef4\\u8c37\\u7684\\u5973\\u6027\\uff0c\\u6bcf\\u4e2a\\u4eba\\u4e0d\\u540c\\u7684\\u56f0...\", \"\\u8c08\\u4e0d\\u4e0a\\u6709\\u591a\\u60ac\\u7591\\uff0c\\u662f\\u6bd4\\u8f83\\u7eaf\\u7cb9\\u7684\\u5973\\u6027\\u4e3b\\u4e49\\u5c0f\\u8bf4\\u3002\\u7f16\\u8f91\\u4e0e\\u6587\\u7a3f\\u5e76\\u8fdb\\u7684\\u53cc\\u7ebf\\u8bbe\\u8ba1\\u56ca\\u62ec\\u4e86\\u7d20\\u4eba\\u5199\\u4f5c\\u8005\\u591a\\u60e0\\u3001\\u7f16\\u8f91\\u68a8\\u5e06\\u4ee5\\u53ca\\u8fde\\u5e26\\u526f\\u7ebf\\u4eba\\u7269\\u98ce\\u5bab\\u534e\\u5b50\\u3001\\u4e9a\\u91cc\\u6c99\\u56db\\u4e2a\\u4eba\\u7684\\u5973\\u6027\\u56f0\\u5883\\uff0c\\u5206\\u522b\\u6307\\u5411\\u4e86\\u65e5\\u672c\\u4f20\\u7edf\\u5bb6\\u5ead\\u4e3b\\u5987\\u3001\\u65f6\\u4ee3\\u53d8\\u9769\\u4e0b\\u7684\\u804c\\u573a\\u5973\\u6027\\u3001\\u4e8b\\u4e1a\\u6210\\u529f\\u7684\\u5973\\u6027\\u4ee5\\u53ca\\u4e8b\\u4e1a\\u5931\\u8d25\\u7684\\u5973\\u6027\\uff0c\\u7ec6\\u7ec6\\u68b3\\u7406\\u4e0b\\u6765\\u4eba\\u7269\\u7684\\u5bf9\\u4ed7\\u6027\\u5f88\\u5f3a\\u3002\\u4f5c\\u8005\\u7528\\u5927\\u80c6\\u7684\\u7b14\\u89e6\\u5728\\u6587\\u4e2d\\u6587\\u91cc\\u57cb\\u4e0b\\u4f3c\\u771f\\u4f3c\\u5047\\u7684\\u8c0b\\u6740\\uff0c\\u4e00\\u6b65\\u6b65\\u62bd\\u4e1d\\u5265\\u8327\\u51fa\\u88ab\\u7537\\u6743\\u793e\\u4f1a\\u91cc\\u65e0\\u8bba\\u600e\\u4e48\\u8d70\\uff08\\u56f0\\u4e8e\\u5bb6\\u5eador\\u8fc8\\u5165\\u793e\\u4f1a\\uff09\\u90fd\\u8fdb\\u9000\\u7ef4\\u8c37\\u7684\\u5973\\u6027\\uff0c\\u6bcf\\u4e2a\\u4eba\\u4e0d\\u540c\\u7684\\u56f0\\u5883\\u5c42\\u5c42\\u53e0\\u53e0\\uff0c\\u6700\\u7ec8\\u5c06\\u6446\\u5728\\u5f00\\u7bc7\\u7684\\u8352\\u8bde\\u60ca\\u609a\\u7684\\u538c\\u7537\\u77ed\\u7bc7\\u5c0f\\u8bf4\\u7684\\u6df1\\u5c42\\u7126\\u8651\\u6027\\u4e0e\\u538b\\u6291\\u540e\\u7684\\u72c2\\u60f3\\u5265\\u5f00\\u7ed9\\u8bfb\\u8005\\u770b\\uff0c\\u9887\\u6709\\u5de7\\u601d\\u3002\", \"(\", \")\"], \"use\": 79, \"location\": \"\\u6d59\\u6c5f\"}, {\"userName\": \"\\u6751\\u4e0a\\u8471\\u6811\", \"start\": 4, \"bookId\": 4, \"userId\": 89, \"createTime\": \"2024-10-15\", \"content\": [\"\\u610f\\u5916\\u7684\\u5c0f\\u6e05\\u65b0\\uff0c\\u6211\\u613f\\u79f0\\u53f6\\u771f\\u4e2d\\u663e\\u4e3a\\u59d0\\u59b9\\u3002\\u3002\\u3002\\u3002\\u4ee5\\u53ca\\u8bd1\\u540d\\u786e\\u5b9e\\u6076\\u4fd7\"], \"use\": 272, \"location\": \"\\u65e5\\u672c\"}]');

-- ----------------------------
-- Table structure for django_admin_log
-- ----------------------------
DROP TABLE IF EXISTS `django_admin_log`;
CREATE TABLE `django_admin_log`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `object_repr` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `action_flag` smallint(5) UNSIGNED NOT NULL,
  `change_message` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `content_type_id` int(11) NULL DEFAULT NULL,
  `user_id` int(11) NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `django_admin_log_content_type_id_c4bce8eb_fk_django_co`(`content_type_id`) USING BTREE,
  INDEX `django_admin_log_user_id_c564eba6_fk_auth_user_id`(`user_id`) USING BTREE,
  CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of django_admin_log
-- ----------------------------

-- ----------------------------
-- Table structure for django_content_type
-- ----------------------------
DROP TABLE IF EXISTS `django_content_type`;
CREATE TABLE `django_content_type`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `app_label` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `model` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `django_content_type_app_label_model_76bd3d3b_uniq`(`app_label`, `model`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 9 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of django_content_type
-- ----------------------------
INSERT INTO `django_content_type` VALUES (1, 'admin', 'logentry');
INSERT INTO `django_content_type` VALUES (3, 'auth', 'group');
INSERT INTO `django_content_type` VALUES (2, 'auth', 'permission');
INSERT INTO `django_content_type` VALUES (4, 'auth', 'user');
INSERT INTO `django_content_type` VALUES (5, 'contenttypes', 'contenttype');
INSERT INTO `django_content_type` VALUES (7, 'myApp', 'booklist');
INSERT INTO `django_content_type` VALUES (8, 'myApp', 'user');
INSERT INTO `django_content_type` VALUES (6, 'sessions', 'session');

-- ----------------------------
-- Table structure for django_migrations
-- ----------------------------
DROP TABLE IF EXISTS `django_migrations`;
CREATE TABLE `django_migrations`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `app` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 22 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of django_migrations
-- ----------------------------
INSERT INTO `django_migrations` VALUES (1, 'contenttypes', '0001_initial', '2024-11-28 05:52:38.994478');
INSERT INTO `django_migrations` VALUES (2, 'auth', '0001_initial', '2024-11-28 05:52:39.794831');
INSERT INTO `django_migrations` VALUES (3, 'admin', '0001_initial', '2024-11-28 05:52:39.967367');
INSERT INTO `django_migrations` VALUES (4, 'admin', '0002_logentry_remove_auto_add', '2024-11-28 05:52:39.967367');
INSERT INTO `django_migrations` VALUES (5, 'admin', '0003_logentry_add_action_flag_choices', '2024-11-28 05:52:39.988521');
INSERT INTO `django_migrations` VALUES (6, 'contenttypes', '0002_remove_content_type_name', '2024-11-28 05:52:40.093166');
INSERT INTO `django_migrations` VALUES (7, 'auth', '0002_alter_permission_name_max_length', '2024-11-28 05:52:40.171288');
INSERT INTO `django_migrations` VALUES (8, 'auth', '0003_alter_user_email_max_length', '2024-11-28 05:52:40.188914');
INSERT INTO `django_migrations` VALUES (9, 'auth', '0004_alter_user_username_opts', '2024-11-28 05:52:40.188914');
INSERT INTO `django_migrations` VALUES (10, 'auth', '0005_alter_user_last_login_null', '2024-11-28 05:52:40.249829');
INSERT INTO `django_migrations` VALUES (11, 'auth', '0006_require_contenttypes_0002', '2024-11-28 05:52:40.249829');
INSERT INTO `django_migrations` VALUES (12, 'auth', '0007_alter_validators_add_error_messages', '2024-11-28 05:52:40.249829');
INSERT INTO `django_migrations` VALUES (13, 'auth', '0008_alter_user_username_max_length', '2024-11-28 05:52:40.328609');
INSERT INTO `django_migrations` VALUES (14, 'auth', '0009_alter_user_last_name_max_length', '2024-11-28 05:52:40.422751');
INSERT INTO `django_migrations` VALUES (15, 'auth', '0010_alter_group_name_max_length', '2024-11-28 05:52:40.453996');
INSERT INTO `django_migrations` VALUES (16, 'auth', '0011_update_proxy_permissions', '2024-11-28 05:52:40.453996');
INSERT INTO `django_migrations` VALUES (17, 'auth', '0012_alter_user_first_name_max_length', '2024-11-28 05:52:40.516949');
INSERT INTO `django_migrations` VALUES (18, 'myApp', '0001_initial', '2024-11-28 05:52:40.589467');
INSERT INTO `django_migrations` VALUES (19, 'myApp', '0002_alter_booklist_comment_len', '2024-11-28 05:52:40.595477');
INSERT INTO `django_migrations` VALUES (20, 'myApp', '0003_alter_booklist_comment_len', '2024-11-28 05:52:40.611107');
INSERT INTO `django_migrations` VALUES (21, 'sessions', '0001_initial', '2024-11-28 05:52:40.657978');

-- ----------------------------
-- Table structure for django_session
-- ----------------------------
DROP TABLE IF EXISTS `django_session`;
CREATE TABLE `django_session`  (
  `session_key` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `session_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `expire_date` datetime(6) NOT NULL,
  PRIMARY KEY (`session_key`) USING BTREE,
  INDEX `django_session_expire_date_a5c62663`(`expire_date`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of django_session
-- ----------------------------
INSERT INTO `django_session` VALUES ('732ub6n4aqbqr0izrqjpd67saq8jyb5i', 'eyJ1c2VybmFtZSI6IjE0NTM2NDE2NTFAcXEuY29tIn0:1tNWB8:hpcl6VrQiqGYEmgXOVGu4ZtjEms-tX5ZdJEA18Ra36Q', '2024-12-31 11:55:54.015565');
INSERT INTO `django_session` VALUES ('cue0jm4ln2xqsqqg62w7yd2xxqg4cef4', '.eJxVjssOgjAURP-la9PQ29JSV8a930CG3iKolPBaGf_dkrDQ7ZyZk3mLGtva1dsS57pncRYkTr9Zg_CMaQf8QLqPMoxpnftG7hV50EXeRo6v69H9E3RYurxuXQCM10RlSZVWmgB2qqLgGNqBkJEysKHwDmxU0GwLa6zh4G3rs3TXJQwx29RlmvKTQXy-10c-PQ:1tOzbb:D1f5js9LObo-tLgMXKBZ3KiCdUGFjzJL5jpi4hC3n7s', '2025-01-04 13:33:19.715475');
INSERT INTO `django_session` VALUES ('epu9skyjiao6ar0l1pyzftn1w02sbrao', 'eyJ1c2VybmFtZSI6IjFAcXEuY29tIn0:1tiqYU:rK5bWiqOR8NqwYHyug64361U0pBFlAQzc_faOGi7gIk', '2025-02-28 07:56:10.558802');
INSERT INTO `django_session` VALUES ('gn1jm2gyfxeq2wzr655oa5pt11hkj7yk', 'eyJ1c2VybmFtZSI6IjY2NjY2NkBxcS5jb20ifQ:1tH2oK:upuH1ko76gdx1qCGMm_QPIWWWSp_KuUs2JuA6O-lw0U', '2024-12-13 15:21:36.324488');
INSERT INTO `django_session` VALUES ('l7ghxrpmv3d5nqhh2e5ror0qtzpgc18p', 'eyJ1c2VybmFtZSI6IjFAcXEuY29tIn0:1tzVKs:8wowg9ALXI6LVI3BT2vbIl-xN3TPIwlGejzSsZAx7r8', '2025-04-15 06:42:58.818259');
INSERT INTO `django_session` VALUES ('p31tc0lcj12v0y7vbz7o88k8nsxehdao', 'eyJ1c2VybmFtZSI6IjY2NjY2NkBxcS5jb20ifQ:1u6Nok:jH1C2goaxwPt16Xfy4xHQCCkaaxzJ595dsr5rjy-cw0', '2025-05-04 06:06:14.889046');
INSERT INTO `django_session` VALUES ('z33owhbqrfks7qfhcsizr7hjn5f1c1xb', '.eJxVjDsOwyAQBe9CHSEvLGBSRelzBmvN4thJDPKvinL3YMmN2zcz7yu2Jc6JxiiuAtBoi2AN3KZJhjyKi2hoW_tml5qBi6POW0vhHdMO-EXpmUuV1nlo5a7Igy7ykTl-7od7Ouhp6UvduUCEXitljKo1aEXEDmoVHJN2pKggQLKh8o4YIWi2lUWLHLztvPj9AVQNQBA:1tNW76:l3gSlYSvMsa57YCdvbJTXEcnngKoREDkjI-06qMpcg0', '2024-12-31 11:51:44.082498');

-- ----------------------------
-- Table structure for user
-- ----------------------------
DROP TABLE IF EXISTS `user`;
CREATE TABLE `user`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `creatTime` date NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 35 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of user
-- ----------------------------
INSERT INTO `user` VALUES (1, '666666@qq.com', '123456', '2024-11-28');
INSERT INTO `user` VALUES (2, '7777777@qq.com', '123456', '2024-11-29');
INSERT INTO `user` VALUES (3, 'tony14@example.com', 'a*Qh3Y@uqE', '2024-11-29');
INSERT INTO `user` VALUES (4, 'rmcclain@example.net', '+!7nROh8&3', '2024-11-29');
INSERT INTO `user` VALUES (5, 'debbiehogan@example.net', 'K3+P3)CetZ', '2024-11-29');
INSERT INTO `user` VALUES (6, 'sara44@example.org', 'OX2&4)Wz%y', '2024-11-29');
INSERT INTO `user` VALUES (7, 'darryl43@example.org', 's3IO%zVk^z', '2024-11-29');
INSERT INTO `user` VALUES (8, 'grahamtimothy@example.org', '&5QH2EZq*k', '2024-11-29');
INSERT INTO `user` VALUES (9, 'jmcbride@example.com', 'Qs7ZkjaNW$', '2024-11-29');
INSERT INTO `user` VALUES (10, 'tarabrooks@example.net', '_!9L7MYTnz', '2024-11-29');
INSERT INTO `user` VALUES (11, 'kimberlyturner@example.net', '@*Qq0Hj7jU', '2024-11-29');
INSERT INTO `user` VALUES (12, 'smithsue@example.net', 'Z&Q@!1Vx2z', '2024-11-29');
INSERT INTO `user` VALUES (13, 'butlersamuel@example.org', '%S@61Jp90p', '2024-11-29');
INSERT INTO `user` VALUES (14, 'logan08@example.net', 'tK^2KTElym', '2024-11-27');
INSERT INTO `user` VALUES (15, 'vblack@example.com', '$N^p0sUu1i', '2024-11-29');
INSERT INTO `user` VALUES (16, 'sullivanjesse@example.org', '71SzNp0t$s', '2024-11-27');
INSERT INTO `user` VALUES (17, 'chelsey62@example.org', '64n6YSnE2!', '2024-11-29');
INSERT INTO `user` VALUES (18, 'christine14@example.org', 'i1DalPic(V', '2024-11-27');
INSERT INTO `user` VALUES (19, 'qmartinez@example.org', '_i4bQI(o_N', '2024-11-29');
INSERT INTO `user` VALUES (20, 'ocohen@example.net', '#4*5fOA#Lk', '2024-11-29');
INSERT INTO `user` VALUES (21, 'sreyes@example.com', '(0$U+ERd@w', '2024-11-29');
INSERT INTO `user` VALUES (22, 'jennifertrevino@example.com', 'JrIO$KEc*2', '2024-11-29');
INSERT INTO `user` VALUES (23, 'urobinson@example.org', '$z6EQr%qht', '2024-11-29');
INSERT INTO `user` VALUES (24, 'callahanashley@example.org', '_j4OTgVVAr', '2024-11-29');
INSERT INTO `user` VALUES (25, 'timothy20@example.net', '#Au26cLv86', '2024-11-28');
INSERT INTO `user` VALUES (26, 'johnsonalan@example.net', '$)9HKkhRYW', '2024-11-29');
INSERT INTO `user` VALUES (27, 'ambergutierrez@example.com', '(C!DUkz+5Q', '2024-11-29');
INSERT INTO `user` VALUES (28, 'lyonsjeffrey@example.com', 's+D*4gPs#^', '2024-11-29');
INSERT INTO `user` VALUES (29, 'simpsonjorge@example.com', '#wpZxi2r86', '2024-11-29');
INSERT INTO `user` VALUES (30, 'lmurray@example.net', 'zZx88Brob$', '2024-11-29');
INSERT INTO `user` VALUES (31, 'cwilliams@example.com', 'Y#K5I#AEDx', '2024-11-29');
INSERT INTO `user` VALUES (32, 'gregoryhayes@example.net', 'c00GQa%M+M', '2024-11-29');
INSERT INTO `user` VALUES (33, '1453641651@qq.com', '1', '2024-12-17');
INSERT INTO `user` VALUES (34, '1@qq.com', '1', '2024-12-21');

-- ----------------------------
-- Table structure for user_book_rating
-- ----------------------------
DROP TABLE IF EXISTS `user_book_rating`;
CREATE TABLE `user_book_rating`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NULL DEFAULT NULL,
  `book_id` int(11) NULL DEFAULT NULL,
  `rating` float NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `user_book_unique`(`user_id`, `book_id`) USING BTREE,
  INDEX `user_book_rating_ibfk_2`(`book_id`) USING BTREE,
  CONSTRAINT `user_book_rating_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `user_book_rating_ibfk_2` FOREIGN KEY (`book_id`) REFERENCES `booklist` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 87 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of user_book_rating
-- ----------------------------
INSERT INTO `user_book_rating` VALUES (1, 1, 5, 2, '2025-04-20 05:58:16');
INSERT INTO `user_book_rating` VALUES (2, 2, 1, 2.3, '2025-04-20 05:58:16');
INSERT INTO `user_book_rating` VALUES (3, 3, 5, 2.7, '2025-04-20 05:58:16');
INSERT INTO `user_book_rating` VALUES (4, 4, 2, 1.3, '2025-04-20 05:58:16');
INSERT INTO `user_book_rating` VALUES (5, 5, 1, 2.8, '2025-04-20 05:58:16');
INSERT INTO `user_book_rating` VALUES (6, 6, 2, 2.6, '2025-04-20 05:58:16');
INSERT INTO `user_book_rating` VALUES (7, 7, 1, 4.7, '2025-04-20 05:58:16');
INSERT INTO `user_book_rating` VALUES (8, 8, 5, 2.8, '2025-04-20 05:58:16');
INSERT INTO `user_book_rating` VALUES (9, 9, 4, 2.9, '2025-04-20 05:58:16');
INSERT INTO `user_book_rating` VALUES (10, 10, 1, 2.3, '2025-04-20 05:58:16');
INSERT INTO `user_book_rating` VALUES (11, 11, 2, 4.6, '2025-04-20 05:58:16');
INSERT INTO `user_book_rating` VALUES (12, 12, 1, 1.8, '2025-04-20 05:58:16');
INSERT INTO `user_book_rating` VALUES (13, 13, 2, 4.8, '2025-04-20 05:58:16');
INSERT INTO `user_book_rating` VALUES (14, 14, 1, 3.3, '2025-04-20 05:58:16');
INSERT INTO `user_book_rating` VALUES (15, 15, 2, 4, '2025-04-20 05:58:16');
INSERT INTO `user_book_rating` VALUES (16, 16, 4, 4, '2025-04-20 05:58:16');
INSERT INTO `user_book_rating` VALUES (17, 17, 3, 3.9, '2025-04-20 05:58:16');
INSERT INTO `user_book_rating` VALUES (18, 18, 4, 2.2, '2025-04-20 05:58:16');
INSERT INTO `user_book_rating` VALUES (19, 19, 1, 3, '2025-04-20 05:58:16');
INSERT INTO `user_book_rating` VALUES (20, 20, 1, 4.5, '2025-04-20 05:58:16');
INSERT INTO `user_book_rating` VALUES (21, 21, 4, 3.1, '2025-04-20 05:58:16');
INSERT INTO `user_book_rating` VALUES (22, 22, 5, 4, '2025-04-20 05:58:16');
INSERT INTO `user_book_rating` VALUES (23, 23, 1, 3.5, '2025-04-20 05:58:16');
INSERT INTO `user_book_rating` VALUES (24, 24, 4, 3.5, '2025-04-20 05:58:16');
INSERT INTO `user_book_rating` VALUES (25, 25, 4, 1.6, '2025-04-20 05:58:16');
INSERT INTO `user_book_rating` VALUES (26, 26, 1, 3.8, '2025-04-20 05:58:16');
INSERT INTO `user_book_rating` VALUES (27, 27, 3, 3.5, '2025-04-20 05:58:16');
INSERT INTO `user_book_rating` VALUES (28, 28, 2, 4.6, '2025-04-20 05:58:16');
INSERT INTO `user_book_rating` VALUES (29, 29, 2, 4.3, '2025-04-20 05:58:16');
INSERT INTO `user_book_rating` VALUES (30, 30, 2, 2.6, '2025-04-20 05:58:16');
INSERT INTO `user_book_rating` VALUES (31, 31, 2, 2.5, '2025-04-20 05:58:16');
INSERT INTO `user_book_rating` VALUES (32, 32, 2, 4.4, '2025-04-20 05:58:16');
INSERT INTO `user_book_rating` VALUES (33, 33, 5, 2.3, '2025-04-20 05:58:16');
INSERT INTO `user_book_rating` VALUES (34, 34, 4, 1.3, '2025-04-20 05:58:16');
INSERT INTO `user_book_rating` VALUES (35, 1, 1, 2.1, '2025-04-20 05:59:04');
INSERT INTO `user_book_rating` VALUES (36, 2, 2, 2.9, '2025-04-20 05:59:04');
INSERT INTO `user_book_rating` VALUES (37, 3, 4, 1.2, '2025-04-20 05:59:04');
INSERT INTO `user_book_rating` VALUES (38, 4, 3, 3.1, '2025-04-20 05:59:04');
INSERT INTO `user_book_rating` VALUES (39, 5, 3, 3.5, '2025-04-20 05:59:04');
INSERT INTO `user_book_rating` VALUES (40, 6, 4, 2.3, '2025-04-20 05:59:04');
INSERT INTO `user_book_rating` VALUES (41, 7, 3, 4.1, '2025-04-20 05:59:04');
INSERT INTO `user_book_rating` VALUES (42, 9, 2, 4.3, '2025-04-20 05:59:04');
INSERT INTO `user_book_rating` VALUES (43, 10, 2, 2.1, '2025-04-20 05:59:04');
INSERT INTO `user_book_rating` VALUES (44, 11, 3, 3.8, '2025-04-20 05:59:04');
INSERT INTO `user_book_rating` VALUES (45, 12, 5, 4.3, '2025-04-20 05:59:04');
INSERT INTO `user_book_rating` VALUES (46, 13, 1, 2.4, '2025-04-20 05:59:04');
INSERT INTO `user_book_rating` VALUES (47, 15, 5, 2.5, '2025-04-20 05:59:04');
INSERT INTO `user_book_rating` VALUES (48, 16, 5, 4, '2025-04-20 05:59:04');
INSERT INTO `user_book_rating` VALUES (49, 17, 2, 4.9, '2025-04-20 05:59:04');
INSERT INTO `user_book_rating` VALUES (50, 18, 2, 2.3, '2025-04-20 05:59:04');
INSERT INTO `user_book_rating` VALUES (51, 19, 3, 1.5, '2025-04-20 05:59:04');
INSERT INTO `user_book_rating` VALUES (52, 20, 5, 2.5, '2025-04-20 05:59:04');
INSERT INTO `user_book_rating` VALUES (53, 21, 1, 1.1, '2025-04-20 05:59:04');
INSERT INTO `user_book_rating` VALUES (54, 22, 4, 4.6, '2025-04-20 05:59:04');
INSERT INTO `user_book_rating` VALUES (55, 24, 5, 3.2, '2025-04-20 05:59:04');
INSERT INTO `user_book_rating` VALUES (56, 25, 5, 1.3, '2025-04-20 05:59:04');
INSERT INTO `user_book_rating` VALUES (57, 26, 2, 3, '2025-04-20 05:59:04');
INSERT INTO `user_book_rating` VALUES (58, 27, 2, 2.9, '2025-04-20 05:59:04');
INSERT INTO `user_book_rating` VALUES (59, 28, 1, 1, '2025-04-20 05:59:04');
INSERT INTO `user_book_rating` VALUES (60, 29, 4, 1.4, '2025-04-20 05:59:04');
INSERT INTO `user_book_rating` VALUES (61, 30, 4, 4.6, '2025-04-20 05:59:04');
INSERT INTO `user_book_rating` VALUES (62, 31, 1, 2.3, '2025-04-20 05:59:04');
INSERT INTO `user_book_rating` VALUES (63, 33, 2, 4.2, '2025-04-20 05:59:04');
INSERT INTO `user_book_rating` VALUES (64, 34, 2, 2.4, '2025-04-20 05:59:04');
INSERT INTO `user_book_rating` VALUES (65, 1, 3, 3.6, '2025-04-20 06:01:18');
INSERT INTO `user_book_rating` VALUES (66, 2, 5, 1.8, '2025-04-20 06:01:18');
INSERT INTO `user_book_rating` VALUES (67, 3, 2, 2.9, '2025-04-20 06:01:18');
INSERT INTO `user_book_rating` VALUES (68, 6, 1, 3.9, '2025-04-20 06:01:18');
INSERT INTO `user_book_rating` VALUES (69, 8, 3, 1, '2025-04-20 06:01:18');
INSERT INTO `user_book_rating` VALUES (70, 9, 5, 2.2, '2025-04-20 06:01:18');
INSERT INTO `user_book_rating` VALUES (71, 10, 5, 3.3, '2025-04-20 06:01:18');
INSERT INTO `user_book_rating` VALUES (72, 11, 5, 2, '2025-04-20 06:01:18');
INSERT INTO `user_book_rating` VALUES (73, 14, 2, 1.1, '2025-04-20 06:01:18');
INSERT INTO `user_book_rating` VALUES (74, 15, 1, 2.2, '2025-04-20 06:01:18');
INSERT INTO `user_book_rating` VALUES (75, 16, 2, 3.2, '2025-04-20 06:01:18');
INSERT INTO `user_book_rating` VALUES (76, 17, 1, 3, '2025-04-20 06:01:18');
INSERT INTO `user_book_rating` VALUES (77, 19, 5, 4.6, '2025-04-20 06:01:18');
INSERT INTO `user_book_rating` VALUES (78, 20, 2, 2.8, '2025-04-20 06:01:18');
INSERT INTO `user_book_rating` VALUES (79, 21, 5, 4.8, '2025-04-20 06:01:18');
INSERT INTO `user_book_rating` VALUES (80, 22, 2, 2.1, '2025-04-20 06:01:18');
INSERT INTO `user_book_rating` VALUES (81, 23, 2, 2, '2025-04-20 06:01:18');
INSERT INTO `user_book_rating` VALUES (82, 24, 2, 1.7, '2025-04-20 06:01:18');
INSERT INTO `user_book_rating` VALUES (83, 25, 1, 1.3, '2025-04-20 06:01:18');
INSERT INTO `user_book_rating` VALUES (84, 29, 5, 3.5, '2025-04-20 06:01:18');
INSERT INTO `user_book_rating` VALUES (85, 32, 3, 4.2, '2025-04-20 06:01:18');
INSERT INTO `user_book_rating` VALUES (86, 34, 3, 1.5, '2025-04-20 06:01:18');

SET FOREIGN_KEY_CHECKS = 1;
