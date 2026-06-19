-- Auto-generated from current source DO classes.
-- Module: mall
-- Generated at: 2026-06-19T13:16:05.142Z
-- Review before importing. This is inferred DDL, not official production SQL.
SET NAMES utf8mb4;
-- Source: yudao-module-mall/yudao-module-product/src/main/java/cn/iocoder/yudao/module/product/dal/dataobject/brand/ProductBrandDO.java
CREATE TABLE IF NOT EXISTS `product_brand` (
  `id` bigint NOT NULL COMMENT '商品品牌 DO',
  `name` varchar(255) DEFAULT NULL COMMENT '品牌名称',
  `pic_url` text DEFAULT NULL COMMENT '品牌图片',
  `sort` int DEFAULT NULL COMMENT '品牌排序',
  `description` text DEFAULT NULL COMMENT '品牌描述',
  `status` int DEFAULT NULL COMMENT '状态',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from ProductBrandDO';

-- Source: yudao-module-mall/yudao-module-product/src/main/java/cn/iocoder/yudao/module/product/dal/dataobject/history/ProductBrowseHistoryDO.java
CREATE TABLE IF NOT EXISTS `product_browse_history` (
  `id` bigint NOT NULL COMMENT '商品浏览记录 DO',
  `spu_id` bigint DEFAULT NULL COMMENT '商品 SPU 编号',
  `user_id` bigint DEFAULT NULL COMMENT '用户编号',
  `user_deleted` bit(1) DEFAULT NULL COMMENT '用户是否删除',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from ProductBrowseHistoryDO';

-- Source: yudao-module-mall/yudao-module-product/src/main/java/cn/iocoder/yudao/module/product/dal/dataobject/category/ProductCategoryDO.java
CREATE TABLE IF NOT EXISTS `product_category` (
  `id` bigint NOT NULL COMMENT '商品分类 DO',
  `parent_id` bigint DEFAULT NULL COMMENT '父分类编号',
  `name` varchar(255) DEFAULT NULL COMMENT '分类名称',
  `pic_url` text DEFAULT NULL COMMENT '移动端分类图 建议 180*180 分辨率',
  `sort` int DEFAULT NULL COMMENT '分类排序',
  `status` int DEFAULT NULL COMMENT '开启状态',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from ProductCategoryDO';

-- Source: yudao-module-mall/yudao-module-product/src/main/java/cn/iocoder/yudao/module/product/dal/dataobject/comment/ProductCommentDO.java
CREATE TABLE IF NOT EXISTS `product_comment` (
  `id` bigint NOT NULL COMMENT '商品评论 DO',
  `user_id` bigint DEFAULT NULL COMMENT '评价人的用户编号 关联 MemberUserDO 的 id 编号',
  `user_nickname` varchar(255) DEFAULT NULL COMMENT '评价人名称',
  `user_avatar` varchar(512) DEFAULT NULL COMMENT '评价人头像',
  `anonymous` bit(1) DEFAULT NULL COMMENT '是否匿名',
  `order_id` bigint DEFAULT NULL COMMENT '交易订单编号 关联 TradeOrderDO 的 id 编号',
  `order_item_id` bigint DEFAULT NULL COMMENT '交易订单项编号 关联 TradeOrderItemDO 的 id 编号',
  `spu_id` bigint DEFAULT NULL COMMENT '商品 SPU 编号',
  `spu_name` varchar(255) DEFAULT NULL COMMENT '商品 SPU 名称',
  `sku_id` bigint DEFAULT NULL COMMENT '商品 SKU 编号',
  `sku_pic_url` text DEFAULT NULL COMMENT '商品 SKU 图片地址',
  `sku_properties` json DEFAULT NULL COMMENT '属性数组，JSON 格式',
  `visible` bit(1) DEFAULT NULL COMMENT '是否可见 true:显示 false:隐藏',
  `scores` int DEFAULT NULL COMMENT '评分星级 1-5 分',
  `description_scores` int DEFAULT NULL COMMENT '描述星级 1-5 星',
  `benefit_scores` int DEFAULT NULL COMMENT '服务星级 1-5 星',
  `content` text DEFAULT NULL COMMENT '评论内容',
  `pic_urls` json DEFAULT NULL COMMENT '评论图片地址数组',
  `reply_status` bit(1) DEFAULT NULL COMMENT '商家是否回复',
  `reply_user_id` bigint DEFAULT NULL COMMENT '回复管理员编号 关联 AdminUserDO 的 id 编号',
  `reply_content` text DEFAULT NULL COMMENT '商家回复内容',
  `reply_time` datetime DEFAULT NULL COMMENT '商家回复时间',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from ProductCommentDO';

-- Source: yudao-module-mall/yudao-module-product/src/main/java/cn/iocoder/yudao/module/product/dal/dataobject/favorite/ProductFavoriteDO.java
CREATE TABLE IF NOT EXISTS `product_favorite` (
  `id` bigint NOT NULL COMMENT '商品收藏 DO',
  `user_id` bigint DEFAULT NULL COMMENT '用户编号 关联 MemberUserDO 的 id 编号',
  `spu_id` bigint DEFAULT NULL COMMENT '商品 SPU 编号',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from ProductFavoriteDO';

-- Source: yudao-module-mall/yudao-module-product/src/main/java/cn/iocoder/yudao/module/product/dal/dataobject/property/ProductPropertyDO.java
CREATE TABLE IF NOT EXISTS `product_property` (
  `id` bigint NOT NULL COMMENT '商品属性项 DO',
  `name` varchar(255) DEFAULT NULL COMMENT '名称',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from ProductPropertyDO';

-- Source: yudao-module-mall/yudao-module-product/src/main/java/cn/iocoder/yudao/module/product/dal/dataobject/property/ProductPropertyValueDO.java
CREATE TABLE IF NOT EXISTS `product_property_value` (
  `id` bigint NOT NULL COMMENT '商品属性值 DO',
  `property_id` bigint DEFAULT NULL COMMENT '属性项的编号',
  `name` varchar(255) DEFAULT NULL COMMENT '名称',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from ProductPropertyValueDO';

-- Source: yudao-module-mall/yudao-module-product/src/main/java/cn/iocoder/yudao/module/product/dal/dataobject/sku/ProductSkuDO.java
CREATE TABLE IF NOT EXISTS `product_sku` (
  `id` bigint NOT NULL COMMENT '商品 SKU DO',
  `spu_id` bigint DEFAULT NULL COMMENT 'SPU 编号',
  `properties` json DEFAULT NULL COMMENT '属性数组，JSON 格式',
  `price` int DEFAULT NULL COMMENT '商品价格，单位：分',
  `market_price` int DEFAULT NULL COMMENT '市场价，单位：分',
  `cost_price` int DEFAULT NULL COMMENT '成本价，单位：分',
  `bar_code` varchar(255) DEFAULT NULL COMMENT '商品条码',
  `pic_url` text DEFAULT NULL COMMENT '图片地址',
  `stock` int DEFAULT NULL COMMENT '库存',
  `weight` decimal(24, 6) DEFAULT NULL COMMENT '商品重量，单位：kg 千克',
  `volume` decimal(24, 6) DEFAULT NULL COMMENT '商品体积，单位：m^3 平米',
  `first_brokerage_price` int DEFAULT NULL COMMENT '一级分销的佣金，单位：分',
  `second_brokerage_price` int DEFAULT NULL COMMENT '二级分销的佣金，单位：分',
  `sales_count` int DEFAULT NULL COMMENT '商品销量',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from ProductSkuDO';

-- Source: yudao-module-mall/yudao-module-product/src/main/java/cn/iocoder/yudao/module/product/dal/dataobject/spu/ProductSpuDO.java
CREATE TABLE IF NOT EXISTS `product_spu` (
  `id` bigint NOT NULL COMMENT '商品 SPU DO',
  `name` varchar(255) DEFAULT NULL COMMENT '商品名称',
  `keyword` varchar(255) DEFAULT NULL COMMENT '关键字',
  `introduction` varchar(255) DEFAULT NULL COMMENT '商品简介',
  `description` text DEFAULT NULL COMMENT '商品详情',
  `category_id` bigint DEFAULT NULL COMMENT '商品分类编号',
  `brand_id` bigint DEFAULT NULL COMMENT '商品品牌编号',
  `pic_url` text DEFAULT NULL COMMENT '商品封面图',
  `slider_pic_urls` json DEFAULT NULL COMMENT '商品轮播图',
  `sort` int DEFAULT NULL COMMENT '排序字段',
  `status` int DEFAULT NULL COMMENT '商品状态',
  `spec_type` bit(1) DEFAULT NULL COMMENT '规格类型 false - 单规格 true - 多规格',
  `price` int DEFAULT NULL COMMENT '商品价格，单位使用：分',
  `market_price` int DEFAULT NULL COMMENT '市场价，单位使用：分',
  `cost_price` int DEFAULT NULL COMMENT '成本价，单位使用：分',
  `stock` int DEFAULT NULL COMMENT '库存',
  `delivery_types` json DEFAULT NULL COMMENT '配送方式数组 对应 DeliveryTypeEnum 枚举',
  `delivery_template_id` bigint DEFAULT NULL COMMENT '物流配置模板编号 对应 TradeDeliveryExpressTemplateDO 的 id 编号',
  `give_integral` int DEFAULT NULL COMMENT '赠送积分',
  `sub_commission_type` bit(1) DEFAULT NULL COMMENT '分销类型 false - 默认 true - 自行设置',
  `sales_count` int DEFAULT NULL COMMENT '商品销量',
  `virtual_sales_count` int DEFAULT NULL COMMENT '虚拟销量',
  `browse_count` int DEFAULT NULL COMMENT '浏览量',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from ProductSpuDO';

-- Source: yudao-module-mall/yudao-module-statistics/src/main/java/cn/iocoder/yudao/module/statistics/dal/dataobject/product/ProductStatisticsDO.java
CREATE TABLE IF NOT EXISTS `product_statistics` (
  `id` bigint NOT NULL COMMENT '商品统计 DO',
  `time` date DEFAULT NULL COMMENT '统计日期',
  `spu_id` bigint DEFAULT NULL COMMENT '商品 SPU 编号',
  `browse_count` int DEFAULT NULL COMMENT '浏览量',
  `browse_user_count` int DEFAULT NULL COMMENT '访客量',
  `favorite_count` int DEFAULT NULL COMMENT '收藏数量',
  `cart_count` int DEFAULT NULL COMMENT '加购数量',
  `order_count` int DEFAULT NULL COMMENT '下单件数',
  `order_pay_count` int DEFAULT NULL COMMENT '支付件数',
  `order_pay_price` int DEFAULT NULL COMMENT '支付金额，单位：分',
  `after_sale_count` int DEFAULT NULL COMMENT '退款件数',
  `after_sale_refund_price` int DEFAULT NULL COMMENT '退款金额，单位：分',
  `browse_convert_percent` int DEFAULT NULL COMMENT '访客支付转化率（百分比）',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from ProductStatisticsDO';

-- Source: yudao-module-mall/yudao-module-promotion/src/main/java/cn/iocoder/yudao/module/promotion/dal/dataobject/article/ArticleDO.java
CREATE TABLE IF NOT EXISTS `promotion_article` (
  `id` bigint NOT NULL COMMENT '文章管理 DO',
  `category_id` bigint DEFAULT NULL COMMENT '分类编号 ArticleCategoryDO#id',
  `spu_id` bigint DEFAULT NULL COMMENT '关联商品编号 ProductSpuDO#id',
  `title` varchar(255) DEFAULT NULL COMMENT '文章标题',
  `author` varchar(255) DEFAULT NULL COMMENT '文章作者',
  `pic_url` text DEFAULT NULL COMMENT '文章封面图片地址',
  `introduction` varchar(255) DEFAULT NULL COMMENT '文章简介',
  `browse_count` int DEFAULT NULL COMMENT '浏览次数',
  `sort` int DEFAULT NULL COMMENT '排序',
  `status` int DEFAULT NULL COMMENT '状态',
  `recommend_hot` bit(1) DEFAULT NULL COMMENT '是否热门(小程序)',
  `recommend_banner` bit(1) DEFAULT NULL COMMENT '是否轮播图(小程序)',
  `content` text DEFAULT NULL COMMENT '文章内容',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from ArticleDO';

-- Source: yudao-module-mall/yudao-module-promotion/src/main/java/cn/iocoder/yudao/module/promotion/dal/dataobject/article/ArticleCategoryDO.java
CREATE TABLE IF NOT EXISTS `promotion_article_category` (
  `id` bigint NOT NULL COMMENT '文章分类 DO',
  `name` varchar(255) DEFAULT NULL COMMENT '文章分类名称',
  `pic_url` text DEFAULT NULL COMMENT '图标地址',
  `status` int DEFAULT NULL COMMENT '状态',
  `sort` int DEFAULT NULL COMMENT '排序',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from ArticleCategoryDO';

-- Source: yudao-module-mall/yudao-module-promotion/src/main/java/cn/iocoder/yudao/module/promotion/dal/dataobject/banner/BannerDO.java
CREATE TABLE IF NOT EXISTS `promotion_banner` (
  `id` bigint NOT NULL COMMENT 'banner DO',
  `title` varchar(255) DEFAULT NULL COMMENT '标题',
  `url` text DEFAULT NULL COMMENT '跳转链接',
  `pic_url` text DEFAULT NULL COMMENT '图片链接',
  `sort` int DEFAULT NULL COMMENT '排序',
  `status` int DEFAULT NULL,
  `position` int DEFAULT NULL,
  `memo` varchar(255) DEFAULT NULL COMMENT '备注',
  `browse_count` int DEFAULT NULL COMMENT '点击次数',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from BannerDO';

-- Source: yudao-module-mall/yudao-module-promotion/src/main/java/cn/iocoder/yudao/module/promotion/dal/dataobject/bargain/BargainActivityDO.java
CREATE TABLE IF NOT EXISTS `promotion_bargain_activity` (
  `id` bigint NOT NULL COMMENT '砍价活动 DO',
  `name` varchar(255) DEFAULT NULL COMMENT '砍价活动名称',
  `start_time` datetime DEFAULT NULL COMMENT '活动开始时间',
  `end_time` datetime DEFAULT NULL COMMENT '活动结束时间',
  `status` int DEFAULT NULL COMMENT '活动状态',
  `spu_id` bigint DEFAULT NULL COMMENT '商品 SPU 编号',
  `sku_id` bigint DEFAULT NULL COMMENT '商品 SKU 编号',
  `bargain_first_price` int DEFAULT NULL COMMENT '砍价起始价格，单位：分',
  `bargain_min_price` int DEFAULT NULL COMMENT '砍价底价，单位：分',
  `stock` int DEFAULT NULL COMMENT '砍价库存(剩余库存砍价时扣减)',
  `total_stock` int DEFAULT NULL COMMENT '砍价总库存',
  `help_max_count` int DEFAULT NULL COMMENT '砍价人数',
  `bargain_count` int DEFAULT NULL COMMENT '帮砍次数 单个活动，用户可以帮砍的次数。 例如说：帮砍次数为 1 时，A 和 B 同时将该活动链接发给 C，C 只能帮其中一个人砍价。',
  `total_limit_count` int DEFAULT NULL COMMENT '总限购数量',
  `random_min_price` int DEFAULT NULL COMMENT '用户每次砍价的最小金额，单位：分',
  `random_max_price` int DEFAULT NULL COMMENT '用户每次砍价的最大金额，单位：分',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from BargainActivityDO';

-- Source: yudao-module-mall/yudao-module-promotion/src/main/java/cn/iocoder/yudao/module/promotion/dal/dataobject/bargain/BargainHelpDO.java
CREATE TABLE IF NOT EXISTS `promotion_bargain_help` (
  `id` bigint NOT NULL COMMENT '砍价助力 DO',
  `activity_id` bigint DEFAULT NULL COMMENT '砍价活动编号',
  `record_id` bigint DEFAULT NULL COMMENT '砍价记录编号',
  `user_id` bigint DEFAULT NULL COMMENT '用户编号',
  `reduce_price` int DEFAULT NULL COMMENT '减少价格，单位：分',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from BargainHelpDO';

-- Source: yudao-module-mall/yudao-module-promotion/src/main/java/cn/iocoder/yudao/module/promotion/dal/dataobject/bargain/BargainRecordDO.java
CREATE TABLE IF NOT EXISTS `promotion_bargain_record` (
  `id` bigint NOT NULL COMMENT '砍价记录 DO TODO',
  `user_id` bigint DEFAULT NULL COMMENT '用户编号',
  `activity_id` bigint DEFAULT NULL COMMENT '砍价活动编号',
  `spu_id` bigint DEFAULT NULL COMMENT '商品 SPU 编号',
  `sku_id` bigint DEFAULT NULL COMMENT '商品 SKU 编号',
  `bargain_first_price` int DEFAULT NULL COMMENT '砍价起始价格，单位：分',
  `bargain_price` int DEFAULT NULL COMMENT '当前砍价，单位：分',
  `status` int DEFAULT NULL COMMENT '砍价状态 砍价成功的条件是：（2 选 1）',
  `end_time` datetime DEFAULT NULL COMMENT '结束时间',
  `order_id` bigint DEFAULT NULL COMMENT '订单编号',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from BargainRecordDO';

-- Source: yudao-module-mall/yudao-module-promotion/src/main/java/cn/iocoder/yudao/module/promotion/dal/dataobject/combination/CombinationActivityDO.java
CREATE TABLE IF NOT EXISTS `promotion_combination_activity` (
  `id` bigint NOT NULL COMMENT '拼团活动 DO',
  `name` varchar(255) DEFAULT NULL COMMENT '拼团名称',
  `spu_id` bigint DEFAULT NULL COMMENT '商品 SPU 编号 关联 ProductSpuDO 的 id',
  `total_limit_count` int DEFAULT NULL COMMENT '总限购数量',
  `single_limit_count` int DEFAULT NULL COMMENT '单次限购数量',
  `start_time` datetime DEFAULT NULL COMMENT '开始时间',
  `end_time` datetime DEFAULT NULL COMMENT '结束时间',
  `user_size` int DEFAULT NULL COMMENT '几人团',
  `virtual_group` bit(1) DEFAULT NULL COMMENT '虚拟成团',
  `status` int DEFAULT NULL COMMENT '活动状态',
  `limit_duration` int DEFAULT NULL COMMENT '限制时长（小时）',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from CombinationActivityDO';

-- Source: yudao-module-mall/yudao-module-promotion/src/main/java/cn/iocoder/yudao/module/promotion/dal/dataobject/combination/CombinationProductDO.java
CREATE TABLE IF NOT EXISTS `promotion_combination_product` (
  `id` bigint NOT NULL COMMENT '拼团商品 DO',
  `activity_id` bigint DEFAULT NULL COMMENT '拼团活动编号',
  `spu_id` bigint DEFAULT NULL COMMENT '商品 SPU 编号',
  `sku_id` bigint DEFAULT NULL COMMENT '商品 SKU 编号',
  `combination_price` int DEFAULT NULL COMMENT '拼团价格，单位分',
  `activity_status` int DEFAULT NULL COMMENT '拼团商品状态',
  `activity_start_time` datetime DEFAULT NULL COMMENT '活动开始时间点',
  `activity_end_time` datetime DEFAULT NULL COMMENT '活动结束时间点',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from CombinationProductDO';

-- Source: yudao-module-mall/yudao-module-promotion/src/main/java/cn/iocoder/yudao/module/promotion/dal/dataobject/combination/CombinationRecordDO.java
CREATE TABLE IF NOT EXISTS `promotion_combination_record` (
  `id` bigint NOT NULL COMMENT '拼团记录 DO 1. 用户参与拼团时，会创建一条记录',
  `activity_id` bigint DEFAULT NULL COMMENT '拼团活动编号',
  `combination_price` int DEFAULT NULL COMMENT '拼团商品单价',
  `spu_id` bigint DEFAULT NULL COMMENT 'SPU 编号',
  `spu_name` varchar(255) DEFAULT NULL COMMENT '商品名字',
  `pic_url` text DEFAULT NULL COMMENT '商品图片',
  `sku_id` bigint DEFAULT NULL COMMENT 'SKU 编号',
  `count` int DEFAULT NULL COMMENT '购买的商品数量',
  `user_id` bigint DEFAULT NULL COMMENT '用户编号',
  `nickname` varchar(255) DEFAULT NULL COMMENT '用户昵称',
  `avatar` varchar(512) DEFAULT NULL COMMENT '用户头像',
  `head_id` bigint DEFAULT NULL COMMENT '团长编号',
  `status` int DEFAULT NULL COMMENT '开团状态',
  `order_id` bigint DEFAULT NULL COMMENT '订单编号',
  `user_size` int DEFAULT NULL COMMENT '开团需要人数',
  `user_count` int DEFAULT NULL COMMENT '已加入拼团人数',
  `virtual_group` bit(1) DEFAULT NULL COMMENT '是否虚拟成团 默认为 false。',
  `expire_time` datetime DEFAULT NULL COMMENT '过期时间',
  `start_time` datetime DEFAULT NULL COMMENT '开始时间 (订单付款后开始的时间)',
  `end_time` datetime DEFAULT NULL COMMENT '结束时间（成团时间/失败时间）',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from CombinationRecordDO';

-- Source: yudao-module-mall/yudao-module-promotion/src/main/java/cn/iocoder/yudao/module/promotion/dal/dataobject/coupon/CouponDO.java
CREATE TABLE IF NOT EXISTS `promotion_coupon` (
  `id` bigint NOT NULL COMMENT '优惠劵 DO',
  `template_id` bigint DEFAULT NULL COMMENT '优惠劵模板编号',
  `name` varchar(255) DEFAULT NULL COMMENT '优惠劵名',
  `status` int DEFAULT NULL COMMENT '优惠码状态',
  `user_id` bigint DEFAULT NULL COMMENT '用户编号 关联 MemberUserDO 的 id 字段',
  `take_type` int DEFAULT NULL COMMENT '领取类型',
  `use_price` int DEFAULT NULL COMMENT '是否设置满多少金额可用，单位：分',
  `valid_start_time` datetime DEFAULT NULL COMMENT '生效开始时间',
  `valid_end_time` datetime DEFAULT NULL COMMENT '生效结束时间',
  `product_scope` int DEFAULT NULL COMMENT '商品范围',
  `product_scope_values` json DEFAULT NULL COMMENT '商品范围编号的数组',
  `discount_type` int DEFAULT NULL COMMENT '折扣类型',
  `discount_percent` int DEFAULT NULL COMMENT '折扣百分比',
  `discount_price` int DEFAULT NULL COMMENT '优惠金额，单位：分',
  `discount_limit_price` int DEFAULT NULL,
  `use_order_id` bigint DEFAULT NULL COMMENT '使用订单号',
  `use_time` datetime DEFAULT NULL COMMENT '使用时间',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from CouponDO';

-- Source: yudao-module-mall/yudao-module-promotion/src/main/java/cn/iocoder/yudao/module/promotion/dal/dataobject/coupon/CouponTemplateDO.java
CREATE TABLE IF NOT EXISTS `promotion_coupon_template` (
  `id` bigint NOT NULL COMMENT '优惠劵模板 DO',
  `name` varchar(255) DEFAULT NULL COMMENT '优惠劵名',
  `description` text DEFAULT NULL COMMENT '优惠券说明',
  `total_count` int DEFAULT NULL COMMENT '状态',
  `take_limit_count` int DEFAULT NULL COMMENT '每人限领个数 -1 - 则表示不限制',
  `take_type` int DEFAULT NULL COMMENT '领取方式',
  `use_price` int DEFAULT NULL COMMENT '是否设置满多少金额可用，单位：分 0 - 不限制 大于 0 - 多少金额可用',
  `product_scope` int DEFAULT NULL COMMENT '商品范围',
  `product_scope_values` json DEFAULT NULL COMMENT '商品范围编号的数组',
  `validity_type` int DEFAULT NULL COMMENT '生效日期类型',
  `valid_start_time` datetime DEFAULT NULL COMMENT '固定日期 - 生效开始时间',
  `valid_end_time` datetime DEFAULT NULL COMMENT '固定日期 - 生效结束时间',
  `fixed_start_term` int DEFAULT NULL COMMENT '领取日期 - 开始天数',
  `fixed_end_term` int DEFAULT NULL COMMENT '领取日期 - 结束天数',
  `discount_type` int DEFAULT NULL COMMENT '折扣类型',
  `discount_percent` int DEFAULT NULL COMMENT '折扣百分比 例如，80% 为 80',
  `discount_price` int DEFAULT NULL COMMENT '优惠金额，单位：分',
  `discount_limit_price` int DEFAULT NULL COMMENT '例如，折扣上限为 20 元，当使用 8 折优惠券，订单金额为 1000 元时，最高只可折扣 20 元，而非 80  元。',
  `take_count` int DEFAULT NULL COMMENT '领取优惠券的数量',
  `use_count` int DEFAULT NULL COMMENT '使用优惠券的次数',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from CouponTemplateDO';

-- Source: yudao-module-mall/yudao-module-promotion/src/main/java/cn/iocoder/yudao/module/promotion/dal/dataobject/discount/DiscountActivityDO.java
CREATE TABLE IF NOT EXISTS `promotion_discount_activity` (
  `id` bigint NOT NULL COMMENT '限时折扣活动 DO 一个商品，在指定时间段内，只能属于一个活动；',
  `name` varchar(255) DEFAULT NULL COMMENT '活动标题',
  `status` int DEFAULT NULL COMMENT '状态 活动被关闭后，不允许再次开启。',
  `start_time` datetime DEFAULT NULL COMMENT '开始时间',
  `end_time` datetime DEFAULT NULL COMMENT '结束时间',
  `remark` text DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from DiscountActivityDO';

-- Source: yudao-module-mall/yudao-module-promotion/src/main/java/cn/iocoder/yudao/module/promotion/dal/dataobject/discount/DiscountProductDO.java
CREATE TABLE IF NOT EXISTS `promotion_discount_product` (
  `id` bigint NOT NULL COMMENT '限时折扣商品 DO',
  `activity_id` bigint DEFAULT NULL COMMENT '限时折扣活动的编号',
  `spu_id` bigint DEFAULT NULL COMMENT '商品 SPU 编号 关联 ProductSpuDO 的 id 编号',
  `sku_id` bigint DEFAULT NULL COMMENT '商品 SKU 编号 关联 ProductSkuDO 的 id 编号',
  `discount_type` int DEFAULT NULL COMMENT '折扣类型',
  `discount_percent` int DEFAULT NULL COMMENT '折扣百分比 例如，80% 为 80',
  `discount_price` int DEFAULT NULL COMMENT '优惠金额，单位：分',
  `activity_name` varchar(255) DEFAULT NULL COMMENT '活动标题',
  `activity_status` int DEFAULT NULL COMMENT '活动状态',
  `activity_start_time` datetime DEFAULT NULL COMMENT '活动开始时间点',
  `activity_end_time` datetime DEFAULT NULL COMMENT '活动结束时间点',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from DiscountProductDO';

-- Source: yudao-module-mall/yudao-module-promotion/src/main/java/cn/iocoder/yudao/module/promotion/dal/dataobject/diy/DiyPageDO.java
CREATE TABLE IF NOT EXISTS `promotion_diy_page` (
  `id` bigint NOT NULL COMMENT '装修页面 DO',
  `template_id` bigint DEFAULT NULL COMMENT '装修模板编号',
  `name` varchar(255) DEFAULT NULL COMMENT '页面名称',
  `remark` text DEFAULT NULL COMMENT '备注',
  `preview_pic_urls` json DEFAULT NULL COMMENT '预览图，多个逗号分隔',
  `property` varchar(255) DEFAULT NULL COMMENT '页面属性，JSON 格式',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from DiyPageDO';

-- Source: yudao-module-mall/yudao-module-promotion/src/main/java/cn/iocoder/yudao/module/promotion/dal/dataobject/diy/DiyTemplateDO.java
CREATE TABLE IF NOT EXISTS `promotion_diy_template` (
  `id` bigint NOT NULL COMMENT '装修模板 DO',
  `name` varchar(255) DEFAULT NULL COMMENT '模板名称',
  `used` bit(1) DEFAULT NULL COMMENT '是否使用',
  `used_time` datetime DEFAULT NULL COMMENT '使用时间',
  `remark` text DEFAULT NULL COMMENT '备注',
  `preview_pic_urls` json DEFAULT NULL COMMENT '预览图',
  `property` varchar(255) DEFAULT NULL COMMENT 'uni-app 底部导航属性，JSON 格式',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from DiyTemplateDO';

-- Source: yudao-module-mall/yudao-module-promotion/src/main/java/cn/iocoder/yudao/module/promotion/dal/dataobject/kefu/KeFuConversationDO.java
CREATE TABLE IF NOT EXISTS `promotion_kefu_conversation` (
  `id` bigint NOT NULL COMMENT '客服会话 DO',
  `user_id` bigint DEFAULT NULL COMMENT '会话所属用户',
  `last_message_time` datetime DEFAULT NULL COMMENT '最后聊天时间',
  `last_message_content` text DEFAULT NULL COMMENT '最后聊天内容',
  `last_message_content_type` int DEFAULT NULL COMMENT '最后发送的消息类型',
  `admin_pinned` bit(1) DEFAULT NULL COMMENT '管理端置顶',
  `user_deleted` bit(1) DEFAULT NULL COMMENT '用户是否可见 false - 可见，默认值 true - 不可见，用户删除时设置为 true',
  `admin_deleted` bit(1) DEFAULT NULL COMMENT '管理员是否可见 false - 可见，默认值 true - 不可见，管理员删除时设置为 true',
  `admin_unread_message_count` int DEFAULT NULL COMMENT '管理员未读消息数 用户发送消息时增加，管理员查看后扣减',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from KeFuConversationDO';

-- Source: yudao-module-mall/yudao-module-promotion/src/main/java/cn/iocoder/yudao/module/promotion/dal/dataobject/kefu/KeFuMessageDO.java
CREATE TABLE IF NOT EXISTS `promotion_kefu_message` (
  `id` bigint NOT NULL COMMENT '客服消息 DO',
  `conversation_id` bigint DEFAULT NULL COMMENT '会话编号',
  `sender_id` bigint DEFAULT NULL COMMENT '发送人编号 存储的是用户编号',
  `sender_type` int DEFAULT NULL COMMENT '发送人类型',
  `receiver_id` bigint DEFAULT NULL COMMENT '接收人编号 存储的是用户编号',
  `receiver_type` int DEFAULT NULL COMMENT '接收人类型',
  `content_type` int DEFAULT NULL COMMENT '消息类型',
  `content` text DEFAULT NULL COMMENT '消息',
  `read_status` bit(1) DEFAULT NULL COMMENT '是/否已读',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from KeFuMessageDO';

-- Source: yudao-module-mall/yudao-module-promotion/src/main/java/cn/iocoder/yudao/module/promotion/dal/dataobject/point/PointActivityDO.java
CREATE TABLE IF NOT EXISTS `promotion_point_activity` (
  `id` bigint NOT NULL COMMENT '积分商城活动 DO',
  `spu_id` bigint DEFAULT NULL COMMENT '积分商城活动商品',
  `status` int DEFAULT NULL COMMENT '活动状态',
  `remark` text DEFAULT NULL COMMENT '备注',
  `sort` int DEFAULT NULL COMMENT '排序',
  `stock` int DEFAULT NULL COMMENT '积分商城活动库存(剩余库存积分兑换时扣减)',
  `total_stock` int DEFAULT NULL COMMENT '积分商城活动总库存',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from PointActivityDO';

-- Source: yudao-module-mall/yudao-module-promotion/src/main/java/cn/iocoder/yudao/module/promotion/dal/dataobject/point/PointProductDO.java
CREATE TABLE IF NOT EXISTS `promotion_point_product` (
  `id` bigint NOT NULL COMMENT '积分商城商品 DO',
  `activity_id` bigint DEFAULT NULL COMMENT '积分商城活动 id',
  `spu_id` bigint DEFAULT NULL COMMENT '商品 SPU 编号',
  `sku_id` bigint DEFAULT NULL COMMENT '商品 SKU 编号',
  `count` int DEFAULT NULL COMMENT '可兑换次数',
  `point` int DEFAULT NULL COMMENT '所需兑换积分',
  `price` int DEFAULT NULL COMMENT '所需兑换金额，单位：分',
  `stock` int DEFAULT NULL COMMENT '积分商城商品库存',
  `activity_status` int DEFAULT NULL COMMENT '积分商城商品状态',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from PointProductDO';

-- Source: yudao-module-mall/yudao-module-promotion/src/main/java/cn/iocoder/yudao/module/promotion/dal/dataobject/reward/RewardActivityDO.java
CREATE TABLE IF NOT EXISTS `promotion_reward_activity` (
  `id` bigint NOT NULL COMMENT '满减送活动 DO',
  `name` varchar(255) DEFAULT NULL COMMENT '活动标题',
  `status` int DEFAULT NULL COMMENT '状态',
  `start_time` datetime DEFAULT NULL COMMENT '开始时间',
  `end_time` datetime DEFAULT NULL COMMENT '结束时间',
  `remark` text DEFAULT NULL COMMENT '备注',
  `condition_type` int DEFAULT NULL COMMENT '条件类型',
  `product_scope` int DEFAULT NULL COMMENT '商品范围',
  `product_scope_values` json DEFAULT NULL COMMENT '商品 SPU 编号的数组',
  `rules` json DEFAULT NULL COMMENT '优惠规则的数组',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from RewardActivityDO';

-- Source: yudao-module-mall/yudao-module-promotion/src/main/java/cn/iocoder/yudao/module/promotion/dal/dataobject/seckill/SeckillActivityDO.java
CREATE TABLE IF NOT EXISTS `promotion_seckill_activity` (
  `id` bigint NOT NULL COMMENT '秒杀活动 DO',
  `spu_id` bigint DEFAULT NULL COMMENT '秒杀活动商品',
  `name` varchar(255) DEFAULT NULL COMMENT '秒杀活动名称',
  `status` int DEFAULT NULL COMMENT '活动状态',
  `remark` text DEFAULT NULL COMMENT '备注',
  `start_time` datetime DEFAULT NULL COMMENT '活动开始时间',
  `end_time` datetime DEFAULT NULL COMMENT '活动结束时间',
  `sort` int DEFAULT NULL COMMENT '排序',
  `config_ids` json DEFAULT NULL COMMENT '秒杀时段 id',
  `total_limit_count` int DEFAULT NULL COMMENT '总限购数量',
  `single_limit_count` int DEFAULT NULL COMMENT '单次限够数量',
  `stock` int DEFAULT NULL COMMENT '秒杀库存(剩余库存秒杀时扣减)',
  `total_stock` int DEFAULT NULL COMMENT '秒杀总库存',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from SeckillActivityDO';

-- Source: yudao-module-mall/yudao-module-promotion/src/main/java/cn/iocoder/yudao/module/promotion/dal/dataobject/seckill/SeckillConfigDO.java
CREATE TABLE IF NOT EXISTS `promotion_seckill_config` (
  `id` bigint NOT NULL COMMENT '秒杀时段 DO',
  `name` varchar(255) DEFAULT NULL COMMENT '秒杀时段名称',
  `start_time` varchar(255) DEFAULT NULL COMMENT '开始时间点',
  `end_time` varchar(255) DEFAULT NULL COMMENT '结束时间点',
  `slider_pic_urls` json DEFAULT NULL COMMENT '秒杀轮播图',
  `status` int DEFAULT NULL COMMENT '状态',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from SeckillConfigDO';

-- Source: yudao-module-mall/yudao-module-promotion/src/main/java/cn/iocoder/yudao/module/promotion/dal/dataobject/seckill/SeckillProductDO.java
CREATE TABLE IF NOT EXISTS `promotion_seckill_product` (
  `id` bigint NOT NULL COMMENT '秒杀参与商品 DO',
  `activity_id` bigint DEFAULT NULL COMMENT '秒杀活动 id',
  `config_ids` json DEFAULT NULL COMMENT '秒杀时段 id',
  `spu_id` bigint DEFAULT NULL COMMENT '商品 SPU 编号',
  `sku_id` bigint DEFAULT NULL COMMENT '商品 SKU 编号',
  `seckill_price` int DEFAULT NULL COMMENT '秒杀金额，单位：分',
  `stock` int DEFAULT NULL COMMENT '秒杀库存',
  `activity_status` int DEFAULT NULL COMMENT '秒杀商品状态',
  `activity_start_time` datetime DEFAULT NULL COMMENT '活动开始时间点',
  `activity_end_time` datetime DEFAULT NULL COMMENT '活动结束时间点',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from SeckillProductDO';

-- Source: yudao-module-mall/yudao-module-trade/src/main/java/cn/iocoder/yudao/module/trade/dal/dataobject/aftersale/AfterSaleDO.java
CREATE TABLE IF NOT EXISTS `trade_after_sale` (
  `id` bigint NOT NULL,
  `no` varchar(255) DEFAULT NULL COMMENT '售后单号 例如说，1146347329394184195',
  `status` int DEFAULT NULL COMMENT '退款状态',
  `way` int DEFAULT NULL COMMENT '售后方式',
  `type` int DEFAULT NULL COMMENT '售后类型',
  `user_id` bigint DEFAULT NULL COMMENT '用户编号 关联 MemberUserDO 的 id 编号',
  `apply_reason` text DEFAULT NULL COMMENT '申请原因 type = 退款，对应 trade_after_sale_refund_reason 类型 type = 退货退款，对应 trade_after_sale_refund_and_return_reason 类型',
  `apply_description` text DEFAULT NULL COMMENT '补充描述',
  `apply_pic_urls` json DEFAULT NULL COMMENT '补充凭证图片 数组，以逗号分隔',
  `order_id` bigint DEFAULT NULL COMMENT '交易订单编号',
  `order_no` varchar(255) DEFAULT NULL COMMENT '订单流水号',
  `order_item_id` bigint DEFAULT NULL COMMENT '交易订单项编号',
  `spu_id` bigint DEFAULT NULL COMMENT '商品 SPU 编号 关联 ProductSpuDO 的 id 字段',
  `spu_name` varchar(255) DEFAULT NULL COMMENT '商品 SPU 名称 关联 ProductSkuDO 的 name 字段',
  `sku_id` bigint DEFAULT NULL COMMENT '商品 SKU 编号 关联 ProductSkuDO 的编号',
  `properties` json DEFAULT NULL COMMENT '属性数组，JSON 格式',
  `pic_url` text DEFAULT NULL COMMENT '商品图片',
  `count` int DEFAULT NULL COMMENT '退货商品数量',
  `audit_time` datetime DEFAULT NULL COMMENT '审批时间',
  `audit_user_id` bigint DEFAULT NULL COMMENT '审批人 关联 AdminUserDO 的 id 编号',
  `audit_reason` text DEFAULT NULL COMMENT '审批备注 注意，只有审批不通过才会填写',
  `refund_price` int DEFAULT NULL COMMENT '退款金额，单位：分。',
  `pay_refund_id` bigint DEFAULT NULL COMMENT '支付退款编号 对接 pay-module-biz 支付服务的退款订单编号，即 PayRefundDO 的 id 编号',
  `refund_time` datetime DEFAULT NULL COMMENT '退款时间',
  `logistics_id` bigint DEFAULT NULL COMMENT '退货物流公司编号 关联 LogisticsDO 的 id 编号',
  `logistics_no` varchar(255) DEFAULT NULL COMMENT '退货物流单号',
  `delivery_time` datetime DEFAULT NULL COMMENT '退货时间',
  `receive_time` datetime DEFAULT NULL COMMENT '收货时间',
  `receive_reason` text DEFAULT NULL COMMENT '收货备注 注意，只有拒绝收货才会填写',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from AfterSaleDO';

-- Source: yudao-module-mall/yudao-module-trade/src/main/java/cn/iocoder/yudao/module/trade/dal/dataobject/aftersale/AfterSaleLogDO.java
CREATE TABLE IF NOT EXISTS `trade_after_sale_log` (
  `id` bigint NOT NULL COMMENT '交易售后日志 DO',
  `user_id` bigint DEFAULT NULL COMMENT '用户编号 关联 1：AdminUserDO 的 id 字段 关联 2：MemberUserDO 的 id 字段',
  `user_type` int DEFAULT NULL COMMENT '用户类型',
  `after_sale_id` bigint DEFAULT NULL COMMENT '售后编号',
  `before_status` int DEFAULT NULL COMMENT '操作前状态',
  `after_status` int DEFAULT NULL COMMENT '操作后状态',
  `operate_type` int DEFAULT NULL COMMENT '操作类型',
  `content` text DEFAULT NULL COMMENT '操作明细',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from AfterSaleLogDO';

-- Source: yudao-module-mall/yudao-module-trade/src/main/java/cn/iocoder/yudao/module/trade/dal/dataobject/brokerage/BrokerageRecordDO.java
CREATE TABLE IF NOT EXISTS `trade_brokerage_record` (
  `id` bigint NOT NULL COMMENT '佣金记录 DO',
  `user_id` bigint DEFAULT NULL COMMENT '用户编号 <p> 关联 MemberUserDO.id',
  `biz_id` varchar(255) DEFAULT NULL COMMENT '业务编号',
  `biz_type` int DEFAULT NULL COMMENT '业务类型 <p>',
  `title` varchar(255) DEFAULT NULL COMMENT '标题',
  `description` text DEFAULT NULL COMMENT '说明',
  `price` int DEFAULT NULL COMMENT '金额',
  `total_price` int DEFAULT NULL COMMENT '当前总佣金',
  `status` int DEFAULT NULL COMMENT '状态 <p>',
  `frozen_days` int DEFAULT NULL COMMENT '冻结时间（天）',
  `unfreeze_time` datetime DEFAULT NULL COMMENT '解冻时间',
  `source_user_level` int DEFAULT NULL COMMENT '来源用户等级 <p>',
  `source_user_id` bigint DEFAULT NULL COMMENT '来源用户编号 <p> 关联 MemberUserDO.id 字段，被推广用户的编号',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from BrokerageRecordDO';

-- Source: yudao-module-mall/yudao-module-trade/src/main/java/cn/iocoder/yudao/module/trade/dal/dataobject/brokerage/BrokerageUserDO.java
CREATE TABLE IF NOT EXISTS `trade_brokerage_user` (
  `id` bigint NOT NULL COMMENT '分销用户 DO',
  `bind_user_id` bigint DEFAULT NULL COMMENT '推广员编号 <p> 关联 MemberUserDO 的 id 字段',
  `bind_user_time` datetime DEFAULT NULL COMMENT '推广员绑定时间',
  `brokerage_enabled` bit(1) DEFAULT NULL COMMENT '是否有分销资格',
  `brokerage_time` datetime DEFAULT NULL COMMENT '成为分销员时间',
  `brokerage_price` int DEFAULT NULL COMMENT '可用佣金',
  `frozen_price` int DEFAULT NULL COMMENT '冻结佣金',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from BrokerageUserDO';

-- Source: yudao-module-mall/yudao-module-trade/src/main/java/cn/iocoder/yudao/module/trade/dal/dataobject/brokerage/BrokerageWithdrawDO.java
CREATE TABLE IF NOT EXISTS `trade_brokerage_withdraw` (
  `id` bigint NOT NULL COMMENT '佣金提现 DO',
  `user_id` bigint DEFAULT NULL COMMENT '用户编号 关联 MemberUserDO 的 id 字段',
  `price` int DEFAULT NULL COMMENT '提现金额，单位：分',
  `fee_price` int DEFAULT NULL COMMENT '提现手续费，单位：分',
  `total_price` int DEFAULT NULL COMMENT '当前总佣金，单位：分',
  `type` int DEFAULT NULL COMMENT '提现类型 <p>',
  `user_name` varchar(255) DEFAULT NULL COMMENT '提现姓名',
  `user_account` varchar(255) DEFAULT NULL COMMENT '提现账号',
  `qr_code_url` text DEFAULT NULL COMMENT '收款码',
  `bank_name` varchar(255) DEFAULT NULL COMMENT '银行名称',
  `bank_address` text DEFAULT NULL COMMENT '开户地址',
  `status` int DEFAULT NULL COMMENT '状态 <p>',
  `audit_reason` text DEFAULT NULL COMMENT '审核驳回原因',
  `audit_time` datetime DEFAULT NULL COMMENT '审核时间',
  `remark` text DEFAULT NULL COMMENT '备注',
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from BrokerageWithdrawDO';

-- Source: yudao-module-mall/yudao-module-trade/src/main/java/cn/iocoder/yudao/module/trade/dal/dataobject/cart/CartDO.java
CREATE TABLE IF NOT EXISTS `trade_cart` (
  `id` bigint NOT NULL COMMENT '购物车的商品信息 DO',
  `user_id` bigint DEFAULT NULL COMMENT '用户编号 关联 MemberUserDO 的 id 编号',
  `spu_id` bigint DEFAULT NULL COMMENT '商品 SPU 编号 关联 ProductSpuDO 的 id 编号',
  `sku_id` bigint DEFAULT NULL COMMENT '商品 SKU 编号 关联 ProductSkuDO 的 id 编号',
  `count` int DEFAULT NULL COMMENT '商品购买数量',
  `selected` bit(1) DEFAULT NULL COMMENT '是否选中',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from CartDO';

-- Source: yudao-module-mall/yudao-module-trade/src/main/java/cn/iocoder/yudao/module/trade/dal/dataobject/config/TradeConfigDO.java
CREATE TABLE IF NOT EXISTS `trade_config` (
  `id` bigint NOT NULL COMMENT '交易中心配置 DO',
  `after_sale_refund_reasons` json DEFAULT NULL COMMENT '售后的退款理由',
  `after_sale_return_reasons` json DEFAULT NULL COMMENT '售后的退货理由',
  `delivery_express_free_enabled` bit(1) DEFAULT NULL COMMENT '是否启用全场包邮',
  `delivery_express_free_price` int DEFAULT NULL COMMENT '全场包邮的最小金额，单位：分',
  `delivery_pick_up_enabled` bit(1) DEFAULT NULL COMMENT '是否开启自提',
  `brokerage_enabled` bit(1) DEFAULT NULL COMMENT '是否启用分佣',
  `brokerage_enabled_condition` int DEFAULT NULL COMMENT '分佣模式 <p>',
  `brokerage_bind_mode` int DEFAULT NULL COMMENT '分销关系绑定模式 <p>',
  `brokerage_poster_urls` json DEFAULT NULL COMMENT '分销海报图地址数组',
  `brokerage_first_percent` int DEFAULT NULL COMMENT '一级返佣比例',
  `brokerage_second_percent` int DEFAULT NULL COMMENT '二级返佣比例',
  `brokerage_withdraw_min_price` int DEFAULT NULL COMMENT '用户提现最低金额',
  `brokerage_withdraw_fee_percent` int DEFAULT NULL COMMENT '用户提现手续费百分比',
  `brokerage_frozen_days` int DEFAULT NULL COMMENT '佣金冻结时间(天)',
  `brokerage_withdraw_types` json DEFAULT NULL COMMENT '提现方式 <p>',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from TradeConfigDO';

-- Source: yudao-module-mall/yudao-module-trade/src/main/java/cn/iocoder/yudao/module/trade/dal/dataobject/delivery/DeliveryExpressDO.java
CREATE TABLE IF NOT EXISTS `trade_delivery_express` (
  `id` bigint NOT NULL COMMENT '快递公司 DO',
  `code` varchar(255) DEFAULT NULL COMMENT '快递公司 code',
  `name` varchar(255) DEFAULT NULL COMMENT '快递公司名称',
  `logo` varchar(512) DEFAULT NULL COMMENT '快递公司 logo',
  `sort` int DEFAULT NULL COMMENT '排序',
  `status` int DEFAULT NULL COMMENT '状态',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from DeliveryExpressDO';

-- Source: yudao-module-mall/yudao-module-trade/src/main/java/cn/iocoder/yudao/module/trade/dal/dataobject/delivery/DeliveryExpressTemplateDO.java
CREATE TABLE IF NOT EXISTS `trade_delivery_express_template` (
  `id` bigint NOT NULL COMMENT '快递运费模板 DO',
  `name` varchar(255) DEFAULT NULL COMMENT '模板名称',
  `charge_mode` int DEFAULT NULL COMMENT '配送计费方式',
  `sort` int DEFAULT NULL COMMENT '排序',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from DeliveryExpressTemplateDO';

-- Source: yudao-module-mall/yudao-module-trade/src/main/java/cn/iocoder/yudao/module/trade/dal/dataobject/delivery/DeliveryExpressTemplateChargeDO.java
CREATE TABLE IF NOT EXISTS `trade_delivery_express_template_charge` (
  `id` bigint NOT NULL COMMENT '快递运费模板计费配置 DO',
  `template_id` bigint DEFAULT NULL COMMENT '配送模板编号',
  `area_ids` json DEFAULT NULL COMMENT '配送区域编号列表',
  `charge_mode` int DEFAULT NULL COMMENT '配送计费方式',
  `start_count` decimal(24, 6) DEFAULT NULL COMMENT '首件数量(件数,重量，或体积)',
  `start_price` int DEFAULT NULL COMMENT '起步价，单位：分',
  `extra_count` decimal(24, 6) DEFAULT NULL COMMENT '续件数量(件, 重量，或体积)',
  `extra_price` int DEFAULT NULL COMMENT '额外价，单位：分',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from DeliveryExpressTemplateChargeDO';

-- Source: yudao-module-mall/yudao-module-trade/src/main/java/cn/iocoder/yudao/module/trade/dal/dataobject/delivery/DeliveryExpressTemplateFreeDO.java
CREATE TABLE IF NOT EXISTS `trade_delivery_express_template_free` (
  `id` bigint NOT NULL COMMENT '快递运费模板包邮配置 DO',
  `template_id` bigint DEFAULT NULL COMMENT '配送模板编号',
  `area_ids` json DEFAULT NULL COMMENT '配送区域编号列表',
  `free_price` int DEFAULT NULL COMMENT '包邮金额，单位：分 订单总金额 >= 包邮金额时，才免运费',
  `free_count` int DEFAULT NULL COMMENT '包邮件数 订单总件数 >= 包邮件数时，才免运费',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from DeliveryExpressTemplateFreeDO';

-- Source: yudao-module-mall/yudao-module-trade/src/main/java/cn/iocoder/yudao/module/trade/dal/dataobject/delivery/DeliveryPickUpStoreDO.java
CREATE TABLE IF NOT EXISTS `trade_delivery_pick_up_store` (
  `id` bigint NOT NULL COMMENT '自提门店 DO',
  `name` varchar(255) DEFAULT NULL COMMENT '门店名称',
  `introduction` varchar(255) DEFAULT NULL COMMENT '门店简介',
  `phone` varchar(255) DEFAULT NULL COMMENT '门店手机',
  `area_id` int DEFAULT NULL COMMENT '区域编号',
  `detail_address` text DEFAULT NULL COMMENT '门店详细地址',
  `logo` varchar(512) DEFAULT NULL COMMENT '门店 logo',
  `opening_time` time DEFAULT NULL COMMENT '营业开始时间',
  `closing_time` time DEFAULT NULL COMMENT '营业结束时间',
  `latitude` decimal(24, 6) DEFAULT NULL COMMENT '纬度',
  `longitude` decimal(24, 6) DEFAULT NULL COMMENT '经度',
  `verify_user_ids` json DEFAULT NULL COMMENT '核销员工用户编号数组 订单自提核销时，只有对应门店的店员才能核销',
  `status` int DEFAULT NULL COMMENT '门店状态',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from DeliveryPickUpStoreDO';

-- Source: yudao-module-mall/yudao-module-trade/src/main/java/cn/iocoder/yudao/module/trade/dal/dataobject/order/TradeOrderDO.java
CREATE TABLE IF NOT EXISTS `trade_order` (
  `id` bigint NOT NULL COMMENT '交易订单 DO',
  `no` varchar(255) DEFAULT NULL COMMENT '订单流水号 例如说，1146347329394184195',
  `type` int DEFAULT NULL COMMENT '订单类型',
  `terminal` int DEFAULT NULL COMMENT '订单来源',
  `user_id` bigint DEFAULT NULL COMMENT '用户编号 关联 MemberUserDO 的 id 编号',
  `user_ip` varchar(255) DEFAULT NULL COMMENT '用户 IP',
  `user_remark` text DEFAULT NULL COMMENT '用户备注',
  `status` int DEFAULT NULL COMMENT '订单状态',
  `product_count` int DEFAULT NULL COMMENT '购买的商品数量',
  `finish_time` datetime DEFAULT NULL COMMENT '订单完成时间',
  `cancel_time` datetime DEFAULT NULL COMMENT '订单取消时间',
  `cancel_type` int DEFAULT NULL COMMENT '取消类型',
  `remark` text DEFAULT NULL COMMENT '商家备注',
  `comment_status` bit(1) DEFAULT NULL COMMENT '是否评价 true - 已评价 false - 未评价',
  `brokerage_user_id` bigint DEFAULT NULL COMMENT '推广人编号',
  `pay_order_id` bigint DEFAULT NULL COMMENT '支付订单编号 对接 pay-module-biz 支付服务的支付订单编号，即 PayOrderDO 的 id 编号',
  `pay_status` bit(1) DEFAULT NULL COMMENT '是否已支付 true - 已经支付过 false - 没有支付过',
  `pay_time` datetime DEFAULT NULL COMMENT '付款时间',
  `pay_channel_code` varchar(255) DEFAULT NULL COMMENT '支付渠道 对应 PayChannelEnum 枚举',
  `total_price` int DEFAULT NULL COMMENT '商品原价，单位：分 对应 taobao 的 trade.total_fee 字段',
  `discount_price` int DEFAULT NULL COMMENT '优惠金额，单位：分 对应 taobao 的 order.discount_fee 字段',
  `delivery_price` int DEFAULT NULL COMMENT '运费金额，单位：分',
  `adjust_price` int DEFAULT NULL COMMENT '订单调价，单位：分 正数，加价；负数，减价',
  `pay_price` int DEFAULT NULL COMMENT '应付金额（总），单位：分',
  `delivery_type` int DEFAULT NULL COMMENT '配送方式',
  `logistics_id` bigint DEFAULT NULL COMMENT '发货物流公司编号 如果无需发货，则 logisticsId 设置为 0。原因是，不想再添加额外字段',
  `logistics_no` varchar(255) DEFAULT NULL COMMENT '发货物流单号 如果无需发货，则 logisticsNo 设置 ""。原因是，不想再添加额外字段',
  `delivery_time` datetime DEFAULT NULL COMMENT '发货时间',
  `receive_time` datetime DEFAULT NULL COMMENT '收货时间',
  `receiver_name` varchar(255) DEFAULT NULL COMMENT '收件人名称',
  `receiver_mobile` varchar(255) DEFAULT NULL COMMENT '收件人手机',
  `receiver_area_id` int DEFAULT NULL COMMENT '收件人地区编号',
  `receiver_detail_address` text DEFAULT NULL COMMENT '收件人详细地址',
  `pick_up_store_id` bigint DEFAULT NULL COMMENT '自提门店编号',
  `pick_up_verify_code` varchar(512) DEFAULT NULL COMMENT '自提核销码',
  `refund_status` int DEFAULT NULL COMMENT '售后状态',
  `refund_price` int DEFAULT NULL COMMENT '退款金额，单位：分 也就说，一个订单最终产生多少金额的收入 = payPrice - refundPrice',
  `coupon_id` bigint DEFAULT NULL COMMENT '优惠劵编号',
  `coupon_price` int DEFAULT NULL COMMENT '优惠劵减免金额，单位：分 对应 taobao 的 trade.coupon_fee 字段',
  `use_point` int DEFAULT NULL COMMENT '使用的积分',
  `point_price` int DEFAULT NULL COMMENT '积分抵扣的金额，单位：分 对应 taobao 的 trade.point_fee 字段',
  `give_point` int DEFAULT NULL COMMENT '赠送的积分',
  `refund_point` int DEFAULT NULL COMMENT '退还的使用的积分',
  `vip_price` int DEFAULT NULL COMMENT 'VIP 减免金额，单位：分',
  `give_coupon_template_counts` json DEFAULT NULL COMMENT '赠送的优惠劵 key: 优惠劵模版编号 value：对应的优惠券数量 目的：用于订单支付后赠送优惠券',
  `give_coupon_ids` json DEFAULT NULL COMMENT '赠送的优惠劵编号 目的：用于后续取消或者售后订单时，需要扣减赠送',
  `seckill_activity_id` bigint DEFAULT NULL COMMENT '秒杀活动编号 关联 SeckillActivityDO 的 id 字段',
  `bargain_activity_id` bigint DEFAULT NULL COMMENT '砍价活动编号 关联 BargainActivityDO 的 id 字段',
  `bargain_record_id` bigint DEFAULT NULL COMMENT '砍价记录编号 关联 BargainRecordDO 的 id 字段',
  `combination_activity_id` bigint DEFAULT NULL COMMENT '拼团活动编号 关联 CombinationActivityDO 的 id 字段',
  `combination_head_id` bigint DEFAULT NULL COMMENT '拼团团长编号 关联 CombinationRecordDO 的 headId 字段',
  `combination_record_id` bigint DEFAULT NULL COMMENT '拼团记录编号 关联 CombinationRecordDO 的 id 字段',
  `point_activity_id` bigint DEFAULT NULL COMMENT '积分商城活动的编号 关联 PointActivityDO 的 id 字段',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from TradeOrderDO';

-- Source: yudao-module-mall/yudao-module-trade/src/main/java/cn/iocoder/yudao/module/trade/dal/dataobject/order/TradeOrderItemDO.java
CREATE TABLE IF NOT EXISTS `trade_order_item` (
  `id` bigint NOT NULL COMMENT '交易订单项 DO',
  `user_id` bigint DEFAULT NULL COMMENT '用户编号 关联 MemberUserDO 的 id 编号',
  `order_id` bigint DEFAULT NULL COMMENT '订单编号',
  `cart_id` bigint DEFAULT NULL COMMENT '购物车项编号',
  `spu_id` bigint DEFAULT NULL COMMENT '商品 SPU 编号 关联 ProductSkuDO 的 spuId 编号',
  `spu_name` varchar(255) DEFAULT NULL COMMENT '商品 SPU 名称 冗余 ProductSkuDO 的 spuName 编号',
  `sku_id` bigint DEFAULT NULL COMMENT '商品 SKU 编号 关联 ProductSkuDO 的 id 编号',
  `properties` json DEFAULT NULL COMMENT '属性数组，JSON 格式 冗余 ProductSkuDO 的 properties 字段',
  `pic_url` text DEFAULT NULL COMMENT '商品图片',
  `count` int DEFAULT NULL COMMENT '购买数量',
  `comment_status` bit(1) DEFAULT NULL COMMENT '是否评价 true - 已评价 false - 未评价',
  `price` int DEFAULT NULL COMMENT '商品原价（单），单位：分 对应 ProductSkuDO 的 price 字段 对应 taobao 的 order.price 字段',
  `discount_price` int DEFAULT NULL COMMENT '优惠金额（总），单位：分 对应 taobao 的 order.discount_fee 字段',
  `delivery_price` int DEFAULT NULL COMMENT '运费金额（总），单位：分',
  `adjust_price` int DEFAULT NULL COMMENT '订单调价（总），单位：分 正数，加价；负数，减价',
  `pay_price` int DEFAULT NULL COMMENT '应付金额（总），单位：分',
  `coupon_price` int DEFAULT NULL COMMENT '优惠劵减免金额，单位：分 对应 taobao 的 trade.coupon_fee 字段',
  `point_price` int DEFAULT NULL COMMENT '积分抵扣的金额，单位：分 对应 taobao 的 trade.point_fee 字段',
  `use_point` int DEFAULT NULL COMMENT '使用的积分 目的：用于后续取消或者售后订单时，需要归还赠送',
  `give_point` int DEFAULT NULL COMMENT '赠送的积分 目的：用于后续取消或者售后订单时，需要扣减赠送',
  `vip_price` int DEFAULT NULL COMMENT 'VIP 减免金额，单位：分',
  `after_sale_id` bigint DEFAULT NULL COMMENT '售后单编号',
  `after_sale_status` int DEFAULT NULL COMMENT '售后状态',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from TradeOrderItemDO';

-- Source: yudao-module-mall/yudao-module-trade/src/main/java/cn/iocoder/yudao/module/trade/dal/dataobject/order/TradeOrderLogDO.java
CREATE TABLE IF NOT EXISTS `trade_order_log` (
  `id` bigint NOT NULL COMMENT '订单日志 DO',
  `user_id` bigint DEFAULT NULL COMMENT '用户编号 关联 AdminUserDO 的 id 字段、或者 MemberUserDO 的 id 字段',
  `user_type` int DEFAULT NULL COMMENT '用户类型',
  `order_id` bigint DEFAULT NULL COMMENT '订单号',
  `before_status` int DEFAULT NULL COMMENT '操作前状态',
  `after_status` int DEFAULT NULL COMMENT '操作后状态',
  `operate_type` int DEFAULT NULL COMMENT '操作类型',
  `content` text DEFAULT NULL COMMENT '订单日志信息',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from TradeOrderLogDO';

-- Source: yudao-module-mall/yudao-module-statistics/src/main/java/cn/iocoder/yudao/module/statistics/dal/dataobject/trade/TradeStatisticsDO.java
CREATE TABLE IF NOT EXISTS `trade_statistics` (
  `id` bigint NOT NULL COMMENT '交易统计 DO <p> 以天为维度，统计全部的数据',
  `time` datetime DEFAULT NULL COMMENT '统计日期',
  `order_create_count` int DEFAULT NULL COMMENT '创建订单数',
  `order_pay_count` int DEFAULT NULL COMMENT '支付订单商品数',
  `order_pay_price` int DEFAULT NULL COMMENT '总支付金额，单位：分',
  `after_sale_count` int DEFAULT NULL COMMENT '退款订单数',
  `after_sale_refund_price` int DEFAULT NULL COMMENT '总退款金额，单位：分',
  `brokerage_settlement_price` int DEFAULT NULL COMMENT '佣金金额（已结算），单位：分',
  `wallet_pay_price` int DEFAULT NULL COMMENT '总支付金额（余额），单位：分',
  `recharge_pay_count` int DEFAULT NULL COMMENT '充值订单数 <p> 从 PayWalletRechargeDO 计算',
  `recharge_pay_price` int DEFAULT NULL COMMENT '充值金额，单位：分',
  `recharge_refund_count` int DEFAULT NULL COMMENT '充值退款订单数',
  `recharge_refund_price` int DEFAULT NULL COMMENT '充值退款金额，单位：分',
  `creator` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Generated from TradeStatisticsDO';

