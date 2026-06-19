-- Auto-generated from current source DO classes.
-- Module: report
-- Generated at: 2026-06-19T13:16:05.141Z
-- Review before importing. This is inferred DDL, not official production SQL.
SET NAMES utf8mb4;
-- Source: yudao-module-report/src/main/java/cn/iocoder/yudao/module/report/dal/dataobject/goview/GoViewProjectDO.java
CREATE TABLE IF NOT EXISTS `report_go_view_project` (
  `id` bigint NOT NULL COMMENT 'GoView 项目表 每个大屏图标，对应一个项目',
  `name` varchar(255) DEFAULT NULL COMMENT '项目名称',
  `pic_url` text DEFAULT NULL COMMENT '预览图片 URL',
  `content` text DEFAULT NULL COMMENT '报表内容 JSON 配置，使用字符串存储',
  `status` int DEFAULT NULL COMMENT '发布状态 0 - 已发布 1 - 未发布',
  `remark` text DEFAULT NULL COMMENT '项目备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from GoViewProjectDO';

