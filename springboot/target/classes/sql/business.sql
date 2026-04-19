-- 商户表
CREATE TABLE `business` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `username` varchar(255) DEFAULT NULL COMMENT '账号',
  `password` varchar(255) DEFAULT NULL COMMENT '密码',
  `name` varchar(255) DEFAULT NULL COMMENT '姓名',
  `avatar` varchar(500) DEFAULT NULL COMMENT '头像',
  `role` varchar(50) DEFAULT NULL COMMENT '角色',
  `phone` varchar(20) DEFAULT NULL COMMENT '电话',
  `email` varchar(255) DEFAULT NULL COMMENT '邮箱',
  `shop_name` varchar(255) DEFAULT NULL COMMENT '店铺名称',
  `address` varchar(500) DEFAULT NULL COMMENT '地址',
  `status` varchar(50) DEFAULT '营业中' COMMENT '状态',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_username` (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='商户表';

