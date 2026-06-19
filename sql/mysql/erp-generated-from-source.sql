-- Auto-generated from current source DO classes.
-- Module: erp
-- Generated at: 2026-06-19T13:16:05.144Z
-- Review before importing. This is inferred DDL, not official production SQL.
SET NAMES utf8mb4;
-- Source: yudao-module-erp/src/main/java/cn/iocoder/yudao/module/erp/dal/dataobject/finance/ErpAccountDO.java
CREATE TABLE IF NOT EXISTS `erp_account` (
  `id` bigint NOT NULL COMMENT 'ERP 结算账户 DO',
  `name` varchar(255) DEFAULT NULL COMMENT '账户名称',
  `no` varchar(255) DEFAULT NULL COMMENT '账户编码',
  `remark` text DEFAULT NULL COMMENT '备注',
  `status` int DEFAULT NULL COMMENT '开启状态',
  `sort` int DEFAULT NULL COMMENT '排序',
  `default_status` bit(1) DEFAULT NULL COMMENT '是否默认',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from ErpAccountDO';

-- Source: yudao-module-erp/src/main/java/cn/iocoder/yudao/module/erp/dal/dataobject/sale/ErpCustomerDO.java
CREATE TABLE IF NOT EXISTS `erp_customer` (
  `id` bigint NOT NULL COMMENT 'ERP 客户 DO',
  `name` varchar(255) DEFAULT NULL COMMENT '客户名称',
  `contact` varchar(255) DEFAULT NULL COMMENT '联系人',
  `mobile` varchar(255) DEFAULT NULL COMMENT '手机号码',
  `telephone` varchar(255) DEFAULT NULL COMMENT '联系电话',
  `email` varchar(255) DEFAULT NULL COMMENT '电子邮箱',
  `fax` varchar(255) DEFAULT NULL COMMENT '传真',
  `remark` text DEFAULT NULL COMMENT '备注',
  `status` int DEFAULT NULL COMMENT '开启状态',
  `sort` int DEFAULT NULL COMMENT '排序',
  `tax_no` varchar(255) DEFAULT NULL COMMENT '纳税人识别号',
  `tax_percent` decimal(24, 6) DEFAULT NULL COMMENT '税率',
  `bank_name` varchar(255) DEFAULT NULL COMMENT '开户行',
  `bank_account` varchar(255) DEFAULT NULL COMMENT '开户账号',
  `bank_address` text DEFAULT NULL COMMENT '开户地址',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from ErpCustomerDO';

-- Source: yudao-module-erp/src/main/java/cn/iocoder/yudao/module/erp/dal/dataobject/finance/ErpFinancePaymentDO.java
CREATE TABLE IF NOT EXISTS `erp_finance_payment` (
  `id` bigint NOT NULL COMMENT 'ERP 付款单 DO',
  `no` varchar(255) DEFAULT NULL COMMENT '付款单号',
  `status` int DEFAULT NULL COMMENT '付款状态',
  `payment_time` datetime DEFAULT NULL COMMENT '付款时间',
  `finance_user_id` bigint DEFAULT NULL COMMENT '财务人员编号 关联 AdminUserDO 的 id 字段',
  `supplier_id` bigint DEFAULT NULL COMMENT '供应商编号',
  `account_id` bigint DEFAULT NULL COMMENT '付款账户编号',
  `total_price` decimal(24, 6) DEFAULT NULL COMMENT '合计价格，单位：元',
  `discount_price` decimal(24, 6) DEFAULT NULL COMMENT '优惠金额，单位：元',
  `payment_price` decimal(24, 6) DEFAULT NULL COMMENT '实付金额，单位：分 paymentPrice = totalPrice - discountPrice',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from ErpFinancePaymentDO';

-- Source: yudao-module-erp/src/main/java/cn/iocoder/yudao/module/erp/dal/dataobject/finance/ErpFinancePaymentItemDO.java
CREATE TABLE IF NOT EXISTS `erp_finance_payment_item` (
  `id` bigint NOT NULL COMMENT 'ERP 付款项 DO',
  `payment_id` bigint DEFAULT NULL COMMENT '付款单编号',
  `biz_type` int DEFAULT NULL COMMENT '业务类型',
  `biz_id` bigint DEFAULT NULL COMMENT '业务编号',
  `biz_no` varchar(255) DEFAULT NULL COMMENT '业务单号',
  `total_price` decimal(24, 6) DEFAULT NULL COMMENT '应付金额，单位：分',
  `paid_price` decimal(24, 6) DEFAULT NULL COMMENT '已付金额，单位：分',
  `payment_price` decimal(24, 6) DEFAULT NULL COMMENT '本次付款，单位：分',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from ErpFinancePaymentItemDO';

-- Source: yudao-module-erp/src/main/java/cn/iocoder/yudao/module/erp/dal/dataobject/finance/ErpFinanceReceiptDO.java
CREATE TABLE IF NOT EXISTS `erp_finance_receipt` (
  `id` bigint NOT NULL COMMENT 'ERP 收款单 DO',
  `no` varchar(255) DEFAULT NULL COMMENT '收款单号',
  `status` int DEFAULT NULL COMMENT '收款状态',
  `receipt_time` datetime DEFAULT NULL COMMENT '收款时间',
  `finance_user_id` bigint DEFAULT NULL COMMENT '财务人员编号 关联 AdminUserDO 的 id 字段',
  `customer_id` bigint DEFAULT NULL COMMENT '客户编号',
  `account_id` bigint DEFAULT NULL COMMENT '收款账户编号',
  `total_price` decimal(24, 6) DEFAULT NULL COMMENT '合计价格，单位：元',
  `discount_price` decimal(24, 6) DEFAULT NULL COMMENT '优惠金额，单位：元',
  `receipt_price` decimal(24, 6) DEFAULT NULL COMMENT '实付金额，单位：分 receiptPrice = totalPrice - discountPrice',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from ErpFinanceReceiptDO';

-- Source: yudao-module-erp/src/main/java/cn/iocoder/yudao/module/erp/dal/dataobject/finance/ErpFinanceReceiptItemDO.java
CREATE TABLE IF NOT EXISTS `erp_finance_receipt_item` (
  `id` bigint NOT NULL COMMENT 'ERP 收款项 DO',
  `receipt_id` bigint DEFAULT NULL COMMENT '收款单编号',
  `biz_type` int DEFAULT NULL COMMENT '业务类型',
  `biz_id` bigint DEFAULT NULL COMMENT '业务编号',
  `biz_no` varchar(255) DEFAULT NULL COMMENT '业务单号',
  `total_price` decimal(24, 6) DEFAULT NULL COMMENT '应收金额，单位：分',
  `receipted_price` decimal(24, 6) DEFAULT NULL COMMENT '已收金额，单位：分',
  `receipt_price` decimal(24, 6) DEFAULT NULL COMMENT '本次收款，单位：分',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from ErpFinanceReceiptItemDO';

-- Source: yudao-module-erp/src/main/java/cn/iocoder/yudao/module/erp/dal/dataobject/product/ErpProductDO.java
CREATE TABLE IF NOT EXISTS `erp_product` (
  `id` bigint NOT NULL COMMENT 'ERP 产品 DO',
  `name` varchar(255) DEFAULT NULL COMMENT '产品名称',
  `bar_code` varchar(255) DEFAULT NULL COMMENT '产品条码',
  `category_id` bigint DEFAULT NULL COMMENT '产品分类编号',
  `unit_id` bigint DEFAULT NULL COMMENT '单位编号',
  `status` int DEFAULT NULL COMMENT '产品状态',
  `standard` varchar(255) DEFAULT NULL COMMENT '产品规格',
  `remark` text DEFAULT NULL COMMENT '产品备注',
  `expiry_day` int DEFAULT NULL COMMENT '保质期天数',
  `weight` decimal(24, 6) DEFAULT NULL COMMENT '基础重量（kg）',
  `purchase_price` decimal(24, 6) DEFAULT NULL COMMENT '采购价格，单位：元',
  `sale_price` decimal(24, 6) DEFAULT NULL COMMENT '销售价格，单位：元',
  `min_price` decimal(24, 6) DEFAULT NULL COMMENT '最低价格，单位：元',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from ErpProductDO';

-- Source: yudao-module-erp/src/main/java/cn/iocoder/yudao/module/erp/dal/dataobject/product/ErpProductCategoryDO.java
CREATE TABLE IF NOT EXISTS `erp_product_category` (
  `id` bigint NOT NULL COMMENT 'ERP 产品分类 DO',
  `parent_id` bigint DEFAULT NULL COMMENT '父分类编号',
  `name` varchar(255) DEFAULT NULL COMMENT '分类名称',
  `code` varchar(255) DEFAULT NULL COMMENT '分类编码',
  `sort` int DEFAULT NULL COMMENT '分类排序',
  `status` int DEFAULT NULL COMMENT '开启状态',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from ErpProductCategoryDO';

-- Source: yudao-module-erp/src/main/java/cn/iocoder/yudao/module/erp/dal/dataobject/product/ErpProductUnitDO.java
CREATE TABLE IF NOT EXISTS `erp_product_unit` (
  `id` bigint NOT NULL COMMENT 'ERP 产品单位 DO',
  `name` varchar(255) DEFAULT NULL COMMENT '单位名字',
  `status` int DEFAULT NULL COMMENT '单位状态',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from ErpProductUnitDO';

-- Source: yudao-module-erp/src/main/java/cn/iocoder/yudao/module/erp/dal/dataobject/purchase/ErpPurchaseInDO.java
CREATE TABLE IF NOT EXISTS `erp_purchase_in` (
  `id` bigint NOT NULL COMMENT 'ERP 采购入库 DO',
  `no` varchar(255) DEFAULT NULL COMMENT '采购入库单号',
  `status` int DEFAULT NULL COMMENT '入库状态',
  `supplier_id` bigint DEFAULT NULL COMMENT '供应商编号',
  `account_id` bigint DEFAULT NULL COMMENT '结算账户编号',
  `in_time` datetime DEFAULT NULL COMMENT '入库时间',
  `order_id` bigint DEFAULT NULL COMMENT '采购订单编号',
  `order_no` varchar(255) DEFAULT NULL COMMENT '采购订单号',
  `total_count` decimal(24, 6) DEFAULT NULL COMMENT '合计数量',
  `total_price` decimal(24, 6) DEFAULT NULL COMMENT '最终合计价格，单位：元 totalPrice = totalProductPrice + totalTaxPrice - discountPrice + otherPrice',
  `payment_price` decimal(24, 6) DEFAULT NULL COMMENT '已支付金额，单位：元',
  `total_product_price` decimal(24, 6) DEFAULT NULL COMMENT '合计产品价格，单位：元',
  `total_tax_price` decimal(24, 6) DEFAULT NULL COMMENT '合计税额，单位：元',
  `discount_percent` decimal(24, 6) DEFAULT NULL COMMENT '优惠率，百分比',
  `discount_price` decimal(24, 6) DEFAULT NULL COMMENT '优惠金额，单位：元 discountPrice = (totalProductPrice + totalTaxPrice) * discountPercent',
  `other_price` decimal(24, 6) DEFAULT NULL COMMENT '其它金额，单位：元',
  `file_url` text DEFAULT NULL COMMENT '附件地址',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from ErpPurchaseInDO';

-- Source: yudao-module-erp/src/main/java/cn/iocoder/yudao/module/erp/dal/dataobject/purchase/ErpPurchaseInItemDO.java
CREATE TABLE IF NOT EXISTS `erp_purchase_in_items` (
  `id` bigint NOT NULL COMMENT 'ERP 采购入库项 DO',
  `in_id` bigint DEFAULT NULL COMMENT '采购入库编号',
  `order_item_id` bigint DEFAULT NULL COMMENT '采购订单项编号 目的：方便更新关联的采购订单项的入库数量',
  `warehouse_id` bigint DEFAULT NULL COMMENT '仓库编号',
  `product_id` bigint DEFAULT NULL COMMENT '产品编号',
  `product_unit_id` bigint DEFAULT NULL COMMENT '产品单位单位',
  `product_price` decimal(24, 6) DEFAULT NULL COMMENT '产品单位单价，单位：元',
  `count` decimal(24, 6) DEFAULT NULL COMMENT '数量',
  `total_price` decimal(24, 6) DEFAULT NULL COMMENT '总价，单位：元 totalPrice = productPrice * count',
  `tax_percent` decimal(24, 6) DEFAULT NULL COMMENT '税率，百分比',
  `tax_price` decimal(24, 6) DEFAULT NULL COMMENT '税额，单位：元 taxPrice = totalPrice * taxPercent',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from ErpPurchaseInItemDO';

-- Source: yudao-module-erp/src/main/java/cn/iocoder/yudao/module/erp/dal/dataobject/purchase/ErpPurchaseOrderDO.java
CREATE TABLE IF NOT EXISTS `erp_purchase_order` (
  `id` bigint NOT NULL COMMENT 'ERP 采购订单 DO',
  `no` varchar(255) DEFAULT NULL COMMENT '采购订单号',
  `status` int DEFAULT NULL COMMENT '采购状态',
  `supplier_id` bigint DEFAULT NULL COMMENT '供应商编号',
  `account_id` bigint DEFAULT NULL COMMENT '结算账户编号',
  `order_time` datetime DEFAULT NULL COMMENT '下单时间',
  `total_count` decimal(24, 6) DEFAULT NULL COMMENT '合计数量',
  `total_price` decimal(24, 6) DEFAULT NULL COMMENT '最终合计价格，单位：元 totalPrice = totalProductPrice + totalTaxPrice - discountPrice',
  `total_product_price` decimal(24, 6) DEFAULT NULL COMMENT '合计产品价格，单位：元',
  `total_tax_price` decimal(24, 6) DEFAULT NULL COMMENT '合计税额，单位：元',
  `discount_percent` decimal(24, 6) DEFAULT NULL COMMENT '优惠率，百分比',
  `discount_price` decimal(24, 6) DEFAULT NULL COMMENT '优惠金额，单位：元 discountPrice = (totalProductPrice + totalTaxPrice) * discountPercent',
  `deposit_price` decimal(24, 6) DEFAULT NULL COMMENT '定金金额，单位：元',
  `file_url` text DEFAULT NULL COMMENT '附件地址',
  `remark` text DEFAULT NULL COMMENT '备注',
  `in_count` decimal(24, 6) DEFAULT NULL COMMENT '采购入库数量',
  `return_count` decimal(24, 6) DEFAULT NULL COMMENT '采购退货数量',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from ErpPurchaseOrderDO';

-- Source: yudao-module-erp/src/main/java/cn/iocoder/yudao/module/erp/dal/dataobject/purchase/ErpPurchaseOrderItemDO.java
CREATE TABLE IF NOT EXISTS `erp_purchase_order_items` (
  `id` bigint NOT NULL COMMENT 'ERP 采购订单项 DO',
  `order_id` bigint DEFAULT NULL COMMENT '采购订单编号',
  `product_id` bigint DEFAULT NULL COMMENT '产品编号',
  `product_unit_id` bigint DEFAULT NULL COMMENT '产品单位单位',
  `product_price` decimal(24, 6) DEFAULT NULL COMMENT '产品单位单价，单位：元',
  `count` decimal(24, 6) DEFAULT NULL COMMENT '数量',
  `total_price` decimal(24, 6) DEFAULT NULL COMMENT '总价，单位：元 totalPrice = productPrice * count',
  `tax_percent` decimal(24, 6) DEFAULT NULL COMMENT '税率，百分比',
  `tax_price` decimal(24, 6) DEFAULT NULL COMMENT '税额，单位：元 taxPrice = totalPrice * taxPercent',
  `remark` text DEFAULT NULL COMMENT '备注',
  `in_count` decimal(24, 6) DEFAULT NULL COMMENT '采购入库数量',
  `return_count` decimal(24, 6) DEFAULT NULL COMMENT '采购退货数量',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from ErpPurchaseOrderItemDO';

-- Source: yudao-module-erp/src/main/java/cn/iocoder/yudao/module/erp/dal/dataobject/purchase/ErpPurchaseReturnDO.java
CREATE TABLE IF NOT EXISTS `erp_purchase_return` (
  `id` bigint NOT NULL COMMENT 'ERP 采购退货 DO',
  `no` varchar(255) DEFAULT NULL COMMENT '采购退货单号',
  `status` int DEFAULT NULL COMMENT '退货状态',
  `supplier_id` bigint DEFAULT NULL COMMENT '供应商编号',
  `account_id` bigint DEFAULT NULL COMMENT '结算账户编号',
  `return_time` datetime DEFAULT NULL COMMENT '退货时间',
  `order_id` bigint DEFAULT NULL COMMENT '采购订单编号',
  `order_no` varchar(255) DEFAULT NULL COMMENT '采购订单号',
  `total_count` decimal(24, 6) DEFAULT NULL COMMENT '合计数量',
  `total_price` decimal(24, 6) DEFAULT NULL COMMENT '最终合计价格，单位：元 totalPrice = totalProductPrice + totalTaxPrice - discountPrice + otherPrice',
  `refund_price` decimal(24, 6) DEFAULT NULL COMMENT '已退款金额，单位：元',
  `total_product_price` decimal(24, 6) DEFAULT NULL COMMENT '合计产品价格，单位：元',
  `total_tax_price` decimal(24, 6) DEFAULT NULL COMMENT '合计税额，单位：元',
  `discount_percent` decimal(24, 6) DEFAULT NULL COMMENT '优惠率，百分比',
  `discount_price` decimal(24, 6) DEFAULT NULL COMMENT '优惠金额，单位：元 discountPrice = (totalProductPrice + totalTaxPrice) * discountPercent',
  `other_price` decimal(24, 6) DEFAULT NULL COMMENT '其它金额，单位：元',
  `file_url` text DEFAULT NULL COMMENT '附件地址',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from ErpPurchaseReturnDO';

-- Source: yudao-module-erp/src/main/java/cn/iocoder/yudao/module/erp/dal/dataobject/purchase/ErpPurchaseReturnItemDO.java
CREATE TABLE IF NOT EXISTS `erp_purchase_return_items` (
  `id` bigint NOT NULL COMMENT 'ERP 采购退货项 DO',
  `return_id` bigint DEFAULT NULL COMMENT '采购退货编号',
  `order_item_id` bigint DEFAULT NULL COMMENT '采购订单项编号 目的：方便更新关联的采购订单项的退货数量',
  `warehouse_id` bigint DEFAULT NULL COMMENT '仓库编号',
  `product_id` bigint DEFAULT NULL COMMENT '产品编号',
  `product_unit_id` bigint DEFAULT NULL COMMENT '产品单位单位',
  `product_price` decimal(24, 6) DEFAULT NULL COMMENT '产品单位单价，单位：元',
  `count` decimal(24, 6) DEFAULT NULL COMMENT '数量',
  `total_price` decimal(24, 6) DEFAULT NULL COMMENT '总价，单位：元 totalPrice = productPrice * count',
  `tax_percent` decimal(24, 6) DEFAULT NULL COMMENT '税率，百分比',
  `tax_price` decimal(24, 6) DEFAULT NULL COMMENT '税额，单位：元 taxPrice = totalPrice * taxPercent',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from ErpPurchaseReturnItemDO';

-- Source: yudao-module-erp/src/main/java/cn/iocoder/yudao/module/erp/dal/dataobject/sale/ErpSaleOrderDO.java
CREATE TABLE IF NOT EXISTS `erp_sale_order` (
  `id` bigint NOT NULL COMMENT 'ERP 销售订单 DO',
  `no` varchar(255) DEFAULT NULL COMMENT '销售订单号',
  `status` int DEFAULT NULL COMMENT '销售状态',
  `customer_id` bigint DEFAULT NULL COMMENT '客户编号',
  `account_id` bigint DEFAULT NULL COMMENT '结算账户编号',
  `sale_user_id` bigint DEFAULT NULL COMMENT '销售员编号 关联 AdminUserDO 的 id 字段',
  `order_time` datetime DEFAULT NULL COMMENT '下单时间',
  `total_count` decimal(24, 6) DEFAULT NULL COMMENT '合计数量',
  `total_price` decimal(24, 6) DEFAULT NULL COMMENT '最终合计价格，单位：元 totalPrice = totalProductPrice + totalTaxPrice - discountPrice',
  `total_product_price` decimal(24, 6) DEFAULT NULL COMMENT '合计产品价格，单位：元',
  `total_tax_price` decimal(24, 6) DEFAULT NULL COMMENT '合计税额，单位：元',
  `discount_percent` decimal(24, 6) DEFAULT NULL COMMENT '优惠率，百分比',
  `discount_price` decimal(24, 6) DEFAULT NULL COMMENT '优惠金额，单位：元 discountPrice = (totalProductPrice + totalTaxPrice) * discountPercent',
  `deposit_price` decimal(24, 6) DEFAULT NULL COMMENT '定金金额，单位：元',
  `file_url` text DEFAULT NULL COMMENT '附件地址',
  `remark` text DEFAULT NULL COMMENT '备注',
  `out_count` decimal(24, 6) DEFAULT NULL COMMENT '销售出库数量',
  `return_count` decimal(24, 6) DEFAULT NULL COMMENT '销售退货数量',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from ErpSaleOrderDO';

-- Source: yudao-module-erp/src/main/java/cn/iocoder/yudao/module/erp/dal/dataobject/sale/ErpSaleOrderItemDO.java
CREATE TABLE IF NOT EXISTS `erp_sale_order_items` (
  `id` bigint NOT NULL COMMENT 'ERP 销售订单项 DO',
  `order_id` bigint DEFAULT NULL COMMENT '销售订单编号',
  `product_id` bigint DEFAULT NULL COMMENT '产品编号',
  `product_unit_id` bigint DEFAULT NULL COMMENT '产品单位单位',
  `product_price` decimal(24, 6) DEFAULT NULL COMMENT '产品单位单价，单位：元',
  `count` decimal(24, 6) DEFAULT NULL COMMENT '数量',
  `total_price` decimal(24, 6) DEFAULT NULL COMMENT '总价，单位：元 totalPrice = productPrice * count',
  `tax_percent` decimal(24, 6) DEFAULT NULL COMMENT '税率，百分比',
  `tax_price` decimal(24, 6) DEFAULT NULL COMMENT '税额，单位：元 taxPrice = totalPrice * taxPercent',
  `remark` text DEFAULT NULL COMMENT '备注',
  `out_count` decimal(24, 6) DEFAULT NULL COMMENT '销售出库数量',
  `return_count` decimal(24, 6) DEFAULT NULL COMMENT '销售退货数量',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from ErpSaleOrderItemDO';

-- Source: yudao-module-erp/src/main/java/cn/iocoder/yudao/module/erp/dal/dataobject/sale/ErpSaleOutDO.java
CREATE TABLE IF NOT EXISTS `erp_sale_out` (
  `id` bigint NOT NULL COMMENT 'ERP 销售出库 DO',
  `no` varchar(255) DEFAULT NULL COMMENT '销售出库单号',
  `status` int DEFAULT NULL COMMENT '出库状态',
  `customer_id` bigint DEFAULT NULL COMMENT '客户编号',
  `account_id` bigint DEFAULT NULL COMMENT '结算账户编号',
  `sale_user_id` bigint DEFAULT NULL COMMENT '销售员编号 关联 AdminUserDO 的 id 字段',
  `out_time` datetime DEFAULT NULL COMMENT '出库时间',
  `order_id` bigint DEFAULT NULL COMMENT '销售订单编号',
  `order_no` varchar(255) DEFAULT NULL COMMENT '销售订单号',
  `total_count` decimal(24, 6) DEFAULT NULL COMMENT '合计数量',
  `total_price` decimal(24, 6) DEFAULT NULL COMMENT '最终合计价格，单位：元 totalPrice = totalProductPrice + totalTaxPrice - discountPrice + otherPrice',
  `receipt_price` decimal(24, 6) DEFAULT NULL COMMENT '已收款金额，单位：元',
  `total_product_price` decimal(24, 6) DEFAULT NULL COMMENT '合计产品价格，单位：元',
  `total_tax_price` decimal(24, 6) DEFAULT NULL COMMENT '合计税额，单位：元',
  `discount_percent` decimal(24, 6) DEFAULT NULL COMMENT '优惠率，百分比',
  `discount_price` decimal(24, 6) DEFAULT NULL COMMENT '优惠金额，单位：元 discountPrice = (totalProductPrice + totalTaxPrice) * discountPercent',
  `other_price` decimal(24, 6) DEFAULT NULL COMMENT '其它金额，单位：元',
  `file_url` text DEFAULT NULL COMMENT '附件地址',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from ErpSaleOutDO';

-- Source: yudao-module-erp/src/main/java/cn/iocoder/yudao/module/erp/dal/dataobject/sale/ErpSaleOutItemDO.java
CREATE TABLE IF NOT EXISTS `erp_sale_out_items` (
  `id` bigint NOT NULL COMMENT 'ERP 销售出库项 DO',
  `out_id` bigint DEFAULT NULL COMMENT '销售出库编号',
  `order_item_id` bigint DEFAULT NULL COMMENT '销售订单项编号 目的：方便更新关联的销售订单项的出库数量',
  `warehouse_id` bigint DEFAULT NULL COMMENT '仓库编号',
  `product_id` bigint DEFAULT NULL COMMENT '产品编号',
  `product_unit_id` bigint DEFAULT NULL COMMENT '产品单位单位',
  `product_price` decimal(24, 6) DEFAULT NULL COMMENT '产品单位单价，单位：元',
  `count` decimal(24, 6) DEFAULT NULL COMMENT '数量',
  `total_price` decimal(24, 6) DEFAULT NULL COMMENT '总价，单位：元 totalPrice = productPrice * count',
  `tax_percent` decimal(24, 6) DEFAULT NULL COMMENT '税率，百分比',
  `tax_price` decimal(24, 6) DEFAULT NULL COMMENT '税额，单位：元 taxPrice = totalPrice * taxPercent',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from ErpSaleOutItemDO';

-- Source: yudao-module-erp/src/main/java/cn/iocoder/yudao/module/erp/dal/dataobject/sale/ErpSaleReturnDO.java
CREATE TABLE IF NOT EXISTS `erp_sale_return` (
  `id` bigint NOT NULL COMMENT 'ERP 销售退货 DO',
  `no` varchar(255) DEFAULT NULL COMMENT '销售退货单号',
  `status` int DEFAULT NULL COMMENT '退货状态',
  `customer_id` bigint DEFAULT NULL COMMENT '客户编号',
  `account_id` bigint DEFAULT NULL COMMENT '结算账户编号',
  `sale_user_id` bigint DEFAULT NULL COMMENT '销售员编号 关联 AdminUserDO 的 id 字段',
  `return_time` datetime DEFAULT NULL COMMENT '退货时间',
  `order_id` bigint DEFAULT NULL COMMENT '销售订单编号',
  `order_no` varchar(255) DEFAULT NULL COMMENT '销售订单号',
  `total_count` decimal(24, 6) DEFAULT NULL COMMENT '合计数量',
  `total_price` decimal(24, 6) DEFAULT NULL COMMENT '最终合计价格，单位：元 totalPrice = totalProductPrice + totalTaxPrice - discountPrice + otherPrice',
  `refund_price` decimal(24, 6) DEFAULT NULL COMMENT '已退款金额，单位：元',
  `total_product_price` decimal(24, 6) DEFAULT NULL COMMENT '合计产品价格，单位：元',
  `total_tax_price` decimal(24, 6) DEFAULT NULL COMMENT '合计税额，单位：元',
  `discount_percent` decimal(24, 6) DEFAULT NULL COMMENT '优惠率，百分比',
  `discount_price` decimal(24, 6) DEFAULT NULL COMMENT '优惠金额，单位：元 discountPrice = (totalProductPrice + totalTaxPrice) * discountPercent',
  `other_price` decimal(24, 6) DEFAULT NULL COMMENT '其它金额，单位：元',
  `file_url` text DEFAULT NULL COMMENT '附件地址',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from ErpSaleReturnDO';

-- Source: yudao-module-erp/src/main/java/cn/iocoder/yudao/module/erp/dal/dataobject/sale/ErpSaleReturnItemDO.java
CREATE TABLE IF NOT EXISTS `erp_sale_return_items` (
  `id` bigint NOT NULL COMMENT 'ERP 销售退货项 DO',
  `return_id` bigint DEFAULT NULL COMMENT '销售退货编号',
  `order_item_id` bigint DEFAULT NULL COMMENT '销售订单项编号 目的：方便更新关联的销售订单项的退货数量',
  `warehouse_id` bigint DEFAULT NULL COMMENT '仓库编号',
  `product_id` bigint DEFAULT NULL COMMENT '产品编号',
  `product_unit_id` bigint DEFAULT NULL COMMENT '产品单位单位',
  `product_price` decimal(24, 6) DEFAULT NULL COMMENT '产品单位单价，单位：元',
  `count` decimal(24, 6) DEFAULT NULL COMMENT '数量',
  `total_price` decimal(24, 6) DEFAULT NULL COMMENT '总价，单位：元 totalPrice = productPrice * count',
  `tax_percent` decimal(24, 6) DEFAULT NULL COMMENT '税率，百分比',
  `tax_price` decimal(24, 6) DEFAULT NULL COMMENT '税额，单位：元 taxPrice = totalPrice * taxPercent',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from ErpSaleReturnItemDO';

-- Source: yudao-module-erp/src/main/java/cn/iocoder/yudao/module/erp/dal/dataobject/stock/ErpStockDO.java
CREATE TABLE IF NOT EXISTS `erp_stock` (
  `id` bigint NOT NULL COMMENT 'ERP 产品库存 DO',
  `product_id` bigint DEFAULT NULL COMMENT '产品编号',
  `warehouse_id` bigint DEFAULT NULL COMMENT '仓库编号',
  `count` decimal(24, 6) DEFAULT NULL COMMENT '库存数量',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from ErpStockDO';

-- Source: yudao-module-erp/src/main/java/cn/iocoder/yudao/module/erp/dal/dataobject/stock/ErpStockCheckDO.java
CREATE TABLE IF NOT EXISTS `erp_stock_check` (
  `id` bigint NOT NULL COMMENT 'ERP 库存盘点单 DO',
  `no` varchar(255) DEFAULT NULL COMMENT '盘点单号',
  `check_time` datetime DEFAULT NULL COMMENT '盘点时间',
  `total_count` decimal(24, 6) DEFAULT NULL COMMENT '合计数量',
  `total_price` decimal(24, 6) DEFAULT NULL COMMENT '合计金额，单位：元',
  `status` int DEFAULT NULL COMMENT '状态',
  `remark` text DEFAULT NULL COMMENT '备注',
  `file_url` text DEFAULT NULL COMMENT '附件 URL',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from ErpStockCheckDO';

-- Source: yudao-module-erp/src/main/java/cn/iocoder/yudao/module/erp/dal/dataobject/stock/ErpStockCheckItemDO.java
CREATE TABLE IF NOT EXISTS `erp_stock_check_item` (
  `id` bigint NOT NULL COMMENT 'ERP 库存盘点单项 DO',
  `check_id` bigint DEFAULT NULL COMMENT '盘点编号',
  `warehouse_id` bigint DEFAULT NULL COMMENT '仓库编号',
  `product_id` bigint DEFAULT NULL COMMENT '产品编号',
  `product_unit_id` bigint DEFAULT NULL COMMENT '产品单位编号',
  `product_price` decimal(24, 6) DEFAULT NULL COMMENT '产品单价',
  `stock_count` decimal(24, 6) DEFAULT NULL COMMENT '账面数量（当前库存）',
  `actual_count` decimal(24, 6) DEFAULT NULL COMMENT '实际数量（实际库存）',
  `count` decimal(24, 6) DEFAULT NULL COMMENT '盈亏数量 count = stockCount - actualCount',
  `total_price` decimal(24, 6) DEFAULT NULL COMMENT '合计金额，单位：元',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from ErpStockCheckItemDO';

-- Source: yudao-module-erp/src/main/java/cn/iocoder/yudao/module/erp/dal/dataobject/stock/ErpStockInDO.java
CREATE TABLE IF NOT EXISTS `erp_stock_in` (
  `id` bigint NOT NULL COMMENT 'ERP 其它入库单 DO',
  `no` varchar(255) DEFAULT NULL COMMENT '入库单号',
  `supplier_id` bigint DEFAULT NULL COMMENT '供应商编号',
  `in_time` datetime DEFAULT NULL COMMENT '入库时间',
  `total_count` decimal(24, 6) DEFAULT NULL COMMENT '合计数量',
  `total_price` decimal(24, 6) DEFAULT NULL COMMENT '合计金额，单位：元',
  `status` int DEFAULT NULL COMMENT '状态',
  `remark` text DEFAULT NULL COMMENT '备注',
  `file_url` text DEFAULT NULL COMMENT '附件 URL',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from ErpStockInDO';

-- Source: yudao-module-erp/src/main/java/cn/iocoder/yudao/module/erp/dal/dataobject/stock/ErpStockInItemDO.java
CREATE TABLE IF NOT EXISTS `erp_stock_in_item` (
  `id` bigint NOT NULL COMMENT 'ERP 其它入库单项 DO',
  `in_id` bigint DEFAULT NULL COMMENT '入库编号',
  `warehouse_id` bigint DEFAULT NULL COMMENT '仓库编号',
  `product_id` bigint DEFAULT NULL COMMENT '产品编号',
  `product_unit_id` bigint DEFAULT NULL COMMENT '产品单位编号',
  `product_price` decimal(24, 6) DEFAULT NULL COMMENT '产品单价',
  `count` decimal(24, 6) DEFAULT NULL COMMENT '产品数量',
  `total_price` decimal(24, 6) DEFAULT NULL COMMENT '合计金额，单位：元',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from ErpStockInItemDO';

-- Source: yudao-module-erp/src/main/java/cn/iocoder/yudao/module/erp/dal/dataobject/stock/ErpStockMoveDO.java
CREATE TABLE IF NOT EXISTS `erp_stock_move` (
  `id` bigint NOT NULL COMMENT 'ERP 库存调拨单 DO',
  `no` varchar(255) DEFAULT NULL COMMENT '调拨单号',
  `move_time` datetime DEFAULT NULL COMMENT '调拨时间',
  `total_count` decimal(24, 6) DEFAULT NULL COMMENT '合计数量',
  `total_price` decimal(24, 6) DEFAULT NULL COMMENT '合计金额，单位：元',
  `status` int DEFAULT NULL COMMENT '状态',
  `remark` text DEFAULT NULL COMMENT '备注',
  `file_url` text DEFAULT NULL COMMENT '附件 URL',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from ErpStockMoveDO';

-- Source: yudao-module-erp/src/main/java/cn/iocoder/yudao/module/erp/dal/dataobject/stock/ErpStockMoveItemDO.java
CREATE TABLE IF NOT EXISTS `erp_stock_move_item` (
  `id` bigint NOT NULL COMMENT 'ERP 库存调拨单项 DO',
  `move_id` bigint DEFAULT NULL COMMENT '调拨编号',
  `from_warehouse_id` bigint DEFAULT NULL COMMENT '调出仓库编号',
  `to_warehouse_id` bigint DEFAULT NULL COMMENT '调入仓库编号',
  `product_id` bigint DEFAULT NULL COMMENT '产品编号',
  `product_unit_id` bigint DEFAULT NULL COMMENT '产品单位编号',
  `product_price` decimal(24, 6) DEFAULT NULL COMMENT '产品单价',
  `count` decimal(24, 6) DEFAULT NULL COMMENT '产品数量',
  `total_price` decimal(24, 6) DEFAULT NULL COMMENT '合计金额，单位：元',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from ErpStockMoveItemDO';

-- Source: yudao-module-erp/src/main/java/cn/iocoder/yudao/module/erp/dal/dataobject/stock/ErpStockOutDO.java
CREATE TABLE IF NOT EXISTS `erp_stock_out` (
  `id` bigint NOT NULL COMMENT 'ERP 其它出库单 DO',
  `no` varchar(255) DEFAULT NULL COMMENT '出库单号',
  `customer_id` bigint DEFAULT NULL COMMENT '客户编号 TODO 芋艿：待关联',
  `out_time` datetime DEFAULT NULL COMMENT '出库时间',
  `total_count` decimal(24, 6) DEFAULT NULL COMMENT '合计数量',
  `total_price` decimal(24, 6) DEFAULT NULL COMMENT '合计金额，单位：元',
  `status` int DEFAULT NULL COMMENT '状态',
  `remark` text DEFAULT NULL COMMENT '备注',
  `file_url` text DEFAULT NULL COMMENT '附件 URL',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from ErpStockOutDO';

-- Source: yudao-module-erp/src/main/java/cn/iocoder/yudao/module/erp/dal/dataobject/stock/ErpStockOutItemDO.java
CREATE TABLE IF NOT EXISTS `erp_stock_out_item` (
  `id` bigint NOT NULL COMMENT 'ERP 其它出库单项 DO',
  `out_id` bigint DEFAULT NULL COMMENT '出库编号',
  `warehouse_id` bigint DEFAULT NULL COMMENT '仓库编号',
  `product_id` bigint DEFAULT NULL COMMENT '产品编号',
  `product_unit_id` bigint DEFAULT NULL COMMENT '产品单位编号',
  `product_price` decimal(24, 6) DEFAULT NULL COMMENT '产品单价',
  `count` decimal(24, 6) DEFAULT NULL COMMENT '产品数量',
  `total_price` decimal(24, 6) DEFAULT NULL COMMENT '合计金额，单位：元',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from ErpStockOutItemDO';

-- Source: yudao-module-erp/src/main/java/cn/iocoder/yudao/module/erp/dal/dataobject/stock/ErpStockRecordDO.java
CREATE TABLE IF NOT EXISTS `erp_stock_record` (
  `id` bigint NOT NULL COMMENT 'ERP 产品库存明细 DO',
  `product_id` bigint DEFAULT NULL COMMENT '产品编号',
  `warehouse_id` bigint DEFAULT NULL COMMENT '仓库编号',
  `count` decimal(24, 6) DEFAULT NULL COMMENT '出入库数量 正数，表示入库；负数，表示出库',
  `total_count` decimal(24, 6) DEFAULT NULL COMMENT '总库存量 出入库之后，目前的库存量',
  `biz_type` int DEFAULT NULL COMMENT '业务类型',
  `biz_id` bigint DEFAULT NULL COMMENT '业务编号',
  `biz_item_id` bigint DEFAULT NULL COMMENT '业务项编号',
  `biz_no` varchar(255) DEFAULT NULL COMMENT '业务单号',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from ErpStockRecordDO';

-- Source: yudao-module-erp/src/main/java/cn/iocoder/yudao/module/erp/dal/dataobject/purchase/ErpSupplierDO.java
CREATE TABLE IF NOT EXISTS `erp_supplier` (
  `id` bigint NOT NULL COMMENT 'ERP 供应商 DO',
  `name` varchar(255) DEFAULT NULL COMMENT '供应商名称',
  `contact` varchar(255) DEFAULT NULL COMMENT '联系人',
  `mobile` varchar(255) DEFAULT NULL COMMENT '手机号码',
  `telephone` varchar(255) DEFAULT NULL COMMENT '联系电话',
  `email` varchar(255) DEFAULT NULL COMMENT '电子邮箱',
  `fax` varchar(255) DEFAULT NULL COMMENT '传真',
  `remark` text DEFAULT NULL COMMENT '备注',
  `status` int DEFAULT NULL COMMENT '开启状态',
  `sort` int DEFAULT NULL COMMENT '排序',
  `tax_no` varchar(255) DEFAULT NULL COMMENT '纳税人识别号',
  `tax_percent` decimal(24, 6) DEFAULT NULL COMMENT '税率',
  `bank_name` varchar(255) DEFAULT NULL COMMENT '开户行',
  `bank_account` varchar(255) DEFAULT NULL COMMENT '开户账号',
  `bank_address` text DEFAULT NULL COMMENT '开户地址',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from ErpSupplierDO';

-- Source: yudao-module-erp/src/main/java/cn/iocoder/yudao/module/erp/dal/dataobject/stock/ErpWarehouseDO.java
CREATE TABLE IF NOT EXISTS `erp_warehouse` (
  `id` bigint NOT NULL COMMENT 'ERP 仓库 DO',
  `name` varchar(255) DEFAULT NULL COMMENT '仓库名称',
  `address` text DEFAULT NULL COMMENT '仓库地址',
  `sort` bigint DEFAULT NULL COMMENT '排序',
  `remark` text DEFAULT NULL COMMENT '备注',
  `principal` varchar(255) DEFAULT NULL COMMENT '负责人',
  `warehouse_price` decimal(24, 6) DEFAULT NULL COMMENT '仓储费，单位：元',
  `truckage_price` decimal(24, 6) DEFAULT NULL COMMENT '搬运费，单位：元',
  `status` int DEFAULT NULL COMMENT '开启状态',
  `default_status` bit(1) DEFAULT NULL COMMENT '是否默认',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from ErpWarehouseDO';

