-- money_pos.gms_brand definition

CREATE TABLE `gms_brand` (
                             `id` bigint(20) unsigned NOT NULL,
                             `logo` varchar(255) NOT NULL DEFAULT '' COMMENT '品牌logo',
                             `name` varchar(16) NOT NULL COMMENT '品牌名称',
                             `description` varchar(500) NOT NULL DEFAULT '' COMMENT '品牌描述',
                             `goods_count` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '商品数量',
                             `create_by` varchar(32) NOT NULL,
                             `create_time` datetime NOT NULL,
                             `update_by` varchar(32) NOT NULL,
                             `update_time` datetime NOT NULL,
                             `tenant_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '租户id',
                             PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='商品品牌表';


-- money_pos.gms_goods definition

CREATE TABLE `gms_goods` (
                             `id` bigint(20) NOT NULL,
                             `brand_id` bigint(20) unsigned DEFAULT NULL COMMENT '品牌id',
                             `category_id` bigint(20) unsigned DEFAULT NULL COMMENT '分类id',
                             `barcode` varchar(128) NOT NULL COMMENT '条码',
                             `name` varchar(32) NOT NULL COMMENT '商品名称',
                             `pinyin` varchar(255) NOT NULL DEFAULT '' COMMENT '商品拼音',
                             `pic` varchar(128) NOT NULL DEFAULT '' COMMENT '商品图片',
                             `unit` varchar(16) NOT NULL DEFAULT '' COMMENT '单位',
                             `size` varchar(32) NOT NULL DEFAULT '' COMMENT '规格',
                             `description` varchar(255) NOT NULL DEFAULT '' COMMENT '描述',
                             `purchase_price` decimal(10,2) NOT NULL COMMENT '进价',
                             `sale_price` decimal(10,2) NOT NULL COMMENT '售价',
                             `vip_price` decimal(10,2) NOT NULL COMMENT '会员价',
                             `coupon` decimal(10,2) NOT NULL DEFAULT '0.00' COMMENT '用券',
                             `stock` bigint(20) NOT NULL DEFAULT '0' COMMENT '库存',
                             `sales` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '销量',
                             `status` varchar(10) NOT NULL DEFAULT 'SALE' COMMENT '状态',
                             `create_by` varchar(32) NOT NULL,
                             `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
                             `update_by` varchar(32) NOT NULL,
                             `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
                             `tenant_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '租户id',
                             PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='商品表';


-- money_pos.gms_goods_category definition

CREATE TABLE `gms_goods_category` (
                                      `id` bigint(20) unsigned NOT NULL,
                                      `pid` bigint(20) unsigned NOT NULL COMMENT '父分类id',
                                      `icon` varchar(255) NOT NULL DEFAULT '' COMMENT '分类图标',
                                      `name` varchar(16) NOT NULL COMMENT '分类名称',
                                      `goods_count` int(11) NOT NULL DEFAULT '0' COMMENT '商品数量',
                                      `create_by` varchar(32) NOT NULL,
                                      `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
                                      `update_by` varchar(32) NOT NULL,
                                      `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
                                      `tenant_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '租户id',
                                      PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='商品分类表';


-- money_pos.oms_order definition

CREATE TABLE `oms_order` (
                             `id` bigint(20) unsigned NOT NULL,
                             `order_no` varchar(32) NOT NULL COMMENT '订单号',
                             `member` varchar(24) NOT NULL DEFAULT '零售' COMMENT '会员名',
                             `member_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '会员id',
                             `vip` tinyint(1) NOT NULL COMMENT 'vip单',
                             `status` varchar(10) NOT NULL COMMENT '状态',
                             `contact` varchar(24) NOT NULL DEFAULT '' COMMENT '联系方式',
                             `province` varchar(24) NOT NULL DEFAULT '' COMMENT '省份',
                             `city` varchar(24) NOT NULL DEFAULT '' COMMENT '城市',
                             `district` varchar(24) NOT NULL DEFAULT '' COMMENT '地区',
                             `address` varchar(255) NOT NULL DEFAULT '' COMMENT '详细地址',
                             `cost_amount` decimal(10,2) unsigned NOT NULL COMMENT '总成本',
                             `total_amount` decimal(10,2) unsigned NOT NULL COMMENT '总价',
                             `pay_amount` decimal(10,2) unsigned NOT NULL COMMENT '实付款',
                             `coupon_amount` decimal(10,2) unsigned NOT NULL COMMENT '抵用券',
                             `final_sales_amount` decimal(10,2) unsigned NOT NULL COMMENT '最终销售金额',
                             `remark` varchar(255) NOT NULL DEFAULT '' COMMENT '备注',
                             `payment_time` datetime NOT NULL COMMENT '支付时间',
                             `completion_time` datetime DEFAULT NULL COMMENT '完成时间',
                             `create_by` varchar(32) NOT NULL,
                             `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
                             `update_by` varchar(32) NOT NULL,
                             `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
                             `tenant_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '租户id',
                             PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='订单表';


-- money_pos.oms_order_detail definition

CREATE TABLE `oms_order_detail` (
                                    `id` bigint(20) NOT NULL,
                                    `order_no` varchar(32) NOT NULL COMMENT '订单号',
                                    `status` varchar(10) NOT NULL COMMENT '状态',
                                    `goods_id` bigint(20) NOT NULL COMMENT '商品id',
                                    `goods_barcode` varchar(32) NOT NULL COMMENT '商品条码',
                                    `goods_name` varchar(32) NOT NULL COMMENT '商品名称',
                                    `goods_price` decimal(10,2) NOT NULL COMMENT '实际单价',
                                    `quantity` int(10) unsigned NOT NULL COMMENT '数量',
                                    `sale_price` decimal(10,2) NOT NULL COMMENT '售价',
                                    `purchase_price` decimal(10,2) NOT NULL COMMENT '进价',
                                    `vip_price` decimal(10,2) NOT NULL COMMENT '会员价',
                                    `coupon` decimal(10,2) NOT NULL COMMENT '抵用券',
                                    `return_quantity` int(11) NOT NULL DEFAULT '0' COMMENT '退货数量',
                                    `create_by` varchar(32) NOT NULL,
                                    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
                                    `update_by` varchar(32) NOT NULL,
                                    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
                                    `tenant_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '租户id',
                                    PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='订单明细表';


-- money_pos.oms_order_log definition

CREATE TABLE `oms_order_log` (
                                 `id` bigint(20) unsigned NOT NULL,
                                 `order_id` bigint(20) NOT NULL COMMENT '订单id',
                                 `description` varchar(255) NOT NULL COMMENT '描述',
                                 `create_by` varchar(32) NOT NULL,
                                 `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
                                 `update_by` varchar(32) NOT NULL,
                                 `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
                                 `tenant_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '租户id',
                                 PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='订单操作日志';


-- money_pos.provinces definition

CREATE TABLE `provinces` (
                             `district_id` varchar(255) DEFAULT NULL,
                             `province` varchar(255) DEFAULT NULL,
                             `city` varchar(255) DEFAULT NULL,
                             `city_geocode` varchar(255) DEFAULT NULL,
                             `district` varchar(255) DEFAULT NULL,
                             `district_geocode` varchar(255) DEFAULT NULL,
                             `lon` varchar(255) DEFAULT NULL,
                             `lat` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC;


-- money_pos.sys_dict definition

CREATE TABLE `sys_dict` (
                            `id` bigint(20) unsigned NOT NULL,
                            `dict_name` varchar(64) NOT NULL COMMENT '字典名称',
                            `dict_desc` varchar(255) NOT NULL DEFAULT '' COMMENT '字典描述',
                            `create_by` varchar(32) NOT NULL,
                            `create_time` datetime NOT NULL,
                            `update_by` varchar(32) NOT NULL,
                            `update_time` datetime NOT NULL,
                            PRIMARY KEY (`id`) USING BTREE,
                            UNIQUE KEY `uk_dict_name` (`dict_name`) USING BTREE COMMENT '字典名称唯一'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC;


-- money_pos.sys_dict_detail definition

CREATE TABLE `sys_dict_detail` (
                                   `id` bigint(20) unsigned NOT NULL,
                                   `dict` varchar(64) NOT NULL COMMENT '所属字典',
                                   `value` varchar(32) NOT NULL COMMENT '字典值',
                                   `cn_desc` varchar(255) NOT NULL COMMENT '中文描述',
                                   `en_desc` varchar(255) NOT NULL DEFAULT '' COMMENT '英文描述',
                                   `sort` int(11) NOT NULL DEFAULT '999' COMMENT '排序',
                                   `hidden` tinyint(1) NOT NULL DEFAULT '0' COMMENT '隐藏',
                                   `create_by` varchar(32) NOT NULL,
                                   `create_time` datetime NOT NULL,
                                   `update_by` varchar(32) NOT NULL,
                                   `update_time` datetime NOT NULL,
                                   PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC;


-- money_pos.sys_permission definition

CREATE TABLE `sys_permission` (
                                  `id` bigint(20) unsigned NOT NULL,
                                  `permission_name` varchar(32) NOT NULL COMMENT '名称',
                                  `permission_type` varchar(10) NOT NULL COMMENT '资源类型',
                                  `parent_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '父编码',
                                  `icon` varchar(255) NOT NULL DEFAULT '' COMMENT '图标',
                                  `permission` varchar(32) NOT NULL DEFAULT '' COMMENT '权限标识',
                                  `router_path` varchar(125) NOT NULL DEFAULT '' COMMENT '路由地址',
                                  `iframe` tinyint(1) NOT NULL DEFAULT '0' COMMENT '是否外链菜单',
                                  `hidden` tinyint(1) NOT NULL DEFAULT '0' COMMENT '是否隐藏',
                                  `component_name` varchar(125) NOT NULL DEFAULT '' COMMENT '组件名称',
                                  `component_path` varchar(125) NOT NULL DEFAULT '' COMMENT '组件路径',
                                  `sub_count` int(11) NOT NULL DEFAULT '0' COMMENT '子节点数',
                                  `sort` int(11) NOT NULL DEFAULT '999' COMMENT '排序',
                                  `create_by` varchar(32) NOT NULL,
                                  `create_time` datetime NOT NULL,
                                  `update_by` varchar(32) NOT NULL,
                                  `update_time` datetime NOT NULL,
                                  `tenant_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '租户id',
                                  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='资源权限表';


-- money_pos.sys_role definition

CREATE TABLE `sys_role` (
                            `id` bigint(20) unsigned NOT NULL,
                            `role_code` varchar(32) NOT NULL COMMENT '角色编码',
                            `role_name` varchar(32) NOT NULL COMMENT '角色名称',
                            `level` int(11) NOT NULL COMMENT '角色级别',
                            `description` varchar(32) NOT NULL DEFAULT '' COMMENT '角色描述',
                            `count` bigint(20) NOT NULL DEFAULT '0' COMMENT '角色人数',
                            `enabled` tinyint(1) NOT NULL DEFAULT '1' COMMENT '可用状态：0-禁用；1-启用',
                            `create_by` varchar(32) NOT NULL,
                            `create_time` datetime NOT NULL,
                            `update_by` varchar(32) NOT NULL,
                            `update_time` datetime NOT NULL,
                            `tenant_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '租户id',
                            PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='角色表';


-- money_pos.sys_role_permission_relation definition

CREATE TABLE `sys_role_permission_relation` (
                                                `id` bigint(20) unsigned NOT NULL,
                                                `permission_id` bigint(20) unsigned NOT NULL COMMENT '资源权限id',
                                                `role_id` bigint(20) unsigned NOT NULL COMMENT '角色id',
                                                `tenant_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '租户id',
                                                PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='角色资源权限关联表';


-- money_pos.sys_tenant definition

CREATE TABLE `sys_tenant` (
                              `id` bigint(20) unsigned NOT NULL,
                              `tenant_code` varchar(32) NOT NULL COMMENT '租户code',
                              `logo` varchar(255) NOT NULL DEFAULT 'https://7up.pics/images/2023/10/21/logo.png' COMMENT 'logo',
                              `ico` varchar(255) NOT NULL DEFAULT '' COMMENT 'ico',
                              `domain` varchar(32) NOT NULL DEFAULT '' COMMENT '域名',
                              `tenant_name` varchar(32) NOT NULL COMMENT '租户名称',
                              `tenant_desc` varchar(255) NOT NULL DEFAULT '' COMMENT '租户描述',
                              `deleted` tinyint(1) NOT NULL DEFAULT '0' COMMENT '逻辑删除',
                              `create_by` varchar(32) NOT NULL,
                              `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
                              `update_by` varchar(32) NOT NULL,
                              `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
                              `tenant_id` bigint(20) unsigned NOT NULL DEFAULT '0',
                              PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC;


-- money_pos.sys_user definition

CREATE TABLE `sys_user` (
                            `id` bigint(20) unsigned NOT NULL,
                            `username` varchar(255) NOT NULL COMMENT '用户名',
                            `password` varchar(255) NOT NULL COMMENT '密码',
                            `nickname` varchar(255) NOT NULL DEFAULT '' COMMENT '昵称',
                            `avatar` varchar(255) NOT NULL DEFAULT 'https://7up.pics/images/2023/10/21/superhero.png' COMMENT '头像',
                            `phone` varchar(255) NOT NULL DEFAULT '' COMMENT '手机号码',
                            `email` varchar(255) NOT NULL DEFAULT '' COMMENT '邮箱',
                            `remark` varchar(500) NOT NULL DEFAULT '' COMMENT '备注',
                            `enabled` tinyint(1) NOT NULL DEFAULT '1' COMMENT '可用状态：0-禁用；1-启用',
                            `init_login` tinyint(1) NOT NULL DEFAULT '1' COMMENT '初次登录：0-不是；1-是',
                            `last_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '最后登录时间',
                            `create_by` varchar(32) NOT NULL,
                            `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
                            `update_by` varchar(32) NOT NULL,
                            `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
                            `tenant_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '租户id',
                            PRIMARY KEY (`id`) USING BTREE,
                            UNIQUE KEY `uniq_username` (`username`,`tenant_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='用户表';


-- money_pos.sys_user_role_relation definition

CREATE TABLE `sys_user_role_relation` (
                                          `id` bigint(20) unsigned NOT NULL,
                                          `user_id` bigint(20) unsigned NOT NULL COMMENT '用户id',
                                          `role_id` bigint(20) unsigned NOT NULL COMMENT '角色id',
                                          `tenant_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '租户id',
                                          PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='用户角色关联表';


-- money_pos.ums_member definition

CREATE TABLE `ums_member` (
                              `id` bigint(20) NOT NULL,
                              `code` varchar(24) NOT NULL COMMENT '卡号',
                              `name` varchar(24) NOT NULL COMMENT '会员名称',
                              `type` varchar(10) NOT NULL COMMENT '会员类型',
                              `phone` varchar(24) NOT NULL COMMENT '手机号',
                              `province` varchar(24) NOT NULL DEFAULT '' COMMENT '省份',
                              `city` varchar(24) NOT NULL DEFAULT '' COMMENT '城市',
                              `district` varchar(24) NOT NULL DEFAULT '' COMMENT '地区',
                              `address` varchar(255) NOT NULL DEFAULT '' COMMENT '详细地址',
                              `coupon` decimal(15,2) NOT NULL DEFAULT '0.00' COMMENT '抵用券',
                              `consume_amount` decimal(12,2) NOT NULL DEFAULT '0.00' COMMENT '总消费金额',
                              `consume_coupon` decimal(12,2) NOT NULL DEFAULT '0.00' COMMENT '消费抵用券',
                              `consume_times` int(11) NOT NULL DEFAULT '0' COMMENT '消费次数',
                              `cancel_times` int(11) NOT NULL DEFAULT '0' COMMENT '取消次数',
                              `remark` varchar(255) NOT NULL DEFAULT '' COMMENT '备注',
                              `deleted` tinyint(1) NOT NULL DEFAULT '0' COMMENT '逻辑删除',
                              `create_by` varchar(32) NOT NULL,
                              `create_time` datetime NOT NULL,
                              `update_by` varchar(32) NOT NULL,
                              `update_time` datetime NOT NULL,
                              `tenant_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '租户id',
                              PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='会员表';