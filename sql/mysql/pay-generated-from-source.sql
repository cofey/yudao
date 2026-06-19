-- Auto-generated from current source DO classes.
-- Module: pay
-- Generated at: 2026-06-19T13:16:05.141Z
-- Review before importing. This is inferred DDL, not official production SQL.
SET NAMES utf8mb4;
-- Source: yudao-module-pay/src/main/java/cn/iocoder/yudao/module/pay/dal/dataobject/app/PayAppDO.java
CREATE TABLE IF NOT EXISTS `pay_app` (
  `id` bigint NOT NULL COMMENT '支付应用 DO 一个商户下，可能会有多个支付应用。例如说，京东有京东商城、京东到家等等 不过一般来说，一个商户，只有一个应用哈~ 即 PayMerchantDO : PayAppDO = 1 : n',
  `app_key` varchar(255) DEFAULT NULL COMMENT '应用标识',
  `name` varchar(255) DEFAULT NULL COMMENT '应用名',
  `status` int DEFAULT NULL COMMENT '状态',
  `remark` text DEFAULT NULL COMMENT '备注',
  `order_notify_url` text DEFAULT NULL COMMENT '支付结果的回调地址',
  `refund_notify_url` text DEFAULT NULL COMMENT '退款结果的回调地址',
  `transfer_notify_url` text DEFAULT NULL COMMENT '转账结果的回调地址',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from PayAppDO';

-- Source: yudao-module-pay/src/main/java/cn/iocoder/yudao/module/pay/dal/dataobject/channel/PayChannelDO.java
CREATE TABLE IF NOT EXISTS `pay_channel` (
  `id` bigint NOT NULL COMMENT '支付渠道 DO 一个应用下，会有多种支付渠道，例如说微信支付、支付宝支付等等 即 PayAppDO : PayChannelDO = 1 : n',
  `code` varchar(255) DEFAULT NULL COMMENT '渠道编码',
  `status` int DEFAULT NULL COMMENT '状态',
  `fee_rate` decimal(24, 6) DEFAULT NULL COMMENT '渠道费率，单位：百分比',
  `remark` text DEFAULT NULL COMMENT '备注',
  `app_id` bigint DEFAULT NULL COMMENT '应用编号',
  `config` json DEFAULT NULL COMMENT '支付渠道配置',
  `tenant_id` bigint DEFAULT NULL COMMENT '租户编号',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from PayChannelDO';

-- Source: yudao-module-pay/src/main/java/cn/iocoder/yudao/module/pay/dal/dataobject/demo/PayDemoOrderDO.java
CREATE TABLE IF NOT EXISTS `pay_demo_order` (
  `id` bigint NOT NULL COMMENT '示例订单 演示业务系统的订单，如何接入 pay 系统的支付与退款',
  `user_id` bigint DEFAULT NULL COMMENT '用户编号',
  `spu_id` bigint DEFAULT NULL COMMENT '商品编号',
  `spu_name` varchar(255) DEFAULT NULL COMMENT '商品名称',
  `price` int DEFAULT NULL COMMENT '价格，单位：分',
  `pay_status` bit(1) DEFAULT NULL COMMENT '是否支付',
  `pay_order_id` bigint DEFAULT NULL COMMENT '支付订单编号 对接 pay-module-biz 支付服务的支付订单编号，即 PayOrderDO 的 id 编号',
  `pay_time` datetime DEFAULT NULL COMMENT '付款时间',
  `pay_channel_code` varchar(255) DEFAULT NULL COMMENT '支付渠道 对应 PayChannelEnum 枚举',
  `pay_refund_id` bigint DEFAULT NULL COMMENT '支付退款单号',
  `refund_price` int DEFAULT NULL COMMENT '退款金额，单位：分',
  `refund_time` datetime DEFAULT NULL COMMENT '退款完成时间',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from PayDemoOrderDO';

-- Source: yudao-module-pay/src/main/java/cn/iocoder/yudao/module/pay/dal/dataobject/demo/PayDemoWithdrawDO.java
CREATE TABLE IF NOT EXISTS `pay_demo_withdraw` (
  `id` bigint NOT NULL COMMENT '示例提现订单 演示业务系统的转账业务',
  `subject` varchar(255) DEFAULT NULL COMMENT '提现标题',
  `price` int DEFAULT NULL COMMENT '提现金额，单位：分',
  `user_account` varchar(255) DEFAULT NULL COMMENT '收款人账号',
  `user_name` varchar(255) DEFAULT NULL COMMENT '收款人姓名',
  `type` int DEFAULT NULL COMMENT '提现方式',
  `status` int DEFAULT NULL COMMENT '提现状态',
  `pay_transfer_id` bigint DEFAULT NULL COMMENT '转账单编号',
  `transfer_channel_code` varchar(255) DEFAULT NULL COMMENT '转账渠道',
  `transfer_time` datetime DEFAULT NULL COMMENT '转账成功时间',
  `transfer_error_msg` text DEFAULT NULL COMMENT '转账错误提示',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from PayDemoWithdrawDO';

-- Source: yudao-module-pay/src/main/java/cn/iocoder/yudao/module/pay/dal/dataobject/notify/PayNotifyLogDO.java
CREATE TABLE IF NOT EXISTS `pay_notify_log` (
  `id` bigint NOT NULL COMMENT '商户支付、退款等的通知 Log 每次通知时，都会在该表中，记录一次 Log，方便排查问题',
  `task_id` bigint DEFAULT NULL COMMENT '通知任务编号',
  `notify_times` int DEFAULT NULL COMMENT '第几次被通知',
  `response` text DEFAULT NULL COMMENT 'HTTP 响应结果',
  `status` int DEFAULT NULL COMMENT '支付通知状态',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from PayNotifyLogDO';

-- Source: yudao-module-pay/src/main/java/cn/iocoder/yudao/module/pay/dal/dataobject/notify/PayNotifyTaskDO.java
CREATE TABLE IF NOT EXISTS `pay_notify_task` (
  `id` bigint NOT NULL COMMENT '支付通知 在支付系统收到支付渠道的支付、退款的结果后，需要不断的通知到业务系统，直到成功。',
  `app_id` bigint DEFAULT NULL COMMENT '应用编号',
  `type` int DEFAULT NULL COMMENT '通知类型',
  `data_id` bigint DEFAULT NULL COMMENT '数据编号，根据不同 type 进行关联：',
  `merchant_order_id` varchar(255) DEFAULT NULL COMMENT '商户订单编号',
  `merchant_refund_id` varchar(255) DEFAULT NULL COMMENT '商户退款编号',
  `merchant_transfer_id` varchar(255) DEFAULT NULL COMMENT '商户转账编号',
  `status` int DEFAULT NULL COMMENT '通知状态',
  `next_notify_time` datetime DEFAULT NULL COMMENT '下一次通知时间',
  `last_execute_time` datetime DEFAULT NULL COMMENT '最后一次执行时间',
  `notify_times` int DEFAULT NULL COMMENT '当前通知次数',
  `max_notify_times` int DEFAULT NULL COMMENT '最大可通知次数',
  `notify_url` text DEFAULT NULL COMMENT '通知地址',
  `tenant_id` bigint DEFAULT NULL COMMENT '租户编号',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from PayNotifyTaskDO';

-- Source: yudao-module-pay/src/main/java/cn/iocoder/yudao/module/pay/dal/dataobject/order/PayOrderDO.java
CREATE TABLE IF NOT EXISTS `pay_order` (
  `id` bigint NOT NULL COMMENT '支付订单 DO',
  `app_id` bigint DEFAULT NULL COMMENT '应用编号',
  `channel_id` bigint DEFAULT NULL COMMENT '渠道编号',
  `channel_code` varchar(255) DEFAULT NULL COMMENT '渠道编码',
  `user_id` bigint DEFAULT NULL COMMENT '用户编号',
  `user_type` int DEFAULT NULL COMMENT '用户类型',
  `merchant_order_id` varchar(255) DEFAULT NULL COMMENT '商户订单编号 例如说，内部系统 A 的订单号，需要保证每个 PayAppDO 唯一',
  `subject` varchar(255) DEFAULT NULL COMMENT '商品标题',
  `body` text DEFAULT NULL COMMENT '商品描述信息',
  `notify_url` text DEFAULT NULL COMMENT '异步通知地址',
  `price` int DEFAULT NULL COMMENT '支付金额，单位：分',
  `channel_fee_rate` decimal(24, 6) DEFAULT NULL COMMENT '渠道手续费，单位：百分比',
  `channel_fee_price` int DEFAULT NULL COMMENT '渠道手续金额，单位：分',
  `status` int DEFAULT NULL COMMENT '支付状态',
  `user_ip` varchar(255) DEFAULT NULL COMMENT '用户 IP',
  `expire_time` datetime DEFAULT NULL COMMENT '订单失效时间',
  `success_time` datetime DEFAULT NULL COMMENT '订单支付成功时间',
  `extension_id` bigint DEFAULT NULL COMMENT '支付成功的订单拓展单编号',
  `no` varchar(255) DEFAULT NULL COMMENT '支付成功的外部订单号',
  `refund_price` int DEFAULT NULL COMMENT '退款总金额，单位：分',
  `channel_user_id` varchar(255) DEFAULT NULL COMMENT '渠道用户编号 例如说，微信 openid、支付宝账号',
  `channel_order_no` varchar(255) DEFAULT NULL COMMENT '渠道订单号',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from PayOrderDO';

-- Source: yudao-module-pay/src/main/java/cn/iocoder/yudao/module/pay/dal/dataobject/order/PayOrderExtensionDO.java
CREATE TABLE IF NOT EXISTS `pay_order_extension` (
  `id` bigint NOT NULL COMMENT '支付订单拓展 DO 每次调用支付渠道，都会生成一条对应记录',
  `no` varchar(255) DEFAULT NULL COMMENT '外部订单号，根据规则生成 调用支付渠道时，使用该字段作为对接的订单号： 1. 微信支付：对应 <a href="https://pay.weixin.qq.com/wiki/doc/apiv3/apis/chapter3_1_1.shtml">JSAPI 支付</a> 的 out_trade_no 字段 2. 支付宝支付：对应 <a href="https:',
  `order_id` bigint DEFAULT NULL COMMENT '订单号',
  `channel_id` bigint DEFAULT NULL COMMENT '渠道编号',
  `channel_code` varchar(255) DEFAULT NULL COMMENT '渠道编码',
  `user_ip` varchar(255) DEFAULT NULL COMMENT '用户 IP',
  `status` int DEFAULT NULL COMMENT '支付状态',
  `channel_extras` json DEFAULT NULL COMMENT '支付渠道的额外参数 参见 <a href="https://www.pingxx.com/api/支付渠道%20extra%20参数说明.html">参数说明</>',
  `channel_error_code` text DEFAULT NULL COMMENT '调用渠道的错误码',
  `channel_error_msg` text DEFAULT NULL COMMENT '调用渠道报错时，错误信息',
  `channel_notify_data` text DEFAULT NULL COMMENT '支付渠道的同步/异步通知的内容',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from PayOrderExtensionDO';

-- Source: yudao-module-pay/src/main/java/cn/iocoder/yudao/module/pay/dal/dataobject/refund/PayRefundDO.java
CREATE TABLE IF NOT EXISTS `pay_refund` (
  `id` bigint NOT NULL COMMENT '支付退款单 DO 一个支付订单，可以拥有多个支付退款单 即 PayOrderDO : PayRefundDO = 1 : n',
  `no` varchar(255) DEFAULT NULL COMMENT '外部退款号，根据规则生成 调用支付渠道时，使用该字段作为对接的退款号： 1. 微信退款：对应 <a href="https://pay.weixin.qq.com/wiki/doc/api/micropay.php?chapter=9_4">申请退款</a> 的 out_refund_no 字段 2. 支付宝退款：对应 <a href="https://op',
  `app_id` bigint DEFAULT NULL COMMENT '应用编号',
  `channel_id` bigint DEFAULT NULL COMMENT '渠道编号',
  `channel_code` varchar(255) DEFAULT NULL COMMENT '渠道编码',
  `order_id` bigint DEFAULT NULL COMMENT '订单编号',
  `order_no` varchar(255) DEFAULT NULL COMMENT '支付订单编号',
  `user_id` bigint DEFAULT NULL COMMENT '用户编号',
  `user_type` int DEFAULT NULL COMMENT '用户类型',
  `merchant_order_id` varchar(255) DEFAULT NULL COMMENT '商户订单编号 例如说，内部系统 A 的订单号，需要保证每个 PayAppDO 唯一',
  `merchant_refund_id` varchar(255) DEFAULT NULL COMMENT '商户退款订单号 例如说，内部系统 A 的订单号，需要保证每个 PayAppDO 唯一',
  `notify_url` text DEFAULT NULL COMMENT '异步通知地址',
  `status` int DEFAULT NULL COMMENT '退款状态',
  `pay_price` int DEFAULT NULL COMMENT '支付金额，单位：分',
  `refund_price` int DEFAULT NULL COMMENT '退款金额，单位：分',
  `reason` text DEFAULT NULL COMMENT '退款原因',
  `user_ip` varchar(255) DEFAULT NULL COMMENT '用户 IP',
  `channel_order_no` varchar(255) DEFAULT NULL COMMENT '渠道订单号',
  `channel_refund_no` varchar(255) DEFAULT NULL COMMENT '渠道退款单号 1. 微信退款：对应 <a href="https://pay.weixin.qq.com/wiki/doc/api/micropay.php?chapter=9_4">申请退款</a> 的 refund_id 字段 2. 支付宝退款：没有字段',
  `success_time` datetime DEFAULT NULL COMMENT '退款成功时间',
  `channel_error_code` text DEFAULT NULL COMMENT '调用渠道的错误码',
  `channel_error_msg` text DEFAULT NULL COMMENT '调用渠道的错误提示',
  `channel_notify_data` text DEFAULT NULL COMMENT '支付渠道的同步/异步通知的内容',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from PayRefundDO';

-- Source: yudao-module-pay/src/main/java/cn/iocoder/yudao/module/pay/dal/dataobject/transfer/PayTransferDO.java
CREATE TABLE IF NOT EXISTS `pay_transfer` (
  `id` bigint NOT NULL COMMENT '转账单 DO',
  `no` varchar(255) DEFAULT NULL COMMENT '转账单号',
  `app_id` bigint DEFAULT NULL COMMENT '应用编号',
  `channel_id` bigint DEFAULT NULL COMMENT '转账渠道编号',
  `channel_code` varchar(255) DEFAULT NULL COMMENT '转账渠道编码',
  `user_id` bigint DEFAULT NULL COMMENT '用户编号',
  `user_type` int DEFAULT NULL COMMENT '用户类型',
  `merchant_transfer_id` varchar(255) DEFAULT NULL COMMENT '商户转账单编号 例如说，内部系统 A 的订单号，需要保证每个 PayAppDO 唯一',
  `subject` varchar(255) DEFAULT NULL COMMENT '转账标题',
  `price` int DEFAULT NULL COMMENT '转账金额，单位：分',
  `user_account` varchar(255) DEFAULT NULL COMMENT '收款人账号',
  `user_name` varchar(255) DEFAULT NULL COMMENT '收款人姓名',
  `status` int DEFAULT NULL COMMENT '转账状态',
  `success_time` datetime DEFAULT NULL COMMENT '订单转账成功时间',
  `notify_url` text DEFAULT NULL COMMENT '异步通知地址',
  `user_ip` varchar(255) DEFAULT NULL COMMENT '用户 IP',
  `channel_extras` json DEFAULT NULL COMMENT '渠道的额外参数',
  `channel_transfer_no` varchar(255) DEFAULT NULL COMMENT '渠道转账单号',
  `channel_error_code` text DEFAULT NULL COMMENT '调用渠道的错误码',
  `channel_error_msg` text DEFAULT NULL COMMENT '调用渠道的错误提示',
  `channel_notify_data` text DEFAULT NULL COMMENT '渠道的同步/异步通知的内容',
  `channel_package_info` varchar(255) DEFAULT NULL COMMENT '渠道 package 信息 特殊：目前只有微信转账有这个东西！！！',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from PayTransferDO';

-- Source: yudao-module-pay/src/main/java/cn/iocoder/yudao/module/pay/dal/dataobject/wallet/PayWalletDO.java
CREATE TABLE IF NOT EXISTS `pay_wallet` (
  `id` bigint NOT NULL COMMENT '会员钱包 DO',
  `user_id` bigint DEFAULT NULL COMMENT '用户 id 关联 MemberUserDO 的 id 编号 关联 AdminUserDO 的 id 编号',
  `user_type` int DEFAULT NULL COMMENT '用户类型, 预留 多商户转帐可能需要用到',
  `balance` int DEFAULT NULL COMMENT '余额，单位分',
  `freeze_price` int DEFAULT NULL COMMENT '冻结金额，单位分',
  `total_expense` int DEFAULT NULL COMMENT '累计支出，单位分',
  `total_recharge` int DEFAULT NULL COMMENT '累计充值，单位分',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from PayWalletDO';

-- Source: yudao-module-pay/src/main/java/cn/iocoder/yudao/module/pay/dal/dataobject/wallet/PayWalletRechargeDO.java
CREATE TABLE IF NOT EXISTS `pay_wallet_recharge` (
  `id` bigint NOT NULL COMMENT '会员钱包充值',
  `wallet_id` bigint DEFAULT NULL COMMENT '钱包编号',
  `total_price` int DEFAULT NULL COMMENT '用户实际到账余额 例如充 100 送 20，则该值是 120',
  `pay_price` int DEFAULT NULL COMMENT '实际支付金额',
  `bonus_price` int DEFAULT NULL COMMENT '钱包赠送金额',
  `package_id` bigint DEFAULT NULL COMMENT '充值套餐编号',
  `pay_status` bit(1) DEFAULT NULL COMMENT '是否已支付 true - 已支付 false - 未支付',
  `pay_order_id` bigint DEFAULT NULL COMMENT '支付订单编号',
  `pay_channel_code` varchar(255) DEFAULT NULL COMMENT '支付成功的支付渠道',
  `pay_time` datetime DEFAULT NULL COMMENT '订单支付时间',
  `pay_refund_id` bigint DEFAULT NULL COMMENT '支付退款单编号',
  `refund_total_price` int DEFAULT NULL COMMENT '退款金额，包含赠送金额',
  `refund_pay_price` int DEFAULT NULL COMMENT '退款支付金额',
  `refund_bonus_price` int DEFAULT NULL COMMENT '退款钱包赠送金额',
  `refund_time` datetime DEFAULT NULL COMMENT '退款时间',
  `refund_status` int DEFAULT NULL COMMENT '退款状态',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from PayWalletRechargeDO';

-- Source: yudao-module-pay/src/main/java/cn/iocoder/yudao/module/pay/dal/dataobject/wallet/PayWalletRechargePackageDO.java
CREATE TABLE IF NOT EXISTS `pay_wallet_recharge_package` (
  `id` bigint NOT NULL COMMENT '会员钱包充值套餐 DO 通过充值套餐时，可以赠送一定金额；',
  `name` varchar(255) DEFAULT NULL COMMENT '套餐名',
  `pay_price` int DEFAULT NULL COMMENT '支付金额',
  `bonus_price` int DEFAULT NULL COMMENT '赠送金额',
  `status` int DEFAULT NULL COMMENT '状态',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from PayWalletRechargePackageDO';

-- Source: yudao-module-pay/src/main/java/cn/iocoder/yudao/module/pay/dal/dataobject/wallet/PayWalletTransactionDO.java
CREATE TABLE IF NOT EXISTS `pay_wallet_transaction` (
  `id` bigint NOT NULL COMMENT '会员钱包流水 DO',
  `no` varchar(255) DEFAULT NULL COMMENT '流水号',
  `wallet_id` bigint DEFAULT NULL COMMENT '钱包编号',
  `biz_type` int DEFAULT NULL COMMENT '关联业务分类',
  `biz_id` varchar(255) DEFAULT NULL COMMENT '关联业务编号',
  `title` varchar(255) DEFAULT NULL COMMENT '流水说明',
  `price` int DEFAULT NULL COMMENT '交易金额，单位分 正值表示余额增加，负值表示余额减少',
  `balance` int DEFAULT NULL COMMENT '交易后余额，单位分',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from PayWalletTransactionDO';

