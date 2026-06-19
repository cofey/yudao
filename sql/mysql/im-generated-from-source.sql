-- Auto-generated from current source DO classes.
-- Module: im
-- Generated at: 2026-06-19T13:16:05.147Z
-- Review before importing. This is inferred DDL, not official production SQL.
SET NAMES utf8mb4;
-- Source: yudao-module-im/src/main/java/cn/iocoder/yudao/module/im/dal/dataobject/channel/ImChannelDO.java
CREATE TABLE IF NOT EXISTS `im_channel` (
  `id` bigint NOT NULL COMMENT 'IM 频道 DO <p> 业务语义： - 频道是运营单向推送的主体；C 端用户不能向频道发消息',
  `code` varchar(255) DEFAULT NULL COMMENT '频道业务码',
  `name` varchar(255) DEFAULT NULL COMMENT '频道名称',
  `avatar` varchar(512) DEFAULT NULL COMMENT '频道头像',
  `sort` int DEFAULT NULL COMMENT '排序',
  `status` int DEFAULT NULL COMMENT '状态 <p>',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from ImChannelDO';

-- Source: yudao-module-im/src/main/java/cn/iocoder/yudao/module/im/dal/dataobject/channel/ImChannelMaterialDO.java
CREATE TABLE IF NOT EXISTS `im_channel_material` (
  `id` bigint NOT NULL COMMENT 'IM 频道素材 DO <p> 业务语义： - 运营素材库，可被反复推送',
  `channel_id` bigint DEFAULT NULL COMMENT '频道编号 <p>',
  `type` int DEFAULT NULL COMMENT '素材内容类型 <p>',
  `title` varchar(255) DEFAULT NULL COMMENT '标题',
  `cover_url` text DEFAULT NULL COMMENT '封面图',
  `summary` varchar(255) DEFAULT NULL COMMENT '摘要',
  `content` text DEFAULT NULL,
  `url` text DEFAULT NULL,
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from ImChannelMaterialDO';

-- Source: yudao-module-im/src/main/java/cn/iocoder/yudao/module/im/dal/dataobject/message/ImChannelMessageDO.java
CREATE TABLE IF NOT EXISTS `im_channel_message` (
  `id` bigint NOT NULL COMMENT 'IM 频道消息 DO <p> 业务语义：',
  `channel_id` bigint DEFAULT NULL COMMENT '频道编号 <p>',
  `material_id` bigint DEFAULT NULL COMMENT '关联素材编号 <p>',
  `type` int DEFAULT NULL COMMENT '消息类型 <p>',
  `content` text DEFAULT NULL COMMENT '消息内容；推送时 payload 的 JSON 快照',
  `receiver_user_ids` json DEFAULT NULL COMMENT '接收人编号列表；为空表示全员',
  `send_time` datetime DEFAULT NULL COMMENT '发送时间',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from ImChannelMessageDO';

-- Source: yudao-module-im/src/main/java/cn/iocoder/yudao/module/im/dal/dataobject/face/ImFacePackDO.java
CREATE TABLE IF NOT EXISTS `im_face_pack` (
  `id` bigint NOT NULL COMMENT 'IM 表情包 DO（运营配置的系统表情包元数据）',
  `name` varchar(255) DEFAULT NULL COMMENT '表情包名称',
  `icon` varchar(255) DEFAULT NULL COMMENT '表情包图标 <p> 面板底部 tab 栏显示',
  `sort` int DEFAULT NULL COMMENT '排序',
  `status` int DEFAULT NULL COMMENT '状态 <p>',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from ImFacePackDO';

-- Source: yudao-module-im/src/main/java/cn/iocoder/yudao/module/im/dal/dataobject/face/ImFacePackItemDO.java
CREATE TABLE IF NOT EXISTS `im_face_pack_item` (
  `id` bigint NOT NULL COMMENT 'IM 表情包项 DO（系统表情包内的单张表情图）',
  `pack_id` bigint DEFAULT NULL COMMENT '所属表情包编号',
  `url` text DEFAULT NULL COMMENT '表情图 URL',
  `name` varchar(255) DEFAULT NULL COMMENT '表情名（可选；如「狗头」「捂脸」）',
  `width` int DEFAULT NULL COMMENT '渲染宽度（像素）',
  `height` int DEFAULT NULL COMMENT '渲染高度（像素）',
  `sort` int DEFAULT NULL COMMENT '排序',
  `status` int DEFAULT NULL COMMENT '状态 <p>',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from ImFacePackItemDO';

-- Source: yudao-module-im/src/main/java/cn/iocoder/yudao/module/im/dal/dataobject/face/ImFaceUserItemDO.java
CREATE TABLE IF NOT EXISTS `im_face_user_item` (
  `id` bigint NOT NULL COMMENT 'IM 用户私有表情 DO（个人表情包，对照微信「我的表情」）',
  `user_id` bigint DEFAULT NULL COMMENT '所属用户编号 <p> 关联 AdminUserDO 的 id 编号',
  `url` text DEFAULT NULL COMMENT '表情图 URL',
  `name` varchar(255) DEFAULT NULL COMMENT '表情名（可选） <p> 用户私有表情通常不带名字，留字段以备将来「重命名」交互',
  `width` int DEFAULT NULL COMMENT '渲染宽度（像素）',
  `height` int DEFAULT NULL COMMENT '渲染高度（像素）',
  `sort` int DEFAULT NULL COMMENT '排序',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from ImFaceUserItemDO';

-- Source: yudao-module-im/src/main/java/cn/iocoder/yudao/module/im/dal/dataobject/friend/ImFriendDO.java
CREATE TABLE IF NOT EXISTS `im_friend` (
  `id` bigint NOT NULL COMMENT 'IM 好友关系 DO <p> 业务语义： - 双向关系：A-B 互为好友会存 2 条记录（userId=A, friendUserId=B 和 userId=B, friendUserId=A）',
  `user_id` bigint DEFAULT NULL COMMENT '用户编号 <p> 关联 AdminUserDO 的 id 字段',
  `friend_user_id` bigint DEFAULT NULL COMMENT '好友用户编号 <p> 关联 AdminUserDO 的 id 字段',
  `silent` bit(1) DEFAULT NULL COMMENT '是否免打扰',
  `display_name` varchar(255) DEFAULT NULL COMMENT '好友展示备注',
  `add_source` int DEFAULT NULL COMMENT '添加来源 <p>',
  `pinned` bit(1) DEFAULT NULL COMMENT '是否置顶联系人',
  `blocked` bit(1) DEFAULT NULL COMMENT '是否拉黑（弱关联 friend，单边屏蔽对方私聊消息）',
  `status` int DEFAULT NULL COMMENT '好友状态 <p>',
  `add_time` datetime DEFAULT NULL COMMENT '添加好友时间',
  `delete_time` datetime DEFAULT NULL COMMENT '删除好友时间 <p> 不为 null 时表示已删除',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from ImFriendDO';

-- Source: yudao-module-im/src/main/java/cn/iocoder/yudao/module/im/dal/dataobject/friend/ImFriendRequestDO.java
CREATE TABLE IF NOT EXISTS `im_friend_request` (
  `id` bigint NOT NULL COMMENT 'IM 好友申请记录 DO <p> 配合「申请 - 审批」流程： - 发起方调 apply 接口落库（handleResult=UNHANDLED） - 接收方调 agree / refuse 处理（更新 handleResult / handleTime / handleContent）',
  `from_user_id` bigint DEFAULT NULL COMMENT '发起方用户编号 <p> 关联 AdminUserDO 的 id 字段',
  `to_user_id` bigint DEFAULT NULL COMMENT '接收方用户编号 <p> 关联 AdminUserDO 的 id 字段',
  `apply_content` text DEFAULT NULL COMMENT '申请理由',
  `display_name` varchar(255) DEFAULT NULL COMMENT '发起方对接收方的备注 <p>',
  `add_source` int DEFAULT NULL COMMENT '添加来源 <p>',
  `handle_result` int DEFAULT NULL COMMENT '处理结果 <p>',
  `handle_content` text DEFAULT NULL COMMENT '处理理由（接收方拒绝时可选填）',
  `handle_time` datetime DEFAULT NULL COMMENT '处理时间',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from ImFriendRequestDO';

-- Source: yudao-module-im/src/main/java/cn/iocoder/yudao/module/im/dal/dataobject/group/ImGroupDO.java
CREATE TABLE IF NOT EXISTS `im_group` (
  `id` bigint NOT NULL COMMENT 'IM 群信息 DO',
  `name` varchar(255) DEFAULT NULL COMMENT '群名称',
  `owner_user_id` bigint DEFAULT NULL COMMENT '群主用户编号 <p> 关联 AdminUserDO 的 id 字段',
  `avatar` varchar(512) DEFAULT NULL COMMENT '群头像',
  `notice` varchar(255) DEFAULT NULL COMMENT '群公告',
  `join_approval` bit(1) DEFAULT NULL COMMENT '进群是否需群主 / 管理员审批 <p> false 自由进群（默认）；true 需审批，所有「申请」「邀请」路径都需群主 / 管理员同意',
  `banned` bit(1) DEFAULT NULL COMMENT '是否封禁',
  `banned_reason` text DEFAULT NULL COMMENT '封禁原因',
  `banned_time` datetime DEFAULT NULL COMMENT '封禁时间',
  `status` int DEFAULT NULL COMMENT '群状态 <p> ENABLE = 正常，DISABLE = 已解散',
  `dissolved_time` datetime DEFAULT NULL COMMENT '解散时间',
  `muted_all` bit(1) DEFAULT NULL COMMENT '是否全群禁言',
  `pinned_message_ids` json DEFAULT NULL COMMENT '群置顶消息编号列表 <p> 仅存 messageId，操作人 / 置顶时间从对应 PIN 事件的消息记录里反查',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from ImGroupDO';

-- Source: yudao-module-im/src/main/java/cn/iocoder/yudao/module/im/dal/dataobject/group/ImGroupMemberDO.java
CREATE TABLE IF NOT EXISTS `im_group_member` (
  `id` bigint NOT NULL COMMENT 'IM 群成员 DO',
  `group_id` bigint DEFAULT NULL COMMENT '群编号 <p>',
  `user_id` bigint DEFAULT NULL COMMENT '用户编号 <p> 关联 AdminUserDO 的 id 字段',
  `display_user_name` varchar(255) DEFAULT NULL COMMENT '组内显示名',
  `group_remark` text DEFAULT NULL COMMENT '群备注',
  `silent` bit(1) DEFAULT NULL COMMENT '是否免打扰',
  `status` int DEFAULT NULL COMMENT '成员状态 <p>',
  `role` int DEFAULT NULL COMMENT '成员角色 <p>',
  `join_time` datetime DEFAULT NULL COMMENT '入群时间',
  `add_source` int DEFAULT NULL COMMENT '加入来源 <p>',
  `inviter_user_id` bigint DEFAULT NULL COMMENT '邀请人用户编号 <p> 关联 AdminUserDO 的 id 字段；用户主动申请进群时为 NULL',
  `quit_time` datetime DEFAULT NULL COMMENT '退群时间',
  `mute_end_time` datetime DEFAULT NULL COMMENT '禁言到期时间 <p> null 表示未禁言；非 null 且在未来表示禁言中；',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from ImGroupMemberDO';

-- Source: yudao-module-im/src/main/java/cn/iocoder/yudao/module/im/dal/dataobject/message/ImGroupMessageDO.java
CREATE TABLE IF NOT EXISTS `im_group_message` (
  `id` bigint NOT NULL COMMENT 'IM 群聊消息 DO',
  `client_message_id` text DEFAULT NULL COMMENT '客户端消息编号，用于发送幂等',
  `sender_id` bigint DEFAULT NULL COMMENT '发送人编号 关联 AdminUserDO 的 id 字段',
  `group_id` bigint DEFAULT NULL COMMENT '群编号',
  `type` int DEFAULT NULL COMMENT '消息类型 <p>',
  `content` text DEFAULT NULL COMMENT '消息内容，JSON 格式 参考 content 包下的 TextMessage、ImageMessage 等结构化模型',
  `status` int DEFAULT NULL COMMENT '消息状态 <p> 为什么没有 READ 状态？与单聊的差异：单聊用 UNREAD/READ 跟踪每条消息状态，群聊用 Redis 存储每个成员的已读位置（游标模型）',
  `send_time` datetime DEFAULT NULL COMMENT '发送时间',
  `receiver_user_ids` json DEFAULT NULL COMMENT '定向接收用户编号列表，以逗号分隔 <p> 为空表示全员可见 关联 AdminUserDO 的 id 字段',
  `at_user_ids` json DEFAULT NULL COMMENT '关联 AdminUserDO 的 id 字段',
  `receipt_status` int DEFAULT NULL COMMENT '回执状态 <p>',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from ImGroupMessageDO';

-- Source: yudao-module-im/src/main/java/cn/iocoder/yudao/module/im/dal/dataobject/group/ImGroupRequestDO.java
CREATE TABLE IF NOT EXISTS `im_group_request` (
  `id` bigint NOT NULL COMMENT 'IM 加群申请记录 DO <p> 配合「申请 - 审批」流程： <ul> <li>用户主动申请：调 apply 接口落库（inviterUserId=null，handleResult=UNHANDLED），群主 / 管理员审批</li> <li>普通成员邀请：群 joinType=APPLY_AND_NORMAL_INVITE 时落库（inviterUse',
  `group_id` bigint DEFAULT NULL COMMENT '群编号 <p>',
  `user_id` bigint DEFAULT NULL COMMENT '申请人 / 被邀请人用户编号 <p> 关联 AdminUserDO 的 id 字段',
  `inviter_user_id` bigint DEFAULT NULL COMMENT '邀请人用户编号 <p> NULL 表示用户主动申请进群；非 NULL 表示由群成员邀请、待群主 / 管理员审批',
  `apply_content` text DEFAULT NULL COMMENT '申请理由',
  `add_source` int DEFAULT NULL COMMENT '加入来源 <p>',
  `handle_result` int DEFAULT NULL COMMENT '处理结果 <p>',
  `handle_user_id` bigint DEFAULT NULL COMMENT '处理人用户编号（群主或管理员）',
  `handle_content` text DEFAULT NULL COMMENT '处理理由（拒绝时可选填）',
  `handle_time` datetime DEFAULT NULL COMMENT '处理时间',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from ImGroupRequestDO';

-- Source: yudao-module-im/src/main/java/cn/iocoder/yudao/module/im/dal/dataobject/message/ImPrivateMessageDO.java
CREATE TABLE IF NOT EXISTS `im_private_message` (
  `id` bigint NOT NULL COMMENT 'IM 私聊消息 DO',
  `client_message_id` text DEFAULT NULL COMMENT '客户端消息编号，用于发送幂等',
  `sender_id` bigint DEFAULT NULL COMMENT '发送人编号 关联 AdminUserDO 的 id 字段',
  `receiver_id` bigint DEFAULT NULL COMMENT '接收人编号 关联 AdminUserDO 的 id 字段',
  `type` int DEFAULT NULL COMMENT '消息类型 <p>',
  `content` text DEFAULT NULL COMMENT '消息内容，JSON 格式 参考 content 包下的 TextMessage、ImageMessage 等结构化模型',
  `status` int DEFAULT NULL COMMENT '消息状态 <p>',
  `send_time` datetime DEFAULT NULL COMMENT '发送时间',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from ImPrivateMessageDO';

-- Source: yudao-module-im/src/main/java/cn/iocoder/yudao/module/im/dal/dataobject/rtc/ImRtcCallDO.java
CREATE TABLE IF NOT EXISTS `im_rtc_call` (
  `id` bigint NOT NULL COMMENT 'IM 通话记录 DO（房间级 / 主表） <p>',
  `room` varchar(255) DEFAULT NULL COMMENT '业务通话编号（UUID，同时作为 LiveKit 房间名）；唯一',
  `conversation_type` int DEFAULT NULL COMMENT '会话类型',
  `media_type` int DEFAULT NULL COMMENT '媒体类型',
  `inviter_user_id` bigint DEFAULT NULL COMMENT '发起人用户编号 <p> 关联 AdminUserDO 的 id 字段',
  `group_id` bigint DEFAULT NULL COMMENT '群编号；私聊为 NULL <p>',
  `status` int DEFAULT NULL COMMENT '通话状态',
  `end_reason` int DEFAULT NULL COMMENT '结束原因；通话未结束时为 NULL',
  `start_time` datetime DEFAULT NULL COMMENT '发起时间',
  `accept_time` datetime DEFAULT NULL COMMENT '接通时间 首个非发起人加入时写入；未接通保持 NULL',
  `end_time` datetime DEFAULT NULL COMMENT '通话结束时间',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from ImRtcCallDO';

-- Source: yudao-module-im/src/main/java/cn/iocoder/yudao/module/im/dal/dataobject/rtc/ImRtcParticipantDO.java
CREATE TABLE IF NOT EXISTS `im_rtc_participant` (
  `id` bigint NOT NULL COMMENT 'IM 通话参与者 DO（用户级 / 明细表） <p> <p> 终态闭合：通话 ENDED 时所有明细 status 必属 {LEFT / REJECTED / NO_ANSWER} 之一',
  `call_id` bigint DEFAULT NULL COMMENT '通话编号 <p>',
  `room` varchar(255) DEFAULT NULL COMMENT '业务通话编号 <p>',
  `user_id` bigint DEFAULT NULL COMMENT '参与者用户编号 <p> 关联 AdminUserDO 的 id 字段',
  `role` int DEFAULT NULL COMMENT '参与角色',
  `status` int DEFAULT NULL COMMENT '参与状态',
  `invite_time` datetime DEFAULT NULL COMMENT '被邀请时间；发起人取通话 startTime',
  `accept_time` datetime DEFAULT NULL COMMENT '接听时间；未接听 NULL',
  `leave_time` datetime DEFAULT NULL COMMENT '离开时间；未加入 NULL',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from ImRtcParticipantDO';

-- Source: yudao-module-im/src/main/java/cn/iocoder/yudao/module/im/dal/dataobject/sensitiveword/ImSensitiveWordDO.java
CREATE TABLE IF NOT EXISTS `im_sensitive_word` (
  `id` bigint NOT NULL COMMENT 'IM 敏感词 DO',
  `word` varchar(255) DEFAULT NULL COMMENT '敏感词',
  `status` int DEFAULT NULL COMMENT '状态 <p>',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from ImSensitiveWordDO';

