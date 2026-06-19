-- Auto-generated from current source DO classes.
-- Module: crm
-- Generated at: 2026-06-19T13:16:05.143Z
-- Review before importing. This is inferred DDL, not official production SQL.
SET NAMES utf8mb4;
-- Source: yudao-module-crm/src/main/java/cn/iocoder/yudao/module/crm/dal/dataobject/business/CrmBusinessDO.java
CREATE TABLE IF NOT EXISTS `crm_business` (
  `id` bigint NOT NULL COMMENT 'CRM 商机 DO',
  `name` varchar(255) DEFAULT NULL COMMENT '商机名称',
  `customer_id` bigint DEFAULT NULL COMMENT '客户编号',
  `follow_up_status` bit(1) DEFAULT NULL COMMENT '跟进状态',
  `contact_last_time` datetime DEFAULT NULL COMMENT '最后跟进时间',
  `contact_next_time` datetime DEFAULT NULL COMMENT '下次联系时间',
  `owner_user_id` bigint DEFAULT NULL COMMENT '负责人的用户编号 关联 AdminUserDO 的 id 字段',
  `status_type_id` bigint DEFAULT NULL COMMENT '商机状态组编号',
  `status_id` bigint DEFAULT NULL COMMENT '商机状态编号',
  `end_status` int DEFAULT NULL COMMENT '结束状态',
  `end_remark` text DEFAULT NULL COMMENT '结束时的备注',
  `deal_time` datetime DEFAULT NULL COMMENT '预计成交日期',
  `total_product_price` decimal(24, 6) DEFAULT NULL COMMENT '产品总金额，单位：元',
  `discount_percent` decimal(24, 6) DEFAULT NULL COMMENT '整单折扣，百分比',
  `total_price` decimal(24, 6) DEFAULT NULL COMMENT '商机总金额，单位：元',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from CrmBusinessDO';

-- Source: yudao-module-crm/src/main/java/cn/iocoder/yudao/module/crm/dal/dataobject/business/CrmBusinessProductDO.java
CREATE TABLE IF NOT EXISTS `crm_business_product` (
  `id` bigint NOT NULL COMMENT 'CRM 商机产品关联表 DO CrmBusinessDO : CrmBusinessProductDO = 1 : N',
  `business_id` bigint DEFAULT NULL COMMENT '商机编号',
  `product_id` bigint DEFAULT NULL COMMENT '产品编号',
  `product_price` decimal(24, 6) DEFAULT NULL COMMENT '产品单价，单位：元',
  `business_price` decimal(24, 6) DEFAULT NULL COMMENT '商机价格, 单位：元',
  `count` decimal(24, 6) DEFAULT NULL COMMENT '数量',
  `total_price` decimal(24, 6) DEFAULT NULL COMMENT '总计价格，单位：元 totalPrice = businessPrice * count',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from CrmBusinessProductDO';

-- Source: yudao-module-crm/src/main/java/cn/iocoder/yudao/module/crm/dal/dataobject/business/CrmBusinessStatusDO.java
CREATE TABLE IF NOT EXISTS `crm_business_status` (
  `id` bigint NOT NULL COMMENT 'CRM 商机状态 DO 注意，它是个配置表',
  `type_id` bigint DEFAULT NULL COMMENT '状态类型编号',
  `name` varchar(255) DEFAULT NULL COMMENT '状态名',
  `percent` int DEFAULT NULL COMMENT '赢单率，百分比',
  `sort` int DEFAULT NULL COMMENT '排序',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from CrmBusinessStatusDO';

-- Source: yudao-module-crm/src/main/java/cn/iocoder/yudao/module/crm/dal/dataobject/business/CrmBusinessStatusTypeDO.java
CREATE TABLE IF NOT EXISTS `crm_business_status_type` (
  `id` bigint NOT NULL COMMENT 'CRM 商机状态组 DO 注意，它是个配置表',
  `name` varchar(255) DEFAULT NULL COMMENT '状态类型名',
  `dept_ids` json DEFAULT NULL COMMENT '使用的部门编号',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from CrmBusinessStatusTypeDO';

-- Source: yudao-module-crm/src/main/java/cn/iocoder/yudao/module/crm/dal/dataobject/clue/CrmClueDO.java
CREATE TABLE IF NOT EXISTS `crm_clue` (
  `id` bigint NOT NULL COMMENT 'CRM 线索 DO',
  `name` varchar(255) DEFAULT NULL COMMENT '线索名称',
  `follow_up_status` bit(1) DEFAULT NULL COMMENT '跟进状态',
  `contact_last_time` datetime DEFAULT NULL COMMENT '最后跟进时间',
  `contact_last_content` text DEFAULT NULL COMMENT '最后跟进内容',
  `contact_next_time` datetime DEFAULT NULL COMMENT '下次联系时间',
  `owner_user_id` bigint DEFAULT NULL COMMENT '负责人的用户编号 关联 AdminUserDO 的 id 字段',
  `transform_status` bit(1) DEFAULT NULL COMMENT '转化状态',
  `customer_id` bigint DEFAULT NULL COMMENT '客户编号',
  `mobile` varchar(255) DEFAULT NULL COMMENT '手机号',
  `telephone` varchar(255) DEFAULT NULL COMMENT '电话',
  `qq` varchar(255) DEFAULT NULL COMMENT 'QQ',
  `wechat` varchar(255) DEFAULT NULL COMMENT 'wechat',
  `email` varchar(255) DEFAULT NULL COMMENT 'email',
  `area_id` int DEFAULT NULL COMMENT '所在地',
  `detail_address` text DEFAULT NULL COMMENT '详细地址',
  `industry_id` int DEFAULT NULL COMMENT '所属行业',
  `level` int DEFAULT NULL COMMENT '客户等级',
  `source` int DEFAULT NULL COMMENT '客户来源',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from CrmClueDO';

-- Source: yudao-module-crm/src/main/java/cn/iocoder/yudao/module/crm/dal/dataobject/contact/CrmContactDO.java
CREATE TABLE IF NOT EXISTS `crm_contact` (
  `id` bigint NOT NULL COMMENT 'CRM 联系人 DO',
  `name` varchar(255) DEFAULT NULL COMMENT '联系人姓名',
  `customer_id` bigint DEFAULT NULL COMMENT '客户编号',
  `contact_last_time` datetime DEFAULT NULL COMMENT '最后跟进时间',
  `contact_last_content` text DEFAULT NULL COMMENT '最后跟进内容',
  `contact_next_time` datetime DEFAULT NULL COMMENT '下次联系时间',
  `owner_user_id` bigint DEFAULT NULL COMMENT '负责人用户编号 关联 AdminUserDO 的 id 字段',
  `mobile` varchar(255) DEFAULT NULL COMMENT '手机号',
  `telephone` varchar(255) DEFAULT NULL COMMENT '电话',
  `email` varchar(255) DEFAULT NULL COMMENT '电子邮箱',
  `qq` bigint DEFAULT NULL COMMENT 'QQ',
  `wechat` varchar(255) DEFAULT NULL COMMENT '微信',
  `area_id` int DEFAULT NULL COMMENT '所在地',
  `detail_address` text DEFAULT NULL COMMENT '详细地址',
  `sex` int DEFAULT NULL COMMENT '性别',
  `master` bit(1) DEFAULT NULL COMMENT '是否关键决策人',
  `post` varchar(255) DEFAULT NULL COMMENT '职位',
  `parent_id` bigint DEFAULT NULL COMMENT '直属上级',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from CrmContactDO';

-- Source: yudao-module-crm/src/main/java/cn/iocoder/yudao/module/crm/dal/dataobject/contact/CrmContactBusinessDO.java
CREATE TABLE IF NOT EXISTS `crm_contact_business` (
  `id` bigint NOT NULL COMMENT 'CRM 联系人与商机的关联 DO',
  `contact_id` bigint DEFAULT NULL COMMENT '联系人编号',
  `business_id` bigint DEFAULT NULL COMMENT '商机编号',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from CrmContactBusinessDO';

-- Source: yudao-module-crm/src/main/java/cn/iocoder/yudao/module/crm/dal/dataobject/contract/CrmContractDO.java
CREATE TABLE IF NOT EXISTS `crm_contract` (
  `id` bigint NOT NULL COMMENT 'CRM 合同 DO',
  `name` varchar(255) DEFAULT NULL COMMENT '合同名称',
  `no` varchar(255) DEFAULT NULL COMMENT '合同编号',
  `customer_id` bigint DEFAULT NULL COMMENT '客户编号',
  `business_id` bigint DEFAULT NULL COMMENT '商机编号，非必须',
  `contact_last_time` datetime DEFAULT NULL COMMENT '最后跟进时间',
  `owner_user_id` bigint DEFAULT NULL COMMENT '负责人的用户编号 关联 AdminUserDO 的 id 字段',
  `process_instance_id` varchar(255) DEFAULT NULL COMMENT '工作流编号 关联 ProcessInstance 的 id 属性',
  `audit_status` int DEFAULT NULL COMMENT '审批状态',
  `order_date` datetime DEFAULT NULL COMMENT '下单日期',
  `start_time` datetime DEFAULT NULL COMMENT '开始时间',
  `end_time` datetime DEFAULT NULL COMMENT '结束时间',
  `total_product_price` decimal(24, 6) DEFAULT NULL COMMENT '产品总金额，单位：元',
  `discount_percent` decimal(24, 6) DEFAULT NULL COMMENT '整单折扣',
  `total_price` decimal(24, 6) DEFAULT NULL COMMENT '合同总金额，单位：分',
  `sign_contact_id` bigint DEFAULT NULL COMMENT '客户签约人，非必须',
  `sign_user_id` bigint DEFAULT NULL COMMENT '公司签约人，非必须 关联 AdminUserDO 的 id 字段',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from CrmContractDO';

-- Source: yudao-module-crm/src/main/java/cn/iocoder/yudao/module/crm/dal/dataobject/contract/CrmContractConfigDO.java
CREATE TABLE IF NOT EXISTS `crm_contract_config` (
  `id` bigint NOT NULL COMMENT '编号',
  `notify_enabled` bit(1) DEFAULT NULL COMMENT '是否开启提前提醒',
  `notify_days` int DEFAULT NULL COMMENT '提前提醒天数',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from CrmContractConfigDO';

-- Source: yudao-module-crm/src/main/java/cn/iocoder/yudao/module/crm/dal/dataobject/contract/CrmContractProductDO.java
CREATE TABLE IF NOT EXISTS `crm_contract_product` (
  `id` bigint NOT NULL COMMENT 'CRM 合同产品关联表 DO',
  `contract_id` bigint DEFAULT NULL COMMENT '合同编号',
  `product_id` bigint DEFAULT NULL COMMENT '产品编号',
  `product_price` decimal(24, 6) DEFAULT NULL COMMENT '产品单价，单位：元',
  `contract_price` decimal(24, 6) DEFAULT NULL COMMENT '合同价格, 单位：元',
  `count` decimal(24, 6) DEFAULT NULL COMMENT '数量',
  `total_price` decimal(24, 6) DEFAULT NULL COMMENT '总计价格，单位：元 totalPrice = businessPrice * count',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from CrmContractProductDO';

-- Source: yudao-module-crm/src/main/java/cn/iocoder/yudao/module/crm/dal/dataobject/customer/CrmCustomerDO.java
CREATE TABLE IF NOT EXISTS `crm_customer` (
  `id` bigint NOT NULL COMMENT 'CRM 客户 DO',
  `name` varchar(255) DEFAULT NULL COMMENT '客户名称',
  `follow_up_status` bit(1) DEFAULT NULL COMMENT '跟进状态',
  `contact_last_time` datetime DEFAULT NULL COMMENT '最后跟进时间',
  `contact_last_content` text DEFAULT NULL COMMENT '最后跟进内容',
  `contact_next_time` datetime DEFAULT NULL COMMENT '下次联系时间',
  `owner_user_id` bigint DEFAULT NULL COMMENT '负责人的用户编号 关联 AdminUserDO 的 id 字段',
  `owner_time` datetime DEFAULT NULL COMMENT '成为负责人的时间',
  `lock_status` bit(1) DEFAULT NULL COMMENT '锁定状态',
  `deal_status` bit(1) DEFAULT NULL COMMENT '成交状态',
  `mobile` varchar(255) DEFAULT NULL COMMENT '手机',
  `telephone` varchar(255) DEFAULT NULL COMMENT '电话',
  `qq` varchar(255) DEFAULT NULL COMMENT 'QQ',
  `wechat` varchar(255) DEFAULT NULL COMMENT 'wechat',
  `email` varchar(255) DEFAULT NULL COMMENT 'email',
  `area_id` int DEFAULT NULL COMMENT '所在地',
  `detail_address` text DEFAULT NULL COMMENT '详细地址',
  `industry_id` int DEFAULT NULL COMMENT '所属行业',
  `level` int DEFAULT NULL COMMENT '客户等级',
  `source` int DEFAULT NULL COMMENT '客户来源',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from CrmCustomerDO';

-- Source: yudao-module-crm/src/main/java/cn/iocoder/yudao/module/crm/dal/dataobject/customer/CrmCustomerLimitConfigDO.java
CREATE TABLE IF NOT EXISTS `crm_customer_limit_config` (
  `id` bigint NOT NULL COMMENT '客户限制配置 DO',
  `type` int DEFAULT NULL COMMENT '规则类型 <p>',
  `user_ids` json DEFAULT NULL COMMENT '规则适用人群',
  `dept_ids` json DEFAULT NULL COMMENT '规则适用部门',
  `max_count` int DEFAULT NULL COMMENT '数量上限',
  `deal_count_enabled` bit(1) DEFAULT NULL COMMENT '成交客户是否占有拥有客户数',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from CrmCustomerLimitConfigDO';

-- Source: yudao-module-crm/src/main/java/cn/iocoder/yudao/module/crm/dal/dataobject/customer/CrmCustomerPoolConfigDO.java
CREATE TABLE IF NOT EXISTS `crm_customer_pool_config` (
  `id` bigint NOT NULL COMMENT '客户公海配置 DO',
  `enabled` bit(1) DEFAULT NULL COMMENT '是否启用客户公海',
  `contact_expire_days` int DEFAULT NULL COMMENT '未跟进放入公海天数',
  `deal_expire_days` int DEFAULT NULL COMMENT '未成交放入公海天数',
  `notify_enabled` bit(1) DEFAULT NULL COMMENT '是否开启提前提醒',
  `notify_days` int DEFAULT NULL COMMENT '提前提醒天数',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from CrmCustomerPoolConfigDO';

-- Source: yudao-module-crm/src/main/java/cn/iocoder/yudao/module/crm/dal/dataobject/followup/CrmFollowUpRecordDO.java
CREATE TABLE IF NOT EXISTS `crm_follow_up_record` (
  `id` bigint NOT NULL COMMENT '跟进记录 DO 用于记录客户、联系人的每一次跟进',
  `biz_type` int DEFAULT NULL COMMENT '数据类型',
  `biz_id` bigint DEFAULT NULL COMMENT '数据编号',
  `type` int DEFAULT NULL COMMENT '跟进类型',
  `content` text DEFAULT NULL COMMENT '跟进内容',
  `next_time` datetime DEFAULT NULL COMMENT '下次联系时间',
  `pic_urls` json DEFAULT NULL COMMENT '图片',
  `file_urls` json DEFAULT NULL COMMENT '附件',
  `business_ids` json DEFAULT NULL COMMENT '关联的商机编号数组',
  `contact_ids` json DEFAULT NULL COMMENT '关联的联系人编号数组',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from CrmFollowUpRecordDO';

-- Source: yudao-module-crm/src/main/java/cn/iocoder/yudao/module/crm/dal/dataobject/permission/CrmPermissionDO.java
CREATE TABLE IF NOT EXISTS `crm_permission` (
  `id` bigint NOT NULL COMMENT 'CRM 数据权限 DO',
  `biz_type` int DEFAULT NULL COMMENT '数据类型',
  `biz_id` bigint DEFAULT NULL COMMENT '数据编号',
  `user_id` bigint DEFAULT NULL COMMENT '用户编号 关联 AdminUser 的 id 字段',
  `level` int DEFAULT NULL COMMENT '权限级别',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from CrmPermissionDO';

-- Source: yudao-module-crm/src/main/java/cn/iocoder/yudao/module/crm/dal/dataobject/product/CrmProductDO.java
CREATE TABLE IF NOT EXISTS `crm_product` (
  `id` bigint NOT NULL COMMENT 'CRM 产品 DO',
  `name` varchar(255) DEFAULT NULL COMMENT '产品名称',
  `no` varchar(255) DEFAULT NULL COMMENT '产品编码',
  `unit` int DEFAULT NULL COMMENT '单位',
  `price` decimal(24, 6) DEFAULT NULL COMMENT '价格，单位：元',
  `status` int DEFAULT NULL COMMENT '状态',
  `category_id` bigint DEFAULT NULL COMMENT '产品分类 ID',
  `description` text DEFAULT NULL COMMENT '产品描述',
  `owner_user_id` bigint DEFAULT NULL COMMENT '负责人的用户编号 关联 AdminUserDO 的 id 字段',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from CrmProductDO';

-- Source: yudao-module-crm/src/main/java/cn/iocoder/yudao/module/crm/dal/dataobject/product/CrmProductCategoryDO.java
CREATE TABLE IF NOT EXISTS `crm_product_category` (
  `id` bigint NOT NULL COMMENT '产品分类 DO',
  `name` varchar(255) DEFAULT NULL COMMENT '分类名称',
  `parent_id` bigint DEFAULT NULL COMMENT '父级编号',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from CrmProductCategoryDO';

-- Source: yudao-module-crm/src/main/java/cn/iocoder/yudao/module/crm/dal/dataobject/receivable/CrmReceivableDO.java
CREATE TABLE IF NOT EXISTS `crm_receivable` (
  `id` bigint NOT NULL COMMENT '回款 DO',
  `no` varchar(255) DEFAULT NULL COMMENT '回款编号',
  `plan_id` bigint DEFAULT NULL COMMENT '回款计划编号',
  `customer_id` bigint DEFAULT NULL COMMENT '客户编号',
  `contract_id` bigint DEFAULT NULL COMMENT '合同编号',
  `owner_user_id` bigint DEFAULT NULL,
  `return_time` datetime DEFAULT NULL COMMENT '回款日期',
  `return_type` int DEFAULT NULL COMMENT '回款方式',
  `price` decimal(24, 6) DEFAULT NULL COMMENT '计划回款金额，单位：元',
  `remark` text DEFAULT NULL COMMENT '备注',
  `process_instance_id` varchar(255) DEFAULT NULL COMMENT '工作流编号 关联 ProcessInstance 的 id 属性',
  `audit_status` int DEFAULT NULL COMMENT '审批状态',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from CrmReceivableDO';

-- Source: yudao-module-crm/src/main/java/cn/iocoder/yudao/module/crm/dal/dataobject/receivable/CrmReceivablePlanDO.java
CREATE TABLE IF NOT EXISTS `crm_receivable_plan` (
  `id` bigint NOT NULL COMMENT 'CRM 回款计划 DO',
  `period` int DEFAULT NULL COMMENT '期数',
  `customer_id` bigint DEFAULT NULL COMMENT '客户编号',
  `contract_id` bigint DEFAULT NULL COMMENT '合同编号',
  `owner_user_id` bigint DEFAULT NULL COMMENT '负责人编号 关联 AdminUserDO 的 id 字段',
  `return_time` datetime DEFAULT NULL COMMENT '计划回款日期',
  `return_type` int DEFAULT NULL COMMENT '计划回款类型',
  `price` decimal(24, 6) DEFAULT NULL COMMENT '计划回款金额，单位：元',
  `receivable_id` bigint DEFAULT NULL,
  `remind_days` int DEFAULT NULL COMMENT '提前几天提醒',
  `remind_time` datetime DEFAULT NULL COMMENT '提醒日期',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from CrmReceivablePlanDO';

