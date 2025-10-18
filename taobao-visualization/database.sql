-- 淘宝双十一大数据可视化分析系统数据库脚本

-- 创建数据库
CREATE DATABASE IF NOT EXISTS dbtaobao DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE dbtaobao;

-- 创建用户行为日志表
DROP TABLE IF EXISTS user_log;
CREATE TABLE user_log (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '主键ID',
    user_id VARCHAR(50) COMMENT '用户ID',
    item_id VARCHAR(50) COMMENT '商品ID',
    cat_id VARCHAR(50) COMMENT '商品类别ID',
    action INT COMMENT '用户行为：0-点击, 1-购买, 2-添加购物车, 3-特别关注',
    gender INT COMMENT '性别：0-女性, 1-男性',
    age_range INT COMMENT '年龄段：0-18岁以下, 1-18-24岁, 2-25-29岁, 3-30-34岁, 4-35-39岁, 5-40-49岁, 6-50岁以上',
    province VARCHAR(50) COMMENT '省份',
    log_time DATETIME COMMENT '记录时间',
    INDEX idx_action (action),
    INDEX idx_gender (gender),
    INDEX idx_age_range (age_range),
    INDEX idx_cat_id (cat_id),
    INDEX idx_province (province)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户行为日志表';

-- 插入示例数据（可根据实际需求调整）
-- 以下是一些示例数据，实际使用时应该导入真实的淘宝双11数据

-- 消费行为数据示例
INSERT INTO user_log (user_id, item_id, cat_id, action, gender, age_range, province, log_time) VALUES
('U001', 'I001', '1001', 0, 1, 2, '北京', '2024-11-11 00:01:23'),
('U002', 'I002', '1002', 1, 0, 3, '上海', '2024-11-11 00:05:45'),
('U003', 'I003', '1001', 2, 1, 1, '广东', '2024-11-11 00:10:12'),
('U004', 'I004', '1003', 3, 0, 2, '浙江', '2024-11-11 00:15:34'),
('U005', 'I005', '1002', 0, 1, 4, '江苏', '2024-11-11 00:20:56'),
('U006', 'I006', '1004', 1, 0, 2, '北京', '2024-11-11 00:25:18'),
('U007', 'I007', '1001', 2, 1, 3, '上海', '2024-11-11 00:30:40'),
('U008', 'I008', '1005', 0, 0, 1, '广东', '2024-11-11 00:35:02'),
('U009', 'I009', '1002', 1, 1, 5, '浙江', '2024-11-11 00:40:24'),
('U010', 'I010', '1003', 3, 0, 4, '江苏', '2024-11-11 00:45:46');

-- 批量生成更多示例数据
-- 这里可以根据需要生成更多测试数据
-- 实际项目中应该使用真实的淘宝双11数据集

-- 查询验证
-- 验证消费行为统计
SELECT action, COUNT(*) as num 
FROM user_log 
GROUP BY action 
ORDER BY action DESC;

-- 验证男女买家统计
SELECT gender, COUNT(*) as num 
FROM user_log 
GROUP BY gender 
ORDER BY gender DESC;

-- 验证年龄段统计
SELECT gender, age_range, COUNT(*) as num 
FROM user_log 
GROUP BY gender, age_range 
ORDER BY gender, age_range DESC;

-- 验证商品类别统计
SELECT cat_id, COUNT(*) as num 
FROM user_log 
GROUP BY cat_id 
ORDER BY COUNT(*) DESC 
LIMIT 5;

-- 验证省份统计
SELECT province, COUNT(*) as num 
FROM user_log 
GROUP BY province 
ORDER BY COUNT(*) DESC;
