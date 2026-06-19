-- Auto-generated from current source DO classes.
-- Module: ai
-- Generated at: 2026-06-19T13:16:05.148Z
-- Review before importing. This is inferred DDL, not official production SQL.
SET NAMES utf8mb4;
-- Source: yudao-module-ai/src/main/java/cn/iocoder/yudao/module/ai/dal/dataobject/model/AiApiKeyDO.java
CREATE TABLE IF NOT EXISTS `ai_api_key` (
  `id` bigint NOT NULL COMMENT 'AI API 秘钥 DO',
  `name` varchar(255) DEFAULT NULL COMMENT '名称',
  `api_key` varchar(255) DEFAULT NULL COMMENT '密钥',
  `platform` varchar(255) DEFAULT NULL COMMENT '平台',
  `url` text DEFAULT NULL COMMENT 'API 地址',
  `status` int DEFAULT NULL COMMENT '状态',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from AiApiKeyDO';

-- Source: yudao-module-ai/src/main/java/cn/iocoder/yudao/module/ai/dal/dataobject/chat/AiChatConversationDO.java
CREATE TABLE IF NOT EXISTS `ai_chat_conversation` (
  `id` bigint NOT NULL COMMENT 'AI Chat 对话 DO',
  `user_id` bigint DEFAULT NULL COMMENT '用户编号 关联 AdminUserDO 的 userId 字段',
  `title` varchar(255) DEFAULT NULL COMMENT '对话标题 默认由系统自动生成，可用户手动修改',
  `pinned` bit(1) DEFAULT NULL COMMENT '是否置顶',
  `pinned_time` datetime DEFAULT NULL COMMENT '置顶时间',
  `role_id` bigint DEFAULT NULL COMMENT '角色编号',
  `model_id` bigint DEFAULT NULL COMMENT '模型编号',
  `model` varchar(255) DEFAULT NULL COMMENT '模型标志',
  `system_message` text DEFAULT NULL COMMENT '角色设定',
  `temperature` decimal(24, 6) DEFAULT NULL COMMENT '温度参数 用于调整生成回复的随机性和多样性程度：较低的温度值会使输出更收敛于高频词汇，较高的则增加多样性',
  `max_tokens` int DEFAULT NULL COMMENT '单条回复的最大 Token 数量',
  `max_contexts` int DEFAULT NULL COMMENT '上下文的最大 Message 数量',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from AiChatConversationDO';

-- Source: yudao-module-ai/src/main/java/cn/iocoder/yudao/module/ai/dal/dataobject/chat/AiChatMessageDO.java
CREATE TABLE IF NOT EXISTS `ai_chat_message` (
  `id` bigint NOT NULL COMMENT 'AI Chat 消息 DO',
  `conversation_id` bigint DEFAULT NULL COMMENT '对话编号',
  `reply_id` bigint DEFAULT NULL COMMENT '回复消息编号 大模型回复的消息编号，用于“问答”的关联',
  `type` varchar(255) DEFAULT NULL COMMENT '消息类型 也等价于 OpenAPI 的 role 字段',
  `user_id` bigint DEFAULT NULL COMMENT '用户编号 关联 AdminUserDO 的 userId 字段',
  `role_id` bigint DEFAULT NULL COMMENT '角色编号',
  `model` varchar(255) DEFAULT NULL COMMENT '模型标志',
  `model_id` bigint DEFAULT NULL COMMENT '模型编号',
  `content` text DEFAULT NULL COMMENT '聊天内容',
  `reasoning_content` text DEFAULT NULL COMMENT '推理内容',
  `use_context` bit(1) DEFAULT NULL COMMENT '是否携带上下文',
  `segment_ids` json DEFAULT NULL COMMENT '知识库段落编号数组',
  `web_search_pages` json DEFAULT NULL COMMENT '联网搜索的网页内容数组',
  `attachment_urls` json DEFAULT NULL COMMENT '附件 URL 数组',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from AiChatMessageDO';

-- Source: yudao-module-ai/src/main/java/cn/iocoder/yudao/module/ai/dal/dataobject/model/AiChatRoleDO.java
CREATE TABLE IF NOT EXISTS `ai_chat_role` (
  `id` bigint NOT NULL COMMENT 'AI 聊天角色 DO',
  `name` varchar(255) DEFAULT NULL COMMENT '角色名称',
  `avatar` varchar(512) DEFAULT NULL COMMENT '角色头像',
  `category` varchar(255) DEFAULT NULL COMMENT '角色分类',
  `description` text DEFAULT NULL COMMENT '角色描述',
  `system_message` text DEFAULT NULL COMMENT '角色设定',
  `user_id` bigint DEFAULT NULL COMMENT '用户编号 关联 AdminUserDO 的 userId 字段',
  `model_id` bigint DEFAULT NULL COMMENT '模型编号',
  `knowledge_ids` json DEFAULT NULL COMMENT '引用的知识库编号列表',
  `tool_ids` json DEFAULT NULL COMMENT '引用的工具编号列表',
  `mcp_client_names` json DEFAULT NULL COMMENT '引用的 MCP Client 名字列表 关联 spring.ai.mcp.client 下的名字',
  `public_status` bit(1) DEFAULT NULL COMMENT '是否公开 1. true - 公开；由管理员在【角色管理】所创建 2. false - 私有；由个人在【我的角色】所创建',
  `sort` int DEFAULT NULL COMMENT '排序值',
  `status` int DEFAULT NULL COMMENT '状态',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from AiChatRoleDO';

-- Source: yudao-module-ai/src/main/java/cn/iocoder/yudao/module/ai/dal/dataobject/image/AiImageDO.java
CREATE TABLE IF NOT EXISTS `ai_image` (
  `id` bigint NOT NULL COMMENT 'AI 绘画 DO',
  `user_id` bigint DEFAULT NULL COMMENT '用户编号',
  `prompt` text DEFAULT NULL COMMENT '提示词',
  `platform` varchar(255) DEFAULT NULL COMMENT '平台',
  `model_id` bigint DEFAULT NULL COMMENT '模型编号',
  `model` varchar(255) DEFAULT NULL COMMENT '模型标识',
  `width` int DEFAULT NULL COMMENT '图片宽度',
  `height` int DEFAULT NULL COMMENT '图片高度',
  `status` int DEFAULT NULL COMMENT '生成状态',
  `finish_time` datetime DEFAULT NULL COMMENT '完成时间',
  `error_message` text DEFAULT NULL COMMENT '绘画错误信息',
  `pic_url` text DEFAULT NULL COMMENT '图片地址',
  `public_status` bit(1) DEFAULT NULL COMMENT '是否公开',
  `options` json DEFAULT NULL COMMENT '绘制参数，不同 platform 的不同参数',
  `buttons` json DEFAULT NULL COMMENT 'mj buttons 按钮',
  `task_id` varchar(255) DEFAULT NULL COMMENT '任务编号 1. midjourney proxy：关联的 task id',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from AiImageDO';

-- Source: yudao-module-ai/src/main/java/cn/iocoder/yudao/module/ai/dal/dataobject/knowledge/AiKnowledgeDO.java
CREATE TABLE IF NOT EXISTS `ai_knowledge` (
  `id` bigint NOT NULL COMMENT 'AI 知识库 DO',
  `name` varchar(255) DEFAULT NULL COMMENT '知识库名称',
  `description` text DEFAULT NULL COMMENT '知识库描述',
  `embedding_model_id` bigint DEFAULT NULL COMMENT '向量模型编号',
  `embedding_model` varchar(255) DEFAULT NULL COMMENT '模型标识',
  `top_k` int DEFAULT NULL COMMENT 'topK',
  `similarity_threshold` decimal(24, 6) DEFAULT NULL COMMENT '相似度阈值',
  `status` int DEFAULT NULL COMMENT '状态 <p>',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from AiKnowledgeDO';

-- Source: yudao-module-ai/src/main/java/cn/iocoder/yudao/module/ai/dal/dataobject/knowledge/AiKnowledgeDocumentDO.java
CREATE TABLE IF NOT EXISTS `ai_knowledge_document` (
  `id` bigint NOT NULL COMMENT 'AI 知识库-文档 DO',
  `knowledge_id` bigint DEFAULT NULL COMMENT '知识库编号 <p>',
  `name` varchar(255) DEFAULT NULL COMMENT '文档名称',
  `url` text DEFAULT NULL COMMENT '文件 URL',
  `content` text DEFAULT NULL COMMENT '内容',
  `content_length` int DEFAULT NULL COMMENT '文档长度',
  `tokens` int DEFAULT NULL COMMENT '文档 token 数量',
  `segment_max_tokens` int DEFAULT NULL COMMENT '分片最大 Token 数',
  `retrieval_count` int DEFAULT NULL COMMENT '召回次数',
  `status` int DEFAULT NULL COMMENT '状态 <p>',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from AiKnowledgeDocumentDO';

-- Source: yudao-module-ai/src/main/java/cn/iocoder/yudao/module/ai/dal/dataobject/knowledge/AiKnowledgeSegmentDO.java
CREATE TABLE IF NOT EXISTS `ai_knowledge_segment` (
  `id` bigint NOT NULL COMMENT 'AI 知识库-文档分段 DO',
  `knowledge_id` bigint DEFAULT NULL COMMENT '知识库编号 <p>',
  `document_id` bigint DEFAULT NULL COMMENT '文档编号 <p>',
  `content` text DEFAULT NULL COMMENT '切片内容',
  `content_length` int DEFAULT NULL COMMENT '切片内容长度',
  `vector_id` varchar(255) DEFAULT NULL COMMENT '向量库的编号',
  `tokens` int DEFAULT NULL COMMENT 'token 数量',
  `retrieval_count` int DEFAULT NULL COMMENT '召回次数',
  `status` int DEFAULT NULL COMMENT '状态 <p>',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from AiKnowledgeSegmentDO';

-- Source: yudao-module-ai/src/main/java/cn/iocoder/yudao/module/ai/dal/dataobject/mindmap/AiMindMapDO.java
CREATE TABLE IF NOT EXISTS `ai_mind_map` (
  `id` bigint NOT NULL COMMENT 'AI 思维导图 DO',
  `user_id` bigint DEFAULT NULL COMMENT '用户编号 <p> 关联 AdminUserDO 的 userId 字段',
  `platform` varchar(255) DEFAULT NULL COMMENT '平台 <p>',
  `model_id` bigint DEFAULT NULL COMMENT '模型编号',
  `model` varchar(255) DEFAULT NULL COMMENT '模型',
  `prompt` text DEFAULT NULL COMMENT '生成内容提示',
  `generated_content` text DEFAULT NULL COMMENT '生成的内容',
  `error_message` text DEFAULT NULL COMMENT '错误信息',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from AiMindMapDO';

-- Source: yudao-module-ai/src/main/java/cn/iocoder/yudao/module/ai/dal/dataobject/model/AiModelDO.java
CREATE TABLE IF NOT EXISTS `ai_model` (
  `id` bigint NOT NULL COMMENT 'AI 模型 DO',
  `key_id` bigint DEFAULT NULL COMMENT 'API 秘钥编号',
  `name` varchar(255) DEFAULT NULL COMMENT '模型名称',
  `model` varchar(255) DEFAULT NULL COMMENT '模型标志',
  `platform` varchar(255) DEFAULT NULL COMMENT '平台',
  `type` int DEFAULT NULL COMMENT '类型',
  `sort` int DEFAULT NULL COMMENT '排序值',
  `status` int DEFAULT NULL COMMENT '状态',
  `temperature` decimal(24, 6) DEFAULT NULL COMMENT '温度参数 用于调整生成回复的随机性和多样性程度：较低的温度值会使输出更收敛于高频词汇，较高的则增加多样性',
  `max_tokens` int DEFAULT NULL COMMENT '单条回复的最大 Token 数量',
  `max_contexts` int DEFAULT NULL COMMENT '上下文的最大 Message 数量',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from AiModelDO';

-- Source: yudao-module-ai/src/main/java/cn/iocoder/yudao/module/ai/dal/dataobject/music/AiMusicDO.java
CREATE TABLE IF NOT EXISTS `ai_music` (
  `id` bigint NOT NULL COMMENT 'AI 音乐 DO',
  `user_id` bigint DEFAULT NULL COMMENT '用户编号 <p> 关联 AdminUserDO 的 userId 字段',
  `title` varchar(255) DEFAULT NULL COMMENT '音乐名称',
  `lyric` varchar(255) DEFAULT NULL COMMENT '歌词',
  `image_url` text DEFAULT NULL COMMENT '图片地址',
  `audio_url` text DEFAULT NULL COMMENT '音频地址',
  `video_url` text DEFAULT NULL COMMENT '视频地址',
  `status` int DEFAULT NULL COMMENT '音乐状态 <p>',
  `generate_mode` int DEFAULT NULL COMMENT '生成模式 <p>',
  `description` text DEFAULT NULL COMMENT '描述词',
  `platform` varchar(255) DEFAULT NULL COMMENT '平台 <p>',
  `model` varchar(255) DEFAULT NULL COMMENT '模型',
  `tags` json DEFAULT NULL COMMENT '音乐风格标签',
  `duration` decimal(24, 6) DEFAULT NULL COMMENT '音乐时长',
  `public_status` bit(1) DEFAULT NULL COMMENT '是否公开',
  `task_id` varchar(255) DEFAULT NULL COMMENT '任务编号',
  `error_message` text DEFAULT NULL COMMENT '错误信息',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from AiMusicDO';

-- Source: yudao-module-ai/src/main/java/cn/iocoder/yudao/module/ai/dal/dataobject/model/AiToolDO.java
CREATE TABLE IF NOT EXISTS `ai_tool` (
  `id` bigint NOT NULL COMMENT 'AI 工具 DO',
  `name` varchar(255) DEFAULT NULL COMMENT '工具名称 对应 Bean 的名字，例如说：',
  `description` text DEFAULT NULL COMMENT '工具描述',
  `status` int DEFAULT NULL COMMENT '状态',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from AiToolDO';

-- Source: yudao-module-ai/src/main/java/cn/iocoder/yudao/module/ai/dal/dataobject/workflow/AiWorkflowDO.java
CREATE TABLE IF NOT EXISTS `ai_workflow` (
  `id` bigint NOT NULL COMMENT 'AI 工作流 DO',
  `name` varchar(255) DEFAULT NULL COMMENT '工作流名称',
  `code` varchar(255) DEFAULT NULL COMMENT '工作流标识',
  `graph` varchar(255) DEFAULT NULL COMMENT '工作流模型 JSON 数据',
  `remark` text DEFAULT NULL COMMENT '备注',
  `status` int DEFAULT NULL COMMENT '状态',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from AiWorkflowDO';

-- Source: yudao-module-ai/src/main/java/cn/iocoder/yudao/module/ai/dal/dataobject/write/AiWriteDO.java
CREATE TABLE IF NOT EXISTS `ai_write` (
  `id` bigint NOT NULL COMMENT 'AI 写作 DO',
  `user_id` bigint DEFAULT NULL COMMENT '用户编号 关联 AdminUserDO 的 userId 字段',
  `type` int DEFAULT NULL COMMENT '写作类型 <p>',
  `platform` varchar(255) DEFAULT NULL COMMENT '平台',
  `model_id` bigint DEFAULT NULL COMMENT '模型编号',
  `model` varchar(255) DEFAULT NULL COMMENT '模型',
  `prompt` text DEFAULT NULL COMMENT '生成内容提示',
  `generated_content` text DEFAULT NULL COMMENT '生成的内容',
  `original_content` text DEFAULT NULL COMMENT '原文',
  `length` int DEFAULT NULL COMMENT '长度提示词',
  `format` int DEFAULT NULL COMMENT '格式提示词',
  `tone` int DEFAULT NULL COMMENT '语气提示词',
  `language` int DEFAULT NULL COMMENT '语言提示词',
  `error_message` text DEFAULT NULL COMMENT '错误信息',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from AiWriteDO';

