-- 创建淘宝双11数据分析数据库
CREATE DATABASE IF NOT EXISTS dbtaobao CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE dbtaobao;

-- 创建用户日志表
CREATE TABLE IF NOT EXISTS user_log (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id VARCHAR(50) NOT NULL COMMENT '用户ID',
    item_id VARCHAR(50) NOT NULL COMMENT '商品ID',
    cat_id VARCHAR(50) COMMENT '商品类别ID',
    merchant_id VARCHAR(50) COMMENT '商家ID',
    brand_id VARCHAR(50) COMMENT '品牌ID',
    action INT COMMENT '用户行为：0-点击，1-添加购物车，2-购买，3-收藏',
    gender INT COMMENT '性别：0-女，1-男',
    age_range INT COMMENT '年龄段：0:<18, 1:18-24, 2:25-29, 3:30-34, 4:35-39, 5:40-49, 6:50+',
    province VARCHAR(10) COMMENT '省份编码',
    city VARCHAR(10) COMMENT '城市编码',
    action_time TIMESTAMP COMMENT '行为时间',
    KEY idx_action (action),
    KEY idx_gender (gender),
    KEY idx_age_range (age_range),
    KEY idx_province (province),
    KEY idx_cat_id (cat_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户行为日志表';

-- 插入测试数据
-- 这里插入一些示例数据，实际项目中应该导入真实的淘宝双11数据
INSERT INTO user_log (user_id, item_id, cat_id, merchant_id, brand_id, action, gender, age_range, province, city, action_time) VALUES
-- 添加各种不同行为的数据
('u001', 'i001', 'c001', 'm001', 'b001', 0, 1, 2, '110000', '110100', '2023-11-11 10:00:00'),
('u002', 'i002', 'c002', 'm002', 'b002', 1, 0, 3, '310000', '310100', '2023-11-11 10:05:00'),
('u003', 'i003', 'c003', 'm003', 'b003', 2, 1, 1, '440000', '440100', '2023-11-11 10:10:00'),
('u004', 'i004', 'c004', 'm004', 'b004', 3, 0, 4, '320000', '320100', '2023-11-11 10:15:00'),
('u005', 'i005', 'c005', 'm005', 'b005', 0, 1, 2, '330000', '330100', '2023-11-11 10:20:00'),
('u006', 'i006', 'c001', 'm006', 'b006', 1, 0, 5, '510000', '510100', '2023-11-11 10:25:00'),
('u007', 'i007', 'c002', 'm007', 'b007', 2, 1, 3, '420000', '420100', '2023-11-11 10:30:00'),
('u008', 'i008', 'c003', 'm008', 'b008', 0, 0, 2, '370000', '370100', '2023-11-11 10:35:00'),
('u009', 'i009', 'c004', 'm009', 'b009', 3, 1, 1, '410000', '410100', '2023-11-11 10:40:00'),
('u010', 'i010', 'c005', 'm010', 'b010', 1, 0, 4, '430000', '430100', '2023-11-11 10:45:00');

-- 批量插入更多测试数据以展示数据分析效果
DELIMITER $$
CREATE PROCEDURE generate_test_data()
BEGIN
    DECLARE i INT DEFAULT 1;
    DECLARE max_records INT DEFAULT 10000;
    
    WHILE i <= max_records DO
        INSERT INTO user_log (user_id, item_id, cat_id, merchant_id, brand_id, action, gender, age_range, province, city, action_time)
        VALUES (
            CONCAT('u', LPAD(i, 6, '0')),
            CONCAT('i', LPAD(FLOOR(1 + RAND() * 1000), 6, '0')),
            CONCAT('c', LPAD(FLOOR(1 + RAND() * 5), 3, '0')),
            CONCAT('m', LPAD(FLOOR(1 + RAND() * 100), 4, '0')),
            CONCAT('b', LPAD(FLOOR(1 + RAND() * 50), 4, '0')),
            FLOOR(RAND() * 4),  -- action: 0-3
            FLOOR(RAND() * 2),  -- gender: 0-1
            FLOOR(RAND() * 7),  -- age_range: 0-6
            CASE FLOOR(RAND() * 10)
                WHEN 0 THEN '110000'  -- 北京
                WHEN 1 THEN '310000'  -- 上海
                WHEN 2 THEN '440000'  -- 广东
                WHEN 3 THEN '320000'  -- 江苏
                WHEN 4 THEN '330000'  -- 浙江
                WHEN 5 THEN '370000'  -- 山东
                WHEN 6 THEN '410000'  -- 河南
                WHEN 7 THEN '420000'  -- 湖北
                WHEN 8 THEN '510000'  -- 四川
                ELSE '500000'  -- 重庆
            END,
            CONCAT(FLOOR(100000 + RAND() * 900000)),
            DATE_ADD('2023-11-11 00:00:00', INTERVAL FLOOR(RAND() * 86400) SECOND)
        );
        
        SET i = i + 1;
    END WHILE;
END$$
DELIMITER ;

-- 执行存储过程生成测试数据
CALL generate_test_data();

-- 删除存储过程
DROP PROCEDURE IF EXISTS generate_test_data;

-- 查看数据分布
SELECT 
    '行为类型分布' as '统计项',
    action,
    CASE action 
        WHEN 0 THEN '点击'
        WHEN 1 THEN '添加购物车'
        WHEN 2 THEN '购买'
        WHEN 3 THEN '收藏'
    END as '行为',
    COUNT(*) as '数量'
FROM user_log 
GROUP BY action;

SELECT 
    '性别分布' as '统计项',
    gender,
    CASE gender 
        WHEN 0 THEN '女'
        WHEN 1 THEN '男'
    END as '性别',
    COUNT(*) as '数量'
FROM user_log 
GROUP BY gender;

SELECT 
    '省份TOP5' as '统计项',
    province,
    COUNT(*) as '数量'
FROM user_log 
GROUP BY province 
ORDER BY COUNT(*) DESC 
LIMIT 5;