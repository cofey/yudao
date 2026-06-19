-- Auto-generated from current source DO classes.
-- Module: mes
-- Generated at: 2026-06-19T13:16:05.144Z
-- Review before importing. This is inferred DDL, not official production SQL.
SET NAMES utf8mb4;
-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/cal/holiday/MesCalHolidayDO.java
CREATE TABLE IF NOT EXISTS `mes_cal_holiday` (
  `id` bigint NOT NULL COMMENT 'MES 假期设置 DO',
  `day` datetime DEFAULT NULL COMMENT '日期',
  `type` int DEFAULT NULL COMMENT '日期类型',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesCalHolidayDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/cal/plan/MesCalPlanDO.java
CREATE TABLE IF NOT EXISTS `mes_cal_plan` (
  `id` bigint NOT NULL COMMENT 'MES 排班计划 DO',
  `code` varchar(255) DEFAULT NULL COMMENT '计划编码',
  `name` varchar(255) DEFAULT NULL COMMENT '计划名称',
  `calendar_type` int DEFAULT NULL COMMENT '班组类型',
  `start_date` datetime DEFAULT NULL COMMENT '开始日期',
  `end_date` datetime DEFAULT NULL COMMENT '结束日期',
  `shift_type` int DEFAULT NULL COMMENT '轮班方式',
  `shift_method` int DEFAULT NULL COMMENT '倒班方式',
  `shift_count` int DEFAULT NULL COMMENT '倒班天数',
  `status` int DEFAULT NULL COMMENT '状态',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesCalPlanDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/cal/plan/MesCalPlanShiftDO.java
CREATE TABLE IF NOT EXISTS `mes_cal_plan_shift` (
  `id` bigint NOT NULL COMMENT 'MES 计划班次 DO',
  `plan_id` bigint DEFAULT NULL COMMENT '排班计划编号',
  `sort` int DEFAULT NULL COMMENT '显示顺序',
  `name` varchar(255) DEFAULT NULL COMMENT '班次名称',
  `start_time` varchar(255) DEFAULT NULL COMMENT '开始时间（HH:mm 格式）',
  `end_time` varchar(255) DEFAULT NULL COMMENT '结束时间（HH:mm 格式）',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesCalPlanShiftDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/cal/plan/MesCalPlanTeamDO.java
CREATE TABLE IF NOT EXISTS `mes_cal_plan_team` (
  `id` bigint NOT NULL COMMENT 'MES 计划班组关联 DO',
  `plan_id` bigint DEFAULT NULL COMMENT '排班计划编号',
  `team_id` bigint DEFAULT NULL COMMENT '班组编号',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesCalPlanTeamDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/cal/team/MesCalTeamDO.java
CREATE TABLE IF NOT EXISTS `mes_cal_team` (
  `id` bigint NOT NULL COMMENT 'MES 班组 DO',
  `code` varchar(255) DEFAULT NULL COMMENT '班组编码',
  `name` varchar(255) DEFAULT NULL COMMENT '班组名称',
  `calendar_type` int DEFAULT NULL COMMENT '班组类型',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesCalTeamDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/cal/team/MesCalTeamMemberDO.java
CREATE TABLE IF NOT EXISTS `mes_cal_team_member` (
  `id` bigint NOT NULL COMMENT 'MES 班组成员 DO',
  `team_id` bigint DEFAULT NULL COMMENT '班组编号',
  `user_id` bigint DEFAULT NULL COMMENT '用户编号 关联 system_users 表',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesCalTeamMemberDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/cal/team/MesCalTeamShiftDO.java
CREATE TABLE IF NOT EXISTS `mes_cal_team_shift` (
  `id` bigint NOT NULL COMMENT 'MES 班组排班 DO',
  `plan_id` bigint DEFAULT NULL COMMENT '排班计划编号',
  `team_id` bigint DEFAULT NULL COMMENT '班组编号',
  `shift_id` bigint DEFAULT NULL COMMENT '班次编号',
  `day` datetime DEFAULT NULL COMMENT '日期',
  `sort` int DEFAULT NULL COMMENT '排序',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesCalTeamShiftDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/dv/checkplan/MesDvCheckPlanDO.java
CREATE TABLE IF NOT EXISTS `mes_dv_check_plan` (
  `id` bigint NOT NULL COMMENT 'MES 点检保养方案 DO',
  `code` varchar(255) DEFAULT NULL COMMENT '方案编码',
  `name` varchar(255) DEFAULT NULL COMMENT '方案名称',
  `type` int DEFAULT NULL COMMENT '方案类型',
  `start_date` datetime DEFAULT NULL COMMENT '开始日期',
  `end_date` datetime DEFAULT NULL COMMENT '结束日期',
  `cycle_type` int DEFAULT NULL COMMENT '周期类型',
  `cycle_count` int DEFAULT NULL COMMENT '周期数量',
  `status` int DEFAULT NULL COMMENT '状态',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesDvCheckPlanDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/dv/checkplan/MesDvCheckPlanMachineryDO.java
CREATE TABLE IF NOT EXISTS `mes_dv_check_plan_machinery` (
  `id` bigint NOT NULL COMMENT 'MES 点检保养方案设备 DO',
  `plan_id` bigint DEFAULT NULL COMMENT '方案编号',
  `machinery_id` bigint DEFAULT NULL COMMENT '设备编号',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesDvCheckPlanMachineryDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/dv/checkplan/MesDvCheckPlanSubjectDO.java
CREATE TABLE IF NOT EXISTS `mes_dv_check_plan_subject` (
  `id` bigint NOT NULL COMMENT 'MES 点检保养方案项目 DO',
  `plan_id` bigint DEFAULT NULL COMMENT '方案编号',
  `subject_id` bigint DEFAULT NULL COMMENT '项目编号',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesDvCheckPlanSubjectDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/dv/checkrecord/MesDvCheckRecordDO.java
CREATE TABLE IF NOT EXISTS `mes_dv_check_record` (
  `id` bigint NOT NULL COMMENT 'MES 设备点检记录 DO',
  `plan_id` bigint DEFAULT NULL COMMENT '点检计划编号',
  `machinery_id` bigint DEFAULT NULL COMMENT '设备编号',
  `check_time` datetime DEFAULT NULL COMMENT '点检时间',
  `user_id` bigint DEFAULT NULL COMMENT '点检人编号 关联 AdminUserDO#getId()',
  `status` int DEFAULT NULL COMMENT '状态',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesDvCheckRecordDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/dv/checkrecord/MesDvCheckRecordLineDO.java
CREATE TABLE IF NOT EXISTS `mes_dv_check_record_line` (
  `id` bigint NOT NULL COMMENT 'MES 设备点检记录明细 DO',
  `record_id` bigint DEFAULT NULL COMMENT '点检记录编号',
  `subject_id` bigint DEFAULT NULL COMMENT '点检项目编号',
  `check_status` int DEFAULT NULL COMMENT '点检结果',
  `check_result` text DEFAULT NULL COMMENT '异常描述',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesDvCheckRecordLineDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/dv/machinery/MesDvMachineryDO.java
CREATE TABLE IF NOT EXISTS `mes_dv_machinery` (
  `id` bigint NOT NULL COMMENT 'MES 设备台账 DO',
  `code` varchar(255) DEFAULT NULL COMMENT '设备编码',
  `name` varchar(255) DEFAULT NULL COMMENT '设备名称',
  `brand` varchar(255) DEFAULT NULL COMMENT '品牌',
  `specification` varchar(255) DEFAULT NULL COMMENT '规格型号',
  `machinery_type_id` bigint DEFAULT NULL COMMENT '设备类型编号',
  `workshop_id` bigint DEFAULT NULL COMMENT '所属车间编号',
  `status` int DEFAULT NULL COMMENT '设备状态',
  `last_mainten_time` datetime DEFAULT NULL COMMENT '最近保养时间',
  `last_check_time` datetime DEFAULT NULL COMMENT '最近点检时间',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesDvMachineryDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/dv/machinery/MesDvMachineryTypeDO.java
CREATE TABLE IF NOT EXISTS `mes_dv_machinery_type` (
  `id` bigint NOT NULL COMMENT 'MES 设备类型 DO',
  `code` varchar(255) DEFAULT NULL COMMENT '类型编码',
  `name` varchar(255) DEFAULT NULL COMMENT '类型名称',
  `parent_id` bigint DEFAULT NULL COMMENT '父类型编号',
  `status` int DEFAULT NULL COMMENT '状态',
  `sort` int DEFAULT NULL COMMENT '显示排序',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesDvMachineryTypeDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/dv/maintenrecord/MesDvMaintenRecordDO.java
CREATE TABLE IF NOT EXISTS `mes_dv_mainten_record` (
  `id` bigint NOT NULL COMMENT 'MES 设备保养记录 DO',
  `plan_id` bigint DEFAULT NULL COMMENT '计划编号',
  `machinery_id` bigint DEFAULT NULL COMMENT '设备编号',
  `mainten_time` datetime DEFAULT NULL COMMENT '保养时间',
  `user_id` bigint DEFAULT NULL COMMENT '用户编号 关联 AdminUserDO#getId()',
  `status` int DEFAULT NULL COMMENT '状态',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesDvMaintenRecordDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/dv/maintenrecord/MesDvMaintenRecordLineDO.java
CREATE TABLE IF NOT EXISTS `mes_dv_mainten_record_line` (
  `id` bigint NOT NULL COMMENT 'MES 设备保养记录明细 DO',
  `record_id` bigint DEFAULT NULL COMMENT '保养记录编号',
  `subject_id` bigint DEFAULT NULL COMMENT '项目编号',
  `status` int DEFAULT NULL COMMENT '保养结果',
  `result` text DEFAULT NULL COMMENT '异常描述',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesDvMaintenRecordLineDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/dv/repair/MesDvRepairDO.java
CREATE TABLE IF NOT EXISTS `mes_dv_repair` (
  `id` bigint NOT NULL COMMENT 'MES 维修工单 DO',
  `code` varchar(255) DEFAULT NULL COMMENT '维修工单编码',
  `name` varchar(255) DEFAULT NULL COMMENT '维修工单名称',
  `machinery_id` bigint DEFAULT NULL COMMENT '设备编号',
  `require_date` datetime DEFAULT NULL COMMENT '报修日期',
  `finish_date` datetime DEFAULT NULL COMMENT '维修完成日期',
  `confirm_date` datetime DEFAULT NULL COMMENT '验收日期',
  `result` int DEFAULT NULL COMMENT '维修结果',
  `accepted_user_id` bigint DEFAULT NULL COMMENT '维修人用户编号 关联 AdminUserDO#getId()',
  `confirm_user_id` bigint DEFAULT NULL COMMENT '验收人用户编号 关联 AdminUserDO#getId()',
  `source_doc_type` int DEFAULT NULL COMMENT '来源单据类型',
  `source_doc_id` bigint DEFAULT NULL COMMENT '来源单据编号',
  `source_doc_code` varchar(255) DEFAULT NULL COMMENT '来源单据编码',
  `status` int DEFAULT NULL COMMENT '状态',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesDvRepairDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/dv/repair/MesDvRepairLineDO.java
CREATE TABLE IF NOT EXISTS `mes_dv_repair_line` (
  `id` bigint NOT NULL COMMENT 'MES 维修工单行 DO',
  `repair_id` bigint DEFAULT NULL COMMENT '维修工单编号',
  `subject_id` bigint DEFAULT NULL COMMENT '点检保养项目编号',
  `malfunction` varchar(255) DEFAULT NULL COMMENT '故障描述',
  `malfunction_url` text DEFAULT NULL COMMENT '故障图片 URL',
  `description` text DEFAULT NULL COMMENT '维修描述',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesDvRepairLineDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/dv/subject/MesDvSubjectDO.java
CREATE TABLE IF NOT EXISTS `mes_dv_subject` (
  `id` bigint NOT NULL COMMENT 'MES 点检保养项目 DO',
  `code` varchar(255) DEFAULT NULL COMMENT '项目编码',
  `name` varchar(255) DEFAULT NULL COMMENT '项目名称',
  `type` int DEFAULT NULL COMMENT '项目类型 字典类型 mes_dv_subject_type',
  `content` text DEFAULT NULL COMMENT '项目内容',
  `standard` varchar(255) DEFAULT NULL COMMENT '标准',
  `status` int DEFAULT NULL COMMENT '状态',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesDvSubjectDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/md/autocode/MesMdAutoCodePartDO.java
CREATE TABLE IF NOT EXISTS `mes_md_auto_code_part` (
  `id` bigint NOT NULL COMMENT 'MES 编码规则组成 DO',
  `rule_id` bigint DEFAULT NULL COMMENT '规则 ID',
  `sort` int DEFAULT NULL COMMENT '分段序号',
  `type` int DEFAULT NULL COMMENT '分段类型',
  `length` int DEFAULT NULL COMMENT '分段长度',
  `date_format` varchar(255) DEFAULT NULL COMMENT '日期格式 例如：yyyyMMdd、yyyyMM、HHmmss',
  `fix_character` varchar(255) DEFAULT NULL COMMENT '固定字符',
  `serial_start_no` int DEFAULT NULL COMMENT '流水号起始值',
  `serial_step` int DEFAULT NULL COMMENT '流水号步长',
  `cycle_flag` bit(1) DEFAULT NULL COMMENT '流水号是否循环',
  `cycle_method` int DEFAULT NULL COMMENT '循环方式',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesMdAutoCodePartDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/md/autocode/MesMdAutoCodeRecordDO.java
CREATE TABLE IF NOT EXISTS `mes_md_auto_code_record` (
  `id` bigint NOT NULL COMMENT 'MES 编码生成记录 DO',
  `rule_id` bigint DEFAULT NULL COMMENT '规则 ID',
  `result` text DEFAULT NULL COMMENT '生成的编码',
  `serial_no` bigint DEFAULT NULL COMMENT '生成的流水号',
  `input_char` varchar(255) DEFAULT NULL COMMENT '传入的参数',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesMdAutoCodeRecordDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/md/autocode/MesMdAutoCodeRuleDO.java
CREATE TABLE IF NOT EXISTS `mes_md_auto_code_rule` (
  `id` bigint NOT NULL COMMENT 'MES 编码规则 DO',
  `code` varchar(255) DEFAULT NULL COMMENT '规则编码',
  `name` varchar(255) DEFAULT NULL COMMENT '规则名称',
  `description` text DEFAULT NULL COMMENT '描述',
  `max_length` int DEFAULT NULL COMMENT '最大长度',
  `padded` bit(1) DEFAULT NULL COMMENT '是否补齐',
  `padded_char` varchar(255) DEFAULT NULL COMMENT '补齐字符',
  `padded_method` int DEFAULT NULL COMMENT '补齐方式',
  `status` int DEFAULT NULL COMMENT '状态',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesMdAutoCodeRuleDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/md/client/MesMdClientDO.java
CREATE TABLE IF NOT EXISTS `mes_md_client` (
  `id` bigint NOT NULL COMMENT 'MES 客户 DO',
  `code` varchar(255) DEFAULT NULL COMMENT '客户编码',
  `name` varchar(255) DEFAULT NULL COMMENT '客户名称',
  `nickname` varchar(255) DEFAULT NULL COMMENT '客户简称',
  `english_name` varchar(255) DEFAULT NULL COMMENT '客户英文名称',
  `description` text DEFAULT NULL COMMENT '客户简介',
  `logo` varchar(512) DEFAULT NULL COMMENT '客户LOGO地址',
  `type` int DEFAULT NULL COMMENT '客户类型',
  `address` text DEFAULT NULL COMMENT '客户地址',
  `website` varchar(255) DEFAULT NULL COMMENT '客户官网地址',
  `email` varchar(255) DEFAULT NULL COMMENT '客户邮箱地址',
  `telephone` varchar(255) DEFAULT NULL COMMENT '客户电话',
  `contact1_name` varchar(255) DEFAULT NULL COMMENT '联系人1',
  `contact1_telephone` varchar(255) DEFAULT NULL COMMENT '联系人1-电话',
  `contact1_email` varchar(255) DEFAULT NULL COMMENT '联系人1-邮箱',
  `contact2_name` varchar(255) DEFAULT NULL COMMENT '联系人2',
  `contact2_telephone` varchar(255) DEFAULT NULL COMMENT '联系人2-电话',
  `contact2_email` varchar(255) DEFAULT NULL COMMENT '联系人2-邮箱',
  `credit_code` varchar(255) DEFAULT NULL COMMENT '统一社会信用代码',
  `status` int DEFAULT NULL COMMENT '状态',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesMdClientDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/md/item/MesMdItemDO.java
CREATE TABLE IF NOT EXISTS `mes_md_item` (
  `id` bigint NOT NULL COMMENT 'MES 物料产品 DO',
  `code` varchar(255) DEFAULT NULL COMMENT '物料编码',
  `name` varchar(255) DEFAULT NULL COMMENT '物料名称',
  `specification` varchar(255) DEFAULT NULL COMMENT '规格型号',
  `unit_measure_id` bigint DEFAULT NULL COMMENT '计量单位编号',
  `item_type_id` bigint DEFAULT NULL COMMENT '物料分类编号',
  `status` int DEFAULT NULL COMMENT '状态',
  `safe_stock_flag` bit(1) DEFAULT NULL COMMENT '是否启用安全库存',
  `min_stock` decimal(24, 6) DEFAULT NULL COMMENT '最低库存量',
  `max_stock` decimal(24, 6) DEFAULT NULL COMMENT '最高库存量',
  `high_value` bit(1) DEFAULT NULL COMMENT '是否高值物料',
  `batch_flag` bit(1) DEFAULT NULL COMMENT '是否启用批次管理',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesMdItemDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/md/item/MesMdItemBatchConfigDO.java
CREATE TABLE IF NOT EXISTS `mes_md_item_batch_config` (
  `id` bigint NOT NULL COMMENT 'MES 物料批次属性配置 DO',
  `item_id` bigint DEFAULT NULL COMMENT '物料编号',
  `produce_date_flag` bit(1) DEFAULT NULL COMMENT '批次属性-生产日期',
  `expire_date_flag` bit(1) DEFAULT NULL COMMENT '批次属性-有效期',
  `receipt_date_flag` bit(1) DEFAULT NULL COMMENT '批次属性-入库日期',
  `vendor_flag` bit(1) DEFAULT NULL COMMENT '批次属性-供应商',
  `client_flag` bit(1) DEFAULT NULL COMMENT '批次属性-客户',
  `sales_order_code_flag` bit(1) DEFAULT NULL COMMENT '批次属性-销售订单编号',
  `purchase_order_code_flag` bit(1) DEFAULT NULL COMMENT '批次属性-采购订单编号',
  `work_order_flag` bit(1) DEFAULT NULL COMMENT '批次属性-生产工单',
  `task_flag` bit(1) DEFAULT NULL COMMENT '批次属性-生产任务',
  `workstation_flag` bit(1) DEFAULT NULL COMMENT '批次属性-工作站',
  `tool_flag` bit(1) DEFAULT NULL COMMENT '批次属性-工具',
  `mold_flag` bit(1) DEFAULT NULL COMMENT '批次属性-模具',
  `lot_number_flag` bit(1) DEFAULT NULL COMMENT '批次属性-生产批号',
  `quality_status_flag` bit(1) DEFAULT NULL COMMENT '批次属性-质量状态',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesMdItemBatchConfigDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/md/item/MesMdItemTypeDO.java
CREATE TABLE IF NOT EXISTS `mes_md_item_type` (
  `id` bigint NOT NULL COMMENT 'MES 物料产品分类 DO',
  `code` varchar(255) DEFAULT NULL COMMENT '分类编码',
  `name` varchar(255) DEFAULT NULL COMMENT '分类名称',
  `parent_id` bigint DEFAULT NULL COMMENT '父分类编号',
  `item_or_product` varchar(255) DEFAULT NULL COMMENT '物料/产品标识',
  `sort` int DEFAULT NULL COMMENT '显示排序',
  `status` int DEFAULT NULL COMMENT '状态',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesMdItemTypeDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/md/item/MesMdProductBomDO.java
CREATE TABLE IF NOT EXISTS `mes_md_product_bom` (
  `id` bigint NOT NULL COMMENT 'MES 产品 BOM DO',
  `item_id` bigint DEFAULT NULL COMMENT '物料产品编号',
  `bom_item_id` bigint DEFAULT NULL COMMENT 'BOM物料编号',
  `quantity` decimal(24, 6) DEFAULT NULL COMMENT '物料使用比例',
  `status` int DEFAULT NULL COMMENT '是否启用',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesMdProductBomDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/md/item/MesMdProductSipDO.java
CREATE TABLE IF NOT EXISTS `mes_md_product_sip` (
  `id` bigint NOT NULL COMMENT 'MES 产品SIP DO',
  `item_id` bigint DEFAULT NULL COMMENT '物料产品编号',
  `sort` int DEFAULT NULL COMMENT '排列顺序',
  `title` varchar(255) DEFAULT NULL COMMENT '工序编号',
  `description` text DEFAULT NULL COMMENT '详细描述',
  `url` text DEFAULT NULL COMMENT '图片地址',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesMdProductSipDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/md/item/MesMdProductSopDO.java
CREATE TABLE IF NOT EXISTS `mes_md_product_sop` (
  `id` bigint NOT NULL COMMENT 'MES 产品SOP DO',
  `item_id` bigint DEFAULT NULL COMMENT '物料产品编号',
  `sort` int DEFAULT NULL COMMENT '排列顺序',
  `process_id` bigint DEFAULT NULL COMMENT '工序编号',
  `title` varchar(255) DEFAULT NULL COMMENT '标题',
  `description` text DEFAULT NULL COMMENT '详细描述',
  `url` text DEFAULT NULL COMMENT '图片地址',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesMdProductSopDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/md/unitmeasure/MesMdUnitMeasureDO.java
CREATE TABLE IF NOT EXISTS `mes_md_unit_measure` (
  `id` bigint NOT NULL COMMENT 'MES 计量单位 DO',
  `code` varchar(255) DEFAULT NULL COMMENT '单位编码',
  `name` varchar(255) DEFAULT NULL COMMENT '单位名称',
  `primary_flag` bit(1) DEFAULT NULL COMMENT '是否主单位',
  `primary_id` bigint DEFAULT NULL COMMENT '主单位编号',
  `change_rate` decimal(24, 6) DEFAULT NULL COMMENT '与主单位换算比例',
  `status` int DEFAULT NULL COMMENT '状态',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesMdUnitMeasureDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/md/vendor/MesMdVendorDO.java
CREATE TABLE IF NOT EXISTS `mes_md_vendor` (
  `id` bigint NOT NULL COMMENT 'MES 供应商 DO',
  `code` varchar(255) DEFAULT NULL COMMENT '供应商编码',
  `name` varchar(255) DEFAULT NULL COMMENT '供应商名称',
  `nickname` varchar(255) DEFAULT NULL COMMENT '供应商简称',
  `english_name` varchar(255) DEFAULT NULL COMMENT '供应商英文名称',
  `description` text DEFAULT NULL COMMENT '供应商简介',
  `logo` varchar(512) DEFAULT NULL COMMENT '供应商LOGO地址',
  `level` varchar(255) DEFAULT NULL COMMENT '供应商等级',
  `score` int DEFAULT NULL COMMENT '供应商评分',
  `address` text DEFAULT NULL COMMENT '供应商地址',
  `website` varchar(255) DEFAULT NULL COMMENT '供应商官网地址',
  `email` varchar(255) DEFAULT NULL COMMENT '供应商邮箱地址',
  `telephone` varchar(255) DEFAULT NULL COMMENT '供应商电话',
  `contact1_name` varchar(255) DEFAULT NULL COMMENT '联系人1',
  `contact1_telephone` varchar(255) DEFAULT NULL COMMENT '联系人1-电话',
  `contact1_email` varchar(255) DEFAULT NULL COMMENT '联系人1-邮箱',
  `contact2_name` varchar(255) DEFAULT NULL COMMENT '联系人2',
  `contact2_telephone` varchar(255) DEFAULT NULL COMMENT '联系人2-电话',
  `contact2_email` varchar(255) DEFAULT NULL COMMENT '联系人2-邮箱',
  `credit_code` varchar(255) DEFAULT NULL COMMENT '统一社会信用代码',
  `status` int DEFAULT NULL COMMENT '状态',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesMdVendorDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/md/workstation/MesMdWorkshopDO.java
CREATE TABLE IF NOT EXISTS `mes_md_workshop` (
  `id` bigint NOT NULL COMMENT 'MES 车间 DO',
  `code` varchar(255) DEFAULT NULL COMMENT '车间编码',
  `name` varchar(255) DEFAULT NULL COMMENT '车间名称',
  `area` decimal(24, 6) DEFAULT NULL COMMENT '面积（平方米）',
  `charge_user_id` bigint DEFAULT NULL COMMENT '负责人用户编号 关联 AdminUserDO 的 id',
  `status` int DEFAULT NULL COMMENT '状态',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesMdWorkshopDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/md/workstation/MesMdWorkstationDO.java
CREATE TABLE IF NOT EXISTS `mes_md_workstation` (
  `id` bigint NOT NULL COMMENT 'MES 工作站 DO',
  `code` varchar(255) DEFAULT NULL COMMENT '工作站编码',
  `name` varchar(255) DEFAULT NULL COMMENT '工作站名称',
  `address` text DEFAULT NULL COMMENT '工作站地点',
  `workshop_id` bigint DEFAULT NULL COMMENT '所在车间编号',
  `process_id` bigint DEFAULT NULL COMMENT '工序编号',
  `warehouse_id` bigint DEFAULT NULL COMMENT '线边库编号',
  `location_id` bigint DEFAULT NULL COMMENT '库区编号',
  `area_id` bigint DEFAULT NULL COMMENT '库位编号',
  `status` int DEFAULT NULL COMMENT '状态',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesMdWorkstationDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/md/workstation/MesMdWorkstationMachineDO.java
CREATE TABLE IF NOT EXISTS `mes_md_workstation_machine` (
  `id` bigint NOT NULL COMMENT 'MES 设备资源 DO',
  `workstation_id` bigint DEFAULT NULL COMMENT '工作站编号',
  `machinery_id` bigint DEFAULT NULL COMMENT '设备编号 TODO @芋艿：等 dv 模块，关联设备表',
  `quantity` int DEFAULT NULL COMMENT '数量',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesMdWorkstationMachineDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/md/workstation/MesMdWorkstationToolDO.java
CREATE TABLE IF NOT EXISTS `mes_md_workstation_tool` (
  `id` bigint NOT NULL COMMENT 'MES 工装夹具资源 DO',
  `workstation_id` bigint DEFAULT NULL COMMENT '工作站编号',
  `tool_type_id` bigint DEFAULT NULL COMMENT '工具类型编号 TODO @芋艿：等 tm 模块，关联工具类型表',
  `quantity` int DEFAULT NULL COMMENT '数量',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesMdWorkstationToolDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/md/workstation/MesMdWorkstationWorkerDO.java
CREATE TABLE IF NOT EXISTS `mes_md_workstation_worker` (
  `id` bigint NOT NULL COMMENT 'MES 人力资源 DO',
  `workstation_id` bigint DEFAULT NULL COMMENT '工作站编号',
  `post_id` bigint DEFAULT NULL COMMENT '岗位编号 关联 system_post 的 id',
  `quantity` int DEFAULT NULL COMMENT '数量',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesMdWorkstationWorkerDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/pro/andon/MesProAndonConfigDO.java
CREATE TABLE IF NOT EXISTS `mes_pro_andon_config` (
  `id` bigint NOT NULL COMMENT 'MES 安灯呼叫配置 DO',
  `reason` text DEFAULT NULL COMMENT '呼叫原因',
  `level` int DEFAULT NULL COMMENT '级别',
  `handler_role_id` bigint DEFAULT NULL COMMENT '处置人角色编号 关联 system_role#id',
  `handler_user_id` bigint DEFAULT NULL COMMENT '处置人编号 关联 system_users#id',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesProAndonConfigDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/pro/andon/MesProAndonRecordDO.java
CREATE TABLE IF NOT EXISTS `mes_pro_andon_record` (
  `id` bigint NOT NULL COMMENT 'MES 安灯呼叫记录 DO',
  `config_id` bigint DEFAULT NULL COMMENT '安灯配置编号',
  `workstation_id` bigint DEFAULT NULL COMMENT '工作站编号',
  `user_id` bigint DEFAULT NULL COMMENT '发起用户编号 关联 system_users#id',
  `work_order_id` bigint DEFAULT NULL COMMENT '生产工单编号',
  `process_id` bigint DEFAULT NULL COMMENT '工序编号',
  `reason` text DEFAULT NULL COMMENT '呼叫原因（快照值，不随配置变更）',
  `level` int DEFAULT NULL COMMENT '级别（快照值）',
  `status` int DEFAULT NULL COMMENT '处置状态',
  `handle_time` datetime DEFAULT NULL COMMENT '处置时间',
  `handler_user_id` bigint DEFAULT NULL COMMENT '处置人编号 关联 system_users#id',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesProAndonRecordDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/pro/card/MesProCardDO.java
CREATE TABLE IF NOT EXISTS `mes_pro_card` (
  `id` bigint NOT NULL COMMENT 'MES 生产流转卡 DO',
  `code` varchar(255) DEFAULT NULL COMMENT '流转卡编码',
  `work_order_id` bigint DEFAULT NULL COMMENT '生产工单编号',
  `item_id` bigint DEFAULT NULL COMMENT '产品物料编号',
  `batch_code` varchar(255) DEFAULT NULL COMMENT '批次号',
  `transfered_quantity` decimal(24, 6) DEFAULT NULL COMMENT '流转数量',
  `status` int DEFAULT NULL COMMENT '状态',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesProCardDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/pro/card/MesProCardProcessDO.java
CREATE TABLE IF NOT EXISTS `mes_pro_card_process` (
  `id` bigint NOT NULL COMMENT 'MES 流转卡工序记录 DO',
  `card_id` bigint DEFAULT NULL COMMENT '流转卡编号',
  `sort` int DEFAULT NULL COMMENT '序号',
  `process_id` bigint DEFAULT NULL COMMENT '工序编号',
  `input_time` datetime DEFAULT NULL COMMENT '进入工序时间',
  `output_time` datetime DEFAULT NULL COMMENT '出工序时间',
  `input_quantity` decimal(24, 6) DEFAULT NULL COMMENT '投入数量',
  `output_quantity` decimal(24, 6) DEFAULT NULL COMMENT '产出数量',
  `unqualified_quantity` decimal(24, 6) DEFAULT NULL COMMENT '不合格品数量',
  `workstation_id` bigint DEFAULT NULL COMMENT '工位编号',
  `user_id` bigint DEFAULT NULL COMMENT '操作人编号 关联 AdminUserDO#getId()',
  `ipqc_id` bigint DEFAULT NULL COMMENT '过程检验单编号 TODO @芋艿：关联 mes_qc_ipqc 表，等 IPQC 模块迁移后再对接',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesProCardProcessDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/pro/feedback/MesProFeedbackDO.java
CREATE TABLE IF NOT EXISTS `mes_pro_feedback` (
  `id` bigint NOT NULL COMMENT 'MES 生产报工 DO',
  `code` varchar(255) DEFAULT NULL COMMENT '报工单编号',
  `type` int DEFAULT NULL COMMENT '报工类型',
  `channel` varchar(255) DEFAULT NULL COMMENT '报工途径 字典类型 mes_pro_feedback_channel',
  `feedback_time` datetime DEFAULT NULL COMMENT '报工时间',
  `workstation_id` bigint DEFAULT NULL COMMENT '工作站编号',
  `route_id` bigint DEFAULT NULL COMMENT '工艺路线编号',
  `process_id` bigint DEFAULT NULL COMMENT '工序编号',
  `work_order_id` bigint DEFAULT NULL COMMENT '生产工单编号',
  `task_id` bigint DEFAULT NULL COMMENT '生产任务编号',
  `item_id` bigint DEFAULT NULL COMMENT '产品物料编号（冗余自任务）',
  `expire_date` datetime DEFAULT NULL COMMENT '过期日期',
  `lot_number` varchar(255) DEFAULT NULL COMMENT '生产批号 TODO @芋艿：预留字段，当前未启用',
  `scheduled_quantity` decimal(24, 6) DEFAULT NULL COMMENT '排产数量',
  `feedback_quantity` decimal(24, 6) DEFAULT NULL COMMENT '本次报工数量',
  `qualified_quantity` decimal(24, 6) DEFAULT NULL COMMENT '合格品数量',
  `unqualified_quantity` decimal(24, 6) DEFAULT NULL COMMENT '不良品数量',
  `uncheck_quantity` decimal(24, 6) DEFAULT NULL COMMENT '待检测数量',
  `labor_scrap_quantity` decimal(24, 6) DEFAULT NULL COMMENT '工废数量',
  `material_scrap_quantity` decimal(24, 6) DEFAULT NULL COMMENT '料废数量',
  `other_scrap_quantity` decimal(24, 6) DEFAULT NULL COMMENT '其他废品数量',
  `feedback_user_id` bigint DEFAULT NULL COMMENT '报工用户编号 关联 AdminUserDO#getId()',
  `approve_user_id` bigint DEFAULT NULL COMMENT '审核用户编号 关联 AdminUserDO#getId()',
  `status` int DEFAULT NULL COMMENT '状态',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesProFeedbackDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/pro/process/MesProProcessDO.java
CREATE TABLE IF NOT EXISTS `mes_pro_process` (
  `id` bigint NOT NULL COMMENT 'MES 生产工序 DO',
  `code` varchar(255) DEFAULT NULL COMMENT '工序编码',
  `name` varchar(255) DEFAULT NULL COMMENT '工序名称',
  `attention` varchar(255) DEFAULT NULL COMMENT '工艺要求',
  `status` int DEFAULT NULL COMMENT '状态',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesProProcessDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/pro/process/MesProProcessContentDO.java
CREATE TABLE IF NOT EXISTS `mes_pro_process_content` (
  `id` bigint NOT NULL COMMENT 'MES 生产工序内容 DO',
  `process_id` bigint DEFAULT NULL COMMENT '工序编号',
  `sort` int DEFAULT NULL COMMENT '顺序编号',
  `content` text DEFAULT NULL COMMENT '步骤说明',
  `device` varchar(255) DEFAULT NULL COMMENT '辅助设备',
  `material` varchar(255) DEFAULT NULL COMMENT '辅助材料',
  `doc_url` text DEFAULT NULL COMMENT '材料文档 URL',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesProProcessContentDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/pro/route/MesProRouteDO.java
CREATE TABLE IF NOT EXISTS `mes_pro_route` (
  `id` bigint NOT NULL COMMENT 'MES 工艺路线 DO',
  `code` varchar(255) DEFAULT NULL COMMENT '工艺路线编码',
  `name` varchar(255) DEFAULT NULL COMMENT '工艺路线名称',
  `description` text DEFAULT NULL COMMENT '工艺路线说明',
  `status` int DEFAULT NULL COMMENT '状态',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesProRouteDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/pro/route/MesProRouteProcessDO.java
CREATE TABLE IF NOT EXISTS `mes_pro_route_process` (
  `id` bigint NOT NULL COMMENT 'MES 工艺路线工序 DO',
  `route_id` bigint DEFAULT NULL COMMENT '工艺路线编号',
  `process_id` bigint DEFAULT NULL COMMENT '工序编号',
  `sort` int DEFAULT NULL COMMENT '序号',
  `next_process_id` bigint DEFAULT NULL COMMENT '下一道工序编号',
  `link_type` int DEFAULT NULL COMMENT '与下一道工序关系',
  `prepare_time` int DEFAULT NULL COMMENT '准备时间（分钟）',
  `wait_time` int DEFAULT NULL COMMENT '等待时间（分钟）',
  `color_code` varchar(255) DEFAULT NULL COMMENT '甘特图显示颜色',
  `key_flag` bit(1) DEFAULT NULL COMMENT '是否关键工序',
  `check_flag` bit(1) DEFAULT NULL COMMENT '是否质检工序',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesProRouteProcessDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/pro/route/MesProRouteProductDO.java
CREATE TABLE IF NOT EXISTS `mes_pro_route_product` (
  `id` bigint NOT NULL COMMENT 'MES 工艺路线产品 DO',
  `route_id` bigint DEFAULT NULL COMMENT '工艺路线编号',
  `item_id` bigint DEFAULT NULL COMMENT '产品物料编号',
  `quantity` int DEFAULT NULL COMMENT '生产数量',
  `production_time` decimal(24, 6) DEFAULT NULL COMMENT '生产用时',
  `time_unit_type` varchar(255) DEFAULT NULL COMMENT '时间单位',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesProRouteProductDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/pro/route/MesProRouteProductBomDO.java
CREATE TABLE IF NOT EXISTS `mes_pro_route_product_bom` (
  `id` bigint NOT NULL COMMENT 'MES 工艺路线产品 BOM DO',
  `route_id` bigint DEFAULT NULL COMMENT '工艺路线编号',
  `process_id` bigint DEFAULT NULL COMMENT '工序编号',
  `product_id` bigint DEFAULT NULL COMMENT '产品物料编号',
  `item_id` bigint DEFAULT NULL COMMENT 'BOM 物料编号',
  `quantity` decimal(24, 6) DEFAULT NULL COMMENT '用料比例',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesProRouteProductBomDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/pro/task/MesProTaskDO.java
CREATE TABLE IF NOT EXISTS `mes_pro_task` (
  `id` bigint NOT NULL COMMENT 'MES 生产任务 DO',
  `code` varchar(255) DEFAULT NULL COMMENT '任务编码',
  `name` varchar(255) DEFAULT NULL COMMENT '任务名称',
  `work_order_id` bigint DEFAULT NULL COMMENT '生产工单编号',
  `workstation_id` bigint DEFAULT NULL COMMENT '工作站编号',
  `route_id` bigint DEFAULT NULL COMMENT '工艺路线编号',
  `process_id` bigint DEFAULT NULL COMMENT '工序编号',
  `item_id` bigint DEFAULT NULL COMMENT '产品物料编号',
  `quantity` decimal(24, 6) DEFAULT NULL COMMENT '排产数量',
  `produced_quantity` decimal(24, 6) DEFAULT NULL COMMENT '已生产数量',
  `qualify_quantity` decimal(24, 6) DEFAULT NULL COMMENT '合格品数量',
  `unqualify_quantity` decimal(24, 6) DEFAULT NULL COMMENT '不良品数量',
  `changed_quantity` decimal(24, 6) DEFAULT NULL COMMENT '调整数量',
  `client_id` bigint DEFAULT NULL COMMENT '客户编号',
  `start_time` datetime DEFAULT NULL COMMENT '开始生产时间',
  `duration` int DEFAULT NULL COMMENT '生产时长（工作日，1=8小时）',
  `end_time` datetime DEFAULT NULL COMMENT '结束生产时间',
  `color_code` varchar(255) DEFAULT NULL COMMENT '甘特图显示颜色',
  `finish_date` datetime DEFAULT NULL COMMENT '完成日期',
  `cancel_date` datetime DEFAULT NULL COMMENT '取消日期',
  `status` int DEFAULT NULL COMMENT '任务状态',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesProTaskDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/pro/task/MesProTaskIssueDO.java
CREATE TABLE IF NOT EXISTS `mes_pro_task_issue` (
  `id` bigint NOT NULL COMMENT 'MES 生产任务投料 DO',
  `task_id` bigint DEFAULT NULL COMMENT '生产任务编号',
  `work_order_id` bigint DEFAULT NULL COMMENT '生产工单编号',
  `workstation_id` bigint DEFAULT NULL COMMENT '工作站编号',
  `source_doc_type` varchar(255) DEFAULT NULL COMMENT '来源单据类型',
  `source_doc_id` bigint DEFAULT NULL COMMENT '来源单据编号',
  `source_line_id` bigint DEFAULT NULL COMMENT '来源单据行编号',
  `source_doc_code` varchar(255) DEFAULT NULL COMMENT '来源单据编码',
  `batch_code` varchar(255) DEFAULT NULL COMMENT '投料批次',
  `item_id` bigint DEFAULT NULL COMMENT '产品物料编号',
  `unit_measure_id` bigint DEFAULT NULL COMMENT '单位编号',
  `issued_quantity` decimal(24, 6) DEFAULT NULL COMMENT '总投料数量',
  `available_quantity` decimal(24, 6) DEFAULT NULL COMMENT '当前可用数量',
  `used_quantity` decimal(24, 6) DEFAULT NULL COMMENT '当前使用数量',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesProTaskIssueDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/pro/workorder/MesProWorkOrderDO.java
CREATE TABLE IF NOT EXISTS `mes_pro_work_order` (
  `id` bigint NOT NULL COMMENT 'MES 生产工单 DO',
  `code` varchar(255) DEFAULT NULL COMMENT '工单编码',
  `name` varchar(255) DEFAULT NULL COMMENT '工单名称',
  `type` int DEFAULT NULL COMMENT '工单类型',
  `order_source_type` int DEFAULT NULL COMMENT '来源类型',
  `order_source_code` varchar(255) DEFAULT NULL COMMENT '来源单据编号',
  `product_id` bigint DEFAULT NULL COMMENT '产品编号',
  `quantity` decimal(24, 6) DEFAULT NULL COMMENT '生产数量',
  `quantity_produced` decimal(24, 6) DEFAULT NULL COMMENT '已生产数量',
  `quantity_changed` decimal(24, 6) DEFAULT NULL COMMENT '调整数量',
  `quantity_scheduled` decimal(24, 6) DEFAULT NULL COMMENT '已排产数量',
  `client_id` bigint DEFAULT NULL COMMENT '客户编号',
  `vendor_id` bigint DEFAULT NULL COMMENT '供应商编号',
  `batch_code` varchar(255) DEFAULT NULL COMMENT '批次号',
  `request_date` datetime DEFAULT NULL COMMENT '需求日期',
  `parent_id` bigint DEFAULT NULL COMMENT '父工单编号',
  `finish_date` datetime DEFAULT NULL COMMENT '完成时间',
  `cancel_date` datetime DEFAULT NULL COMMENT '取消时间',
  `status` int DEFAULT NULL COMMENT '工单状态',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesProWorkOrderDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/pro/workorder/MesProWorkOrderBomDO.java
CREATE TABLE IF NOT EXISTS `mes_pro_work_order_bom` (
  `id` bigint NOT NULL COMMENT 'MES 生产工单 BOM DO',
  `work_order_id` bigint DEFAULT NULL COMMENT '生产工单编号',
  `item_id` bigint DEFAULT NULL COMMENT 'BOM 物料编号',
  `quantity` decimal(24, 6) DEFAULT NULL COMMENT '预计使用量',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesProWorkOrderBomDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/pro/workrecord/MesProWorkRecordDO.java
CREATE TABLE IF NOT EXISTS `mes_pro_work_record` (
  `id` bigint NOT NULL COMMENT 'MES 用户工作站绑定关系（当前快照） DO',
  `user_id` bigint DEFAULT NULL COMMENT '用户编号 关联 AdminUserDO#getId()',
  `workstation_id` bigint DEFAULT NULL COMMENT '工作站编号',
  `type` int DEFAULT NULL COMMENT '当前状态',
  `clock_in_time` datetime DEFAULT NULL COMMENT '上工时间',
  `clock_out_time` datetime DEFAULT NULL COMMENT '下工时间',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesProWorkRecordDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/pro/workrecord/MesProWorkRecordLogDO.java
CREATE TABLE IF NOT EXISTS `mes_pro_work_record_log` (
  `id` bigint NOT NULL COMMENT 'MES 上下工记录流水 DO',
  `user_id` bigint DEFAULT NULL COMMENT '用户编号 关联 AdminUserDO#getId()',
  `workstation_id` bigint DEFAULT NULL COMMENT '工作站编号',
  `type` int DEFAULT NULL COMMENT '操作类型',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesProWorkRecordLogDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/qc/defect/MesQcDefectDO.java
CREATE TABLE IF NOT EXISTS `mes_qc_defect` (
  `id` bigint NOT NULL COMMENT 'MES 缺陷类型 DO',
  `code` varchar(255) DEFAULT NULL COMMENT '缺陷编码',
  `name` varchar(255) DEFAULT NULL COMMENT '缺陷描述',
  `type` int DEFAULT NULL COMMENT '检测项类型',
  `level` int DEFAULT NULL COMMENT '缺陷等级',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesQcDefectDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/qc/defectrecord/MesQcDefectRecordDO.java
CREATE TABLE IF NOT EXISTS `mes_qc_defect_record` (
  `id` bigint NOT NULL COMMENT 'MES 质检缺陷记录 DO',
  `qc_type` int DEFAULT NULL COMMENT '检验类型',
  `qc_id` bigint DEFAULT NULL COMMENT '检验单 ID',
  `line_id` bigint DEFAULT NULL COMMENT '检验行 ID',
  `name` varchar(255) DEFAULT NULL COMMENT '缺陷描述',
  `level` int DEFAULT NULL COMMENT '缺陷等级',
  `quantity` int DEFAULT NULL COMMENT '缺陷数量',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesQcDefectRecordDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/qc/indicator/MesQcIndicatorDO.java
CREATE TABLE IF NOT EXISTS `mes_qc_indicator` (
  `id` bigint NOT NULL COMMENT 'MES 质检指标 DO',
  `code` varchar(255) DEFAULT NULL COMMENT '检测项编码',
  `name` varchar(255) DEFAULT NULL COMMENT '检测项名称',
  `type` int DEFAULT NULL COMMENT '检测项类型',
  `tool` varchar(255) DEFAULT NULL COMMENT '检测工具',
  `result_type` int DEFAULT NULL COMMENT '结果值类型',
  `result_specification` text DEFAULT NULL COMMENT '结果值属性 1. FILE 时：存 IMG/FILE 2. DICT 时：存字典类型名',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesQcIndicatorDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/qc/indicatorresult/MesQcIndicatorResultDO.java
CREATE TABLE IF NOT EXISTS `mes_qc_indicator_result` (
  `id` bigint NOT NULL COMMENT 'MES 检验结果记录 DO',
  `code` varchar(255) DEFAULT NULL COMMENT '样品编号',
  `qc_id` bigint DEFAULT NULL COMMENT '关联质检单 ID（IQC/IPQC/OQC/RQC 的 id）',
  `qc_type` int DEFAULT NULL COMMENT '质检类型',
  `item_id` bigint DEFAULT NULL COMMENT '产品物料 ID',
  `sn` varchar(255) DEFAULT NULL COMMENT '物资 SN',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesQcIndicatorResultDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/qc/indicatorresult/MesQcIndicatorResultDetailDO.java
CREATE TABLE IF NOT EXISTS `mes_qc_indicator_result_detail` (
  `id` bigint NOT NULL COMMENT 'MES 检验结果明细记录 DO',
  `result_id` bigint DEFAULT NULL COMMENT '关联检验结果 ID',
  `indicator_id` bigint DEFAULT NULL COMMENT '检测指标 ID',
  `value` varchar(255) DEFAULT NULL COMMENT '检测值（统一存为字符串）',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesQcIndicatorResultDetailDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/qc/ipqc/MesQcIpqcDO.java
CREATE TABLE IF NOT EXISTS `mes_qc_ipqc` (
  `id` bigint NOT NULL COMMENT 'MES 过程检验单（IPQC, In-Process Quality Control） DO',
  `code` varchar(255) DEFAULT NULL COMMENT '检验单编号',
  `name` varchar(255) DEFAULT NULL COMMENT '检验单名称',
  `type` int DEFAULT NULL COMMENT 'IPQC 检验类型',
  `template_id` bigint DEFAULT NULL COMMENT '检验模板 ID',
  `source_doc_type` int DEFAULT NULL COMMENT '来源单据类型',
  `source_doc_id` bigint DEFAULT NULL COMMENT '来源单据 ID',
  `source_line_id` bigint DEFAULT NULL COMMENT '来源单据行 ID',
  `source_doc_code` varchar(255) DEFAULT NULL COMMENT '来源单据编号（冗余）',
  `work_order_id` bigint DEFAULT NULL COMMENT '生产工单 ID',
  `task_id` bigint DEFAULT NULL COMMENT '生产任务 ID',
  `workstation_id` bigint DEFAULT NULL COMMENT '工位 ID',
  `process_id` bigint DEFAULT NULL COMMENT '工序 ID',
  `item_id` bigint DEFAULT NULL COMMENT '产品物料 ID',
  `check_quantity` decimal(24, 6) DEFAULT NULL COMMENT '检测数量',
  `qualified_quantity` decimal(24, 6) DEFAULT NULL COMMENT '合格品数量',
  `unqualified_quantity` decimal(24, 6) DEFAULT NULL COMMENT '不合格品数量',
  `labor_scrap_quantity` decimal(24, 6) DEFAULT NULL COMMENT '工废数量',
  `material_scrap_quantity` decimal(24, 6) DEFAULT NULL COMMENT '料废数量',
  `other_scrap_quantity` decimal(24, 6) DEFAULT NULL COMMENT '其他废品数量',
  `critical_rate` decimal(24, 6) DEFAULT NULL COMMENT '致命缺陷率（%）',
  `major_rate` decimal(24, 6) DEFAULT NULL COMMENT '严重缺陷率（%）',
  `minor_rate` decimal(24, 6) DEFAULT NULL COMMENT '轻微缺陷率（%）',
  `critical_quantity` int DEFAULT NULL COMMENT '致命缺陷数量',
  `major_quantity` int DEFAULT NULL COMMENT '严重缺陷数量',
  `minor_quantity` int DEFAULT NULL COMMENT '轻微缺陷数量',
  `check_result` int DEFAULT NULL COMMENT '检测结果',
  `inspect_date` datetime DEFAULT NULL COMMENT '检测日期',
  `inspector_user_id` bigint DEFAULT NULL COMMENT '检测人员用户 ID 关联 AdminUserDO 的 id',
  `status` int DEFAULT NULL COMMENT '状态',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesQcIpqcDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/qc/ipqc/MesQcIpqcLineDO.java
CREATE TABLE IF NOT EXISTS `mes_qc_ipqc_line` (
  `id` bigint NOT NULL COMMENT 'MES 过程检验单行 DO',
  `ipqc_id` bigint DEFAULT NULL COMMENT '过程检验单 ID',
  `indicator_id` bigint DEFAULT NULL COMMENT '检测指标 ID',
  `tool` varchar(255) DEFAULT NULL COMMENT '检测工具',
  `check_method` varchar(255) DEFAULT NULL COMMENT '检测方法',
  `standard_value` decimal(24, 6) DEFAULT NULL COMMENT '标准值',
  `unit_measure_id` bigint DEFAULT NULL COMMENT '计量单位 ID',
  `max_threshold` decimal(24, 6) DEFAULT NULL COMMENT '误差上限',
  `min_threshold` decimal(24, 6) DEFAULT NULL COMMENT '误差下限',
  `critical_quantity` int DEFAULT NULL COMMENT '致命缺陷数量',
  `major_quantity` int DEFAULT NULL COMMENT '严重缺陷数量',
  `minor_quantity` int DEFAULT NULL COMMENT '轻微缺陷数量',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesQcIpqcLineDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/qc/iqc/MesQcIqcDO.java
CREATE TABLE IF NOT EXISTS `mes_qc_iqc` (
  `id` bigint NOT NULL COMMENT 'MES 来料检验单（IQC, Incoming Quality Control） DO',
  `code` varchar(255) DEFAULT NULL COMMENT '检验单编号',
  `name` varchar(255) DEFAULT NULL COMMENT '检验单名称',
  `template_id` bigint DEFAULT NULL COMMENT '检验模板 ID',
  `source_doc_type` int DEFAULT NULL COMMENT '来源单据类型',
  `source_doc_id` bigint DEFAULT NULL COMMENT '来源单据 ID',
  `source_line_id` bigint DEFAULT NULL COMMENT '来源单据行 ID',
  `source_doc_code` varchar(255) DEFAULT NULL COMMENT '来源单据编号（冗余）',
  `vendor_id` bigint DEFAULT NULL COMMENT '供应商 ID',
  `vendor_batch` varchar(255) DEFAULT NULL COMMENT '供应商批次号',
  `item_id` bigint DEFAULT NULL COMMENT '产品物料 ID',
  `received_quantity` decimal(24, 6) DEFAULT NULL COMMENT '本次接收数量',
  `check_quantity` decimal(24, 6) DEFAULT NULL COMMENT '本次检测数量',
  `qualified_quantity` decimal(24, 6) DEFAULT NULL COMMENT '合格品数量',
  `unqualified_quantity` decimal(24, 6) DEFAULT NULL COMMENT '不合格品数量',
  `critical_rate` decimal(24, 6) DEFAULT NULL COMMENT '致命缺陷率（%）',
  `major_rate` decimal(24, 6) DEFAULT NULL COMMENT '严重缺陷率（%）',
  `minor_rate` decimal(24, 6) DEFAULT NULL COMMENT '轻微缺陷率（%）',
  `critical_quantity` int DEFAULT NULL COMMENT '致命缺陷数量',
  `major_quantity` int DEFAULT NULL COMMENT '严重缺陷数量',
  `minor_quantity` int DEFAULT NULL COMMENT '轻微缺陷数量',
  `check_result` int DEFAULT NULL COMMENT '检测结果',
  `receive_date` datetime DEFAULT NULL COMMENT '来料日期',
  `inspect_date` datetime DEFAULT NULL COMMENT '检测日期',
  `inspector_user_id` bigint DEFAULT NULL COMMENT '检测人员用户 ID 关联 AdminUserDO 的 id',
  `status` int DEFAULT NULL COMMENT '状态',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesQcIqcDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/qc/iqc/MesQcIqcLineDO.java
CREATE TABLE IF NOT EXISTS `mes_qc_iqc_line` (
  `id` bigint NOT NULL COMMENT 'MES 来料检验单行 DO',
  `iqc_id` bigint DEFAULT NULL COMMENT '来料检验单 ID',
  `indicator_id` bigint DEFAULT NULL COMMENT '检测指标 ID',
  `tool` varchar(255) DEFAULT NULL COMMENT '检测工具',
  `check_method` varchar(255) DEFAULT NULL COMMENT '检测方法',
  `standard_value` decimal(24, 6) DEFAULT NULL COMMENT '标准值',
  `unit_measure_id` bigint DEFAULT NULL COMMENT '计量单位 ID',
  `max_threshold` decimal(24, 6) DEFAULT NULL COMMENT '误差上限',
  `min_threshold` decimal(24, 6) DEFAULT NULL COMMENT '误差下限',
  `critical_quantity` int DEFAULT NULL COMMENT '致命缺陷数量',
  `major_quantity` int DEFAULT NULL COMMENT '严重缺陷数量',
  `minor_quantity` int DEFAULT NULL COMMENT '轻微缺陷数量',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesQcIqcLineDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/qc/oqc/MesQcOqcDO.java
CREATE TABLE IF NOT EXISTS `mes_qc_oqc` (
  `id` bigint NOT NULL COMMENT 'MES 出货检验单（OQC, Outgoing Quality Control） DO',
  `code` varchar(255) DEFAULT NULL COMMENT '检验单编号',
  `name` varchar(255) DEFAULT NULL COMMENT '检验单名称',
  `template_id` bigint DEFAULT NULL COMMENT '检验模板 ID',
  `source_doc_type` int DEFAULT NULL COMMENT '来源单据类型',
  `source_doc_id` bigint DEFAULT NULL COMMENT '来源单据 ID',
  `source_line_id` bigint DEFAULT NULL COMMENT '来源单据行 ID',
  `source_doc_code` varchar(255) DEFAULT NULL COMMENT '来源单据编号（冗余）',
  `client_id` bigint DEFAULT NULL COMMENT '客户 ID',
  `batch_code` varchar(255) DEFAULT NULL COMMENT '批次号',
  `item_id` bigint DEFAULT NULL COMMENT '产品物料 ID',
  `min_check_quantity` int DEFAULT NULL COMMENT '最低检测数',
  `max_unqualified_quantity` int DEFAULT NULL COMMENT '最大不合格数',
  `out_quantity` decimal(24, 6) DEFAULT NULL COMMENT '本次出货数量',
  `check_quantity` decimal(24, 6) DEFAULT NULL COMMENT '本次检测数量',
  `qualified_quantity` decimal(24, 6) DEFAULT NULL COMMENT '合格品数量',
  `unqualified_quantity` decimal(24, 6) DEFAULT NULL COMMENT '不合格品数量',
  `critical_rate` decimal(24, 6) DEFAULT NULL COMMENT '致命缺陷率（%）',
  `major_rate` decimal(24, 6) DEFAULT NULL COMMENT '严重缺陷率（%）',
  `minor_rate` decimal(24, 6) DEFAULT NULL COMMENT '轻微缺陷率（%）',
  `critical_quantity` int DEFAULT NULL COMMENT '致命缺陷数量',
  `major_quantity` int DEFAULT NULL COMMENT '严重缺陷数量',
  `minor_quantity` int DEFAULT NULL COMMENT '轻微缺陷数量',
  `check_result` int DEFAULT NULL COMMENT '检测结果',
  `out_date` datetime DEFAULT NULL COMMENT '出货日期',
  `inspect_date` datetime DEFAULT NULL COMMENT '检测日期',
  `inspector_user_id` bigint DEFAULT NULL COMMENT '检测人员用户 ID 关联 AdminUserDO 的 id',
  `status` int DEFAULT NULL COMMENT '状态',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesQcOqcDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/qc/oqc/MesQcOqcLineDO.java
CREATE TABLE IF NOT EXISTS `mes_qc_oqc_line` (
  `id` bigint NOT NULL COMMENT 'MES 出货检验单行 DO',
  `oqc_id` bigint DEFAULT NULL COMMENT '出货检验单 ID',
  `indicator_id` bigint DEFAULT NULL COMMENT '检测指标 ID',
  `tool` varchar(255) DEFAULT NULL COMMENT '检测工具',
  `check_method` varchar(255) DEFAULT NULL COMMENT '检测方法',
  `standard_value` decimal(24, 6) DEFAULT NULL COMMENT '标准值',
  `unit_measure_id` bigint DEFAULT NULL COMMENT '计量单位 ID',
  `max_threshold` decimal(24, 6) DEFAULT NULL COMMENT '误差上限',
  `min_threshold` decimal(24, 6) DEFAULT NULL COMMENT '误差下限',
  `critical_quantity` int DEFAULT NULL COMMENT '致命缺陷数量',
  `major_quantity` int DEFAULT NULL COMMENT '严重缺陷数量',
  `minor_quantity` int DEFAULT NULL COMMENT '轻微缺陷数量',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesQcOqcLineDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/qc/rqc/MesQcRqcDO.java
CREATE TABLE IF NOT EXISTS `mes_qc_rqc` (
  `id` bigint NOT NULL COMMENT 'MES 退货检验单（RQC, Return Quality Control） DO',
  `code` varchar(255) DEFAULT NULL COMMENT '检验单编号',
  `name` varchar(255) DEFAULT NULL COMMENT '检验单名称',
  `template_id` bigint DEFAULT NULL COMMENT '检验模板 ID',
  `source_doc_type` int DEFAULT NULL COMMENT '来源单据类型',
  `source_doc_id` bigint DEFAULT NULL COMMENT '来源单据 ID',
  `source_line_id` bigint DEFAULT NULL COMMENT '来源单据行 ID',
  `source_doc_code` varchar(255) DEFAULT NULL COMMENT '来源单据编码（冗余）',
  `type` int DEFAULT NULL COMMENT '检验类型 字典 mes_rqc_type',
  `item_id` bigint DEFAULT NULL COMMENT '产品物料 ID',
  `batch_code` varchar(255) DEFAULT NULL COMMENT '批次号',
  `check_quantity` decimal(24, 6) DEFAULT NULL COMMENT '检测数量',
  `qualified_quantity` decimal(24, 6) DEFAULT NULL COMMENT '合格品数量',
  `unqualified_quantity` decimal(24, 6) DEFAULT NULL COMMENT '不合格数量',
  `critical_rate` decimal(24, 6) DEFAULT NULL COMMENT '致命缺陷率（%）',
  `major_rate` decimal(24, 6) DEFAULT NULL COMMENT '严重缺陷率（%）',
  `minor_rate` decimal(24, 6) DEFAULT NULL COMMENT '轻微缺陷率（%）',
  `critical_quantity` int DEFAULT NULL COMMENT '致命缺陷数量',
  `major_quantity` int DEFAULT NULL COMMENT '严重缺陷数量',
  `minor_quantity` int DEFAULT NULL COMMENT '轻微缺陷数量',
  `check_result` int DEFAULT NULL COMMENT '检测结果',
  `inspect_date` datetime DEFAULT NULL COMMENT '检测日期',
  `inspector_user_id` bigint DEFAULT NULL COMMENT '检测人员用户 ID 关联 AdminUserDO 的 id',
  `status` int DEFAULT NULL COMMENT '状态',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesQcRqcDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/qc/rqc/MesQcRqcLineDO.java
CREATE TABLE IF NOT EXISTS `mes_qc_rqc_line` (
  `id` bigint NOT NULL COMMENT 'MES 退货检验行 DO',
  `rqc_id` bigint DEFAULT NULL COMMENT '退货检验单 ID',
  `indicator_id` bigint DEFAULT NULL COMMENT '检测指标 ID',
  `tool` varchar(255) DEFAULT NULL COMMENT '检测工具',
  `check_method` varchar(255) DEFAULT NULL COMMENT '检测方法',
  `standard_value` decimal(24, 6) DEFAULT NULL COMMENT '标准值',
  `unit_measure_id` bigint DEFAULT NULL COMMENT '计量单位 ID',
  `max_threshold` decimal(24, 6) DEFAULT NULL COMMENT '误差上限',
  `min_threshold` decimal(24, 6) DEFAULT NULL COMMENT '误差下限',
  `critical_quantity` int DEFAULT NULL COMMENT '致命缺陷数量',
  `major_quantity` int DEFAULT NULL COMMENT '严重缺陷数量',
  `minor_quantity` int DEFAULT NULL COMMENT '轻微缺陷数量',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesQcRqcLineDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/qc/template/MesQcTemplateDO.java
CREATE TABLE IF NOT EXISTS `mes_qc_template` (
  `id` bigint NOT NULL COMMENT 'MES 质检方案 DO',
  `code` varchar(255) DEFAULT NULL COMMENT '方案编号',
  `name` varchar(255) DEFAULT NULL COMMENT '方案名称',
  `types` json DEFAULT NULL COMMENT '检测种类',
  `status` int DEFAULT NULL COMMENT '状态',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesQcTemplateDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/qc/template/MesQcTemplateIndicatorDO.java
CREATE TABLE IF NOT EXISTS `mes_qc_template_indicator` (
  `id` bigint NOT NULL COMMENT 'MES 质检方案-检测指标项 DO',
  `template_id` bigint DEFAULT NULL COMMENT '质检方案编号',
  `indicator_id` bigint DEFAULT NULL COMMENT '质检指标编号',
  `check_method` varchar(255) DEFAULT NULL COMMENT '检测方法',
  `standard_value` decimal(24, 6) DEFAULT NULL COMMENT '标准值',
  `unit_measure_id` bigint DEFAULT NULL COMMENT '计量单位编号',
  `threshold_max` decimal(24, 6) DEFAULT NULL COMMENT '误差上限',
  `threshold_min` decimal(24, 6) DEFAULT NULL COMMENT '误差下限',
  `doc_url` text DEFAULT NULL COMMENT '说明图 URL',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesQcTemplateIndicatorDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/qc/template/MesQcTemplateItemDO.java
CREATE TABLE IF NOT EXISTS `mes_qc_template_item` (
  `id` bigint NOT NULL COMMENT 'MES 质检方案-产品关联 DO',
  `template_id` bigint DEFAULT NULL COMMENT '质检方案编号',
  `item_id` bigint DEFAULT NULL COMMENT '产品物料编号',
  `quantity_check` int DEFAULT NULL COMMENT '最低检测数',
  `quantity_unqualified` int DEFAULT NULL COMMENT '最大不合格数（0=不启用）',
  `critical_rate` decimal(24, 6) DEFAULT NULL COMMENT '最大致命缺陷率（%，0=不允许）',
  `major_rate` decimal(24, 6) DEFAULT NULL COMMENT '最大严重缺陷率（%，0=不允许）',
  `minor_rate` decimal(24, 6) DEFAULT NULL COMMENT '最大轻微缺陷率（%）',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesQcTemplateItemDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/tm/tool/MesTmToolDO.java
CREATE TABLE IF NOT EXISTS `mes_tm_tool` (
  `id` bigint NOT NULL COMMENT 'MES 工具台账 DO',
  `code` varchar(255) DEFAULT NULL COMMENT '工具编码',
  `name` varchar(255) DEFAULT NULL COMMENT '工具名称',
  `brand` varchar(255) DEFAULT NULL COMMENT '品牌',
  `specification` varchar(255) DEFAULT NULL COMMENT '型号规格',
  `tool_type_id` bigint DEFAULT NULL COMMENT '工具类型编号',
  `quantity` int DEFAULT NULL COMMENT '数量',
  `available_quantity` int DEFAULT NULL COMMENT '可用数量',
  `mainten_type` int DEFAULT NULL COMMENT '保养维护类型',
  `next_mainten_period` int DEFAULT NULL COMMENT '下次保养周期（次数）',
  `next_mainten_date` datetime DEFAULT NULL COMMENT '下次保养日期',
  `status` int DEFAULT NULL COMMENT '状态',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesTmToolDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/tm/tool/MesTmToolTypeDO.java
CREATE TABLE IF NOT EXISTS `mes_tm_tool_type` (
  `id` bigint NOT NULL COMMENT 'MES 工具类型 DO',
  `code` varchar(255) DEFAULT NULL COMMENT '类型编码',
  `name` varchar(255) DEFAULT NULL COMMENT '类型名称',
  `code_flag` bit(1) DEFAULT NULL COMMENT '是否编码管理',
  `mainten_type` int DEFAULT NULL COMMENT '保养维护类型',
  `mainten_period` int DEFAULT NULL COMMENT '保养周期',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesTmToolTypeDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/wm/arrivalnotice/MesWmArrivalNoticeDO.java
CREATE TABLE IF NOT EXISTS `mes_wm_arrival_notice` (
  `id` bigint NOT NULL COMMENT 'MES 到货通知单 DO',
  `code` varchar(255) DEFAULT NULL COMMENT '通知单编码',
  `name` varchar(255) DEFAULT NULL COMMENT '通知单名称',
  `purchase_order_code` varchar(255) DEFAULT NULL COMMENT '采购订单编号',
  `vendor_id` bigint DEFAULT NULL COMMENT '供应商编号',
  `arrival_date` datetime DEFAULT NULL COMMENT '到货日期',
  `contact_name` varchar(255) DEFAULT NULL COMMENT '联系人',
  `contact_telephone` varchar(255) DEFAULT NULL COMMENT '联系电话',
  `status` int DEFAULT NULL COMMENT '状态',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesWmArrivalNoticeDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/wm/arrivalnotice/MesWmArrivalNoticeLineDO.java
CREATE TABLE IF NOT EXISTS `mes_wm_arrival_notice_line` (
  `id` bigint NOT NULL COMMENT 'MES 到货通知单行 DO',
  `notice_id` bigint DEFAULT NULL COMMENT '到货通知单编号',
  `item_id` bigint DEFAULT NULL COMMENT '物料编号',
  `arrival_quantity` decimal(24, 6) DEFAULT NULL COMMENT '到货数量',
  `qualified_quantity` decimal(24, 6) DEFAULT NULL COMMENT '合格数量',
  `iqc_check_flag` bit(1) DEFAULT NULL COMMENT '是否需要来料检验',
  `iqc_id` bigint DEFAULT NULL COMMENT '来料检验单编号',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesWmArrivalNoticeLineDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/wm/barcode/MesWmBarcodeDO.java
CREATE TABLE IF NOT EXISTS `mes_wm_barcode` (
  `id` bigint NOT NULL COMMENT 'MES 条码清单 DO',
  `config_id` bigint DEFAULT NULL COMMENT '条码配置编号',
  `format` int DEFAULT NULL COMMENT '条码格式',
  `biz_type` int DEFAULT NULL COMMENT '业务类型',
  `content` text DEFAULT NULL COMMENT '条码内容（核心字段，前端根据此内容生成条码图片）',
  `biz_id` bigint DEFAULT NULL COMMENT '业务编号',
  `biz_code` varchar(255) DEFAULT NULL COMMENT '业务编码',
  `biz_name` varchar(255) DEFAULT NULL COMMENT '业务名称',
  `status` int DEFAULT NULL COMMENT '状态',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesWmBarcodeDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/wm/barcode/MesWmBarcodeConfigDO.java
CREATE TABLE IF NOT EXISTS `mes_wm_barcode_config` (
  `id` bigint NOT NULL COMMENT 'MES 条码配置 DO',
  `format` int DEFAULT NULL COMMENT '条码格式',
  `biz_type` int DEFAULT NULL COMMENT '业务类型',
  `content_format` text DEFAULT NULL COMMENT '内容格式模板（支持 {BUSINESSCODE} 占位符）',
  `content_example` text DEFAULT NULL COMMENT '内容样例',
  `auto_generate_flag` bit(1) DEFAULT NULL COMMENT '是否自动生成',
  `default_template` text DEFAULT NULL COMMENT '默认打印模板',
  `status` int DEFAULT NULL COMMENT '状态',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesWmBarcodeConfigDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/wm/batch/MesWmBatchDO.java
CREATE TABLE IF NOT EXISTS `mes_wm_batch` (
  `id` bigint NOT NULL COMMENT '批次管理 DO',
  `code` varchar(255) DEFAULT NULL COMMENT '批次编码',
  `item_id` bigint DEFAULT NULL COMMENT '物料ID',
  `produce_date` datetime DEFAULT NULL COMMENT '生产日期',
  `expire_date` datetime DEFAULT NULL COMMENT '有效期',
  `receipt_date` datetime DEFAULT NULL COMMENT '入库日期',
  `vendor_id` bigint DEFAULT NULL COMMENT '供应商ID',
  `client_id` bigint DEFAULT NULL COMMENT '客户ID',
  `sales_order_code` varchar(255) DEFAULT NULL COMMENT '销售订单编号',
  `purchase_order_code` varchar(255) DEFAULT NULL COMMENT '采购订单编号',
  `work_order_id` bigint DEFAULT NULL COMMENT '生产工单ID',
  `task_id` bigint DEFAULT NULL COMMENT '生产任务ID',
  `workstation_id` bigint DEFAULT NULL COMMENT '工作站ID',
  `tool_id` bigint DEFAULT NULL COMMENT '工具ID',
  `mold_id` bigint DEFAULT NULL COMMENT '模具 ID',
  `lot_number` varchar(255) DEFAULT NULL COMMENT '生产批号',
  `quality_status` int DEFAULT NULL COMMENT '质量状态',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesWmBatchDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/wm/itemconsume/MesWmItemConsumeDO.java
CREATE TABLE IF NOT EXISTS `mes_wm_item_consume` (
  `id` bigint NOT NULL COMMENT 'MES 物料消耗记录 DO',
  `work_order_id` bigint DEFAULT NULL COMMENT '生产工单编号',
  `task_id` bigint DEFAULT NULL COMMENT '生产任务编号',
  `workstation_id` bigint DEFAULT NULL COMMENT '工作站编号',
  `process_id` bigint DEFAULT NULL COMMENT '工序编号',
  `feedback_id` bigint DEFAULT NULL COMMENT '报工记录编号',
  `consume_date` datetime DEFAULT NULL COMMENT '消耗日期',
  `status` int DEFAULT NULL COMMENT '状态',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesWmItemConsumeDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/wm/itemconsume/MesWmItemConsumeDetailDO.java
CREATE TABLE IF NOT EXISTS `mes_wm_item_consume_detail` (
  `id` bigint NOT NULL COMMENT 'MES 物料消耗记录明细 DO 记录 line 级别的消耗按线边库 FIFO 分配到具体批次的明细。 一条 line 可能拆分为多条 detail（当一个批次库存不够，需要从下一个批次继续分配时）。',
  `consume_id` bigint DEFAULT NULL COMMENT '消耗记录编号',
  `line_id` bigint DEFAULT NULL COMMENT '消耗记录行编号',
  `material_stock_id` bigint DEFAULT NULL COMMENT '库存台账编号 当线边库中无可用库存时为 null',
  `item_id` bigint DEFAULT NULL COMMENT '物料编号',
  `quantity` decimal(24, 6) DEFAULT NULL COMMENT '消耗数量',
  `batch_id` bigint DEFAULT NULL COMMENT '批次编号',
  `batch_code` varchar(255) DEFAULT NULL COMMENT '批次号',
  `warehouse_id` bigint DEFAULT NULL COMMENT '仓库编号',
  `location_id` bigint DEFAULT NULL COMMENT '库区编号',
  `area_id` bigint DEFAULT NULL COMMENT '库位编号',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesWmItemConsumeDetailDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/wm/itemconsume/MesWmItemConsumeLineDO.java
CREATE TABLE IF NOT EXISTS `mes_wm_item_consume_line` (
  `id` bigint NOT NULL COMMENT 'MES 物料消耗记录行 DO',
  `consume_id` bigint DEFAULT NULL COMMENT '消耗记录编号',
  `item_id` bigint DEFAULT NULL COMMENT '物料编号',
  `quantity` decimal(24, 6) DEFAULT NULL COMMENT '消耗数量',
  `batch_id` bigint DEFAULT NULL COMMENT '批次编号',
  `batch_code` varchar(255) DEFAULT NULL COMMENT '批次号',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesWmItemConsumeLineDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/wm/itemreceipt/MesWmItemReceiptDO.java
CREATE TABLE IF NOT EXISTS `mes_wm_item_receipt` (
  `id` bigint NOT NULL COMMENT 'MES 采购入库单 DO',
  `code` varchar(255) DEFAULT NULL COMMENT '入库单编码',
  `name` varchar(255) DEFAULT NULL COMMENT '入库单名称',
  `iqc_id` bigint DEFAULT NULL COMMENT '来料检验单编号',
  `notice_id` bigint DEFAULT NULL COMMENT '到货通知单编号',
  `purchase_order_code` varchar(255) DEFAULT NULL COMMENT '采购订单号',
  `vendor_id` bigint DEFAULT NULL COMMENT '供应商编号',
  `receipt_date` datetime DEFAULT NULL COMMENT '入库日期',
  `status` int DEFAULT NULL COMMENT '状态',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesWmItemReceiptDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/wm/itemreceipt/MesWmItemReceiptDetailDO.java
CREATE TABLE IF NOT EXISTS `mes_wm_item_receipt_detail` (
  `id` bigint NOT NULL COMMENT 'MES 采购入库明细 DO',
  `line_id` bigint DEFAULT NULL COMMENT '入库单行编号',
  `receipt_id` bigint DEFAULT NULL COMMENT '入库单编号',
  `item_id` bigint DEFAULT NULL COMMENT '物料编号',
  `quantity` decimal(24, 6) DEFAULT NULL COMMENT '上架数量',
  `batch_id` bigint DEFAULT NULL COMMENT '批次编号 TODO DONE @芋艿：保留。待 mes_wm_batch 模块迁移后补充 @link 关联',
  `warehouse_id` bigint DEFAULT NULL COMMENT '仓库编号',
  `location_id` bigint DEFAULT NULL COMMENT '库区编号',
  `area_id` bigint DEFAULT NULL COMMENT '库位编号',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesWmItemReceiptDetailDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/wm/itemreceipt/MesWmItemReceiptLineDO.java
CREATE TABLE IF NOT EXISTS `mes_wm_item_receipt_line` (
  `id` bigint NOT NULL COMMENT 'MES 采购入库单行 DO',
  `receipt_id` bigint DEFAULT NULL COMMENT '入库单编号',
  `arrival_notice_line_id` bigint DEFAULT NULL COMMENT '到货通知单行编号',
  `item_id` bigint DEFAULT NULL COMMENT '物料编号',
  `received_quantity` decimal(24, 6) DEFAULT NULL COMMENT '入库数量',
  `batch_id` bigint DEFAULT NULL COMMENT '批次编号',
  `batch_code` varchar(255) DEFAULT NULL COMMENT '批次编码',
  `production_date` datetime DEFAULT NULL COMMENT '生产日期',
  `expire_date` datetime DEFAULT NULL COMMENT '有效期',
  `lot_number` varchar(255) DEFAULT NULL COMMENT '生产批号',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesWmItemReceiptLineDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/wm/materialstock/MesWmMaterialStockDO.java
CREATE TABLE IF NOT EXISTS `mes_wm_material_stock` (
  `id` bigint NOT NULL COMMENT 'MES 库存台账（仓库现有量）DO',
  `item_type_id` bigint DEFAULT NULL COMMENT '物料分类编号',
  `item_id` bigint DEFAULT NULL COMMENT '物料编号',
  `batch_id` bigint DEFAULT NULL COMMENT '批次编号',
  `batch_code` varchar(255) DEFAULT NULL COMMENT '批次号',
  `warehouse_id` bigint DEFAULT NULL COMMENT '仓库编号',
  `location_id` bigint DEFAULT NULL COMMENT '库区编号',
  `area_id` bigint DEFAULT NULL COMMENT '库位编号',
  `vendor_id` bigint DEFAULT NULL COMMENT '供应商编号',
  `quantity` decimal(24, 6) DEFAULT NULL COMMENT '在库数量',
  `receipt_time` datetime DEFAULT NULL COMMENT '入库时间',
  `frozen` bit(1) DEFAULT NULL COMMENT '是否冻结',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesWmMaterialStockDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/wm/miscissue/MesWmMiscIssueDO.java
CREATE TABLE IF NOT EXISTS `mes_wm_misc_issue` (
  `id` bigint NOT NULL COMMENT 'MES 杂项出库单 DO',
  `code` varchar(255) DEFAULT NULL COMMENT '出库单编号',
  `name` varchar(255) DEFAULT NULL COMMENT '出库单名称',
  `type` int DEFAULT NULL COMMENT '杂项类型',
  `source_doc_type` varchar(255) DEFAULT NULL COMMENT '来源单据类型',
  `source_doc_id` bigint DEFAULT NULL COMMENT '来源单据 ID',
  `source_doc_code` varchar(255) DEFAULT NULL COMMENT '来源单据编号',
  `issue_date` datetime DEFAULT NULL COMMENT '出库日期',
  `status` int DEFAULT NULL COMMENT '状态',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesWmMiscIssueDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/wm/miscissue/MesWmMiscIssueDetailDO.java
CREATE TABLE IF NOT EXISTS `mes_wm_misc_issue_detail` (
  `id` bigint NOT NULL COMMENT 'MES 杂项出库明细 DO',
  `issue_id` bigint DEFAULT NULL COMMENT '出库单ID',
  `line_id` bigint DEFAULT NULL COMMENT '行ID',
  `material_stock_id` bigint DEFAULT NULL COMMENT '库存记录ID',
  `item_id` bigint DEFAULT NULL COMMENT '物料ID',
  `quantity` decimal(24, 6) DEFAULT NULL COMMENT '出库数量',
  `batch_id` bigint DEFAULT NULL COMMENT '批次ID',
  `batch_code` varchar(255) DEFAULT NULL COMMENT '批次号',
  `warehouse_id` bigint DEFAULT NULL COMMENT '仓库ID',
  `location_id` bigint DEFAULT NULL COMMENT '库区ID',
  `area_id` bigint DEFAULT NULL COMMENT '库位ID',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesWmMiscIssueDetailDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/wm/miscissue/MesWmMiscIssueLineDO.java
CREATE TABLE IF NOT EXISTS `mes_wm_misc_issue_line` (
  `id` bigint NOT NULL COMMENT 'MES 杂项出库单行 DO',
  `issue_id` bigint DEFAULT NULL COMMENT '出库单编号',
  `source_doc_line_id` bigint DEFAULT NULL COMMENT '来源单据行ID',
  `material_stock_id` bigint DEFAULT NULL COMMENT '库存记录ID',
  `item_id` bigint DEFAULT NULL COMMENT '物料编号',
  `quantity` decimal(24, 6) DEFAULT NULL COMMENT '出库数量',
  `batch_id` bigint DEFAULT NULL COMMENT '批次编号',
  `batch_code` varchar(255) DEFAULT NULL COMMENT '批次号',
  `warehouse_id` bigint DEFAULT NULL COMMENT '仓库编号',
  `location_id` bigint DEFAULT NULL COMMENT '库区编号',
  `area_id` bigint DEFAULT NULL COMMENT '库位编号',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesWmMiscIssueLineDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/wm/miscreceipt/MesWmMiscReceiptDO.java
CREATE TABLE IF NOT EXISTS `mes_wm_misc_receipt` (
  `id` bigint NOT NULL COMMENT 'MES 杂项入库单 DO',
  `code` varchar(255) DEFAULT NULL COMMENT '入库单编码',
  `name` varchar(255) DEFAULT NULL COMMENT '入库单名称',
  `type` int DEFAULT NULL COMMENT '杂项类型',
  `source_doc_type` varchar(255) DEFAULT NULL COMMENT '来源单据类型',
  `source_doc_id` bigint DEFAULT NULL COMMENT '来源单据 ID',
  `source_doc_code` varchar(255) DEFAULT NULL COMMENT '来源单据编码',
  `receipt_date` datetime DEFAULT NULL COMMENT '入库日期',
  `status` int DEFAULT NULL COMMENT '状态',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesWmMiscReceiptDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/wm/miscreceipt/MesWmMiscReceiptDetailDO.java
CREATE TABLE IF NOT EXISTS `mes_wm_misc_receipt_detail` (
  `id` bigint NOT NULL COMMENT 'MES 杂项入库明细 DO',
  `receipt_id` bigint DEFAULT NULL COMMENT '入库单ID',
  `line_id` bigint DEFAULT NULL COMMENT '行ID',
  `item_id` bigint DEFAULT NULL COMMENT '物料ID',
  `quantity` decimal(24, 6) DEFAULT NULL COMMENT '入库数量',
  `batch_code` varchar(255) DEFAULT NULL COMMENT '批次号',
  `warehouse_id` bigint DEFAULT NULL COMMENT '仓库ID',
  `location_id` bigint DEFAULT NULL COMMENT '库区ID',
  `area_id` bigint DEFAULT NULL COMMENT '库位ID',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesWmMiscReceiptDetailDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/wm/miscreceipt/MesWmMiscReceiptLineDO.java
CREATE TABLE IF NOT EXISTS `mes_wm_misc_receipt_line` (
  `id` bigint NOT NULL COMMENT 'MES 杂项入库单行 DO',
  `receipt_id` bigint DEFAULT NULL COMMENT '入库单编号',
  `item_id` bigint DEFAULT NULL COMMENT '物料编号',
  `quantity` decimal(24, 6) DEFAULT NULL COMMENT '入库数量',
  `batch_code` varchar(255) DEFAULT NULL COMMENT '批次号',
  `warehouse_id` bigint DEFAULT NULL COMMENT '仓库编号',
  `location_id` bigint DEFAULT NULL COMMENT '库区编号',
  `area_id` bigint DEFAULT NULL COMMENT '库位编号',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesWmMiscReceiptLineDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/wm/outsourceissue/MesWmOutsourceIssueDO.java
CREATE TABLE IF NOT EXISTS `mes_wm_outsource_issue` (
  `id` bigint NOT NULL COMMENT 'MES 外协发料单 DO',
  `code` varchar(255) DEFAULT NULL COMMENT '发料单编号',
  `name` varchar(255) DEFAULT NULL COMMENT '发料单名称',
  `vendor_id` bigint DEFAULT NULL COMMENT '供应商ID',
  `work_order_id` bigint DEFAULT NULL COMMENT '生产工单ID',
  `issue_date` datetime DEFAULT NULL COMMENT '发料日期',
  `status` int DEFAULT NULL COMMENT '单据状态',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesWmOutsourceIssueDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/wm/outsourceissue/MesWmOutsourceIssueDetailDO.java
CREATE TABLE IF NOT EXISTS `mes_wm_outsource_issue_detail` (
  `id` bigint NOT NULL COMMENT 'MES 外协发料单明细 DO',
  `line_id` bigint DEFAULT NULL COMMENT '行ID',
  `issue_id` bigint DEFAULT NULL COMMENT '发料单ID',
  `material_stock_id` bigint DEFAULT NULL COMMENT '库存ID',
  `item_id` bigint DEFAULT NULL COMMENT '物料ID',
  `quantity` decimal(24, 6) DEFAULT NULL COMMENT '数量',
  `batch_id` bigint DEFAULT NULL COMMENT '批次ID',
  `warehouse_id` bigint DEFAULT NULL COMMENT '仓库ID',
  `location_id` bigint DEFAULT NULL COMMENT '库位ID',
  `area_id` bigint DEFAULT NULL COMMENT '库区ID',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesWmOutsourceIssueDetailDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/wm/outsourceissue/MesWmOutsourceIssueLineDO.java
CREATE TABLE IF NOT EXISTS `mes_wm_outsource_issue_line` (
  `id` bigint NOT NULL COMMENT 'MES 外协发料单行 DO',
  `issue_id` bigint DEFAULT NULL COMMENT '发料单ID',
  `material_stock_id` bigint DEFAULT NULL COMMENT '库存ID',
  `item_id` bigint DEFAULT NULL COMMENT '物料ID',
  `quantity` decimal(24, 6) DEFAULT NULL COMMENT '发料数量',
  `batch_id` bigint DEFAULT NULL COMMENT '批次ID',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesWmOutsourceIssueLineDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/wm/outsourcereceipt/MesWmOutsourceReceiptDO.java
CREATE TABLE IF NOT EXISTS `mes_wm_outsource_receipt` (
  `id` bigint NOT NULL COMMENT 'MES 外协入库单 DO',
  `code` varchar(255) DEFAULT NULL COMMENT '入库单编码',
  `name` varchar(255) DEFAULT NULL COMMENT '入库单名称',
  `work_order_id` bigint DEFAULT NULL COMMENT '外协工单编号',
  `vendor_id` bigint DEFAULT NULL COMMENT '供应商编号',
  `receipt_date` datetime DEFAULT NULL COMMENT '入库日期',
  `status` int DEFAULT NULL COMMENT '状态',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesWmOutsourceReceiptDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/wm/outsourcereceipt/MesWmOutsourceReceiptDetailDO.java
CREATE TABLE IF NOT EXISTS `mes_wm_outsource_receipt_detail` (
  `id` bigint NOT NULL COMMENT 'MES 外协入库明细 DO',
  `line_id` bigint DEFAULT NULL COMMENT '入库单行编号',
  `receipt_id` bigint DEFAULT NULL COMMENT '入库单编号',
  `item_id` bigint DEFAULT NULL COMMENT '物料编号',
  `quantity` decimal(24, 6) DEFAULT NULL COMMENT '上架数量',
  `batch_id` bigint DEFAULT NULL COMMENT '批次编号 DONE @芋艿：保留。待 mes_wm_batch 模块迁移后补充 @link 关联（AI 未修复原因：标注为后续处理，需人工介入）',
  `warehouse_id` bigint DEFAULT NULL COMMENT '仓库编号',
  `location_id` bigint DEFAULT NULL COMMENT '库区编号',
  `area_id` bigint DEFAULT NULL COMMENT '库位编号',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesWmOutsourceReceiptDetailDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/wm/outsourcereceipt/MesWmOutsourceReceiptLineDO.java
CREATE TABLE IF NOT EXISTS `mes_wm_outsource_receipt_line` (
  `id` bigint NOT NULL COMMENT 'MES 外协入库单行 DO',
  `receipt_id` bigint DEFAULT NULL COMMENT '入库单编号',
  `item_id` bigint DEFAULT NULL COMMENT '物料编号',
  `quantity` decimal(24, 6) DEFAULT NULL COMMENT '入库数量',
  `batch_id` bigint DEFAULT NULL COMMENT '批次编号',
  `batch_code` varchar(255) DEFAULT NULL COMMENT '批次号',
  `production_date` datetime DEFAULT NULL COMMENT '生产日期',
  `expire_date` datetime DEFAULT NULL COMMENT '有效期',
  `lot_number` varchar(255) DEFAULT NULL COMMENT '生产批号',
  `remark` text DEFAULT NULL COMMENT '备注',
  `iqc_id` bigint DEFAULT NULL COMMENT '来料检验单编号',
  `iqc_check_flag` bit(1) DEFAULT NULL COMMENT '是否需要质检',
  `quality_status` int DEFAULT NULL COMMENT '质量状态',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesWmOutsourceReceiptLineDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/wm/packages/MesWmPackageDO.java
CREATE TABLE IF NOT EXISTS `mes_wm_package` (
  `code` bigint NOT NULL COMMENT 'MES 装箱单 DO',
  `parent_id` bigint DEFAULT NULL COMMENT '父箱 ID',
  `package_date` datetime DEFAULT NULL COMMENT '装箱日期',
  `sales_order_code` varchar(255) DEFAULT NULL COMMENT '销售订单编号',
  `invoice_code` varchar(255) DEFAULT NULL COMMENT '发票编号',
  `client_id` bigint DEFAULT NULL COMMENT '客户 ID',
  `length` decimal(24, 6) DEFAULT NULL COMMENT '箱长度',
  `width` decimal(24, 6) DEFAULT NULL COMMENT '箱宽度',
  `height` decimal(24, 6) DEFAULT NULL COMMENT '箱高度',
  `size_unit_id` bigint DEFAULT NULL COMMENT '尺寸单位 ID',
  `net_weight` decimal(24, 6) DEFAULT NULL COMMENT '净重',
  `gross_weight` decimal(24, 6) DEFAULT NULL COMMENT '毛重',
  `weight_unit_id` bigint DEFAULT NULL COMMENT '重量单位 ID',
  `inspector_user_id` bigint DEFAULT NULL COMMENT '检查员用户 ID 关联 AdminUserDO 的 id',
  `status` int DEFAULT NULL COMMENT '状态',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesWmPackageDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/wm/packages/MesWmPackageLineDO.java
CREATE TABLE IF NOT EXISTS `mes_wm_package_line` (
  `package_id` bigint NOT NULL COMMENT 'MES 装箱明细 DO',
  `material_stock_id` bigint DEFAULT NULL COMMENT '库存记录 ID',
  `item_id` bigint DEFAULT NULL COMMENT '产品物料 ID',
  `quantity` decimal(24, 6) DEFAULT NULL COMMENT '装箱数量',
  `work_order_id` bigint DEFAULT NULL COMMENT '生产工单 ID',
  `expire_date` datetime DEFAULT NULL COMMENT '有效期',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`package_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesWmPackageLineDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/wm/productissue/MesWmProductIssueDO.java
CREATE TABLE IF NOT EXISTS `mes_wm_product_issue` (
  `id` bigint NOT NULL COMMENT 'MES 领料出库单 DO',
  `code` varchar(255) DEFAULT NULL COMMENT '领料单编号',
  `name` varchar(255) DEFAULT NULL COMMENT '领料单名称',
  `workstation_id` bigint DEFAULT NULL COMMENT '工作站 ID',
  `work_order_id` bigint DEFAULT NULL COMMENT '生产工单 ID',
  `task_id` bigint DEFAULT NULL COMMENT '生产任务 ID',
  `issue_date` datetime DEFAULT NULL COMMENT '领料日期',
  `required_time` datetime DEFAULT NULL COMMENT '需求时间',
  `status` int DEFAULT NULL COMMENT '状态',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesWmProductIssueDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/wm/productissue/MesWmProductIssueDetailDO.java
CREATE TABLE IF NOT EXISTS `mes_wm_product_issue_detail` (
  `id` bigint NOT NULL COMMENT 'MES 领料出库明细 DO',
  `issue_id` bigint DEFAULT NULL COMMENT '领料单ID',
  `line_id` bigint DEFAULT NULL COMMENT '行ID',
  `material_stock_id` bigint DEFAULT NULL COMMENT '库存记录ID',
  `item_id` bigint DEFAULT NULL COMMENT '物料ID',
  `quantity` decimal(24, 6) DEFAULT NULL COMMENT '领料数量',
  `batch_id` bigint DEFAULT NULL COMMENT '批次ID',
  `batch_code` varchar(255) DEFAULT NULL COMMENT '批次号',
  `warehouse_id` bigint DEFAULT NULL COMMENT '仓库ID',
  `location_id` bigint DEFAULT NULL COMMENT '库区ID',
  `area_id` bigint DEFAULT NULL COMMENT '库位ID',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesWmProductIssueDetailDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/wm/productissue/MesWmProductIssueLineDO.java
CREATE TABLE IF NOT EXISTS `mes_wm_product_issue_line` (
  `id` bigint NOT NULL COMMENT 'MES 领料出库单行 DO',
  `issue_id` bigint DEFAULT NULL COMMENT '领料单 ID',
  `item_id` bigint DEFAULT NULL COMMENT '物料 ID',
  `quantity` decimal(24, 6) DEFAULT NULL COMMENT '领料数量',
  `batch_id` bigint DEFAULT NULL COMMENT '批次 ID',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesWmProductIssueLineDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/wm/productproduce/MesWmProductProduceDO.java
CREATE TABLE IF NOT EXISTS `mes_wm_product_produce` (
  `id` bigint NOT NULL COMMENT 'MES 生产入库单 DO',
  `work_order_id` bigint DEFAULT NULL COMMENT '生产工单 ID',
  `feedback_id` bigint DEFAULT NULL COMMENT '报工记录 ID',
  `task_id` bigint DEFAULT NULL COMMENT '生产任务 ID',
  `workstation_id` bigint DEFAULT NULL COMMENT '工作站 ID',
  `process_id` bigint DEFAULT NULL COMMENT '工序 ID',
  `produce_date` datetime DEFAULT NULL COMMENT '生产日期',
  `status` int DEFAULT NULL COMMENT '状态',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesWmProductProduceDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/wm/productproduce/MesWmProductProduceDetailDO.java
CREATE TABLE IF NOT EXISTS `mes_wm_product_produce_detail` (
  `id` bigint NOT NULL COMMENT 'MES 生产入库明细 DO',
  `produce_id` bigint DEFAULT NULL COMMENT '入库单 ID',
  `line_id` bigint DEFAULT NULL COMMENT '行 ID',
  `item_id` bigint DEFAULT NULL COMMENT '物料 ID',
  `quantity` decimal(24, 6) DEFAULT NULL COMMENT '入库数量',
  `batch_id` bigint DEFAULT NULL COMMENT '批次 ID',
  `batch_code` varchar(255) DEFAULT NULL COMMENT '批次号',
  `warehouse_id` bigint DEFAULT NULL COMMENT '仓库 ID',
  `location_id` bigint DEFAULT NULL COMMENT '库区 ID',
  `area_id` bigint DEFAULT NULL COMMENT '库位 ID',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesWmProductProduceDetailDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/wm/productproduce/MesWmProductProduceLineDO.java
CREATE TABLE IF NOT EXISTS `mes_wm_product_produce_line` (
  `id` bigint NOT NULL COMMENT 'MES 生产入库单行 DO',
  `produce_id` bigint DEFAULT NULL COMMENT '入库单 ID',
  `feedback_id` bigint DEFAULT NULL COMMENT '报工记录 ID',
  `item_id` bigint DEFAULT NULL COMMENT '物料 ID',
  `quantity` decimal(24, 6) DEFAULT NULL COMMENT '入库数量',
  `batch_id` bigint DEFAULT NULL COMMENT '批次 ID',
  `batch_code` varchar(255) DEFAULT NULL COMMENT '批次号',
  `expire_date` datetime DEFAULT NULL COMMENT '过期日期',
  `lot_number` varchar(255) DEFAULT NULL COMMENT '生产批号',
  `quality_status` int DEFAULT NULL COMMENT '质量状态',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesWmProductProduceLineDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/wm/productreceipt/MesWmProductReceiptDO.java
CREATE TABLE IF NOT EXISTS `mes_wm_product_receipt` (
  `id` bigint NOT NULL COMMENT 'MES 产品收货（入库）单 DO',
  `code` varchar(255) DEFAULT NULL COMMENT '收货单编码',
  `name` varchar(255) DEFAULT NULL COMMENT '收货单名称',
  `work_order_id` bigint DEFAULT NULL COMMENT '生产工单编号',
  `item_id` bigint DEFAULT NULL COMMENT '产品物料编号',
  `receipt_date` datetime DEFAULT NULL COMMENT '收货日期',
  `status` int DEFAULT NULL COMMENT '状态',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesWmProductReceiptDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/wm/productreceipt/MesWmProductReceiptDetailDO.java
CREATE TABLE IF NOT EXISTS `mes_wm_product_receipt_detail` (
  `id` bigint NOT NULL COMMENT 'MES 产品收货（入库）单明细 DO',
  `line_id` bigint DEFAULT NULL COMMENT '收货单行编号',
  `receipt_id` bigint DEFAULT NULL COMMENT '收货单编号',
  `item_id` bigint DEFAULT NULL COMMENT '物料编号',
  `quantity` decimal(24, 6) DEFAULT NULL COMMENT '上架数量',
  `batch_id` bigint DEFAULT NULL COMMENT '批次编号 TODO DONE @芋艿：保留。待 mes_wm_batch 模块迁移后补充 @link 关联',
  `warehouse_id` bigint DEFAULT NULL COMMENT '仓库编号',
  `location_id` bigint DEFAULT NULL COMMENT '库区编号',
  `area_id` bigint DEFAULT NULL COMMENT '库位编号',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesWmProductReceiptDetailDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/wm/productreceipt/MesWmProductReceiptLineDO.java
CREATE TABLE IF NOT EXISTS `mes_wm_product_receipt_line` (
  `id` bigint NOT NULL COMMENT 'MES 产品收货（入库）单行 DO',
  `receipt_id` bigint DEFAULT NULL COMMENT '收货单编号',
  `item_id` bigint DEFAULT NULL COMMENT '物料编号',
  `material_stock_id` bigint DEFAULT NULL COMMENT '库存物资记录编号',
  `quantity` decimal(24, 6) DEFAULT NULL COMMENT '收货数量',
  `batch_id` bigint DEFAULT NULL COMMENT '批次编号',
  `batch_code` varchar(255) DEFAULT NULL COMMENT '批次号',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesWmProductReceiptLineDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/wm/productsales/MesWmProductSalesDO.java
CREATE TABLE IF NOT EXISTS `mes_wm_product_sales` (
  `id` bigint NOT NULL COMMENT 'MES 销售出库单 DO',
  `code` varchar(255) DEFAULT NULL COMMENT '出库单号',
  `name` varchar(255) DEFAULT NULL COMMENT '出库单名称',
  `client_id` bigint DEFAULT NULL COMMENT '客户ID',
  `sales_order_code` varchar(255) DEFAULT NULL COMMENT '销售订单号',
  `notice_id` bigint DEFAULT NULL COMMENT '发货通知单 ID',
  `sales_date` datetime DEFAULT NULL COMMENT '出库日期',
  `contact_name` varchar(255) DEFAULT NULL COMMENT '联系人',
  `contact_telephone` varchar(255) DEFAULT NULL COMMENT '联系电话',
  `contact_address` text DEFAULT NULL COMMENT '收货地址',
  `carrier` varchar(255) DEFAULT NULL COMMENT '承运商',
  `shipping_number` varchar(255) DEFAULT NULL COMMENT '运输单号',
  `status` int DEFAULT NULL COMMENT '状态',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesWmProductSalesDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/wm/productsales/MesWmProductSalesDetailDO.java
CREATE TABLE IF NOT EXISTS `mes_wm_product_sales_detail` (
  `id` bigint NOT NULL COMMENT 'MES 销售出库明细 DO',
  `line_id` bigint DEFAULT NULL COMMENT '出库单行ID',
  `sales_id` bigint DEFAULT NULL COMMENT '出库单ID',
  `item_id` bigint DEFAULT NULL COMMENT '物料ID',
  `quantity` decimal(24, 6) DEFAULT NULL COMMENT '拣货数量',
  `material_stock_id` bigint DEFAULT NULL COMMENT '库存记录ID',
  `batch_id` bigint DEFAULT NULL COMMENT '批次 ID',
  `batch_code` varchar(255) DEFAULT NULL COMMENT '批次号',
  `warehouse_id` bigint DEFAULT NULL COMMENT '仓库ID',
  `location_id` bigint DEFAULT NULL COMMENT '库区ID',
  `area_id` bigint DEFAULT NULL COMMENT '库位ID',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesWmProductSalesDetailDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/wm/productsales/MesWmProductSalesLineDO.java
CREATE TABLE IF NOT EXISTS `mes_wm_product_sales_line` (
  `id` bigint NOT NULL COMMENT 'MES 销售出库单行 DO',
  `sales_id` bigint DEFAULT NULL COMMENT '出库单ID',
  `notice_line_id` bigint DEFAULT NULL COMMENT '发货通知单行ID',
  `item_id` bigint DEFAULT NULL COMMENT '物料ID',
  `quantity` decimal(24, 6) DEFAULT NULL COMMENT '出库数量',
  `batch_id` bigint DEFAULT NULL COMMENT '批次 ID',
  `batch_code` varchar(255) DEFAULT NULL COMMENT '批次号',
  `material_stock_id` bigint DEFAULT NULL COMMENT '库存记录ID',
  `oqc_check_flag` bit(1) DEFAULT NULL COMMENT '是否出厂检验',
  `oqc_id` bigint DEFAULT NULL COMMENT '出厂检验单 ID',
  `quality_status` int DEFAULT NULL COMMENT '质量状态',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesWmProductSalesLineDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/wm/returnissue/MesWmReturnIssueDO.java
CREATE TABLE IF NOT EXISTS `mes_wm_return_issue` (
  `id` bigint NOT NULL COMMENT 'MES 生产退料单 DO',
  `code` varchar(255) DEFAULT NULL COMMENT '退料单编号',
  `name` varchar(255) DEFAULT NULL COMMENT '退料单名称',
  `work_order_id` bigint DEFAULT NULL COMMENT '生产工单 ID',
  `workstation_id` bigint DEFAULT NULL COMMENT '工作站 ID',
  `type` int DEFAULT NULL COMMENT '退料类型',
  `return_date` datetime DEFAULT NULL COMMENT '退料日期',
  `status` int DEFAULT NULL COMMENT '状态',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesWmReturnIssueDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/wm/returnissue/MesWmReturnIssueDetailDO.java
CREATE TABLE IF NOT EXISTS `mes_wm_return_issue_detail` (
  `id` bigint NOT NULL COMMENT 'MES 生产退料明细 DO',
  `issue_id` bigint DEFAULT NULL COMMENT '退料单 ID',
  `line_id` bigint DEFAULT NULL COMMENT '行 ID',
  `material_stock_id` bigint DEFAULT NULL COMMENT '库存记录 ID',
  `item_id` bigint DEFAULT NULL COMMENT '物料 ID',
  `quantity` decimal(24, 6) DEFAULT NULL COMMENT '退料数量',
  `batch_id` bigint DEFAULT NULL COMMENT '批次 ID',
  `batch_code` varchar(255) DEFAULT NULL COMMENT '批次号',
  `warehouse_id` bigint DEFAULT NULL COMMENT '仓库 ID',
  `location_id` bigint DEFAULT NULL COMMENT '库区 ID',
  `area_id` bigint DEFAULT NULL COMMENT '库位 ID',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesWmReturnIssueDetailDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/wm/returnissue/MesWmReturnIssueLineDO.java
CREATE TABLE IF NOT EXISTS `mes_wm_return_issue_line` (
  `id` bigint NOT NULL COMMENT 'MES 生产退料单行 DO',
  `issue_id` bigint DEFAULT NULL COMMENT '退料单 ID',
  `material_stock_id` bigint DEFAULT NULL COMMENT '库存记录 ID',
  `item_id` bigint DEFAULT NULL COMMENT '物料 ID',
  `quantity` decimal(24, 6) DEFAULT NULL COMMENT '退料数量',
  `batch_id` bigint DEFAULT NULL COMMENT '批次 ID',
  `batch_code` varchar(255) DEFAULT NULL COMMENT '批次编码',
  `rqc_id` bigint DEFAULT NULL COMMENT '退货检验单 ID',
  `rqc_check_flag` bit(1) DEFAULT NULL COMMENT '是否需要质检',
  `quality_status` int DEFAULT NULL COMMENT '质量状态',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesWmReturnIssueLineDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/wm/returnsales/MesWmReturnSalesDO.java
CREATE TABLE IF NOT EXISTS `mes_wm_return_sales` (
  `id` bigint NOT NULL COMMENT 'MES 销售退货单 DO',
  `code` varchar(255) DEFAULT NULL COMMENT '退货单编号',
  `name` varchar(255) DEFAULT NULL COMMENT '退货单名称',
  `sales_order_code` varchar(255) DEFAULT NULL COMMENT '销售订单编号',
  `client_id` bigint DEFAULT NULL COMMENT '客户 ID',
  `return_date` datetime DEFAULT NULL COMMENT '退货日期',
  `return_reason` text DEFAULT NULL COMMENT '退货原因',
  `status` int DEFAULT NULL COMMENT '状态',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesWmReturnSalesDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/wm/returnsales/MesWmReturnSalesDetailDO.java
CREATE TABLE IF NOT EXISTS `mes_wm_return_sales_detail` (
  `id` bigint NOT NULL COMMENT 'MES 销售退货明细 DO',
  `return_id` bigint DEFAULT NULL COMMENT '退货单 ID',
  `line_id` bigint DEFAULT NULL COMMENT '行 ID',
  `item_id` bigint DEFAULT NULL COMMENT '物料 ID',
  `quantity` decimal(24, 6) DEFAULT NULL COMMENT '数量',
  `batch_id` bigint DEFAULT NULL COMMENT '批次 ID',
  `batch_code` varchar(255) DEFAULT NULL COMMENT '批次号',
  `warehouse_id` bigint DEFAULT NULL COMMENT '仓库 ID',
  `location_id` bigint DEFAULT NULL COMMENT '库区 ID',
  `area_id` bigint DEFAULT NULL COMMENT '库位 ID',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesWmReturnSalesDetailDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/wm/returnsales/MesWmReturnSalesLineDO.java
CREATE TABLE IF NOT EXISTS `mes_wm_return_sales_line` (
  `id` bigint NOT NULL COMMENT 'MES 销售退货单行 DO',
  `return_id` bigint DEFAULT NULL COMMENT '退货单 ID',
  `item_id` bigint DEFAULT NULL COMMENT '物料 ID',
  `quantity` decimal(24, 6) DEFAULT NULL COMMENT '退货数量',
  `batch_id` bigint DEFAULT NULL COMMENT '批次 ID',
  `batch_code` varchar(255) DEFAULT NULL COMMENT '批次号',
  `rqc_id` bigint DEFAULT NULL COMMENT '退货检验单 ID',
  `rqc_check_flag` bit(1) DEFAULT NULL COMMENT '是否需要质检',
  `quality_status` int DEFAULT NULL COMMENT '质量状态',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesWmReturnSalesLineDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/wm/returnvendor/MesWmReturnVendorDO.java
CREATE TABLE IF NOT EXISTS `mes_wm_return_vendor` (
  `id` bigint NOT NULL COMMENT 'MES 供应商退货单 DO',
  `code` varchar(255) DEFAULT NULL COMMENT '退货单编号',
  `name` varchar(255) DEFAULT NULL COMMENT '退货单名称',
  `purchase_order_code` varchar(255) DEFAULT NULL COMMENT '采购订单编号',
  `vendor_id` bigint DEFAULT NULL COMMENT '供应商 ID',
  `return_date` datetime DEFAULT NULL COMMENT '退货日期',
  `return_reason` text DEFAULT NULL COMMENT '退货原因',
  `transport_code` varchar(255) DEFAULT NULL COMMENT '物流单号',
  `transport_telephone` varchar(255) DEFAULT NULL COMMENT '物流联系电话',
  `status` int DEFAULT NULL COMMENT '状态',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesWmReturnVendorDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/wm/returnvendor/MesWmReturnVendorDetailDO.java
CREATE TABLE IF NOT EXISTS `mes_wm_return_vendor_detail` (
  `id` bigint NOT NULL COMMENT 'MES 供应商退货明细 DO',
  `return_id` bigint DEFAULT NULL COMMENT '退货单 ID',
  `line_id` bigint DEFAULT NULL COMMENT '行 ID',
  `material_stock_id` bigint DEFAULT NULL COMMENT '库存记录 ID',
  `item_id` bigint DEFAULT NULL COMMENT '物料 ID',
  `quantity` decimal(24, 6) DEFAULT NULL COMMENT '退货数量',
  `batch_id` bigint DEFAULT NULL COMMENT '批次 ID',
  `batch_code` varchar(255) DEFAULT NULL COMMENT '批次号',
  `warehouse_id` bigint DEFAULT NULL COMMENT '仓库 ID',
  `location_id` bigint DEFAULT NULL COMMENT '库区 ID',
  `area_id` bigint DEFAULT NULL COMMENT '库位 ID',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesWmReturnVendorDetailDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/wm/returnvendor/MesWmReturnVendorLineDO.java
CREATE TABLE IF NOT EXISTS `mes_wm_return_vendor_line` (
  `id` bigint NOT NULL COMMENT 'MES 供应商退货单行 DO',
  `return_id` bigint DEFAULT NULL COMMENT '退货单 ID',
  `item_id` bigint DEFAULT NULL COMMENT '物料 ID',
  `quantity` decimal(24, 6) DEFAULT NULL COMMENT '退货数量',
  `batch_id` bigint DEFAULT NULL COMMENT '批次 ID',
  `batch_code` varchar(255) DEFAULT NULL COMMENT '批次号',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesWmReturnVendorLineDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/wm/salesnotice/MesWmSalesNoticeDO.java
CREATE TABLE IF NOT EXISTS `mes_wm_sales_notice` (
  `id` bigint NOT NULL COMMENT 'MES 发货通知单 DO',
  `code` varchar(255) DEFAULT NULL COMMENT '通知单编码',
  `name` varchar(255) DEFAULT NULL COMMENT '通知单名称',
  `sales_order_code` varchar(255) DEFAULT NULL COMMENT '销售订单编号',
  `client_id` bigint DEFAULT NULL COMMENT '客户编号',
  `sales_date` datetime DEFAULT NULL COMMENT '发货日期',
  `recipient_name` varchar(255) DEFAULT NULL COMMENT '收货人',
  `recipient_telephone` varchar(255) DEFAULT NULL COMMENT '联系方式',
  `recipient_address` text DEFAULT NULL COMMENT '收货地址',
  `status` int DEFAULT NULL COMMENT '状态',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesWmSalesNoticeDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/wm/salesnotice/MesWmSalesNoticeLineDO.java
CREATE TABLE IF NOT EXISTS `mes_wm_sales_notice_line` (
  `id` bigint NOT NULL COMMENT 'MES 发货通知单行 DO',
  `notice_id` bigint DEFAULT NULL COMMENT '发货通知单编号',
  `item_id` bigint DEFAULT NULL COMMENT '物料编号',
  `batch_id` bigint DEFAULT NULL COMMENT '批次编号',
  `batch_code` varchar(255) DEFAULT NULL COMMENT '批次号',
  `quantity` decimal(24, 6) DEFAULT NULL COMMENT '发货数量',
  `oqc_check_flag` bit(1) DEFAULT NULL COMMENT '是否检验',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesWmSalesNoticeLineDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/wm/sn/MesWmSnDO.java
CREATE TABLE IF NOT EXISTS `mes_wm_sn` (
  `id` bigint NOT NULL COMMENT 'MES SN 码 DO',
  `uuid` varchar(255) DEFAULT NULL COMMENT '批次 UUID（用于标记同一批次生成的 SN 码）',
  `code` varchar(255) DEFAULT NULL COMMENT 'SN 码（唯一）',
  `item_id` bigint DEFAULT NULL COMMENT '物料编号',
  `batch_code` varchar(255) DEFAULT NULL COMMENT '批次号',
  `work_order_id` bigint DEFAULT NULL COMMENT '生产工单编号',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesWmSnDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/wm/stocktaking/plan/MesWmStockTakingPlanDO.java
CREATE TABLE IF NOT EXISTS `mes_wm_stock_taking_plan` (
  `id` bigint NOT NULL COMMENT 'MES 盘点方案 DO',
  `code` varchar(255) DEFAULT NULL COMMENT '方案编码',
  `name` varchar(255) DEFAULT NULL COMMENT '方案名称',
  `type` int DEFAULT NULL COMMENT '盘点类型',
  `start_time` datetime DEFAULT NULL COMMENT '计划开始时间',
  `end_time` datetime DEFAULT NULL COMMENT '计划结束时间',
  `blind_flag` bit(1) DEFAULT NULL COMMENT '是否盲盘',
  `frozen` bit(1) DEFAULT NULL COMMENT '是否冻结库存',
  `status` int DEFAULT NULL COMMENT '状态',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesWmStockTakingPlanDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/wm/stocktaking/plan/MesWmStockTakingPlanParamDO.java
CREATE TABLE IF NOT EXISTS `mes_wm_stock_taking_plan_param` (
  `id` bigint NOT NULL COMMENT 'MES 盘点方案参数 DO',
  `plan_id` bigint DEFAULT NULL COMMENT '盘点方案编号',
  `type` int DEFAULT NULL COMMENT '参数值类型',
  `value_id` bigint DEFAULT NULL COMMENT '参数值编号，例如仓库、库区、库位、物料、批次的主键 ID',
  `value_code` varchar(255) DEFAULT NULL COMMENT '参数值编码，例如仓库编码、库区编码、库位编码、物料编码、批次编码',
  `value_name` varchar(255) DEFAULT NULL COMMENT '参数值名称，例如仓库名称、库区名称、库位名称、物料名称、批次名称',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesWmStockTakingPlanParamDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/wm/stocktaking/task/MesWmStockTakingTaskDO.java
CREATE TABLE IF NOT EXISTS `mes_wm_stock_taking_task` (
  `id` bigint NOT NULL COMMENT 'MES 盘点任务 DO',
  `code` varchar(255) DEFAULT NULL COMMENT '任务编码',
  `name` varchar(255) DEFAULT NULL COMMENT '任务名称',
  `taking_date` datetime DEFAULT NULL COMMENT '盘点日期',
  `type` int DEFAULT NULL COMMENT '盘点类型',
  `user_id` bigint DEFAULT NULL COMMENT '盘点人编号 关联 AdminUserDO 的 id 字段',
  `plan_id` bigint DEFAULT NULL COMMENT '盘点计划编号',
  `blind_flag` bit(1) DEFAULT NULL COMMENT '是否盲盘',
  `frozen` bit(1) DEFAULT NULL COMMENT '是否冻结库存',
  `start_time` datetime DEFAULT NULL COMMENT '开始时间',
  `end_time` datetime DEFAULT NULL COMMENT '结束时间',
  `status` int DEFAULT NULL COMMENT '任务状态',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesWmStockTakingTaskDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/wm/stocktaking/task/MesWmStockTakingTaskLineDO.java
CREATE TABLE IF NOT EXISTS `mes_wm_stock_taking_task_line` (
  `id` bigint NOT NULL COMMENT 'MES 盘点任务行 DO',
  `task_id` bigint DEFAULT NULL COMMENT '盘点任务编号',
  `material_stock_id` bigint DEFAULT NULL COMMENT '库存编号',
  `item_id` bigint DEFAULT NULL COMMENT '物料编号',
  `batch_id` bigint DEFAULT NULL COMMENT '批次编号',
  `batch_code` varchar(255) DEFAULT NULL COMMENT '批次编码',
  `quantity` decimal(24, 6) DEFAULT NULL COMMENT '在库数量',
  `taking_quantity` decimal(24, 6) DEFAULT NULL COMMENT '盘点数量',
  `warehouse_id` bigint DEFAULT NULL COMMENT '仓库编号',
  `location_id` bigint DEFAULT NULL COMMENT '库位编号',
  `area_id` bigint DEFAULT NULL COMMENT '库区编号',
  `status` int DEFAULT NULL COMMENT '盘点状态',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesWmStockTakingTaskLineDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/wm/stocktaking/task/MesWmStockTakingTaskResultDO.java
CREATE TABLE IF NOT EXISTS `mes_wm_stock_taking_task_result` (
  `id` bigint NOT NULL COMMENT 'MES 盘点结果 DO',
  `task_id` bigint DEFAULT NULL COMMENT '盘点任务编号',
  `line_id` bigint DEFAULT NULL COMMENT '盘点任务行编号',
  `material_stock_id` bigint DEFAULT NULL COMMENT '库存编号',
  `item_id` bigint DEFAULT NULL COMMENT '物料编号',
  `batch_id` bigint DEFAULT NULL COMMENT '批次编号',
  `batch_code` varchar(255) DEFAULT NULL COMMENT '批次编码',
  `warehouse_id` bigint DEFAULT NULL COMMENT '仓库编号',
  `location_id` bigint DEFAULT NULL COMMENT '库位编号',
  `area_id` bigint DEFAULT NULL COMMENT '库区编号',
  `quantity` decimal(24, 6) DEFAULT NULL COMMENT '在库数量',
  `taking_quantity` decimal(24, 6) DEFAULT NULL COMMENT '盘点数量',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesWmStockTakingTaskResultDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/wm/transaction/MesWmTransactionDO.java
CREATE TABLE IF NOT EXISTS `mes_wm_transaction` (
  `id` bigint NOT NULL COMMENT 'MES 库存事务流水 DO 记录每一笔库存增减事件，系统自动生成，只读查询，不允许人工维护。',
  `type` int DEFAULT NULL COMMENT '事务类型',
  `biz_type` int DEFAULT NULL COMMENT '业务类型',
  `biz_id` bigint DEFAULT NULL COMMENT '来源业务主单 ID',
  `biz_code` varchar(255) DEFAULT NULL COMMENT '来源业务单号',
  `biz_line_id` bigint DEFAULT NULL COMMENT '来源业务行 ID',
  `material_stock_id` bigint DEFAULT NULL COMMENT '库存记录 ID',
  `related_transaction_id` bigint DEFAULT NULL COMMENT '关联的事务 ID',
  `item_id` bigint DEFAULT NULL COMMENT '物料 ID',
  `quantity` decimal(24, 6) DEFAULT NULL COMMENT '本次变动数量 正数=入库，负数=出库',
  `batch_id` bigint DEFAULT NULL COMMENT '批次 ID',
  `batch_code` varchar(255) DEFAULT NULL COMMENT '批次号',
  `warehouse_id` bigint DEFAULT NULL COMMENT '仓库 ID',
  `location_id` bigint DEFAULT NULL COMMENT '库区 ID',
  `area_id` bigint DEFAULT NULL COMMENT '库位 ID',
  `transaction_time` datetime DEFAULT NULL COMMENT '事务发生时间',
  `erp_time` datetime DEFAULT NULL COMMENT 'ERP 账期',
  `receipt_time` datetime DEFAULT NULL COMMENT '入库时间',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesWmTransactionDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/wm/transfer/MesWmTransferDO.java
CREATE TABLE IF NOT EXISTS `mes_wm_transfer` (
  `id` bigint NOT NULL COMMENT 'MES 转移单 DO',
  `code` varchar(255) DEFAULT NULL COMMENT '转移单编号',
  `name` varchar(255) DEFAULT NULL COMMENT '转移单名称',
  `type` int DEFAULT NULL COMMENT '转移单类型',
  `delivery_flag` bit(1) DEFAULT NULL COMMENT '是否配送',
  `recipient_name` varchar(255) DEFAULT NULL COMMENT '收货人',
  `recipient_telephone` varchar(255) DEFAULT NULL COMMENT '联系方式',
  `destination_address` text DEFAULT NULL COMMENT '目的地',
  `carrier` varchar(255) DEFAULT NULL COMMENT '承运商',
  `shipping_number` varchar(255) DEFAULT NULL COMMENT '运输单号',
  `confirm_flag` bit(1) DEFAULT NULL COMMENT '是否已确认',
  `transfer_date` datetime DEFAULT NULL COMMENT '转移日期',
  `status` int DEFAULT NULL COMMENT '状态',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesWmTransferDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/wm/transfer/MesWmTransferDetailDO.java
CREATE TABLE IF NOT EXISTS `mes_wm_transfer_detail` (
  `id` bigint NOT NULL COMMENT 'MES 调拨明细 DO',
  `line_id` bigint DEFAULT NULL COMMENT '转移单行编号',
  `transfer_id` bigint DEFAULT NULL COMMENT '转移单编号',
  `item_id` bigint DEFAULT NULL COMMENT '物料编号',
  `quantity` decimal(24, 6) DEFAULT NULL COMMENT '上架数量',
  `batch_id` bigint DEFAULT NULL COMMENT '批次编号',
  `to_warehouse_id` bigint DEFAULT NULL COMMENT '移入仓库编号',
  `to_location_id` bigint DEFAULT NULL COMMENT '移入库区编号',
  `to_area_id` bigint DEFAULT NULL COMMENT '移入库位编号',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesWmTransferDetailDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/wm/transfer/MesWmTransferLineDO.java
CREATE TABLE IF NOT EXISTS `mes_wm_transfer_line` (
  `id` bigint NOT NULL COMMENT 'MES 转移单行 DO',
  `transfer_id` bigint DEFAULT NULL COMMENT '转移单编号',
  `material_stock_id` bigint DEFAULT NULL COMMENT '库存记录编号',
  `item_id` bigint DEFAULT NULL COMMENT '物料编号',
  `quantity` decimal(24, 6) DEFAULT NULL COMMENT '转移数量',
  `batch_id` bigint DEFAULT NULL COMMENT '批次编号',
  `from_warehouse_id` bigint DEFAULT NULL COMMENT '移出仓库编号',
  `from_location_id` bigint DEFAULT NULL COMMENT '移出库区编号',
  `from_area_id` bigint DEFAULT NULL COMMENT '移出库位编号',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesWmTransferLineDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/wm/warehouse/MesWmWarehouseDO.java
CREATE TABLE IF NOT EXISTS `mes_wm_warehouse` (
  `id` bigint NOT NULL COMMENT 'MES 仓库 DO',
  `code` varchar(255) DEFAULT NULL COMMENT '仓库编码',
  `name` varchar(255) DEFAULT NULL COMMENT '仓库名称',
  `address` text DEFAULT NULL COMMENT '仓库地址',
  `area` decimal(24, 6) DEFAULT NULL COMMENT '面积',
  `charge_user_id` bigint DEFAULT NULL COMMENT '负责人用户编号 关联 system_users 表的 id 字段',
  `frozen` bit(1) DEFAULT NULL COMMENT '是否冻结',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesWmWarehouseDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/wm/warehouse/MesWmWarehouseAreaDO.java
CREATE TABLE IF NOT EXISTS `mes_wm_warehouse_area` (
  `id` bigint NOT NULL COMMENT 'MES 库位 DO',
  `code` varchar(255) DEFAULT NULL COMMENT '库位编码',
  `name` varchar(255) DEFAULT NULL COMMENT '库位名称',
  `location_id` bigint DEFAULT NULL COMMENT '库区编号',
  `area` decimal(24, 6) DEFAULT NULL COMMENT '面积',
  `max_load` decimal(24, 6) DEFAULT NULL COMMENT '最大载重',
  `position_x` int DEFAULT NULL COMMENT '位置 X',
  `position_y` int DEFAULT NULL COMMENT '位置 Y',
  `position_z` int DEFAULT NULL COMMENT '位置 Z',
  `status` int DEFAULT NULL COMMENT '状态',
  `frozen` bit(1) DEFAULT NULL COMMENT '是否冻结',
  `allow_item_mixing` bit(1) DEFAULT NULL COMMENT '是否允许物料混放',
  `allow_batch_mixing` bit(1) DEFAULT NULL COMMENT '是否允许批次混放',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesWmWarehouseAreaDO';

-- Source: yudao-module-mes/src/main/java/cn/iocoder/yudao/module/mes/dal/dataobject/wm/warehouse/MesWmWarehouseLocationDO.java
CREATE TABLE IF NOT EXISTS `mes_wm_warehouse_location` (
  `id` bigint NOT NULL COMMENT 'MES 库区 DO',
  `code` varchar(255) DEFAULT NULL COMMENT '库区编码',
  `name` varchar(255) DEFAULT NULL COMMENT '库区名称',
  `warehouse_id` bigint DEFAULT NULL COMMENT '仓库编号',
  `area` decimal(24, 6) DEFAULT NULL COMMENT '面积',
  `frozen` bit(1) DEFAULT NULL COMMENT '是否冻结',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from MesWmWarehouseLocationDO';

