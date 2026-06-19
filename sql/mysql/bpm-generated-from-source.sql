-- Auto-generated from current source DO classes.
-- Module: bpm
-- Generated at: 2026-06-19T13:16:05.141Z
-- Review before importing. This is inferred DDL, not official production SQL.
SET NAMES utf8mb4;
-- Source: yudao-module-bpm/src/main/java/cn/iocoder/yudao/module/bpm/dal/dataobject/definition/BpmCategoryDO.java
CREATE TABLE IF NOT EXISTS `bpm_category` (
  `id` bigint NOT NULL COMMENT 'BPM 流程分类 DO',
  `name` varchar(255) DEFAULT NULL COMMENT '分类名',
  `code` varchar(255) DEFAULT NULL COMMENT '分类标志',
  `description` text DEFAULT NULL COMMENT '分类描述',
  `status` int DEFAULT NULL COMMENT '分类状态',
  `sort` int DEFAULT NULL COMMENT '分类排序',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from BpmCategoryDO';

-- Source: yudao-module-bpm/src/main/java/cn/iocoder/yudao/module/bpm/dal/dataobject/definition/BpmFormDO.java
CREATE TABLE IF NOT EXISTS `bpm_form` (
  `id` bigint NOT NULL COMMENT 'BPM 工作流的表单定义 用于工作流的申请表单，需要动态配置的场景',
  `name` varchar(255) DEFAULT NULL COMMENT '表单名',
  `status` int DEFAULT NULL COMMENT '状态',
  `conf` varchar(255) DEFAULT NULL COMMENT '表单的配置',
  `fields` json DEFAULT NULL COMMENT '表单项的数组 目前直接将 https://github.com/JakHuang/form-generator 生成的 JSON 串，直接保存 定义：https://github.com/JakHuang/form-generator/issues/46',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from BpmFormDO';

-- Source: yudao-module-bpm/src/main/java/cn/iocoder/yudao/module/bpm/dal/dataobject/oa/BpmOALeaveDO.java
CREATE TABLE IF NOT EXISTS `bpm_oa_leave` (
  `id` bigint NOT NULL COMMENT 'OA 请假申请 DO',
  `user_id` bigint DEFAULT NULL COMMENT '申请人的用户编号 关联 AdminUserDO 的 id 属性',
  `type` int DEFAULT NULL COMMENT '请假类型',
  `reason` text DEFAULT NULL COMMENT '原因',
  `start_time` datetime DEFAULT NULL COMMENT '开始时间',
  `end_time` datetime DEFAULT NULL COMMENT '结束时间',
  `day` bigint DEFAULT NULL COMMENT '请假天数',
  `status` int DEFAULT NULL COMMENT '审批结果 考虑到简单，所以直接复用了 BpmProcessInstanceStatusEnum 枚举，也可以自己定义一个枚举哈',
  `process_instance_id` varchar(255) DEFAULT NULL COMMENT '对应的流程编号 关联 ProcessInstance 的 id 属性',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from BpmOALeaveDO';

-- Source: yudao-module-bpm/src/main/java/cn/iocoder/yudao/module/bpm/dal/dataobject/definition/BpmProcessDefinitionInfoDO.java
CREATE TABLE IF NOT EXISTS `bpm_process_definition_info` (
  `id` bigint NOT NULL COMMENT 'BPM 流程定义的拓信息',
  `process_definition_id` varchar(255) DEFAULT NULL COMMENT '流程定义的编号',
  `model_id` varchar(255) DEFAULT NULL COMMENT '流程模型的编号',
  `model_type` int DEFAULT NULL COMMENT '流程模型的类型',
  `category` varchar(255) DEFAULT NULL COMMENT '流程分类的编码',
  `icon` varchar(255) DEFAULT NULL COMMENT '图标',
  `description` text DEFAULT NULL COMMENT '描述',
  `form_type` int DEFAULT NULL COMMENT '表单类型',
  `form_id` bigint DEFAULT NULL COMMENT '动态表单编号',
  `form_conf` varchar(255) DEFAULT NULL COMMENT '表单的配置',
  `form_fields` json DEFAULT NULL COMMENT '表单项的数组',
  `form_custom_create_path` text DEFAULT NULL COMMENT '自定义表单的提交路径，使用 Vue 的路由地址',
  `form_custom_view_path` text DEFAULT NULL COMMENT '自定义表单的查看路径，使用 Vue 的路由地址',
  `simple_model` varchar(255) DEFAULT NULL COMMENT 'SIMPLE 设计器模型数据 json 格式 目的：当使用仿钉钉设计器时。流程模型发布的时候，需要保存流程模型设计器的快照数据。',
  `visible` bit(1) DEFAULT NULL COMMENT '是否可见 目的：如果 false 不可见，则不展示在“发起流程”的列表里',
  `sort` bigint DEFAULT NULL COMMENT '排序值',
  `start_user_ids` json DEFAULT NULL COMMENT '可发起用户编号数组 如果为空，则表示“全部可以发起”！ 2. startUserIds 决定某个用户是否可以发起。如果该用户不可发起，则他也是不可见的',
  `start_dept_ids` json DEFAULT NULL COMMENT '可发起部门编号数组',
  `manager_user_ids` json DEFAULT NULL COMMENT '可管理用户编号数组',
  `allow_cancel_running_process` bit(1) DEFAULT NULL COMMENT '是否允许撤销审批中的申请',
  `allow_withdraw_task` bit(1) DEFAULT NULL COMMENT '是否允许审批人撤回任务',
  `process_id_rule` json DEFAULT NULL COMMENT '流程 ID 规则',
  `auto_approval_type` int DEFAULT NULL COMMENT '自动去重类型',
  `title_setting` json DEFAULT NULL COMMENT '标题设置',
  `summary_setting` json DEFAULT NULL COMMENT '摘要设置',
  `process_before_trigger_setting` json DEFAULT NULL COMMENT '流程前置通知设置',
  `process_after_trigger_setting` json DEFAULT NULL COMMENT '流程后置通知设置',
  `task_before_trigger_setting` json DEFAULT NULL COMMENT '任务前置通知设置',
  `task_after_trigger_setting` json DEFAULT NULL COMMENT '任务后置通知设置',
  `print_template_setting` json DEFAULT NULL COMMENT '自定义打印模板设置',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from BpmProcessDefinitionInfoDO';

-- Source: yudao-module-bpm/src/main/java/cn/iocoder/yudao/module/bpm/dal/dataobject/definition/BpmProcessExpressionDO.java
CREATE TABLE IF NOT EXISTS `bpm_process_expression` (
  `id` bigint NOT NULL COMMENT 'BPM 流程表达式 DO',
  `name` varchar(255) DEFAULT NULL COMMENT '表达式名字',
  `status` int DEFAULT NULL COMMENT '表达式状态',
  `expression` varchar(255) DEFAULT NULL COMMENT '表达式',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from BpmProcessExpressionDO';

-- Source: yudao-module-bpm/src/main/java/cn/iocoder/yudao/module/bpm/dal/dataobject/task/BpmProcessInstanceCopyDO.java
CREATE TABLE IF NOT EXISTS `bpm_process_instance_copy` (
  `id` bigint NOT NULL COMMENT '流程抄送 DO',
  `start_user_id` bigint DEFAULT NULL COMMENT '发起人 Id 冗余 ProcessInstance 的 startUserId 字段',
  `process_instance_name` varchar(255) DEFAULT NULL COMMENT '流程名 冗余 ProcessInstance 的 name 字段',
  `process_instance_id` varchar(255) DEFAULT NULL COMMENT '流程实例的编号 关联 ProcessInstance 的 id 属性',
  `process_definition_id` varchar(255) DEFAULT NULL COMMENT '流程实例的流程定义编号 关联 ProcessInstance 的 processDefinitionId 属性',
  `category` varchar(255) DEFAULT NULL COMMENT '流程分类 冗余 ProcessInstance 的 category 字段',
  `activity_id` varchar(255) DEFAULT NULL COMMENT '流程活动的编号 <p/> 原因：用于查询抄送节点的表单字段权限。因为仿钉钉/飞书的抄送节点 (ServiceTask)，没有 taskId，只有 activityId',
  `activity_name` varchar(255) DEFAULT NULL COMMENT '流程活动的名字',
  `task_id` varchar(255) DEFAULT NULL COMMENT '流程活动的编号',
  `user_id` bigint DEFAULT NULL COMMENT '用户编号（被抄送的用户编号） 关联 system_users 的 id 属性',
  `reason` text DEFAULT NULL COMMENT '抄送意见',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from BpmProcessInstanceCopyDO';

-- Source: yudao-module-bpm/src/main/java/cn/iocoder/yudao/module/bpm/dal/dataobject/definition/BpmProcessListenerDO.java
CREATE TABLE IF NOT EXISTS `bpm_process_listener` (
  `id` bigint NOT NULL COMMENT 'BPM 流程监听器 DO 目的：本质上它是流程监听器的模版，用于 BPMN 在设计时，直接选择这些模版',
  `name` varchar(255) DEFAULT NULL COMMENT '监听器名字',
  `status` int DEFAULT NULL COMMENT '状态',
  `type` varchar(255) DEFAULT NULL COMMENT '监听类型 1. execution：ExecutionListener <a href="https://tkjohn.github.io/flowable-userguide/#executionListeners">执行监听器</a> 2. task：TaskListener <a href="https://tkjohn.github.io/flowa',
  `event` varchar(255) DEFAULT NULL COMMENT '监听事件 execution 时：start、end task 时：create 创建、assignment 指派、complete 完成、delete 删除、update 更新、timeout 超时',
  `value_type` varchar(255) DEFAULT NULL COMMENT '值类型 2. delegateExpression：委托表达式，在 class 的基础上，需要注册到 Spring 容器里，后续表达式通过 Spring Bean 名称即可 3. expression：表达式，一个普通类的普通方法，将这个普通类注册到 Spring 容器中，然后表达式中还可以执行这个类中的方法',
  `value` varchar(255) DEFAULT NULL COMMENT '值',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from BpmProcessListenerDO';

-- Source: yudao-module-bpm/src/main/java/cn/iocoder/yudao/module/bpm/dal/dataobject/definition/BpmUserGroupDO.java
CREATE TABLE IF NOT EXISTS `bpm_user_group` (
  `id` bigint NOT NULL COMMENT 'BPM 用户组',
  `name` varchar(255) DEFAULT NULL COMMENT '组名',
  `description` text DEFAULT NULL COMMENT '描述',
  `status` int DEFAULT NULL COMMENT '状态',
  `user_ids` json DEFAULT NULL COMMENT '成员用户编号数组',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from BpmUserGroupDO';

