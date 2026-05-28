-- money_pos.gms_brand definition

CREATE TABLE `gms_brand` (
                             `id` bigint(20) unsigned NOT NULL,
                             `logo` varchar(255) NOT NULL DEFAULT '' COMMENT '鍝佺墝logo',
                             `name` varchar(16) NOT NULL COMMENT '鍝佺墝鍚嶇О',
                             `description` varchar(500) NOT NULL DEFAULT '' COMMENT '鍝佺墝鎻忚堪',
                             `goods_count` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '鍟嗗搧鏁伴噺',
                             `create_by` varchar(32) NOT NULL,
                             `create_time` datetime NOT NULL,
                             `update_by` varchar(32) NOT NULL,
                             `update_time` datetime NOT NULL,
                             `tenant_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '绉熸埛id',
                             PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='鍟嗗搧鍝佺墝琛?;


-- money_pos.gms_goods definition

CREATE TABLE `gms_goods` (
                             `id` bigint(20) NOT NULL,
                             `brand_id` bigint(20) unsigned DEFAULT NULL COMMENT '鍝佺墝id',
                             `category_id` bigint(20) unsigned DEFAULT NULL COMMENT '鍒嗙被id',
                             `barcode` varchar(128) NOT NULL COMMENT '鏉＄爜',
                             `name` varchar(32) NOT NULL COMMENT '鍟嗗搧鍚嶇О',
                             `pinyin` varchar(255) NOT NULL DEFAULT '' COMMENT '鍟嗗搧鎷奸煶',
                             `pic` varchar(128) NOT NULL DEFAULT '' COMMENT '鍟嗗搧鍥剧墖',
                             `unit` varchar(16) NOT NULL DEFAULT '' COMMENT '鍗曚綅',
                             `size` varchar(32) NOT NULL DEFAULT '' COMMENT '瑙勬牸',
                             `description` varchar(255) NOT NULL DEFAULT '' COMMENT '鎻忚堪',
                             `purchase_price` decimal(10,2) NOT NULL COMMENT '杩涗环',
                             `sale_price` decimal(10,2) NOT NULL COMMENT '鍞环',
                             `vip_price` decimal(10,2) NOT NULL COMMENT '浼氬憳浠?,
                             `coupon` decimal(10,2) NOT NULL DEFAULT '0.00' COMMENT '鐢ㄥ埜',
                             `stock` bigint(20) NOT NULL DEFAULT '0' COMMENT '搴撳瓨',
                             `sales` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '閿€閲?,
                             `status` varchar(10) NOT NULL DEFAULT 'SALE' COMMENT '鐘舵€?,
                             `create_by` varchar(32) NOT NULL,
                             `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
                             `update_by` varchar(32) NOT NULL,
                             `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
                             `tenant_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '绉熸埛id',
                             PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='鍟嗗搧琛?;


-- money_pos.gms_goods_category definition

CREATE TABLE `gms_goods_category` (
                                      `id` bigint(20) unsigned NOT NULL,
                                      `pid` bigint(20) unsigned NOT NULL COMMENT '鐖跺垎绫籭d',
                                      `icon` varchar(255) NOT NULL DEFAULT '' COMMENT '鍒嗙被鍥炬爣',
                                      `name` varchar(16) NOT NULL COMMENT '鍒嗙被鍚嶇О',
                                      `goods_count` int(11) NOT NULL DEFAULT '0' COMMENT '鍟嗗搧鏁伴噺',
                                      `create_by` varchar(32) NOT NULL,
                                      `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
                                      `update_by` varchar(32) NOT NULL,
                                      `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
                                      `tenant_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '绉熸埛id',
                                      PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='鍟嗗搧鍒嗙被琛?;


-- money_pos.oms_order definition

CREATE TABLE `oms_order` (
                             `id` bigint(20) unsigned NOT NULL,
                             `order_no` varchar(32) NOT NULL COMMENT '璁㈠崟鍙?,
                             `member` varchar(24) NOT NULL DEFAULT '闆跺敭' COMMENT '浼氬憳鍚?,
                             `member_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '浼氬憳id',
                             `vip` tinyint(1) NOT NULL COMMENT 'vip鍗?,
                             `status` varchar(10) NOT NULL COMMENT '鐘舵€?,
                             `contact` varchar(24) NOT NULL DEFAULT '' COMMENT '鑱旂郴鏂瑰紡',
                             `province` varchar(24) NOT NULL DEFAULT '' COMMENT '鐪佷唤',
                             `city` varchar(24) NOT NULL DEFAULT '' COMMENT '鍩庡競',
                             `district` varchar(24) NOT NULL DEFAULT '' COMMENT '鍦板尯',
                             `address` varchar(255) NOT NULL DEFAULT '' COMMENT '璇︾粏鍦板潃',
                             `cost_amount` decimal(10,2) unsigned NOT NULL COMMENT '鎬绘垚鏈?,
                             `total_amount` decimal(10,2) unsigned NOT NULL COMMENT '鎬讳环',
                             `pay_amount` decimal(10,2) unsigned NOT NULL COMMENT '瀹炰粯娆?,
                             `coupon_amount` decimal(10,2) unsigned NOT NULL COMMENT '鎶电敤鍒?,
                             `final_sales_amount` decimal(10,2) unsigned NOT NULL COMMENT '鏈€缁堥攢鍞噾棰?,
                             `remark` varchar(255) NOT NULL DEFAULT '' COMMENT '澶囨敞',
                             `payment_time` datetime NOT NULL COMMENT '鏀粯鏃堕棿',
                             `completion_time` datetime DEFAULT NULL COMMENT '瀹屾垚鏃堕棿',
                             `create_by` varchar(32) NOT NULL,
                             `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
                             `update_by` varchar(32) NOT NULL,
                             `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
                             `tenant_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '绉熸埛id',
                             PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='璁㈠崟琛?;


-- money_pos.oms_order_detail definition

CREATE TABLE `oms_order_detail` (
                                    `id` bigint(20) NOT NULL,
                                    `order_no` varchar(32) NOT NULL COMMENT '璁㈠崟鍙?,
                                    `status` varchar(10) NOT NULL COMMENT '鐘舵€?,
                                    `goods_id` bigint(20) NOT NULL COMMENT '鍟嗗搧id',
                                    `goods_barcode` varchar(32) NOT NULL COMMENT '鍟嗗搧鏉＄爜',
                                    `goods_name` varchar(32) NOT NULL COMMENT '鍟嗗搧鍚嶇О',
                                    `goods_price` decimal(10,2) NOT NULL COMMENT '瀹為檯鍗曚环',
                                    `quantity` int(10) unsigned NOT NULL COMMENT '鏁伴噺',
                                    `sale_price` decimal(10,2) NOT NULL COMMENT '鍞环',
                                    `purchase_price` decimal(10,2) NOT NULL COMMENT '杩涗环',
                                    `vip_price` decimal(10,2) NOT NULL COMMENT '浼氬憳浠?,
                                    `coupon` decimal(10,2) NOT NULL COMMENT '鎶电敤鍒?,
                                    `return_quantity` int(11) NOT NULL DEFAULT '0' COMMENT '閫€璐ф暟閲?,
                                    `create_by` varchar(32) NOT NULL,
                                    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
                                    `update_by` varchar(32) NOT NULL,
                                    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
                                    `tenant_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '绉熸埛id',
                                    PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='璁㈠崟鏄庣粏琛?;


-- money_pos.oms_order_log definition

CREATE TABLE `oms_order_log` (
                                 `id` bigint(20) unsigned NOT NULL,
                                 `order_id` bigint(20) NOT NULL COMMENT '璁㈠崟id',
                                 `description` varchar(255) NOT NULL COMMENT '鎻忚堪',
                                 `create_by` varchar(32) NOT NULL,
                                 `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
                                 `update_by` varchar(32) NOT NULL,
                                 `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
                                 `tenant_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '绉熸埛id',
                                 PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='璁㈠崟鎿嶄綔鏃ュ織';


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
                            `dict_name` varchar(64) NOT NULL COMMENT '瀛楀吀鍚嶇О',
                            `dict_desc` varchar(255) NOT NULL DEFAULT '' COMMENT '瀛楀吀鎻忚堪',
                            `create_by` varchar(32) NOT NULL,
                            `create_time` datetime NOT NULL,
                            `update_by` varchar(32) NOT NULL,
                            `update_time` datetime NOT NULL,
                            PRIMARY KEY (`id`) USING BTREE,
                            UNIQUE KEY `uk_dict_name` (`dict_name`) USING BTREE COMMENT '瀛楀吀鍚嶇О鍞竴'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC;


-- money_pos.sys_dict_detail definition

CREATE TABLE `sys_dict_detail` (
                                   `id` bigint(20) unsigned NOT NULL,
                                   `dict` varchar(64) NOT NULL COMMENT '鎵€灞炲瓧鍏?,
                                   `value` varchar(32) NOT NULL COMMENT '瀛楀吀鍊?,
                                   `cn_desc` varchar(255) NOT NULL COMMENT '涓枃鎻忚堪',
                                   `en_desc` varchar(255) NOT NULL DEFAULT '' COMMENT '鑻辨枃鎻忚堪',
                                   `sort` int(11) NOT NULL DEFAULT '999' COMMENT '鎺掑簭',
                                   `hidden` tinyint(1) NOT NULL DEFAULT '0' COMMENT '闅愯棌',
                                   `create_by` varchar(32) NOT NULL,
                                   `create_time` datetime NOT NULL,
                                   `update_by` varchar(32) NOT NULL,
                                   `update_time` datetime NOT NULL,
                                   PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC;


-- money_pos.sys_permission definition

CREATE TABLE `sys_permission` (
                                  `id` bigint(20) unsigned NOT NULL,
                                  `permission_name` varchar(32) NOT NULL COMMENT '鍚嶇О',
                                  `permission_type` varchar(10) NOT NULL COMMENT '璧勬簮绫诲瀷',
                                  `parent_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '鐖剁紪鐮?,
                                  `icon` varchar(255) NOT NULL DEFAULT '' COMMENT '鍥炬爣',
                                  `permission` varchar(32) NOT NULL DEFAULT '' COMMENT '鏉冮檺鏍囪瘑',
                                  `router_path` varchar(125) NOT NULL DEFAULT '' COMMENT '璺敱鍦板潃',
                                  `iframe` tinyint(1) NOT NULL DEFAULT '0' COMMENT '鏄惁澶栭摼鑿滃崟',
                                  `hidden` tinyint(1) NOT NULL DEFAULT '0' COMMENT '鏄惁闅愯棌',
                                  `component_name` varchar(125) NOT NULL DEFAULT '' COMMENT '缁勪欢鍚嶇О',
                                  `component_path` varchar(125) NOT NULL DEFAULT '' COMMENT '缁勪欢璺緞',
                                  `sub_count` int(11) NOT NULL DEFAULT '0' COMMENT '瀛愯妭鐐规暟',
                                  `sort` int(11) NOT NULL DEFAULT '999' COMMENT '鎺掑簭',
                                  `create_by` varchar(32) NOT NULL,
                                  `create_time` datetime NOT NULL,
                                  `update_by` varchar(32) NOT NULL,
                                  `update_time` datetime NOT NULL,
                                  `tenant_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '绉熸埛id',
                                  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='璧勬簮鏉冮檺琛?;


-- money_pos.sys_role definition

CREATE TABLE `sys_role` (
                            `id` bigint(20) unsigned NOT NULL,
                            `role_code` varchar(32) NOT NULL COMMENT '瑙掕壊缂栫爜',
                            `role_name` varchar(32) NOT NULL COMMENT '瑙掕壊鍚嶇О',
                            `level` int(11) NOT NULL COMMENT '瑙掕壊绾у埆',
                            `description` varchar(32) NOT NULL DEFAULT '' COMMENT '瑙掕壊鎻忚堪',
                            `count` bigint(20) NOT NULL DEFAULT '0' COMMENT '瑙掕壊浜烘暟',
                            `enabled` tinyint(1) NOT NULL DEFAULT '1' COMMENT '鍙敤鐘舵€侊細0-绂佺敤锛?-鍚敤',
                            `create_by` varchar(32) NOT NULL,
                            `create_time` datetime NOT NULL,
                            `update_by` varchar(32) NOT NULL,
                            `update_time` datetime NOT NULL,
                            `tenant_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '绉熸埛id',
                            PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='瑙掕壊琛?;


-- money_pos.sys_role_permission_relation definition

CREATE TABLE `sys_role_permission_relation` (
                                                `id` bigint(20) unsigned NOT NULL,
                                                `permission_id` bigint(20) unsigned NOT NULL COMMENT '璧勬簮鏉冮檺id',
                                                `role_id` bigint(20) unsigned NOT NULL COMMENT '瑙掕壊id',
                                                `tenant_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '绉熸埛id',
                                                PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='瑙掕壊璧勬簮鏉冮檺鍏宠仈琛?;


-- money_pos.sys_tenant definition

CREATE TABLE `sys_tenant` (
                              `id` bigint(20) unsigned NOT NULL,
                              `tenant_code` varchar(32) NOT NULL COMMENT '绉熸埛code',
                              `logo` varchar(255) NOT NULL DEFAULT 'https://7up.pics/images/2023/10/21/logo.png' COMMENT 'logo',
                              `ico` varchar(255) NOT NULL DEFAULT '' COMMENT 'ico',
                              `domain` varchar(32) NOT NULL DEFAULT '' COMMENT '鍩熷悕',
                              `tenant_name` varchar(32) NOT NULL COMMENT '绉熸埛鍚嶇О',
                              `tenant_desc` varchar(255) NOT NULL DEFAULT '' COMMENT '绉熸埛鎻忚堪',
                              `deleted` tinyint(1) NOT NULL DEFAULT '0' COMMENT '閫昏緫鍒犻櫎',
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
                            `username` varchar(255) NOT NULL COMMENT '鐢ㄦ埛鍚?,
                            `password` varchar(255) NOT NULL COMMENT '瀵嗙爜',
                            `nickname` varchar(255) NOT NULL DEFAULT '' COMMENT '鏄电О',
                            `avatar` varchar(255) NOT NULL DEFAULT 'https://7up.pics/images/2023/10/21/superhero.png' COMMENT '澶村儚',
                            `phone` varchar(255) NOT NULL DEFAULT '' COMMENT '鎵嬫満鍙风爜',
                            `email` varchar(255) NOT NULL DEFAULT '' COMMENT '閭',
                            `remark` varchar(500) NOT NULL DEFAULT '' COMMENT '澶囨敞',
                            `enabled` tinyint(1) NOT NULL DEFAULT '1' COMMENT '鍙敤鐘舵€侊細0-绂佺敤锛?-鍚敤',
                            `init_login` tinyint(1) NOT NULL DEFAULT '1' COMMENT '鍒濇鐧诲綍锛?-涓嶆槸锛?-鏄?,
                            `last_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '鏈€鍚庣櫥褰曟椂闂?,
                            `create_by` varchar(32) NOT NULL,
                            `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
                            `update_by` varchar(32) NOT NULL,
                            `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
                            `tenant_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '绉熸埛id',
                            PRIMARY KEY (`id`) USING BTREE,
                            UNIQUE KEY `uniq_username` (`username`,`tenant_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='鐢ㄦ埛琛?;


-- money_pos.sys_user_role_relation definition

CREATE TABLE `sys_user_role_relation` (
                                          `id` bigint(20) unsigned NOT NULL,
                                          `user_id` bigint(20) unsigned NOT NULL COMMENT '鐢ㄦ埛id',
                                          `role_id` bigint(20) unsigned NOT NULL COMMENT '瑙掕壊id',
                                          `tenant_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '绉熸埛id',
                                          PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='鐢ㄦ埛瑙掕壊鍏宠仈琛?;


-- money_pos.ums_member definition

CREATE TABLE `ums_member` (
                              `id` bigint(20) NOT NULL,
                              `code` varchar(24) NOT NULL COMMENT '鍗″彿',
                              `name` varchar(24) NOT NULL COMMENT '浼氬憳鍚嶇О',
                              `type` varchar(10) NOT NULL COMMENT '浼氬憳绫诲瀷',
                              `phone` varchar(24) NOT NULL COMMENT '鎵嬫満鍙?,
                              `province` varchar(24) NOT NULL DEFAULT '' COMMENT '鐪佷唤',
                              `city` varchar(24) NOT NULL DEFAULT '' COMMENT '鍩庡競',
                              `district` varchar(24) NOT NULL DEFAULT '' COMMENT '鍦板尯',
                              `address` varchar(255) NOT NULL DEFAULT '' COMMENT '璇︾粏鍦板潃',
                              `coupon` decimal(15,2) NOT NULL DEFAULT '0.00' COMMENT '鎶电敤鍒?,
                              `consume_amount` decimal(12,2) NOT NULL DEFAULT '0.00' COMMENT '鎬绘秷璐归噾棰?,
                              `consume_coupon` decimal(12,2) NOT NULL DEFAULT '0.00' COMMENT '娑堣垂鎶电敤鍒?,
                              `consume_times` int(11) NOT NULL DEFAULT '0' COMMENT '娑堣垂娆℃暟',
                              `cancel_times` int(11) NOT NULL DEFAULT '0' COMMENT '鍙栨秷娆℃暟',
                              `remark` varchar(255) NOT NULL DEFAULT '' COMMENT '澶囨敞',
                              `deleted` tinyint(1) NOT NULL DEFAULT '0' COMMENT '閫昏緫鍒犻櫎',
                              `create_by` varchar(32) NOT NULL,
                              `create_time` datetime NOT NULL,
                              `update_by` varchar(32) NOT NULL,
                              `update_time` datetime NOT NULL,
                              `tenant_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '绉熸埛id',
                              PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='浼氬憳琛?;