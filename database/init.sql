-- 淘宝双十一大数据可视化分析系统数据库初始化脚本

-- 创建数据库
CREATE DATABASE IF NOT EXISTS dbtaobao DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE dbtaobao;

-- 创建用户行为日志表
CREATE TABLE IF NOT EXISTS user_log (
    id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '主键ID',
    user_id VARCHAR(50) NOT NULL COMMENT '用户ID',
    item_id VARCHAR(50) NOT NULL COMMENT '商品ID',
    cat_id VARCHAR(10) NOT NULL COMMENT '商品类别ID',
    action VARCHAR(10) NOT NULL COMMENT '行为类型：0-点击，1-购买，2-添加购物车，3-特别关注',
    gender VARCHAR(1) NOT NULL COMMENT '性别：0-女，1-男',
    age_range VARCHAR(1) NOT NULL COMMENT '年龄段：1-18岁以下，2-18-24岁，3-25-29岁，4-30-34岁，5-35-39岁，6-40-49岁，7-50岁以上',
    province VARCHAR(10) NOT NULL COMMENT '省份编码：1-北京，2-上海，3-广东，4-浙江，5-江苏，6-山东，7-河南，8-四川，9-湖北，10-湖南',
    create_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    INDEX idx_action (action),
    INDEX idx_gender (gender),
    INDEX idx_age_range (age_range),
    INDEX idx_province (province),
    INDEX idx_cat_id (cat_id)
) COMMENT='用户行为日志表';

-- 插入测试数据
INSERT INTO user_log (user_id, item_id, cat_id, action, gender, age_range, province) VALUES
-- 点击行为数据
('U001', 'I001', '1001', '0', '0', '2', '1'),
('U002', 'I002', '1002', '0', '1', '3', '2'),
('U003', 'I003', '1003', '0', '0', '4', '3'),
('U004', 'I004', '1004', '0', '1', '2', '4'),
('U005', 'I005', '1005', '0', '0', '3', '5'),
('U006', 'I006', '1001', '0', '1', '4', '6'),
('U007', 'I007', '1002', '0', '0', '5', '7'),
('U008', 'I008', '1003', '0', '1', '2', '8'),
('U009', 'I009', '1004', '0', '0', '3', '9'),
('U010', 'I010', '1005', '0', '1', '4', '10'),

-- 购买行为数据
('U001', 'I001', '1001', '1', '0', '2', '1'),
('U002', 'I002', '1002', '1', '1', '3', '2'),
('U003', 'I003', '1003', '1', '0', '4', '3'),
('U004', 'I004', '1004', '1', '1', '2', '4'),
('U005', 'I005', '1005', '1', '0', '3', '5'),

-- 添加购物车行为数据
('U006', 'I006', '1001', '2', '1', '4', '6'),
('U007', 'I007', '1002', '2', '0', '5', '7'),
('U008', 'I008', '1003', '2', '1', '2', '8'),
('U009', 'I009', '1004', '2', '0', '3', '9'),
('U010', 'I010', '1005', '2', '1', '4', '10'),
('U011', 'I011', '1001', '2', '0', '2', '1'),
('U012', 'I012', '1002', '2', '1', '3', '2'),

-- 特别关注行为数据
('U013', 'I013', '1003', '3', '0', '4', '3'),
('U014', 'I014', '1004', '3', '1', '2', '4'),
('U015', 'I015', '1005', '3', '0', '3', '5');

-- 添加更多测试数据以获得更好的可视化效果
INSERT INTO user_log (user_id, item_id, cat_id, action, gender, age_range, province) 
SELECT 
    CONCAT('U', LPAD(FLOOR(RAND() * 10000), 4, '0')) as user_id,
    CONCAT('I', LPAD(FLOOR(RAND() * 10000), 4, '0')) as item_id,
    CONCAT('100', FLOOR(RAND() * 5) + 1) as cat_id,
    FLOOR(RAND() * 4) as action,
    FLOOR(RAND() * 2) as gender,
    FLOOR(RAND() * 7) + 1 as age_range,
    FLOOR(RAND() * 10) + 1 as province
FROM 
    (SELECT 1 UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5) t1,
    (SELECT 1 UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5) t2,
    (SELECT 1 UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5) t3,
    (SELECT 1 UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5) t4
LIMIT 1000;

-- 查看数据统计
SELECT '数据插入完成，总记录数：' as message, COUNT(*) as total_records FROM user_log;
SELECT '各行为类型统计：' as message;
SELECT 
    CASE action 
        WHEN '0' THEN '点击'
        WHEN '1' THEN '购买' 
        WHEN '2' THEN '添加购物车'
        WHEN '3' THEN '特别关注'
        ELSE '未知'
    END as action_name,
    COUNT(*) as count
FROM user_log 
GROUP BY action 
ORDER BY action;