-- Auto-generated from current source DO classes.
-- Module: wms
-- Generated at: 2026-06-19T13:16:05.147Z
-- Review before importing. This is inferred DDL, not official production SQL.
SET NAMES utf8mb4;
-- Source: yudao-module-wms/src/main/java/cn/iocoder/yudao/module/wms/dal/dataobject/order/check/WmsCheckOrderDO.java
CREATE TABLE IF NOT EXISTS `wms_check_order` (
  `id` bigint NOT NULL COMMENT 'WMS 盘库单 DO',
  `no` varchar(255) DEFAULT NULL COMMENT '盘库单号',
  `order_time` datetime DEFAULT NULL COMMENT '单据日期',
  `status` int DEFAULT NULL COMMENT '盘库状态',
  `remark` text DEFAULT NULL COMMENT '备注',
  `warehouse_id` bigint DEFAULT NULL COMMENT '仓库编号',
  `total_quantity` decimal(24, 6) DEFAULT NULL COMMENT '盈亏数量（实盘数量 - 账面数量）',
  `total_price` decimal(24, 6) DEFAULT NULL COMMENT '总金额（账面数量 * 单价）',
  `actual_price` decimal(24, 6) DEFAULT NULL COMMENT '实际金额（实盘数量 * 单价）',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from WmsCheckOrderDO';

-- Source: yudao-module-wms/src/main/java/cn/iocoder/yudao/module/wms/dal/dataobject/order/check/WmsCheckOrderDetailDO.java
CREATE TABLE IF NOT EXISTS `wms_check_order_detail` (
  `id` bigint NOT NULL COMMENT 'WMS 盘库单明细 DO',
  `order_id` bigint DEFAULT NULL COMMENT '盘库单编号',
  `sku_id` bigint DEFAULT NULL COMMENT '商品 SKU 编号',
  `warehouse_id` bigint DEFAULT NULL COMMENT '仓库编号',
  `inventory_id` bigint DEFAULT NULL COMMENT '库存编号',
  `receipt_time` datetime DEFAULT NULL COMMENT '入库时间',
  `quantity` decimal(24, 6) DEFAULT NULL COMMENT '账面数量',
  `check_quantity` decimal(24, 6) DEFAULT NULL COMMENT '实盘数量',
  `price` decimal(24, 6) DEFAULT NULL COMMENT '单价',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from WmsCheckOrderDetailDO';

-- Source: yudao-module-wms/src/main/java/cn/iocoder/yudao/module/wms/dal/dataobject/inventory/WmsInventoryDO.java
CREATE TABLE IF NOT EXISTS `wms_inventory` (
  `id` bigint NOT NULL COMMENT 'WMS 库存 DO',
  `sku_id` bigint DEFAULT NULL COMMENT '商品 SKU 编号',
  `warehouse_id` bigint DEFAULT NULL COMMENT '仓库编号',
  `quantity` decimal(24, 6) DEFAULT NULL COMMENT '库存数量',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from WmsInventoryDO';

-- Source: yudao-module-wms/src/main/java/cn/iocoder/yudao/module/wms/dal/dataobject/inventory/WmsInventoryHistoryDO.java
CREATE TABLE IF NOT EXISTS `wms_inventory_history` (
  `id` bigint NOT NULL COMMENT 'WMS 库存流水 DO',
  `warehouse_id` bigint DEFAULT NULL COMMENT '仓库编号',
  `sku_id` bigint DEFAULT NULL COMMENT '商品 SKU 编号',
  `quantity` decimal(24, 6) DEFAULT NULL COMMENT '库存变化数量',
  `before_quantity` decimal(24, 6) DEFAULT NULL COMMENT '变化前库存数量',
  `after_quantity` decimal(24, 6) DEFAULT NULL COMMENT '变化后库存数量',
  `price` decimal(24, 6) DEFAULT NULL COMMENT '单价',
  `total_price` decimal(24, 6) DEFAULT NULL COMMENT '库存变化金额',
  `remark` text DEFAULT NULL COMMENT '备注',
  `order_id` bigint DEFAULT NULL COMMENT '单据编号',
  `order_no` varchar(255) DEFAULT NULL COMMENT '单据号',
  `order_type` int DEFAULT NULL COMMENT '单据类型',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from WmsInventoryHistoryDO';

-- Source: yudao-module-wms/src/main/java/cn/iocoder/yudao/module/wms/dal/dataobject/md/item/WmsItemDO.java
CREATE TABLE IF NOT EXISTS `wms_item` (
  `id` bigint NOT NULL COMMENT 'WMS 商品 DO',
  `code` varchar(255) DEFAULT NULL COMMENT '商品编号',
  `name` varchar(255) DEFAULT NULL COMMENT '商品名称',
  `unit` varchar(255) DEFAULT NULL COMMENT '单位',
  `category_id` bigint DEFAULT NULL COMMENT '商品分类编号',
  `brand_id` bigint DEFAULT NULL COMMENT '商品品牌编号',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from WmsItemDO';

-- Source: yudao-module-wms/src/main/java/cn/iocoder/yudao/module/wms/dal/dataobject/md/item/WmsItemBrandDO.java
CREATE TABLE IF NOT EXISTS `wms_item_brand` (
  `id` bigint NOT NULL COMMENT 'WMS 商品品牌 DO',
  `code` varchar(255) DEFAULT NULL COMMENT '品牌编号',
  `name` varchar(255) DEFAULT NULL COMMENT '品牌名称',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from WmsItemBrandDO';

-- Source: yudao-module-wms/src/main/java/cn/iocoder/yudao/module/wms/dal/dataobject/md/item/WmsItemCategoryDO.java
CREATE TABLE IF NOT EXISTS `wms_item_category` (
  `id` bigint NOT NULL COMMENT 'WMS 商品分类 DO',
  `parent_id` bigint DEFAULT NULL COMMENT '父级编号',
  `code` varchar(255) DEFAULT NULL COMMENT '分类编号',
  `name` varchar(255) DEFAULT NULL COMMENT '分类名称',
  `sort` int DEFAULT NULL COMMENT '排序',
  `status` int DEFAULT NULL COMMENT '状态',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from WmsItemCategoryDO';

-- Source: yudao-module-wms/src/main/java/cn/iocoder/yudao/module/wms/dal/dataobject/md/item/WmsItemSkuDO.java
CREATE TABLE IF NOT EXISTS `wms_item_sku` (
  `id` bigint NOT NULL COMMENT 'WMS 商品 SKU DO',
  `name` varchar(255) DEFAULT NULL COMMENT '规格名称',
  `item_id` bigint DEFAULT NULL COMMENT '商品编号',
  `bar_code` varchar(255) DEFAULT NULL COMMENT '条码',
  `code` varchar(255) DEFAULT NULL COMMENT '规格编号',
  `length` decimal(24, 6) DEFAULT NULL COMMENT '长，单位 cm',
  `width` decimal(24, 6) DEFAULT NULL COMMENT '宽，单位 cm',
  `height` decimal(24, 6) DEFAULT NULL COMMENT '高，单位 cm',
  `gross_weight` decimal(24, 6) DEFAULT NULL COMMENT '毛重，单位 kg',
  `net_weight` decimal(24, 6) DEFAULT NULL COMMENT '净重，单位 kg',
  `cost_price` decimal(24, 6) DEFAULT NULL COMMENT '成本价，单位元',
  `selling_price` decimal(24, 6) DEFAULT NULL COMMENT '销售价，单位元',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from WmsItemSkuDO';

-- Source: yudao-module-wms/src/main/java/cn/iocoder/yudao/module/wms/dal/dataobject/md/merchant/WmsMerchantDO.java
CREATE TABLE IF NOT EXISTS `wms_merchant` (
  `id` bigint NOT NULL COMMENT 'WMS 往来企业 DO',
  `code` varchar(255) DEFAULT NULL COMMENT '往来企业编号',
  `name` varchar(255) DEFAULT NULL COMMENT '往来企业名称',
  `type` int DEFAULT NULL COMMENT '往来企业类型',
  `level` varchar(255) DEFAULT NULL COMMENT '级别',
  `bank_name` varchar(255) DEFAULT NULL COMMENT '开户行',
  `bank_account` varchar(255) DEFAULT NULL COMMENT '银行账户',
  `address` text DEFAULT NULL COMMENT '地址',
  `mobile` varchar(255) DEFAULT NULL COMMENT '手机号',
  `telephone` varchar(255) DEFAULT NULL COMMENT '座机号',
  `contact` varchar(255) DEFAULT NULL COMMENT '联系人',
  `email` varchar(255) DEFAULT NULL COMMENT 'Email',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from WmsMerchantDO';

-- Source: yudao-module-wms/src/main/java/cn/iocoder/yudao/module/wms/dal/dataobject/order/movement/WmsMovementOrderDO.java
CREATE TABLE IF NOT EXISTS `wms_movement_order` (
  `id` bigint NOT NULL COMMENT 'WMS 移库单 DO',
  `no` varchar(255) DEFAULT NULL COMMENT '移库单号',
  `order_time` datetime DEFAULT NULL COMMENT '单据日期',
  `status` int DEFAULT NULL COMMENT '移库状态',
  `remark` text DEFAULT NULL COMMENT '备注',
  `source_warehouse_id` bigint DEFAULT NULL COMMENT '来源仓库编号',
  `target_warehouse_id` bigint DEFAULT NULL COMMENT '目标仓库编号',
  `total_quantity` decimal(24, 6) DEFAULT NULL COMMENT '总数量',
  `total_price` decimal(24, 6) DEFAULT NULL COMMENT '总金额',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from WmsMovementOrderDO';

-- Source: yudao-module-wms/src/main/java/cn/iocoder/yudao/module/wms/dal/dataobject/order/movement/WmsMovementOrderDetailDO.java
CREATE TABLE IF NOT EXISTS `wms_movement_order_detail` (
  `id` bigint NOT NULL COMMENT 'WMS 移库单明细 DO',
  `order_id` bigint DEFAULT NULL COMMENT '移库单编号',
  `sku_id` bigint DEFAULT NULL COMMENT '商品 SKU 编号',
  `source_warehouse_id` bigint DEFAULT NULL COMMENT '来源仓库编号',
  `target_warehouse_id` bigint DEFAULT NULL COMMENT '目标仓库编号',
  `quantity` decimal(24, 6) DEFAULT NULL COMMENT '移库数量',
  `price` decimal(24, 6) DEFAULT NULL COMMENT '单价',
  `total_price` decimal(24, 6) DEFAULT NULL COMMENT '行金额（数量 * 单价）',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from WmsMovementOrderDetailDO';

-- Source: yudao-module-wms/src/main/java/cn/iocoder/yudao/module/wms/dal/dataobject/order/receipt/WmsReceiptOrderDO.java
CREATE TABLE IF NOT EXISTS `wms_receipt_order` (
  `id` bigint NOT NULL COMMENT 'WMS 入库单 DO',
  `no` varchar(255) DEFAULT NULL COMMENT '入库单号',
  `type` int DEFAULT NULL COMMENT '入库类型',
  `order_time` datetime DEFAULT NULL COMMENT '单据日期',
  `status` int DEFAULT NULL COMMENT '入库状态',
  `biz_order_no` varchar(255) DEFAULT NULL COMMENT '业务订单号',
  `merchant_id` bigint DEFAULT NULL COMMENT '供应商编号',
  `remark` text DEFAULT NULL COMMENT '备注',
  `warehouse_id` bigint DEFAULT NULL COMMENT '仓库编号',
  `total_quantity` decimal(24, 6) DEFAULT NULL COMMENT '总数量',
  `total_price` decimal(24, 6) DEFAULT NULL COMMENT '总金额',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from WmsReceiptOrderDO';

-- Source: yudao-module-wms/src/main/java/cn/iocoder/yudao/module/wms/dal/dataobject/order/receipt/WmsReceiptOrderDetailDO.java
CREATE TABLE IF NOT EXISTS `wms_receipt_order_detail` (
  `id` bigint NOT NULL COMMENT 'WMS 入库单明细 DO',
  `order_id` bigint DEFAULT NULL COMMENT '入库单编号',
  `sku_id` bigint DEFAULT NULL COMMENT '商品 SKU 编号',
  `warehouse_id` bigint DEFAULT NULL COMMENT '仓库编号',
  `quantity` decimal(24, 6) DEFAULT NULL COMMENT '入库数量',
  `price` decimal(24, 6) DEFAULT NULL COMMENT '单价',
  `total_price` decimal(24, 6) DEFAULT NULL COMMENT '行金额（数量 * 单价）',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from WmsReceiptOrderDetailDO';

-- Source: yudao-module-wms/src/main/java/cn/iocoder/yudao/module/wms/dal/dataobject/order/shipment/WmsShipmentOrderDO.java
CREATE TABLE IF NOT EXISTS `wms_shipment_order` (
  `id` bigint NOT NULL COMMENT 'WMS 出库单 DO',
  `no` varchar(255) DEFAULT NULL COMMENT '出库单号',
  `type` int DEFAULT NULL COMMENT '出库类型',
  `order_time` datetime DEFAULT NULL COMMENT '单据日期',
  `status` int DEFAULT NULL COMMENT '出库状态',
  `biz_order_no` varchar(255) DEFAULT NULL COMMENT '业务订单号',
  `merchant_id` bigint DEFAULT NULL COMMENT '客户编号',
  `remark` text DEFAULT NULL COMMENT '备注',
  `warehouse_id` bigint DEFAULT NULL COMMENT '仓库编号',
  `total_quantity` decimal(24, 6) DEFAULT NULL COMMENT '总数量',
  `total_price` decimal(24, 6) DEFAULT NULL COMMENT '总金额',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from WmsShipmentOrderDO';

-- Source: yudao-module-wms/src/main/java/cn/iocoder/yudao/module/wms/dal/dataobject/order/shipment/WmsShipmentOrderDetailDO.java
CREATE TABLE IF NOT EXISTS `wms_shipment_order_detail` (
  `id` bigint NOT NULL COMMENT 'WMS 出库单明细 DO',
  `order_id` bigint DEFAULT NULL COMMENT '出库单编号',
  `sku_id` bigint DEFAULT NULL COMMENT '商品 SKU 编号',
  `warehouse_id` bigint DEFAULT NULL COMMENT '仓库编号',
  `quantity` decimal(24, 6) DEFAULT NULL COMMENT '出库数量',
  `price` decimal(24, 6) DEFAULT NULL COMMENT '单价',
  `total_price` decimal(24, 6) DEFAULT NULL COMMENT '行金额（数量 * 单价）',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from WmsShipmentOrderDetailDO';

-- Source: yudao-module-wms/src/main/java/cn/iocoder/yudao/module/wms/dal/dataobject/md/warehouse/WmsWarehouseDO.java
CREATE TABLE IF NOT EXISTS `wms_warehouse` (
  `id` bigint NOT NULL COMMENT 'WMS 仓库 DO',
  `code` varchar(255) DEFAULT NULL COMMENT '仓库编号',
  `name` varchar(255) DEFAULT NULL COMMENT '名称',
  `remark` text DEFAULT NULL COMMENT '备注',
  `sort` int DEFAULT NULL COMMENT '排序',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from WmsWarehouseDO';

