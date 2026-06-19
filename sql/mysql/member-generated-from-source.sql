-- Auto-generated from current source DO classes.
-- Module: member
-- Generated at: 2026-06-19T13:16:05.140Z
-- Review before importing. This is inferred DDL, not official production SQL.
SET NAMES utf8mb4;
-- Source: yudao-module-member/src/main/java/cn/iocoder/yudao/module/member/dal/dataobject/address/MemberAddressDO.java
CREATE TABLE IF NOT EXISTS `member_address` (
  `id` bigint NOT NULL COMMENT '用户收件地址 DO',
  `user_id` bigint DEFAULT NULL COMMENT '用户编号',
  `name` varchar(255) DEFAULT NULL COMMENT '收件人名称',
  `mobile` varchar(255) DEFAULT NULL COMMENT '手机号',
  `area_id` bigint DEFAULT NULL COMMENT '地区编号',
  `detail_address` text DEFAULT NULL COMMENT '收件详细地址',
  `default_status` bit(1) DEFAULT NULL COMMENT '是否默认 true - 默认收件地址',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MemberAddressDO';

-- Source: yudao-module-member/src/main/java/cn/iocoder/yudao/module/member/dal/dataobject/config/MemberConfigDO.java
CREATE TABLE IF NOT EXISTS `member_config` (
  `id` bigint NOT NULL COMMENT '会员配置 DO',
  `point_trade_deduct_enable` bit(1) DEFAULT NULL COMMENT '积分抵扣开关',
  `point_trade_deduct_unit_price` int DEFAULT NULL COMMENT '积分抵扣，单位：分 1 积分抵扣多少分',
  `point_trade_deduct_max_price` int DEFAULT NULL COMMENT '积分抵扣最大值',
  `point_trade_give_point` int DEFAULT NULL COMMENT '1 元赠送多少分',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MemberConfigDO';

-- Source: yudao-module-member/src/main/java/cn/iocoder/yudao/module/member/dal/dataobject/level/MemberExperienceRecordDO.java
CREATE TABLE IF NOT EXISTS `member_experience_record` (
  `id` bigint NOT NULL COMMENT '会员经验记录 DO',
  `user_id` bigint DEFAULT NULL COMMENT '用户编号',
  `biz_type` int DEFAULT NULL COMMENT '业务类型 <p>',
  `biz_id` varchar(255) DEFAULT NULL COMMENT '业务编号',
  `title` varchar(255) DEFAULT NULL COMMENT '标题',
  `description` text DEFAULT NULL COMMENT '描述',
  `experience` int DEFAULT NULL COMMENT '经验',
  `total_experience` int DEFAULT NULL COMMENT '变更后的经验',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MemberExperienceRecordDO';

-- Source: yudao-module-member/src/main/java/cn/iocoder/yudao/module/member/dal/dataobject/group/MemberGroupDO.java
CREATE TABLE IF NOT EXISTS `member_group` (
  `id` bigint NOT NULL COMMENT '用户分组 DO',
  `name` varchar(255) DEFAULT NULL COMMENT '名称',
  `remark` text DEFAULT NULL COMMENT '备注',
  `status` int DEFAULT NULL COMMENT '状态 <p>',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MemberGroupDO';

-- Source: yudao-module-member/src/main/java/cn/iocoder/yudao/module/member/dal/dataobject/level/MemberLevelDO.java
CREATE TABLE IF NOT EXISTS `member_level` (
  `id` bigint NOT NULL COMMENT '会员等级 DO 配置每个等级需要的积分',
  `name` varchar(255) DEFAULT NULL COMMENT '等级名称',
  `level` int DEFAULT NULL COMMENT '等级',
  `experience` int DEFAULT NULL COMMENT '升级经验',
  `discount_percent` int DEFAULT NULL COMMENT '享受折扣',
  `icon` varchar(255) DEFAULT NULL COMMENT '等级图标',
  `background_url` text DEFAULT NULL COMMENT '等级背景图',
  `status` int DEFAULT NULL COMMENT '状态 <p>',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MemberLevelDO';

-- Source: yudao-module-member/src/main/java/cn/iocoder/yudao/module/member/dal/dataobject/level/MemberLevelRecordDO.java
CREATE TABLE IF NOT EXISTS `member_level_record` (
  `id` bigint NOT NULL COMMENT '会员等级记录 DO 用户每次等级发生变更时，记录一条日志',
  `user_id` bigint DEFAULT NULL COMMENT '用户编号',
  `level_id` bigint DEFAULT NULL COMMENT '等级编号',
  `level` int DEFAULT NULL COMMENT '会员等级',
  `discount_percent` int DEFAULT NULL COMMENT '享受折扣',
  `experience` int DEFAULT NULL COMMENT '升级经验',
  `user_experience` int DEFAULT NULL COMMENT '会员此时的经验',
  `remark` text DEFAULT NULL COMMENT '备注',
  `description` text DEFAULT NULL COMMENT '描述',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MemberLevelRecordDO';

-- Source: yudao-module-member/src/main/java/cn/iocoder/yudao/module/member/dal/dataobject/point/MemberPointRecordDO.java
CREATE TABLE IF NOT EXISTS `member_point_record` (
  `id` bigint NOT NULL COMMENT '用户积分记录 DO',
  `user_id` bigint DEFAULT NULL COMMENT '用户编号 对应 MemberUserDO 的 id 属性',
  `biz_id` varchar(255) DEFAULT NULL COMMENT '业务编码',
  `biz_type` int DEFAULT NULL COMMENT '业务类型',
  `title` varchar(255) DEFAULT NULL COMMENT '积分标题',
  `description` text DEFAULT NULL COMMENT '积分描述',
  `point` int DEFAULT NULL COMMENT '变动积分 1、正数表示获得积分 2、负数表示消耗积分',
  `total_point` int DEFAULT NULL COMMENT '变动后的积分',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MemberPointRecordDO';

-- Source: yudao-module-member/src/main/java/cn/iocoder/yudao/module/member/dal/dataobject/signin/MemberSignInConfigDO.java
CREATE TABLE IF NOT EXISTS `member_sign_in_config` (
  `id` bigint NOT NULL COMMENT '签到规则 DO',
  `day` int DEFAULT NULL COMMENT '签到第 x 天',
  `point` int DEFAULT NULL COMMENT '奖励积分',
  `experience` int DEFAULT NULL COMMENT '奖励经验',
  `status` int DEFAULT NULL COMMENT '状态',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MemberSignInConfigDO';

-- Source: yudao-module-member/src/main/java/cn/iocoder/yudao/module/member/dal/dataobject/signin/MemberSignInRecordDO.java
CREATE TABLE IF NOT EXISTS `member_sign_in_record` (
  `id` bigint NOT NULL COMMENT '签到记录 DO',
  `user_id` bigint DEFAULT NULL COMMENT '签到用户',
  `day` int DEFAULT NULL COMMENT '第几天签到',
  `point` int DEFAULT NULL COMMENT '签到的积分',
  `experience` int DEFAULT NULL COMMENT '签到的经验',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MemberSignInRecordDO';

-- Source: yudao-module-member/src/main/java/cn/iocoder/yudao/module/member/dal/dataobject/tag/MemberTagDO.java
CREATE TABLE IF NOT EXISTS `member_tag` (
  `id` bigint NOT NULL COMMENT '会员标签 DO',
  `name` varchar(255) DEFAULT NULL COMMENT '标签名称',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MemberTagDO';

-- Source: yudao-module-member/src/main/java/cn/iocoder/yudao/module/member/dal/dataobject/user/MemberUserDO.java
CREATE TABLE IF NOT EXISTS `member_user` (
  `id` bigint NOT NULL COMMENT '会员用户 DO',
  `mobile` varchar(255) DEFAULT NULL COMMENT '手机',
  `email` varchar(255) DEFAULT NULL COMMENT '邮箱',
  `password` varchar(255) DEFAULT NULL COMMENT '加密后的密码',
  `status` int DEFAULT NULL COMMENT '帐号状态',
  `register_ip` varchar(255) DEFAULT NULL COMMENT '注册 IP',
  `register_terminal` int DEFAULT NULL COMMENT '注册终端',
  `login_ip` varchar(255) DEFAULT NULL COMMENT '最后登录IP',
  `login_date` datetime DEFAULT NULL COMMENT '最后登录时间',
  `nickname` varchar(255) DEFAULT NULL COMMENT '用户昵称',
  `avatar` varchar(512) DEFAULT NULL COMMENT '用户头像',
  `name` varchar(255) DEFAULT NULL COMMENT '真实名字',
  `sex` int DEFAULT NULL COMMENT '性别',
  `birthday` datetime DEFAULT NULL COMMENT '出生日期',
  `area_id` int DEFAULT NULL COMMENT '所在地',
  `mark` varchar(255) DEFAULT NULL COMMENT '用户备注',
  `point` int DEFAULT NULL COMMENT '积分',
  `tag_ids` json DEFAULT NULL COMMENT '会员标签列表，以逗号分隔',
  `level_id` bigint DEFAULT NULL COMMENT '会员级别编号',
  `experience` int DEFAULT NULL COMMENT '会员经验',
  `group_id` bigint DEFAULT NULL COMMENT '用户分组编号',
  `tenant_id` bigint DEFAULT NULL COMMENT '租户编号',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MemberUserDO';

