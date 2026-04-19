/*
 Navicat Premium Data Transfer

 Source Server         : db_student_score
 Source Server Type    : MySQL
 Source Server Version : 80026
 Source Host           : localhost:3307
 Source Schema         : canteen

 Target Server Type    : MySQL
 Target Server Version : 80026
 File Encoding         : 65001

 Date: 16/03/2026 21:57:47
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for admin
-- ----------------------------
DROP TABLE IF EXISTS `admin`;
CREATE TABLE `admin`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `username` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '账号',
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '密码',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '姓名',
  `avatar` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '头像',
  `role` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '角色',
  `phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '电话',
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '邮箱',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '管理员表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of admin
-- ----------------------------
INSERT INTO `admin` VALUES (1, 'admin', 'admin', '管理员', 'http://localhost:9090/files/download/1721114905635-十四行诗.jpeg', 'ADMIN', '18899990011', 'admin2@xm.com');

-- ----------------------------
-- Table structure for category
-- ----------------------------
DROP TABLE IF EXISTS `category`;
CREATE TABLE `category`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '分类名称',
  `content` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '分类描述',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '分类信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of category
-- ----------------------------
INSERT INTO `category` VALUES (1, '下饭菜', '这是下饭菜');
INSERT INTO `category` VALUES (2, '饮品', '这是饮品');
INSERT INTO `category` VALUES (3, '水果', '这是水果');
INSERT INTO `category` VALUES (4, '汉堡薯条', '这是汉堡薯条');
INSERT INTO `category` VALUES (5, '早餐', '这是早餐');

-- ----------------------------
-- Table structure for collect
-- ----------------------------
DROP TABLE IF EXISTS `collect`;
CREATE TABLE `collect`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `student_id` int NULL DEFAULT NULL COMMENT '学生ID',
  `dish_id` int NULL DEFAULT NULL COMMENT '菜品ID',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 17 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '收藏信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of collect
-- ----------------------------
INSERT INTO `collect` VALUES (7, 1, 3);
INSERT INTO `collect` VALUES (8, 1, 4);
INSERT INTO `collect` VALUES (9, 2, 1);
INSERT INTO `collect` VALUES (10, 2, 2);
INSERT INTO `collect` VALUES (12, 1, 7);
INSERT INTO `collect` VALUES (13, 2, 8);
INSERT INTO `collect` VALUES (16, 1, 1);

-- ----------------------------
-- Table structure for dish
-- ----------------------------
DROP TABLE IF EXISTS `dish`;
CREATE TABLE `dish`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '菜品名称',
  `img` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '菜品主图',
  `category_id` int NULL DEFAULT NULL COMMENT '分类ID',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '菜品描述',
  `price` double(10, 2) NULL DEFAULT 0.00 COMMENT '菜品价格',
  `num` int NULL DEFAULT 0 COMMENT '剩余份数',
  `img1` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '图片1',
  `img2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '图片2',
  `img3` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '图片3',
  `img4` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '图片4',
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '上架状态',
  `sales` int NULL DEFAULT 0 COMMENT '销量',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 12 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '菜品信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of dish
-- ----------------------------
INSERT INTO `dish` VALUES (1, '黄蜀郎鸡公煲', 'http://localhost:9090/files/download/1733842078564-黄蜀郎鸡公煲.png', 1, '黄蜀郎鸡公煲是源自湖北武汉的川渝风味餐饮品牌，以传统与现代融合为核心，凭借秘制酱料、创新吃法和高效运营体系迅速崛起。', 55.00, 3, 'http://localhost:9090/files/download/1733842089997-黄蜀郎鸡公煲-1.png', 'http://localhost:9090/files/download/1733842093046-黄蜀郎鸡公煲-2.png', 'http://localhost:9090/files/download/1733842095767-黄蜀郎鸡公煲-3.png', 'http://localhost:9090/files/download/1733842098491-黄蜀郎鸡公煲-4.png', '上架', 0);
INSERT INTO `dish` VALUES (2, '塔斯汀', 'http://localhost:9090/files/download/1733842810452-塔斯汀.png', 4, '塔斯汀是中国本土新兴的快餐连锁品牌，以"中国汉堡"为核心理念，致力于将传统中式餐饮文化与西式快餐形式相结合。品牌自2012年创立以来，通过创新研发手擀现烤堡皮技术，推出独具特色的麻婆豆腐汉堡、北京烤鸭汉堡等融合产品，搭配现擀现烤的松软饼皮，形成差异化竞争优势。', 20.00, 19, 'http://localhost:9090/files/download/1733842842711-塔斯汀-2.png', 'http://localhost:9090/files/download/1733842845279-塔斯汀-3.png', 'http://localhost:9090/files/download/1733842847933-塔斯汀-4.png', 'http://localhost:9090/files/download/1733842850741-塔斯汀-1.png', '上架', 0);
INSERT INTO `dish` VALUES (3, '瑞幸咖啡', 'http://localhost:9090/files/download/1733905613870-瑞幸咖啡.png', 2, '瑞幸咖啡是中国新兴连锁咖啡品牌，成立于2017年，以“高品质、高性价比”为核心，通过数字化新零售模式和线上线下一体化服务，迅速扩张至超万家门店，现已成为中国市场规模最大的现磨咖啡品牌之一。', 22.00, 46, 'http://localhost:9090/files/download/1733905617930-瑞幸咖啡1.png', 'http://localhost:9090/files/download/1733905620885-瑞幸咖啡2.png', 'http://localhost:9090/files/download/1733905624038-瑞幸咖啡3.png', 'http://localhost:9090/files/download/1733905626582-瑞幸咖啡4.png', '上架', 0);
INSERT INTO `dish` VALUES (4, '蜜雪冰城', 'http://localhost:9090/files/download/1733905662177-蜜雪冰城.png', 2, '蜜雪冰城是中国知名现制茶饮连锁品牌，创立于1997年，以极致性价比为核心竞争力，主打冰淇淋、果茶、奶茶等产品，通过规模化供应链与低价策略实现全民化消费，截至2023年全国门店超2.5万家，覆盖所有省市并拓展至东南亚等海外市场，稳居中国现制茶饮行业头部地位。', 23.00, 43, 'http://localhost:9090/files/download/1733905669128-蜜雪冰城1.png', 'http://localhost:9090/files/download/1733905671915-蜜雪冰城2.png', 'http://localhost:9090/files/download/1733905675387-蜜雪冰城3.png', 'http://localhost:9090/files/download/1733905678435-蜜雪冰城4.png', '上架', 0);
INSERT INTO `dish` VALUES (5, '烤盘饭', 'http://localhost:9090/files/download/1733905707110-烤盘饭.png', 4, '烤盘饭，烤盘饭是一道将米饭、蔬菜、肉类等食材放在烤盘中烤制而成的一道菜品。', 23.00, 42, 'http://localhost:9090/files/download/1733905710643-烤盘饭.png', 'http://localhost:9090/files/download/1733905715716-烤盘饭1.png', 'http://localhost:9090/files/download/1733905721195-烤盘饭2.png', 'http://localhost:9090/files/download/1733905726978-烤盘饭3.png', '上架', 0);
INSERT INTO `dish` VALUES (6, '鲜果帮', 'http://localhost:9090/files/download/1733905759223-鲜果帮.png', 3, '鲜果帮，果切是“水果鲜切”的新型水果售卖方式，数十种水果被洗净、削皮、去核、切块…… 也可以任意搭配组合，每斤只需花费十数元的价格，便能同时品尝到草莓、菠萝、火龙果、西瓜、猕猴桃、大青芒等多种水果的新鲜美味。 \n', 16.00, 27, 'http://localhost:9090/files/download/1733905761834-鲜果帮1.png', 'http://localhost:9090/files/download/1733905764200-鲜果帮2.png', 'http://localhost:9090/files/download/1733905766976-鲜果帮3.png', 'http://localhost:9090/files/download/1733905769533-鲜果帮4.png', '上架', 0);
INSERT INTO `dish` VALUES (7, '沙县小吃', 'http://localhost:9090/files/download/1733905814843-沙县小吃.png', 5, '沙县小吃是源自福建沙县，以品种丰富、价格亲民、口味大众化为特色，涵盖蒸饺、拌面、扁肉（馄饨）、炖罐等众多经典美食，风靡全国乃至海外的中式快餐集合。', 16.00, 31, 'http://localhost:9090/files/download/1733905821346-沙县小吃1.png', 'http://localhost:9090/files/download/1733905824521-沙县小吃2.png', 'http://localhost:9090/files/download/1733905828100-沙县小吃3.png', 'http://localhost:9090/files/download/1733905831277-沙县小吃4.png', '上架', 0);
INSERT INTO `dish` VALUES (8, '包子铺', 'http://localhost:9090/files/download/1733905884195-包子铺.png', 5, '二十年面点老师傅分享的包子做法，传承老手艺，用传统配方蒸出地道经典好包子。', 10.00, 32, 'http://localhost:9090/files/download/1733905887363-包子铺1.png', 'http://localhost:9090/files/download/1733905890641-包子铺2.png', 'http://localhost:9090/files/download/1733905894203-包子铺3.png', 'http://localhost:9090/files/download/1733905898394-包子铺4.png', '上架', 0);
INSERT INTO `dish` VALUES (9, '实惠家常菜', 'http://localhost:9090/files/download/1733905941379-实惠家常菜.png', 1, '实惠家常菜，用烟火气烹出家的味道，价格亲民让你吃得温暖又舒心。', 10.00, 34, 'http://localhost:9090/files/download/1733905947260-实惠家常菜2.png', 'http://localhost:9090/files/download/1733905950036-实惠家常菜3.png', 'http://localhost:9090/files/download/1733905953007-实惠家常菜4.png', 'http://localhost:9090/files/download/1733905955377-实惠家常菜1.png', '上架', 0);
INSERT INTO `dish` VALUES (10, '茶颜悦色', 'http://localhost:9090/files/download/1733905987286-茶颜悦色.png', 2, '茶颜悦色是以“中茶西做”为理念的新中式茶饮品牌，凭借独特口感、国风包装与文化融合，成为深受年轻人喜爱的长沙特色茶饮代表。', 23.00, 44, 'http://localhost:9090/files/download/1733905991406-茶颜悦色.png', 'http://localhost:9090/files/download/1733905997878-茶颜悦色2.png', 'http://localhost:9090/files/download/1733906002873-茶颜悦色3.png', 'http://localhost:9090/files/download/1733906008438-茶颜悦色3.png', '上架', 0);
INSERT INTO `dish` VALUES (11, '特色猪脚饭', 'http://localhost:9090/files/download/1733906049064-特色猪脚饭.png', 1, '特色猪脚饭，猪脚软糯弹牙、胶质满满，搭配喷香米饭，一口就爱这浓郁醇厚滋味。', 23.00, 44, 'http://localhost:9090/files/download/1733906058466-特色猪脚饭1.png', 'http://localhost:9090/files/download/1733906068777-特色猪脚饭2.png', NULL, NULL, '上架', 0);

-- ----------------------------
-- Table structure for dish_item
-- ----------------------------
DROP TABLE IF EXISTS `dish_item`;
CREATE TABLE `dish_item`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `student_id` int NULL DEFAULT NULL COMMENT '学生ID',
  `dish_id` int NULL DEFAULT NULL COMMENT '菜品ID',
  `num` int NULL DEFAULT 1 COMMENT '分数',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 41 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '点单信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of dish_item
-- ----------------------------
INSERT INTO `dish_item` VALUES (34, 2, 1, 1);
INSERT INTO `dish_item` VALUES (35, 2, 7, 1);
INSERT INTO `dish_item` VALUES (36, 2, 2, 1);
INSERT INTO `dish_item` VALUES (37, 2, 3, 1);
INSERT INTO `dish_item` VALUES (38, 2, 4, 1);
INSERT INTO `dish_item` VALUES (39, 2, 8, 1);
INSERT INTO `dish_item` VALUES (41, 1, 1, 1);

-- ----------------------------
-- Table structure for feedback
-- ----------------------------
DROP TABLE IF EXISTS `feedback`;
CREATE TABLE `feedback`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `student_id` int NULL DEFAULT NULL COMMENT '学生ID',
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '标题',
  `question` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '问题',
  `idea` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '想法',
  `create_time` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '反馈时间',
  `content` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '回复内容',
  `reply_time` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '回复时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '反馈建议表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of feedback
-- ----------------------------
INSERT INTO `feedback` VALUES (1, 1, '食堂饭菜口味问题', '食堂的菜都是老一套，希望可以便便花样！', '我觉得可以搞一点烧烤搞搞，挺不错的！', '2026-03-01 22:11:07', '烧烤不能在校内，您可以自己出去吃！', '2026-03-01 22:11:07');
INSERT INTO `feedback` VALUES (4, 1, '11', '11', '11', '2026-03-01 22:11:07', NULL, '2026-03-01 22:11:07');

-- ----------------------------
-- Table structure for history
-- ----------------------------
DROP TABLE IF EXISTS `history`;
CREATE TABLE `history`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `student_id` int NULL DEFAULT NULL COMMENT '学生ID',
  `dish_id` int NULL DEFAULT NULL COMMENT '菜品ID',
  `time` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '浏览时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 24 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '浏览记录表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of history
-- ----------------------------
INSERT INTO `history` VALUES (2, 1, 10, '2026-03-01 22:11:07');
INSERT INTO `history` VALUES (4, 1, 4, '2026-03-01 22:11:07');
INSERT INTO `history` VALUES (5, 1, 2, '2026-03-01 22:11:07');
INSERT INTO `history` VALUES (6, 1, 8, '2026-03-01 22:11:07');
INSERT INTO `history` VALUES (7, 1, 7, '2026-03-01 22:11:07');
INSERT INTO `history` VALUES (8, 1, 6, '2026-03-01 22:11:07');
INSERT INTO `history` VALUES (9, 1, 5, '2026-03-01 22:11:07');
INSERT INTO `history` VALUES (12, 2, 3, '2026-03-01 22:11:07');
INSERT INTO `history` VALUES (13, 2, 1, '2026-03-01 22:11:07');
INSERT INTO `history` VALUES (14, 1, 1, '2026-03-16 18:19:00');
INSERT INTO `history` VALUES (15, 2, 2, '2026-03-01 22:11:07');
INSERT INTO `history` VALUES (16, 1, 3, '2026-03-16 18:20:34');
INSERT INTO `history` VALUES (17, 2, 6, '2026-03-01 22:11:07');
INSERT INTO `history` VALUES (18, 2, 10, '2026-03-01 22:11:07');
INSERT INTO `history` VALUES (19, 1, 11, '2026-03-01 22:11:07');
INSERT INTO `history` VALUES (20, 2, 7, '2026-03-01 22:11:07');
INSERT INTO `history` VALUES (21, 2, 8, '2026-03-01 22:11:07');
INSERT INTO `history` VALUES (22, 2, 5, '2026-03-01 22:11:07');
INSERT INTO `history` VALUES (23, 2, 4, '2026-03-01 22:11:07');

-- ----------------------------
-- Table structure for information
-- ----------------------------
DROP TABLE IF EXISTS `information`;
CREATE TABLE `information`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `img` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '封面',
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '标题',
  `content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '内容',
  `time` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '发布时间',
  `username` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '发布人',
  `num` int NULL DEFAULT 0 COMMENT '浏览量',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '食堂资讯表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of information
-- ----------------------------
INSERT INTO `information` VALUES (1, 'http://localhost:9090/files/download/1734401898227-资讯9.png', '云端订餐平台：实现线上预订无缝对接', '<h3 style=\"text-align: start;\">一、智能云端订餐系统概述</h3><p style=\"text-align: start; line-height: 2;\">智能云端订餐系统是一种集成了移动互联网、大数据分析、云计算等先进技术的综合服务平台。该系统允许学生通过手机应用程序提前浏览丰富的菜单选项，并根据个人喜好和营养需求预订餐食，有效解决了传统食堂排队等待时间长、选择有限等问题。通过精准的数据处理能力，系统能够自动为每位学生分配最佳的取餐时间，实现人流的错峰管理，极大缓解了高峰时段的拥挤现象，提升了就餐的整体效率。</p><h3 style=\"text-align: start;\">二、系统核心功能解析</h3><h4 style=\"text-align: start;\">1. 预览菜单与在线预订</h4><p style=\"text-align: start; line-height: 2;\">系统提供每日更新的菜单信息，包括菜品图片、配料、热量、价格等详尽介绍，让学生在决定前即可全面了解餐品信息。学生可以根据个人口味、饮食限制（如素食、无麸质等）以及营养需求轻松在线预订，避免了现场选择时的犹豫不决，也为食堂提供了更准确的备餐依据。</p><h4 style=\"text-align: start;\">2. 自动化取餐时间分配</h4><p style=\"text-align: start; line-height: 2;\">基于先进的算法，系统能够根据学生的预订时间、食堂处理能力及历史数据，智能安排取餐时段，确保每位学生都能在较短时间内领取到热腾腾的餐点。这一机制不仅减少了现场排队的混乱，还优化了食堂的工作流程，提高了服务速度。</p><h4 style=\"text-align: start;\">3. 个性化推荐系统</h4><p style=\"text-align: start;\">通过收集并分析学生的订餐记录、偏好反馈等数据，智能云端订餐系统能够学习并理解每位学生的饮食习惯和口味偏好，从而提供个性化的菜品推荐。这不仅增强了用户体验，鼓励健康饮食，也促进了食堂菜品的多样化和创新。</p><p style=\"text-align: start;\"><img src=\"http://localhost:9090/files/download/1734403251778-资讯9.png\" alt=\"\" data-href=\"\" style=\"width: 100%;\"></p><h3 style=\"text-align: start;\">三、对学生及校园的积极影响</h3><h4 style=\"text-align: start;\">1. 提升就餐体验</h4><p style=\"text-align: start;\">个性化推荐和便捷的预订流程让学生在享受美食的同时，也能感受到科技带来的便利，提升了整体的用餐满意度。减少了等待时间，学生可以更合理地规划自己的课余活动，提高学习效率。</p><h4 style=\"text-align: start;\">2. 健康饮食促进</h4><p style=\"text-align: start;\">系统提供的营养成分信息有助于学生做出更健康的饮食选择，长期而言，有利于培养良好的饮食习惯，促进学生的身体健康。</p><h4 style=\"text-align: start;\">3. 数据驱动的食堂管理优化</h4><p style=\"text-align: start;\">通过收集的大量数据，食堂管理者可以清晰地了解到哪些菜品受欢迎，哪些时段人流量大，从而调整菜品结构、优化库存管理，减少食物浪费，提升运营效率。</p><h4 style=\"text-align: start;\">4. 环境友好</h4><p style=\"text-align: start;\">减少现场排队和等待，意味着减少了人群聚集，不仅有利于疫情防控，也降低了食堂内部的噪音污染，营造了更加舒适、安静的就餐环境。</p><h3 style=\"text-align: start;\">四、未来展望</h3><p style=\"text-align: start;\">智能云端订餐系统作为校园智慧化建设的一部分，其潜力远不止于此。未来，随着人工智能、物联网技术的进一步融合，系统或将实现更高级别的定制化服务，比如根据学生的心情、天气变化自动调整推荐，甚至结合学生的健康数据，提供更加科学的膳食搭配建议。同时，通过与其他校园系统的集成，如人脸识别支付、学生活动安排等，将进一步提升校园生活的智能化水平，为学生创造一个更加便捷、健康、高效的校园生活环境。</p><p style=\"text-align: start;\">总之，智能云端订餐系统的引入，不仅是校园餐饮服务的一次重要升级，更是教育领域数字化转型的一个缩影，展现了科技如何在细微之处改善人们的生活品质，体现了智慧校园建设的核心价值。</p>', '2026-03-01 22:11:07', 'admin', 13);
INSERT INTO `information` VALUES (2, 'http://localhost:9090/files/download/1734402059199-资讯8.png', '明星大厨入驻：大学引进名厨提升食堂品质', '<h3 style=\"text-align: start;\">一、大厨的风采：从星级餐厅到大学食堂</h3><p style=\"text-align: start;\">这位知名大厨以其深厚的烹饪底蕴、独树一帜的创意菜式闻名，曾掌舵多家五星级酒店的后厨，屡获国内外烹饪大赛的殊荣。然而，正是这样一位在美食界享有盛名的大师，选择将自己的才华带到大学校园，希望通过自己的双手，为求知若渴的青年学子们带来一份独特的关怀和惊喜。</p><h3 style=\"text-align: start;\">二、菜品创新：传统与现代的碰撞</h3><p style=\"text-align: start;\">大厨的加入，首先体现在食堂菜单的彻底革新上。他巧妙地将传统菜系与现代烹饪技术相结合，创造出一系列既保留食材本真味道又不失创新元素的新菜品。比如，经典红烧肉被赋予了分子料理的精髓，以泡沫状的形态呈现，让人耳目一新；而普通的蔬菜沙拉，则通过低温慢煮技术，使每一片蔬菜都保持了最鲜嫩的口感，再配以特制的果醋酱汁，清新而不失层次感。这些菜品的推出，不仅让学生们的味蕾得到了前所未有的满足，更激发了他们对饮食文化的兴趣和探索欲。</p><h3 style=\"text-align: start;\">三、校园生活的调味剂</h3><p style=\"text-align: start;\">大厨的到来，不仅仅是一场味觉的革命，更是校园文化的一次深刻触动。新菜品的每一次推出，都成为了校园内的话题中心，师生们在享受美食的同时，也乐于分享自己的体验和感受，无形中增强了校园的凝聚力和归属感。此外，大厨还会定期举办烹饪工作坊，亲自教授学生一些基础的烹饪技巧和饮食文化知识，让学生在学习之余，也能培养起对生活美学的感知力和实践能力。</p><h3 style=\"text-align: start;\">四、健康饮食理念的倡导</h3><p style=\"text-align: start;\">在追求美味的同时，大厨也不忘传递健康饮食的理念。他特别注重食材的挑选，优先选用当季新鲜、绿色有机的原料，力求在每一口食物中都能体现出自然的馈赠。此外，他还设计了一系列低脂、低糖、高蛋白的健康餐单，旨在帮助师生们形成良好的饮食习惯，保持身体的健康与活力。这种对健康饮食的坚持，也是大厨对校园生活的一种深情关怀。</p><h3 style=\"text-align: start;\">五、对未来的影响与展望</h3><p style=\"text-align: start;\">知名大厨的入驻，无疑为大学食堂乃至整个校园文化的发展注入了新的活力。它不仅提升了校园餐饮服务的质量，更是对教育理念的一种拓展——即教育不应仅限于课堂，而应渗透到生活的每一个角落，让每一位学生都能在日常生活中体验到美、感受到爱。未来，随着更多类似项目的开展，我们有理由相信，大学校园将成为一个更加多元化、人性化、富有创新精神的学习与生活空间，让每一个在这里度过青春岁月的人都能收获满满，不仅仅是知识，更有对美好生活的追求和热爱。</p>', '2026-03-01 22:11:07', 'admin', 4);
INSERT INTO `information` VALUES (3, 'http://localhost:9090/files/download/1734403765555-资讯7.png', '环保餐具革新：大学食堂采用可降解材料餐具', '<h3 style=\"text-align: start;\">一、环保餐具的革新：从塑料到自然</h3><p style=\"text-align: start;\">长期以来，塑料餐具因其成本低廉、便于携带和储存的优势，在餐饮行业中广泛使用。然而，塑料难以降解的特性导致其成为环境污染的一大源头，尤其对海洋生态系统造成了严重威胁。该校食堂管理层深刻认识到这一问题的严峻性，决定采取实际行动，全面引进由玉米淀粉、蔗糖纤维等天然可再生资源制作的餐具。这些新型餐具在保证使用性能的同时，最大的亮点在于其环境友好性——在自然条件下能够快速分解，回归大地，有效减轻了对环境的负担。</p><h3 style=\"text-align: start;\">二、环保教育的新窗口</h3><p style=\"text-align: start;\">这一改变不仅仅是餐具材质的简单替换，更是校园环保教育的一次生动实践。学生在日常就餐中直接接触到这些可降解餐具，亲身体验到环保行动的便捷与必要性，从而在潜移默化中树立起环保意识。学校还借此契机，组织了一系列环保主题活动，如“绿色餐桌计划”、“零废弃挑战赛”等，通过讲座、展览、互动体验等形式，深入普及环保知识，鼓励学生从日常生活的小事做起，为地球减负。</p><h3 style=\"text-align: start;\">三、技术创新与成本考量</h3><p style=\"text-align: start;\">采用可降解餐具并非没有挑战，成本增加便是其中之一。然而，随着生物降解材料技术的进步和生产规模的扩大，可降解餐具的成本正在逐步降低，且其带来的环保效益和社会价值远超其经济成本。该校通过与环保企业合作，引入性价比高的产品，并通过节约用水、优化采购流程等措施平衡成本，确保了这一环保举措的可持续性。同时，学校还鼓励学生参与回收计划，对使用过的可降解餐具进行分类回收，进一步降低了处理成本，形成了闭环的环保管理系统。</p><h3 style=\"text-align: start;\">四、示范效应与社会影响</h3><p style=\"text-align: start;\">该大学食堂的这一环保转型，不仅在校内引起了热烈反响，也引起了社会各界的广泛关注。媒体的报道、网络的传播，使得这一案例成为其他教育机构、餐饮企业和公众学习的榜样。不少地方教育部门和环保组织纷纷前来考察交流，探讨如何复制推广这一成功经验。这不仅展示了高校在环境保护方面的责任感与领导力，也促进了社会各界对环保餐具的认知与接纳，共同推进了环保事业的发展。</p><h3 style=\"text-align: start;\">五、未来的展望：可持续校园生态</h3><p style=\"text-align: start;\">这次餐具改革，只是该校构建可持续校园生态的第一步。未来，该校计划进一步深化绿色校园建设，包括推广太阳能和风能等可再生能源的使用、建立雨水收集系统用于灌溉、实施垃圾分类与资源回收项目等。通过这些综合性的措施，学校致力于打造一个从能源使用、建筑设计到日常运营全方位考虑可持续发展的模范校园，为学生创造一个绿色、健康的学习生活环境，同时也为我国乃至全球的环境保护事业贡献一份力量。</p>', '2026-03-01 22:11:07', 'admin', 0);
INSERT INTO `information` VALUES (4, 'http://localhost:9090/files/download/1734403802428-资讯6.png', '文化传承：学食堂推出地方特色美食周', '<h3 style=\"text-align: start;\">开启味蕾的探索之旅</h3><p style=\"text-align: start;\">“地方特色美食周”自启动以来，便受到了师生们的热烈欢迎。首周以四川美食为主题，食堂师傅们精心准备了地道的麻辣烫，那红油翻滚、香气四溢的画面，仿佛将人瞬间带到了巴蜀之地。学生们在品尝那一碗碗辣而不燥、麻中带香的美味时，不仅感受到了四川人对生活的热情，也对“食在四川，味在成都”有了更深的理解。</p><h3 style=\"text-align: start;\">穿越南北的美食对话</h3><p style=\"text-align: start;\">接下来的一周，广东早茶成为了主角。清晨的食堂，一笼笼热气腾腾的虾饺、烧卖、肠粉整齐排列，配以清香的茉莉花茶，让人在忙碌的学习之余，也能体验一把广东人的悠闲与精致。师生们围坐一起，边品茶边尝点心，不仅享受了味觉上的盛宴，更在轻松愉悦的氛围中交流了关于南北方饮食差异的见解，增进了相互间的理解和尊重。</p><h3 style=\"text-align: start;\">文化的味道，情感的纽带</h3><p style=\"text-align: start;\">“地方特色美食周”不仅仅是食物的展示，更是一场文化盛宴。每一站都伴随着相关的文化介绍和风俗展示，比如在湖南周，食堂旁边设立了小型展览，通过图片和文字介绍湘菜的特点以及湖南的风土人情，让远离家乡的湖南学子感受到一丝乡愁的慰藉。而在浙江周，师生们不仅品尝了东坡肉、西湖醋鱼等地道佳肴，还通过视频播放了解了杭州的美景与文化故事，让美食与美景相得益彰，共同编织了一段难忘的记忆。</p><h3 style=\"text-align: start;\">创新融合，传承发展</h3><p style=\"text-align: start;\">“地方特色美食周”在尊重传统的基础上，也不忘创新。食堂师傅们在保留菜品原有风味的同时，巧妙地融入现代元素，创造出一些新式融合菜，比如将东北的锅包肉与西餐的烹饪手法结合，或是将江南的清炖蟹粉狮子头与日式寿司理念相融合，这样的尝试既保留了传统精髓，又满足了年轻一代对新鲜事物的好奇与追求。</p><h3 style=\"text-align: start;\">结语：美食与文化的共鸣</h3><p style=\"text-align: start;\">通过这一系列的美食周活动，XX师范大学成功地将食堂变成了一个文化教育的平台，不仅让学生们的味蕾享受到了前所未有的旅行，更重要的是激发了他们对中国传统文化的兴趣与热爱，促进了文化的传承与交流。在这一过程中，食物不仅仅是物质的滋养，更是精神的桥梁，连接着过去与未来，连接着每一个参与其中的人。正如一位参与活动的学生所言：“在这里，每一口食物都是一个故事，每一次咀嚼都是对中华大地深深的敬意。”这正是“地方特色美食周”最美好的意义所在。</p>', '2026-03-01 22:11:07', 'admin', 0);
INSERT INTO `information` VALUES (5, 'http://localhost:9090/files/download/1734403828967-资讯5.png', '健康膳食计划：学院推广低GI饮食', '<h3 style=\"text-align: start;\">低GI饮食的科学基础</h3><p style=\"text-align: start;\">血糖生成指数（Glycemic Index, 简称GI），是指食物进入人体后引起血糖上升的速度和程度。低GI食物消化吸收慢，释放葡萄糖平缓，有助于维持血糖稳定，减少能量快速消耗后的疲劳感，同时也有助于控制体重、预防糖尿病等慢性疾病。XX职业技术学院引入这一概念，是基于对学生健康负责的长远考虑。</p><h3 style=\"text-align: start;\">合作与创新：营养专家的智慧结晶</h3><p style=\"text-align: start;\">为了确保饮食计划的专业性和有效性，学院与多名营养学领域的专家紧密合作。专家团队根据学生的年龄、性别、日常活动量等因素，综合评估了学生的营养需求，并设计出一系列符合低GI标准的餐品。这些餐品不仅考虑了营养均衡，还兼顾了口味的多样性，确保学生能在享受美味的同时收获健康。</p><h3 style=\"text-align: start;\">食堂的变革：低GI标识与菜单优化</h3><p style=\"text-align: start;\">食堂的变革首先体现在菜单上。每一道菜旁都清晰标注了其GI值，让学生在选择餐品时能够直观了解到食物对血糖的影响。此外，食堂还增设了“低GI推荐区”，集中展示了一系列如全谷物米饭、糙米粥、绿叶蔬菜、瘦肉及豆制品等低GI食品。通过这种方式，学生在日常饮食中自然而然地向更健康的选择倾斜。</p><h3 style=\"text-align: start;\">教育与实践并重：营养知识普及</h3><p style=\"text-align: start;\">除了实际操作层面的改变，学院还组织了一系列营养知识讲座和工作坊，邀请营养专家为师生讲解低GI饮食的重要性、如何识别和选择低GI食物、以及如何制定个人化的健康饮食计划。这些活动不仅增强了学生的健康意识，还让他们掌握了实用的健康管理技能，将健康饮食的理念融入日常生活。</p><h3 style=\"text-align: start;\">实践成果与反响</h3><p style=\"text-align: start;\">实施几个月来，“低GI饮食计划”成效显著。许多学生反映，在坚持低GI饮食后，不仅体重得到了有效控制，学习和运动时的精力更加集中，减少了下午时段的疲劳感，整体健康状况有了明显改善。同时，这一计划也激发了学生对健康饮食的兴趣，不少学生开始主动探索更多健康食谱，形成良好的饮食习惯。</p><h3 style=\"text-align: start;\">结语：健康饮食，未来可期</h3><p style=\"text-align: start;\">职业技术学院的“低GI饮食计划”是教育与健康理念相结合的成功案例，它不仅体现了学院对学生成长的全方位关怀，更为其他教育机构提供了可借鉴的模式。通过科学合理的饮食管理，学院正逐步构建一个以健康为基石的学习环境，助力每一位学生以最佳的状态迎接未来的挑战。这不仅是对个体健康的投资，更是对未来社会可持续发展的贡献。在这一过程中，我们看到的是教育的力量，更是对生命质量持续提升的不懈追求。</p>', '2026-03-01 22:11:07', 'admin', 0);
INSERT INTO `information` VALUES (6, 'http://localhost:9090/files/download/1734403850124-资讯4.png', '智慧支付普及：大学食堂全面启用无人收银系统', '<h3 style=\"text-align: start;\">智慧食堂：科技重塑就餐体验</h3><p style=\"text-align: start;\">随着人工智能、大数据、云计算等技术的飞速发展，智慧食堂的概念应运而生。这些大学食堂通过部署人脸识别、二维码扫描、RFID（无线射频识别）等多种智能支付手段，彻底告别了传统的现金交易和实体饭卡支付，实现了真正的无接触支付。学生们只需在终端前轻松一站，系统便能在秒级时间内完成身份验证与费用扣减，大大缩短了排队等待时间，有效缓解了高峰时段食堂的拥堵情况。</p><h3 style=\"text-align: start;\">安全高效，支付新体验</h3><p style=\"text-align: start;\">无人收银系统的背后，是强大的数据处理与安全保障技术。每个学生的面部信息在初次录入时便经过加密处理，严格遵守隐私保护法规，确保个人信息安全。同时，系统能自动记录每次消费详情，生成个性化消费报告，帮助学生了解自己的膳食结构与营养摄入情况，鼓励健康饮食习惯的养成。</p><h3 style=\"text-align: start;\">智能管理，精准服务</h3><p style=\"text-align: start;\">智慧食堂不仅仅是支付方式的变革，更是食堂管理的一场革命。借助先进的物联网技术，食材采购、库存管理、菜品制作到销售统计，整个链条实现了全程信息化。食堂管理者可以实时监控库存情况，精准预测食材需求，减少浪费，提高运营效率。同时，基于大数据分析，系统能够智能调整菜品供应，热门菜品适时补给，冷门菜品及时调整，既满足了师生的口味偏好，又优化了资源配置。</p><h3 style=\"text-align: start;\">健康饮食，智慧引导</h3><p style=\"text-align: start;\">智慧食堂还致力于推广健康饮食文化。系统根据学生的历史消费记录，结合营养专家的建议，推荐低脂、低糖、高纤维等健康菜品，引导学生做出更营养均衡的选择。此外，对于特殊饮食需求的学生，如素食者、过敏体质者等，智慧食堂也能提供个性化的饮食方案，体现了对每位学生个体差异的尊重与照顾。</p><h3 style=\"text-align: start;\">推动智慧校园建设，展望未来</h3><p style=\"text-align: start;\">大学食堂全面启用无人收银系统，是智慧校园建设的重要一环。它不仅提升了食堂的服务质量和管理效率，还为学生创造了更加安全、便捷、健康的就餐环境，是教育与科技深度融合的生动实践。未来，随着技术的不断进步和应用场景的拓宽，智慧食堂还将集成更多智能化功能，如情绪识别、健康监测等，进一步提升校园生活的智能化水平，为师生营造更加舒适、高效的校园生活环境。</p><h3 style=\"text-align: start;\">结语</h3><p style=\"text-align: start;\">在数字化转型的大潮下，智慧食堂的全面启用，是科技进步与教育创新的一次有力握手。它不仅代表了现代高校后勤管理的前沿趋势，更是对未来智慧校园蓝图的积极探索。随着无人收银系统在大学食堂的广泛应用，我们有理由相信，一个更加智能、高效、健康的校园生活正款款走来，为新时代的高等教育注入了新的活力与可能。</p>', '2026-03-01 22:11:07', 'admin', 0);
INSERT INTO `information` VALUES (7, 'http://localhost:9090/files/download/1734403873304-资讯2.png', '绿色环保食堂：学院实行全面无塑政策', '<h3 style=\"text-align: start;\">禁塑行动，守护绿色地球</h3><p style=\"text-align: start;\">一次性塑料餐具因其轻便、成本低廉而广泛应用于餐饮业，但其难以降解的特性对环境造成了巨大压力，特别是对海洋生态系统的破坏尤为严重。XX学院食堂深刻认识到这一问题，决定从源头上解决塑料污染问题，全面淘汰一次性塑料餐具，取而代之的是可降解材料餐具。这类餐具通常由玉米淀粉、甘蔗渣、竹纤维等天然资源提取物制成，能够在自然条件下较快分解，大大降低了对环境的长期负担。这一改变，虽看似微小，却在日常生活中实践了“减塑”理念，影响深远。</p><h3 style=\"text-align: start;\">绿意盎然，打造自然就餐空间</h3><p style=\"text-align: start;\">除了餐具材质的变革，XX学院食堂在内部装饰上也大做文章，以绿色植物为主题，营造出一片生机勃勃、自然和谐的就餐环境。墙壁上挂满了垂直花园，窗台上摆放着各式盆栽，甚至在餐桌上也不乏小巧的绿植点缀，让师生在享用美食的同时，也能感受到大自然的清新与宁静。这种设计不仅美化了就餐环境，更在潜移默化中增强了师生的环保意识，提醒每个人珍惜自然资源，保护生态环境。</p><h3 style=\"text-align: start;\">厨余分类，实践循环经济</h3><p style=\"text-align: start;\">此外，XX学院还启动了厨余垃圾分类项目，这是一项将环保理念深入到食堂日常运营中的重要实践。食堂内设置了清晰标识的分类垃圾桶，引导师生将剩饭剩菜、果皮纸屑等分别投放。这些分类后的厨余垃圾被送往专门的处理中心，通过生物技术转化为有机肥料或生物能源，真正实现了垃圾减量化、资源化、无害化处理。这一循环利用的模式，不仅减少了垃圾填埋和焚烧带来的环境污染，还为农业生产提供了宝贵的资源，体现了循环经济的精髓。</p><h3 style=\"text-align: start;\">环保教育，培育绿色公民</h3><p style=\"text-align: start;\">XX学院在推进上述环保举措的同时，也高度重视环保教育的普及。学院定期举办环保主题讲座、工作坊和实践活动，邀请环保专家进校分享，组织学生参与厨余堆肥实验、可降解材料的认识与制作等活动，让学生在亲身体验中深化对环保理念的理解与认同。通过这些教育活动，XX学院不仅培养了一批具有社会责任感和环保意识的未来领导者，也在校园内外播撒了绿色生活的种子。</p><h3 style=\"text-align: start;\">结语</h3><p style=\"text-align: start;\">学院食堂的这一系列环保举措，是学院整体绿色发展战略的一部分，也是对我国乃至全球环保目标的积极响应。通过从餐具选择到环境布置，再到垃圾处理的全方位改革，XX学院不仅创造了一个更加健康、可持续的校园环境，更为其他教育机构和社会各界提供了可借鉴的环保实践案例。这一系列的绿色行动，无疑是在告诉我们，每个人的小小努力，汇聚起来就是推动地球走向更加绿色、健康的强大力量。XX学院正以实际行动，为构建人与自然和谐共生的美好未来贡献着自己的力量。</p>', '2026-03-01 22:11:07', 'admin', 0);

-- ----------------------------
-- Table structure for notice
-- ----------------------------
DROP TABLE IF EXISTS `notice`;
CREATE TABLE `notice`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '公告标题',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '公告内容',
  `time` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '发布时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '系统公告表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of notice
-- ----------------------------
INSERT INTO `notice` VALUES (1, '今天天气真的不错', '今天好开心呀！因为天气很好，我又可以肆无忌惮的跟着武哥和青哥学习了！！真的好开心！', '2026-03-01 22:11:07');
INSERT INTO `notice` VALUES (2, '项目所有功能开发完毕！', '我的项目所有的功能都开发完啦！真的很有成就感！', '2026-03-01 22:11:07');
INSERT INTO `notice` VALUES (3, '项目功能都测试完成，准备上线！', '经过半个月的学习和练习，终于把这个项目完成了，可以打包上线了！', '2026-03-01 22:11:07');

-- ----------------------------
-- Table structure for orders
-- ----------------------------
DROP TABLE IF EXISTS `orders`;
CREATE TABLE `orders`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `student_id` int NULL DEFAULT NULL COMMENT '学生ID',
  `order_no` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '订单编号',
  `create_time` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '下单时间',
  `pay_time` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '支付时间',
  `pay_no` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '支付单号',
  `pay_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '支付方式',
  `price` decimal(10, 2) NULL DEFAULT NULL COMMENT '订单价格',
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '订单状态',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 18 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '订单信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of orders
-- ----------------------------
INSERT INTO `orders` VALUES (10, 1, '20241218161609', '2026-03-01 22:11:07', '2026-03-01 22:11:07', '113547454151000029477755902269', '支付宝', 75.00, '已完成');
INSERT INTO `orders` VALUES (11, 1, '20241218165255', '2026-03-01 22:11:07', '2026-03-01 22:11:07', '770495663905174939688356691972', '微信', 78.00, '已完成');
INSERT INTO `orders` VALUES (13, 2, '20241218172439', '2026-03-01 22:11:07', '2026-03-01 22:11:07', '765842114485163128434046918824', '微信', 104.00, '已完成');
INSERT INTO `orders` VALUES (14, 1, '20241218173341', '2026-03-01 22:11:07', '2026-03-01 22:11:07', '945945043145064457208839294321', '微信', 23.00, '已支付');
INSERT INTO `orders` VALUES (15, 1, '20241219223225', '2026-03-01 22:11:07', '2026-03-01 22:11:07', '056382291053625219540592506541', '微信', 32.00, '已支付');
INSERT INTO `orders` VALUES (16, 1, '20251127224527', '2026-03-01 22:11:07', '2026-03-01 22:11:07', '028204866488974941786873047687', '支付宝', 55.00, '已上餐');
INSERT INTO `orders` VALUES (17, 1, '20251129101711', '2026-03-01 22:11:07', '2026-03-01 22:11:07', '097755987812975231137475990348', '支付宝', 282.00, '已上餐');

-- ----------------------------
-- Table structure for orders_item
-- ----------------------------
DROP TABLE IF EXISTS `orders_item`;
CREATE TABLE `orders_item`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `dish_id` int NULL DEFAULT NULL COMMENT '菜品ID',
  `num` int NULL DEFAULT NULL COMMENT '份数',
  `score` int NULL DEFAULT 0 COMMENT '评分',
  `comment` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '评价',
  `student_id` int NULL DEFAULT NULL COMMENT '学生ID',
  `order_id` int NULL DEFAULT NULL COMMENT '订单ID',
  `time` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '评价时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 33 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '订单明细表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of orders_item
-- ----------------------------
INSERT INTO `orders_item` VALUES (17, 1, 1, 5, '很好吃，第二次来点这个了！', 1, 10, '2026-03-01 22:11:07');
INSERT INTO `orders_item` VALUES (18, 2, 1, 0, NULL, 1, 10, '2026-03-01 22:11:07');
INSERT INTO `orders_item` VALUES (19, 11, 1, 5, '这个特色猪脚饭太好吃了，跟我妈妈做的味道一样！', 1, 11, '2026-03-01 22:11:07');
INSERT INTO `orders_item` VALUES (20, 1, 1, 5, '黄蜀郎鸡公煲就是好吃，很下饭！', 1, 11, '2026-03-01 22:11:07');
INSERT INTO `orders_item` VALUES (22, 6, 2, 0, NULL, 2, 13, '2026-03-01 22:11:07');
INSERT INTO `orders_item` VALUES (23, 10, 1, 0, NULL, 2, 13, '2026-03-01 22:11:07');
INSERT INTO `orders_item` VALUES (24, 7, 1, 0, NULL, 2, 13, '2026-03-01 22:11:07');
INSERT INTO `orders_item` VALUES (25, 8, 1, 0, NULL, 2, 13, '2026-03-01 22:11:07');
INSERT INTO `orders_item` VALUES (26, 5, 1, 0, NULL, 2, 13, '2026-03-01 22:11:07');
INSERT INTO `orders_item` VALUES (27, 4, 1, 0, NULL, 1, 14, '2026-03-01 22:11:07');
INSERT INTO `orders_item` VALUES (28, 6, 2, 0, NULL, 1, 15, '2026-03-01 22:11:07');
INSERT INTO `orders_item` VALUES (29, 1, 1, 0, NULL, 1, 16, '2026-03-01 22:11:07');
INSERT INTO `orders_item` VALUES (30, 3, 1, 0, NULL, 1, 17, '2026-03-01 22:11:07');
INSERT INTO `orders_item` VALUES (31, 2, 2, 0, NULL, 1, 17, '2026-03-01 22:11:07');
INSERT INTO `orders_item` VALUES (32, 1, 4, 0, NULL, 1, 17, '2026-03-01 22:11:07');

-- ----------------------------
-- Table structure for praise
-- ----------------------------
DROP TABLE IF EXISTS `praise`;
CREATE TABLE `praise`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `student_id` int NULL DEFAULT NULL COMMENT '学生ID',
  `dish_id` int NULL DEFAULT NULL COMMENT '菜品ID',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 23 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '点赞信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of praise
-- ----------------------------
INSERT INTO `praise` VALUES (13, 2, 1);
INSERT INTO `praise` VALUES (14, 2, 2);
INSERT INTO `praise` VALUES (15, 1, 7);
INSERT INTO `praise` VALUES (16, 2, 6);
INSERT INTO `praise` VALUES (17, 2, 10);
INSERT INTO `praise` VALUES (18, 1, 11);
INSERT INTO `praise` VALUES (19, 2, 8);
INSERT INTO `praise` VALUES (20, 1, 2);
INSERT INTO `praise` VALUES (22, 1, 1);

-- ----------------------------
-- Table structure for search
-- ----------------------------
DROP TABLE IF EXISTS `search`;
CREATE TABLE `search`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '名称',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 21 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '搜索信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of search
-- ----------------------------
INSERT INTO `search` VALUES (3, '饭');
INSERT INTO `search` VALUES (4, '肉好少');
INSERT INTO `search` VALUES (5, '没有鱼');
INSERT INTO `search` VALUES (8, '好吃');
INSERT INTO `search` VALUES (9, '嘿嘿嘿，好吃');
INSERT INTO `search` VALUES (10, '急急急');
INSERT INTO `search` VALUES (13, '我想喝瑞幸咖啡，早八续命');
INSERT INTO `search` VALUES (15, '是茶颜');
INSERT INTO `search` VALUES (16, '有没有新菜品');
INSERT INTO `search` VALUES (20, '蜜雪冰城');
INSERT INTO `search` VALUES (21, '瑞幸咖啡');

-- ----------------------------
-- Table structure for sideshow
-- ----------------------------
DROP TABLE IF EXISTS `sideshow`;
CREATE TABLE `sideshow`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '名称',
  `img` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '图片',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '轮播图信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sideshow
-- ----------------------------
INSERT INTO `sideshow` VALUES (1, '台式卤肉饭', 'http://localhost:9090/files/download/1733906812111-un1.jpg');
INSERT INTO `sideshow` VALUES (2, '鲍汁捞饭', 'http://localhost:9090/files/download/1733906893219-lun2.jpg');
INSERT INTO `sideshow` VALUES (3, '野山椒牛肉饭', 'http://localhost:9090/files/download/1733906912614-lun3.jpg');

-- ----------------------------
-- Table structure for student
-- ----------------------------
DROP TABLE IF EXISTS `student`;
CREATE TABLE `student`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `username` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '账号',
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '密码',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '姓名',
  `role` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '角色',
  `avatar` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '头像',
  `phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '电话',
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '邮箱',
  `account` double(10, 2) NULL DEFAULT 0.00 COMMENT '余额',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '学生信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of student
-- ----------------------------
INSERT INTO `student` VALUES (1, 'zhangsan', '123456', '张三', 'STUDENT', 'http://localhost:9090/files/download/1733821122270-芭芭拉.jpeg', '18899990011', 'zhangsan@xm.com', 9565.00);
INSERT INTO `student` VALUES (2, 'lisi', '123456', '李四', 'STUDENT', 'http://localhost:9090/files/download/1733821190845-派蒙.jpeg', '18877776666', 'lisi@xm.com', 96.00);
INSERT INTO `student` VALUES (3, 'wangwu', '123456', 'wangwu', 'STUDENT', NULL, NULL, NULL, 0.00);
INSERT INTO `student` VALUES (4, 'zhaoliu', '123456', 'zhaoliu', 'STUDENT', NULL, NULL, NULL, 0.00);

-- ----------------------------
-- Table structure for business
-- ----------------------------
DROP TABLE IF EXISTS `business`;
CREATE TABLE `business`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `username` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '账号',
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '密码',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '姓名',
  `avatar` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '头像',
  `role` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '角色',
  `phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '电话',
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '邮箱',
  `shop_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '店铺名称',
  `address` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '地址',
  `status` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT '营业中' COMMENT '状态',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_username`(`username` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '商户表' ROW_FORMAT = DYNAMIC;

SET FOREIGN_KEY_CHECKS = 1;
