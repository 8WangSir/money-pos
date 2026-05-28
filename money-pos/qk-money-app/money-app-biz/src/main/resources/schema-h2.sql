SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

DROP TABLE IF EXISTS ums_member;
CREATE TABLE ums_member (
    id BIGINT NOT NULL,
    code VARCHAR(24) NOT NULL,
    name VARCHAR(24) NOT NULL,
    type VARCHAR(10) NOT NULL,
    phone VARCHAR(24) NOT NULL,
    province VARCHAR(24) NOT NULL DEFAULT '',
    city VARCHAR(24) NOT NULL DEFAULT '',
    district VARCHAR(24) NOT NULL DEFAULT '',
    address VARCHAR(255) NOT NULL DEFAULT '',
    coupon DECIMAL(15,2) NOT NULL DEFAULT 0.00,
    consume_amount DECIMAL(12,2) NOT NULL DEFAULT 0.00,
    consume_coupon DECIMAL(12,2) NOT NULL DEFAULT 0.00,
    consume_times INT NOT NULL DEFAULT 0,
    cancel_times INT NOT NULL DEFAULT 0,
    remark VARCHAR(255) NOT NULL DEFAULT '',
    deleted TINYINT NOT NULL DEFAULT 0,
    create_by VARCHAR(32) NOT NULL,
    create_time TIMESTAMP NOT NULL,
    update_by VARCHAR(32) NOT NULL,
    update_time TIMESTAMP NOT NULL,
    tenant_id BIGINT NOT NULL DEFAULT 0,
    PRIMARY KEY (id)
);

DROP TABLE IF EXISTS sys_user_role_relation;
CREATE TABLE sys_user_role_relation (
    id BIGINT NOT NULL,
    user_id BIGINT NOT NULL,
    role_id BIGINT NOT NULL,
    tenant_id BIGINT NOT NULL DEFAULT 0,
    PRIMARY KEY (id)
);

DROP TABLE IF EXISTS sys_user;
CREATE TABLE sys_user (
    id BIGINT NOT NULL,
    username VARCHAR(255) NOT NULL,
    password VARCHAR(255) NOT NULL,
    nickname VARCHAR(255) NOT NULL DEFAULT '',
    avatar VARCHAR(255) NOT NULL DEFAULT 'https://7up.pics/images/2023/10/21/superhero.png',
    phone VARCHAR(255) NOT NULL DEFAULT '',
    email VARCHAR(255) NOT NULL DEFAULT '',
    remark VARCHAR(500) NOT NULL DEFAULT '',
    enabled TINYINT NOT NULL DEFAULT 1,
    init_login TINYINT NOT NULL DEFAULT 1,
    last_time TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    create_by VARCHAR(32) NOT NULL,
    create_time TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    update_by VARCHAR(32) NOT NULL,
    update_time TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    tenant_id BIGINT NOT NULL DEFAULT 0,
    PRIMARY KEY (id)
);

DROP TABLE IF EXISTS sys_tenant;
CREATE TABLE sys_tenant (
    id BIGINT NOT NULL,
    tenant_code VARCHAR(32) NOT NULL,
    logo VARCHAR(255) NOT NULL DEFAULT 'https://7up.pics/images/2023/10/21/logo.png',
    ico VARCHAR(255) NOT NULL DEFAULT '',
    domain VARCHAR(32) NOT NULL DEFAULT '',
    tenant_name VARCHAR(32) NOT NULL,
    tenant_desc VARCHAR(255) NOT NULL DEFAULT '',
    deleted TINYINT NOT NULL DEFAULT 0,
    create_by VARCHAR(32) NOT NULL,
    create_time TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    update_by VARCHAR(32) NOT NULL,
    update_time TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    tenant_id BIGINT NOT NULL DEFAULT 0,
    PRIMARY KEY (id)
);

DROP TABLE IF EXISTS sys_role_permission_relation;
CREATE TABLE sys_role_permission_relation (
    id BIGINT NOT NULL,
    permission_id BIGINT NOT NULL,
    role_id BIGINT NOT NULL,
    tenant_id BIGINT NOT NULL DEFAULT 0,
    PRIMARY KEY (id)
);

DROP TABLE IF EXISTS sys_role;
CREATE TABLE sys_role (
    id BIGINT NOT NULL,
    role_code VARCHAR(32) NOT NULL,
    role_name VARCHAR(32) NOT NULL,
    level INT NOT NULL,
    description VARCHAR(32) NOT NULL DEFAULT '',
    count BIGINT NOT NULL DEFAULT 0,
    enabled TINYINT NOT NULL DEFAULT 1,
    create_by VARCHAR(32) NOT NULL,
    create_time TIMESTAMP NOT NULL,
    update_by VARCHAR(32) NOT NULL,
    update_time TIMESTAMP NOT NULL,
    tenant_id BIGINT NOT NULL DEFAULT 0,
    PRIMARY KEY (id)
);

DROP TABLE IF EXISTS sys_permission;
CREATE TABLE sys_permission (
    id BIGINT NOT NULL,
    permission_name VARCHAR(32) NOT NULL,
    permission_type VARCHAR(10) NOT NULL,
    parent_id BIGINT NOT NULL DEFAULT 0,
    icon VARCHAR(255) NOT NULL DEFAULT '',
    permission VARCHAR(32) NOT NULL DEFAULT '',
    router_path VARCHAR(125) NOT NULL DEFAULT '',
    iframe TINYINT NOT NULL DEFAULT 0,
    "hidden" TINYINT NOT NULL DEFAULT 0,
    component_name VARCHAR(125) NOT NULL DEFAULT '',
    component_path VARCHAR(125) NOT NULL DEFAULT '',
    sub_count INT NOT NULL DEFAULT 0,
    "sort" INT NOT NULL DEFAULT 999,
    create_by VARCHAR(32) NOT NULL,
    create_time TIMESTAMP NOT NULL,
    update_by VARCHAR(32) NOT NULL,
    update_time TIMESTAMP NOT NULL,
    tenant_id BIGINT NOT NULL DEFAULT 0,
    PRIMARY KEY (id)
);

DROP TABLE IF EXISTS sys_dict_detail;
CREATE TABLE sys_dict_detail (
    id BIGINT NOT NULL,
    dict VARCHAR(64) NOT NULL,
    "value" VARCHAR(32) NOT NULL,
    cn_desc VARCHAR(255) NOT NULL,
    en_desc VARCHAR(255) NOT NULL DEFAULT '',
    "sort" INT NOT NULL DEFAULT 999,
    "hidden" TINYINT NOT NULL DEFAULT 0,
    create_by VARCHAR(32) NOT NULL,
    create_time TIMESTAMP NOT NULL,
    update_by VARCHAR(32) NOT NULL,
    update_time TIMESTAMP NOT NULL,
    PRIMARY KEY (id)
);

DROP TABLE IF EXISTS sys_dict;
CREATE TABLE sys_dict (
    id BIGINT NOT NULL,
    dict_name VARCHAR(64) NOT NULL,
    dict_desc VARCHAR(255) NOT NULL DEFAULT '',
    create_by VARCHAR(32) NOT NULL,
    create_time TIMESTAMP NOT NULL,
    update_by VARCHAR(32) NOT NULL,
    update_time TIMESTAMP NOT NULL,
    PRIMARY KEY (id)
);

DROP TABLE IF EXISTS provinces;
CREATE TABLE provinces (
    district_id VARCHAR(255),
    province VARCHAR(255),
    city VARCHAR(255),
    city_geocode VARCHAR(255),
    district VARCHAR(255),
    district_geocode VARCHAR(255),
    lon VARCHAR(255),
    lat VARCHAR(255)
);

DROP TABLE IF EXISTS oms_order_log;
CREATE TABLE oms_order_log (
    id BIGINT NOT NULL,
    order_id BIGINT NOT NULL,
    description VARCHAR(255) NOT NULL,
    create_by VARCHAR(32) NOT NULL,
    create_time TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    update_by VARCHAR(32) NOT NULL,
    update_time TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    tenant_id BIGINT NOT NULL DEFAULT 0,
    PRIMARY KEY (id)
);

DROP TABLE IF EXISTS oms_order_detail;
CREATE TABLE oms_order_detail (
    id BIGINT NOT NULL,
    order_no VARCHAR(32) NOT NULL,
    status VARCHAR(10) NOT NULL,
    goods_id BIGINT NOT NULL,
    goods_barcode VARCHAR(32) NOT NULL,
    goods_name VARCHAR(32) NOT NULL,
    goods_price DECIMAL(10,2) NOT NULL,
    quantity INT NOT NULL,
    sale_price DECIMAL(10,2) NOT NULL,
    purchase_price DECIMAL(10,2) NOT NULL,
    vip_price DECIMAL(10,2) NOT NULL,
    coupon DECIMAL(10,2) NOT NULL,
    return_quantity INT NOT NULL DEFAULT 0,
    create_by VARCHAR(32) NOT NULL,
    create_time TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    update_by VARCHAR(32) NOT NULL,
    update_time TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    tenant_id BIGINT NOT NULL DEFAULT 0,
    PRIMARY KEY (id)
);

DROP TABLE IF EXISTS oms_order;
CREATE TABLE oms_order (
    id BIGINT NOT NULL,
    order_no VARCHAR(32) NOT NULL,
    member VARCHAR(24) NOT NULL DEFAULT '零售',
    member_id BIGINT NOT NULL DEFAULT 0,
    vip TINYINT NOT NULL,
    status VARCHAR(10) NOT NULL,
    contact VARCHAR(24) NOT NULL DEFAULT '',
    province VARCHAR(24) NOT NULL DEFAULT '',
    city VARCHAR(24) NOT NULL DEFAULT '',
    district VARCHAR(24) NOT NULL DEFAULT '',
    address VARCHAR(255) NOT NULL DEFAULT '',
    cost_amount DECIMAL(10,2) NOT NULL,
    total_amount DECIMAL(10,2) NOT NULL,
    pay_amount DECIMAL(10,2) NOT NULL,
    coupon_amount DECIMAL(10,2) NOT NULL,
    final_sales_amount DECIMAL(10,2) NOT NULL,
    remark VARCHAR(255) NOT NULL DEFAULT '',
    payment_time TIMESTAMP NOT NULL,
    completion_time TIMESTAMP,
    create_by VARCHAR(32) NOT NULL,
    create_time TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    update_by VARCHAR(32) NOT NULL,
    update_time TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    tenant_id BIGINT NOT NULL DEFAULT 0,
    PRIMARY KEY (id)
);

DROP TABLE IF EXISTS gms_goods_category;
CREATE TABLE gms_goods_category (
    id BIGINT NOT NULL,
    pid BIGINT NOT NULL,
    icon VARCHAR(255) NOT NULL DEFAULT '',
    name VARCHAR(16) NOT NULL,
    goods_count INT NOT NULL DEFAULT 0,
    create_by VARCHAR(32) NOT NULL,
    create_time TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    update_by VARCHAR(32) NOT NULL,
    update_time TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    tenant_id BIGINT NOT NULL DEFAULT 0,
    PRIMARY KEY (id)
);

DROP TABLE IF EXISTS gms_goods;
CREATE TABLE gms_goods (
    id BIGINT NOT NULL,
    brand_id BIGINT,
    category_id BIGINT,
    barcode VARCHAR(128) NOT NULL,
    name VARCHAR(32) NOT NULL,
    pinyin VARCHAR(255) NOT NULL DEFAULT '',
    pic VARCHAR(128) NOT NULL DEFAULT '',
    unit VARCHAR(16) NOT NULL DEFAULT '',
    size VARCHAR(32) NOT NULL DEFAULT '',
    description VARCHAR(255) NOT NULL DEFAULT '',
    purchase_price DECIMAL(10,2) NOT NULL,
    sale_price DECIMAL(10,2) NOT NULL,
    vip_price DECIMAL(10,2) NOT NULL,
    coupon DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    stock BIGINT NOT NULL DEFAULT 0,
    sales BIGINT NOT NULL DEFAULT 0,
    status VARCHAR(10) NOT NULL DEFAULT 'SALE',
    create_by VARCHAR(32) NOT NULL,
    create_time TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    update_by VARCHAR(32) NOT NULL,
    update_time TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    tenant_id BIGINT NOT NULL DEFAULT 0,
    PRIMARY KEY (id)
);

DROP TABLE IF EXISTS gms_brand;
CREATE TABLE gms_brand (
    id BIGINT NOT NULL,
    logo VARCHAR(255) NOT NULL DEFAULT '',
    name VARCHAR(16) NOT NULL,
    description VARCHAR(500) NOT NULL DEFAULT '',
    goods_count INT NOT NULL DEFAULT 0,
    create_by VARCHAR(32) NOT NULL,
    create_time TIMESTAMP NOT NULL,
    update_by VARCHAR(32) NOT NULL,
    update_time TIMESTAMP NOT NULL,
    tenant_id BIGINT NOT NULL DEFAULT 0,
    PRIMARY KEY (id)
);

SET FOREIGN_KEY_CHECKS = 1;
