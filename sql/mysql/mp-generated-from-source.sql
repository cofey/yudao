-- Auto-generated from current source DO classes.
-- Module: mp
-- Generated at: 2026-06-19T13:16:05.141Z
-- Review before importing. This is inferred DDL, not official production SQL.
SET NAMES utf8mb4;
-- Source: yudao-module-mp/src/main/java/cn/iocoder/yudao/module/mp/dal/dataobject/account/MpAccountDO.java
CREATE TABLE IF NOT EXISTS `mp_account` (
  `id` bigint NOT NULL COMMENT '公众号账号 DO',
  `name` varchar(255) DEFAULT NULL COMMENT '公众号名称',
  `account` varchar(255) DEFAULT NULL COMMENT '公众号账号',
  `app_id` varchar(255) DEFAULT NULL COMMENT '公众号 appid',
  `app_secret` varchar(255) DEFAULT NULL COMMENT '公众号密钥',
  `token` varchar(255) DEFAULT NULL COMMENT '公众号token',
  `aes_key` varchar(255) DEFAULT NULL COMMENT '消息加解密密钥',
  `qr_code_url` text DEFAULT NULL COMMENT '二维码图片 URL',
  `remark` text DEFAULT NULL COMMENT '备注',
  `tenant_id` bigint DEFAULT NULL COMMENT '租户编号',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MpAccountDO';

-- Source: yudao-module-mp/src/main/java/cn/iocoder/yudao/module/mp/dal/dataobject/message/MpAutoReplyDO.java
CREATE TABLE IF NOT EXISTS `mp_auto_reply` (
  `id` bigint NOT NULL COMMENT '公众号消息自动回复 DO',
  `account_id` bigint DEFAULT NULL COMMENT '公众号账号的编号',
  `app_id` varchar(255) DEFAULT NULL COMMENT '公众号 appId',
  `type` int DEFAULT NULL COMMENT '回复类型',
  `request_keyword` text DEFAULT NULL COMMENT '请求的关键字',
  `request_match` int DEFAULT NULL COMMENT '请求的关键字的匹配',
  `request_message_type` text DEFAULT NULL COMMENT '请求的消息类型',
  `response_message_type` text DEFAULT NULL COMMENT '回复的消息类型',
  `response_content` text DEFAULT NULL COMMENT '回复的消息内容',
  `response_media_id` text DEFAULT NULL COMMENT '回复的媒体 id',
  `response_media_url` text DEFAULT NULL COMMENT '回复的媒体 URL',
  `response_title` text DEFAULT NULL COMMENT '回复的标题',
  `response_description` text DEFAULT NULL COMMENT '回复的描述',
  `response_thumb_media_id` text DEFAULT NULL COMMENT '回复的缩略图的媒体 id，通过素材管理中的接口上传多媒体文件，得到的 id',
  `response_thumb_media_url` text DEFAULT NULL COMMENT '回复的缩略图的媒体 URL',
  `response_articles` json DEFAULT NULL COMMENT '回复的图文消息',
  `response_music_url` text DEFAULT NULL COMMENT '回复的音乐链接',
  `response_hq_music_url` text DEFAULT NULL COMMENT '回复的高质量音乐链接 WIFI 环境优先使用该链接播放音乐',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MpAutoReplyDO';

-- Source: yudao-module-mp/src/main/java/cn/iocoder/yudao/module/mp/dal/dataobject/material/MpMaterialDO.java
CREATE TABLE IF NOT EXISTS `mp_material` (
  `id` bigint NOT NULL COMMENT '公众号素材 DO 1. <a href="https://developers.weixin.qq.com/doc/offiaccount/Asset_Management/New_temporary_materials.html">临时素材</a> 2. <a href="https://developers.weixin.qq.com/doc/offia',
  `account_id` bigint DEFAULT NULL COMMENT '公众号账号的编号',
  `app_id` varchar(255) DEFAULT NULL COMMENT '公众号 appId',
  `media_id` varchar(512) DEFAULT NULL COMMENT '公众号素材 id',
  `type` varchar(255) DEFAULT NULL COMMENT '文件类型',
  `permanent` bit(1) DEFAULT NULL COMMENT '是否永久 true - 永久素材 false - 临时素材',
  `url` text DEFAULT NULL COMMENT '文件服务器的 URL',
  `name` varchar(255) DEFAULT NULL COMMENT '名字 永久素材：非空 临时素材：可能为空。 1. 为空的情况：粉丝主动发送的图片、语音等 2. 非空的情况：主动发送给粉丝的图片、语音等',
  `mp_url` text DEFAULT NULL COMMENT '公众号文件 URL 只有【永久素材】使用',
  `title` varchar(255) DEFAULT NULL COMMENT '视频素材的标题 只有【永久素材】使用',
  `introduction` varchar(255) DEFAULT NULL COMMENT '视频素材的描述 只有【永久素材】使用',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MpMaterialDO';

-- Source: yudao-module-mp/src/main/java/cn/iocoder/yudao/module/mp/dal/dataobject/menu/MpMenuDO.java
CREATE TABLE IF NOT EXISTS `mp_menu` (
  `id` bigint NOT NULL COMMENT '公众号菜单 DO',
  `account_id` bigint DEFAULT NULL COMMENT '公众号账号的编号',
  `app_id` varchar(255) DEFAULT NULL COMMENT '公众号 appId',
  `name` varchar(255) DEFAULT NULL COMMENT '菜单名称',
  `) 来实现转换，原因是 ` varchar(255) DEFAULT NULL COMMENT '菜单标识 支持多 DB 类型时，无法直接使用 key + @TableField("menuKey") 来实现转换，原因是 "menuKey" AS key 而存在报错',
  `parent_id` bigint DEFAULT NULL COMMENT '父菜单编号',
  `type` varchar(255) DEFAULT NULL COMMENT '按钮类型',
  `url` text DEFAULT NULL COMMENT '网页链接 粉丝点击菜单可打开链接，不超过 1024 字节',
  `mini_program_app_id` varchar(255) DEFAULT NULL COMMENT '小程序的 appId',
  `mini_program_page_path` text DEFAULT NULL COMMENT '小程序的页面路径',
  `article_id` varchar(255) DEFAULT NULL COMMENT '跳转图文的媒体编号',
  `reply_message_type` text DEFAULT NULL COMMENT '消息类型',
  `reply_content` text DEFAULT NULL COMMENT '回复的消息内容',
  `reply_media_id` varchar(512) DEFAULT NULL COMMENT '回复的媒体 id',
  `reply_media_url` text DEFAULT NULL COMMENT '回复的媒体 URL',
  `reply_title` varchar(255) DEFAULT NULL COMMENT '回复的标题',
  `reply_description` text DEFAULT NULL COMMENT '回复的描述',
  `reply_thumb_media_id` varchar(512) DEFAULT NULL COMMENT '回复的缩略图的媒体 id，通过素材管理中的接口上传多媒体文件，得到的 id',
  `reply_thumb_media_url` text DEFAULT NULL COMMENT '回复的缩略图的媒体 URL',
  `reply_articles` json DEFAULT NULL COMMENT '回复的图文消息数组',
  `reply_music_url` text DEFAULT NULL COMMENT '回复的音乐链接',
  `reply_hq_music_url` text DEFAULT NULL COMMENT '回复的高质量音乐链接 WIFI 环境优先使用该链接播放音乐',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MpMenuDO';

-- Source: yudao-module-mp/src/main/java/cn/iocoder/yudao/module/mp/dal/dataobject/message/MpMessageDO.java
CREATE TABLE IF NOT EXISTS `mp_message` (
  `id` bigint NOT NULL COMMENT '公众号消息 DO',
  `msg_id` bigint DEFAULT NULL COMMENT '微信公众号消息 id',
  `account_id` bigint DEFAULT NULL COMMENT '公众号账号的 ID',
  `app_id` varchar(255) DEFAULT NULL COMMENT '公众号 appid',
  `user_id` bigint DEFAULT NULL COMMENT '公众号粉丝的编号',
  `openid` varchar(255) DEFAULT NULL COMMENT '公众号粉丝标志',
  `type` varchar(255) DEFAULT NULL COMMENT '消息类型',
  `send_from` int DEFAULT NULL COMMENT '消息来源',
  `content` text DEFAULT NULL COMMENT '消息内容',
  `media_id` varchar(512) DEFAULT NULL COMMENT '媒体文件的编号',
  `media_url` text DEFAULT NULL COMMENT '媒体文件的 URL',
  `recognition` varchar(255) DEFAULT NULL COMMENT '语音识别后文本',
  `format` varchar(255) DEFAULT NULL COMMENT '语音格式，如 amr，speex 等',
  `title` varchar(255) DEFAULT NULL COMMENT '标题',
  `description` text DEFAULT NULL COMMENT '描述',
  `thumb_media_id` varchar(512) DEFAULT NULL COMMENT '缩略图的媒体 id，通过素材管理中的接口上传多媒体文件，得到的 id',
  `thumb_media_url` text DEFAULT NULL COMMENT '缩略图的媒体 URL',
  `url` text DEFAULT NULL COMMENT '点击图文消息跳转链接',
  `location_x` decimal(24, 6) DEFAULT NULL COMMENT '地理位置维度',
  `location_y` decimal(24, 6) DEFAULT NULL COMMENT '地理位置经度',
  `scale` decimal(24, 6) DEFAULT NULL COMMENT '地图缩放大小',
  `label` varchar(255) DEFAULT NULL COMMENT '详细地址 例如说杨浦区黄兴路 221-4 号临',
  `articles` json DEFAULT NULL COMMENT '图文消息数组',
  `music_url` text DEFAULT NULL COMMENT '音乐链接',
  `hq_music_url` text DEFAULT NULL COMMENT '高质量音乐链接 WIFI 环境优先使用该链接播放音乐',
  `event` varchar(255) DEFAULT NULL COMMENT '事件类型',
  `event_key` varchar(255) DEFAULT NULL COMMENT '事件 Key',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MpMessageDO';

-- Source: yudao-module-mp/src/main/java/cn/iocoder/yudao/module/mp/dal/dataobject/message/MpMessageTemplateDO.java
CREATE TABLE IF NOT EXISTS `mp_message_template` (
  `id` bigint NOT NULL COMMENT '公众号模版消息 DO',
  `account_id` bigint DEFAULT NULL COMMENT '公众号账号的编号',
  `app_id` varchar(255) DEFAULT NULL COMMENT '公众号 appId',
  `template_id` text DEFAULT NULL COMMENT '公众号模板 ID',
  `title` varchar(255) DEFAULT NULL COMMENT '标题',
  `content` text DEFAULT NULL COMMENT '模板内容',
  `example` varchar(255) DEFAULT NULL COMMENT '模板示例',
  `primary_industry` varchar(255) DEFAULT NULL COMMENT '模板所属行业的一级行业',
  `deputy_industry` varchar(255) DEFAULT NULL COMMENT '模板所属行业的二级行业',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MpMessageTemplateDO';

-- Source: yudao-module-mp/src/main/java/cn/iocoder/yudao/module/mp/dal/dataobject/tag/MpTagDO.java
CREATE TABLE IF NOT EXISTS `mp_tag` (
  `id` bigint NOT NULL COMMENT '公众号标签 DO',
  `tag_id` bigint DEFAULT NULL COMMENT '公众号标签 id',
  `name` varchar(255) DEFAULT NULL COMMENT '标签名',
  `count` int DEFAULT NULL COMMENT '此标签下粉丝数',
  `account_id` bigint DEFAULT NULL COMMENT '公众号账号的编号',
  `app_id` varchar(255) DEFAULT NULL COMMENT '公众号 appId',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MpTagDO';

-- Source: yudao-module-mp/src/main/java/cn/iocoder/yudao/module/mp/dal/dataobject/user/MpUserDO.java
CREATE TABLE IF NOT EXISTS `mp_user` (
  `id` bigint NOT NULL COMMENT '微信公众号粉丝 DO',
  `openid` varchar(255) DEFAULT NULL COMMENT '粉丝标识',
  `union_id` varchar(255) DEFAULT NULL COMMENT '微信生态唯一标识',
  `subscribe_status` int DEFAULT NULL COMMENT '关注状态 1. 开启 - 已关注 2. 禁用 - 取消关注',
  `subscribe_time` datetime DEFAULT NULL COMMENT '关注时间',
  `unsubscribe_time` datetime DEFAULT NULL COMMENT '取消关注时间',
  `nickname` varchar(255) DEFAULT NULL COMMENT '昵称 注意，2021-12-27 公众号接口不再返回头像和昵称，只能通过微信公众号的网页登录获取',
  `head_image_url` text DEFAULT NULL COMMENT '头像地址 注意，2021-12-27 公众号接口不再返回头像和昵称，只能通过微信公众号的网页登录获取',
  `language` varchar(255) DEFAULT NULL COMMENT '语言',
  `country` varchar(255) DEFAULT NULL COMMENT '国家',
  `province` varchar(255) DEFAULT NULL COMMENT '省份',
  `city` varchar(255) DEFAULT NULL COMMENT '城市',
  `remark` text DEFAULT NULL COMMENT '备注',
  `tag_ids` json DEFAULT NULL COMMENT '标签编号数组',
  `account_id` bigint DEFAULT NULL COMMENT '公众号账号的编号',
  `app_id` varchar(255) DEFAULT NULL COMMENT '公众号 appId',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MpUserDO';

