-- 淘宝双十一大数据可视化分析项目
-- 数据库建表脚本

-- 创建数据库
CREATE DATABASE IF NOT EXISTS dbtaobao DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE dbtaobao;

-- 创建用户日志表
DROP TABLE IF EXISTS user_log;

CREATE TABLE user_log (
    id INT AUTO_INCREMENT PRIMARY KEY COMMENT '主键ID',
    user_id VARCHAR(50) COMMENT '用户ID',
    item_id VARCHAR(50) COMMENT '商品ID',
    cat_id VARCHAR(50) COMMENT '商品类别ID',
    merchant_id VARCHAR(50) COMMENT '商家ID',
    brand_id VARCHAR(50) COMMENT '品牌ID',
    month VARCHAR(10) COMMENT '月份',
    day VARCHAR(10) COMMENT '日期',
    action TINYINT COMMENT '用户行为：0-点击 1-添加购物车 2-购买 3-特别关注',
    age_range TINYINT COMMENT '年龄段：1-18岁以下 2-18-24岁 3-25-29岁 4-30-34岁 5-35-39岁 6-40-49岁 7-50岁以上 8-未知',
    gender TINYINT COMMENT '性别：0-女 1-男',
    province VARCHAR(50) COMMENT '省份',
    INDEX idx_action (action),
    INDEX idx_gender (gender),
    INDEX idx_age_range (age_range),
    INDEX idx_cat_id (cat_id),
    INDEX idx_province (province)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户行为日志表';


-- 插入测试数据示例
-- 注意：实际项目中应该导入真实的双十一数据

INSERT INTO user_log (user_id, item_id, cat_id, merchant_id, brand_id, month, day, action, age_range, gender, province) VALUES
-- 点击行为数据
('U001', 'I001', 'C001', 'M001', 'B001', '11', '11', 0, 2, 1, '浙江省'),
('U002', 'I002', 'C002', 'M002', 'B002', '11', '11', 0, 3, 0, '广东省'),
('U003', 'I003', 'C001', 'M001', 'B001', '11', '11', 0, 4, 1, '上海市'),
('U004', 'I004', 'C003', 'M003', 'B003', '11', '11', 0, 2, 0, '北京市'),
('U005', 'I005', 'C002', 'M002', 'B002', '11', '11', 0, 5, 1, '江苏省'),

-- 添加购物车行为数据
('U001', 'I001', 'C001', 'M001', 'B001', '11', '11', 1, 2, 1, '浙江省'),
('U002', 'I002', 'C002', 'M002', 'B002', '11', '11', 1, 3, 0, '广东省'),
('U006', 'I006', 'C003', 'M003', 'B003', '11', '11', 1, 3, 0, '四川省'),
('U007', 'I007', 'C001', 'M001', 'B001', '11', '11', 1, 4, 1, '山东省'),

-- 购买行为数据
('U001', 'I001', 'C001', 'M001', 'B001', '11', '11', 2, 2, 1, '浙江省'),
('U002', 'I002', 'C002', 'M002', 'B002', '11', '11', 2, 3, 0, '广东省'),
('U008', 'I008', 'C004', 'M004', 'B004', '11', '11', 2, 5, 0, '湖北省'),
('U009', 'I009', 'C005', 'M005', 'B005', '11', '11', 2, 6, 1, '河南省'),

-- 特别关注行为数据
('U010', 'I010', 'C001', 'M001', 'B001', '11', '11', 3, 2, 0, '湖南省'),
('U011', 'I011', 'C002', 'M002', 'B002', '11', '11', 3, 3, 1, '安徽省'),
('U012', 'I012', 'C003', 'M003', 'B003', '11', '11', 3, 4, 0, '福建省');


-- 批量生成更多测试数据的存储过程（可选）
DELIMITER //

CREATE PROCEDURE generate_test_data()
BEGIN
    DECLARE i INT DEFAULT 0;
    DECLARE max_records INT DEFAULT 10000;
    DECLARE random_action TINYINT;
    DECLARE random_gender TINYINT;
    DECLARE random_age TINYINT;
    DECLARE random_cat VARCHAR(10);
    DECLARE random_province VARCHAR(20);
    
    -- 省份列表
    DECLARE provinces VARCHAR(500) DEFAULT '北京市,上海市,天津市,重庆市,河北省,山西省,辽宁省,吉林省,黑龙江省,江苏省,浙江省,安徽省,福建省,江西省,山东省,河南省,湖北省,湖南省,广东省,海南省,四川省,贵州省,云南省,陕西省,甘肃省,青海省,内蒙古,广西,西藏,宁夏,新疆';
    
    WHILE i < max_records DO
        -- 生成随机数据
        SET random_action = FLOOR(RAND() * 4);
        SET random_gender = FLOOR(RAND() * 2);
        SET random_age = FLOOR(RAND() * 8) + 1;
        SET random_cat = CONCAT('C', LPAD(FLOOR(RAND() * 100) + 1, 3, '0'));
        SET random_province = SUBSTRING_INDEX(SUBSTRING_INDEX(provinces, ',', FLOOR(RAND() * 31) + 1), ',', -1);
        
        INSERT INTO user_log (user_id, item_id, cat_id, merchant_id, brand_id, month, day, action, age_range, gender, province)
        VALUES (
            CONCAT('U', LPAD(i, 6, '0')),
            CONCAT('I', LPAD(FLOOR(RAND() * 1000), 6, '0')),
            random_cat,
            CONCAT('M', LPAD(FLOOR(RAND() * 100), 3, '0')),
            CONCAT('B', LPAD(FLOOR(RAND() * 50), 3, '0')),
            '11',
            LPAD(FLOOR(RAND() * 30) + 1, 2, '0'),
            random_action,
            random_age,
            random_gender,
            random_province
        );
        
        SET i = i + 1;
    END WHILE;
END //

DELIMITER ;

-- 调用存储过程生成测试数据（可选，根据需要执行）
-- CALL generate_test_data();

-- 查询统计信息
SELECT '数据统计' AS info;
SELECT 
    '总记录数' AS 统计项,
    COUNT(*) AS 数量
FROM user_log
UNION ALL
SELECT 
    '点击行为' AS 统计项,
    COUNT(*) AS 数量
FROM user_log WHERE action = 0
UNION ALL
SELECT 
    '添加购物车' AS 统计项,
    COUNT(*) AS 数量
FROM user_log WHERE action = 1
UNION ALL
SELECT 
    '购买行为' AS 统计项,
    COUNT(*) AS 数量
FROM user_log WHERE action = 2
UNION ALL
SELECT 
    '特别关注' AS 统计项,
    COUNT(*) AS 数量
FROM user_log WHERE action = 3;
