# 淘宝双十一大数据可视化分析系统

## 项目简介

本项目是基于淘宝双十一购物狂欢节真实交易数据的可视化分析系统，通过多维度的数据分析和图表展示，帮助用户深入了解双11期间的消费行为、用户画像、商品销售等关键指标。

## 技术栈

- **后端**: Java + JDBC
- **前端**: JSP + HTML5 + CSS3
- **数据库**: MySQL
- **可视化**: ECharts
- **服务器**: Apache Tomcat

## 项目结构

```
taobao-visualization/
├── src/
│   └── dbtaobao/
│       └── connDb.java          # 数据库连接和查询类
├── WebContent/
│   ├── WEB-INF/
│   │   └── web.xml              # Web应用配置文件
│   ├── js/
│   │   ├── echarts.min.js       # ECharts核心库（需下载）
│   │   └── china.js             # 中国地图数据（需下载）
│   ├── home.jsp                 # 首页导航
│   ├── index.jsp                # 消费行为分析
│   ├── index_1.jsp              # 男女买家对比
│   ├── index_2.jsp              # 年龄段分析
│   ├── index_3.jsp              # 热门商品类别
│   └── index_4.jsp              # 省份成交分布地图
└── README.md
```

## 功能模块

### 1. 消费行为分析 (index.jsp)
- 展示所有买家的消费行为比例
- 包括：点击、购买、添加购物车、特别关注
- 图表类型：玫瑰图

### 2. 男女买家对比 (index_1.jsp)
- 对比男性和女性买家的交易量
- 图表类型：柱状图

### 3. 年龄段分析 (index_2.jsp)
- 展示不同年龄段男女买家的交易量分布
- 年龄段：18岁以下、18-24岁、25-29岁、30-34岁、35-39岁、40-49岁、50岁以上
- 图表类型：分组柱状图

### 4. 热门商品类别 (index_3.jsp)
- 展示销量前五的商品类别
- 图表类型：横向柱状图

### 5. 省份成交分布 (index_4.jsp)
- 通过中国地图展示各省份的成交量
- 图表类型：地图热力图

## 数据库配置

### 数据库名称
```
dbtaobao
```

### 数据表结构
```sql
CREATE TABLE user_log (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id VARCHAR(50),
    item_id VARCHAR(50),
    cat_id VARCHAR(50),
    action INT,           -- 0:点击 1:购买 2:添加购物车 3:特别关注
    gender INT,           -- 0:女 1:男
    age_range INT,        -- 0-6 代表不同年龄段
    province VARCHAR(50),
    log_time DATETIME
);
```

### 修改数据库连接配置
在 `src/dbtaobao/connDb.java` 中修改以下配置：
```java
con = DriverManager.getConnection(
    "jdbc:MySQL://localhost:3306/dbtaobao",  // 数据库地址
    "root",                                   // 用户名
    "root"                                    // 密码
);
```

## 安装部署

### 1. 环境准备
- JDK 1.8+
- Apache Tomcat 8.0+
- MySQL 5.7+
- Eclipse/IntelliJ IDEA

### 2. 下载依赖文件
需要下载以下JavaScript库并放入 `WebContent/js/` 目录：

- **ECharts核心库**: [echarts.min.js](https://cdn.jsdelivr.net/npm/echarts@5/dist/echarts.min.js)
- **中国地图数据**: [china.js](https://cdn.jsdelivr.net/npm/echarts@4/map/js/china.js)

### 3. 导入数据库
```bash
# 创建数据库
mysql -u root -p
CREATE DATABASE dbtaobao DEFAULT CHARACTER SET utf8mb4;

# 导入数据（如果有SQL文件）
mysql -u root -p dbtaobao < data.sql
```

### 4. 导入项目
1. 在IDE中导入项目
2. 配置Tomcat服务器
3. 添加MySQL JDBC驱动（mysql-connector-java-5.1.47.jar）到项目lib目录

### 5. 运行项目
1. 启动MySQL服务
2. 启动Tomcat服务器
3. 访问：`http://localhost:8080/taobao-visualization/`

## 使用说明

1. 首次访问会自动跳转到首页（home.jsp）
2. 点击首页的卡片或顶部导航栏可进入不同的分析页面
3. 每个分析页面都会实时从数据库获取最新数据
4. 地图支持鼠标缩放和拖拽

## 注意事项

1. 确保数据库服务已启动
2. 检查数据库连接配置是否正确
3. 确保已下载并放置ECharts相关JS文件
4. 建议使用Chrome或Firefox浏览器以获得最佳体验
5. 如果中国地图无法显示，检查china.js是否正确加载

## 可能的改进方向

1. 增加数据筛选功能（按时间段、地区等）
2. 添加数据导出功能（Excel、PDF）
3. 实现数据实时刷新
4. 增加更多维度的数据分析
5. 优化前端UI设计
6. 增加用户登录和权限管理
7. 使用Ajax异步加载数据

## 常见问题

### 1. 页面显示乱码
- 确保数据库字符集为utf8mb4
- 检查JSP页面编码设置
- 配置Tomcat的URIEncoding="UTF-8"

### 2. 图表不显示
- 检查echarts.min.js是否正确加载
- 打开浏览器控制台查看错误信息
- 确认数据查询返回结果

### 3. 数据库连接失败
- 检查MySQL服务是否启动
- 确认数据库名称、用户名、密码是否正确
- 检查JDBC驱动是否已添加

## 作者信息

项目用于淘宝双十一大数据可视化分析课程作业

## 许可证

本项目仅供学习交流使用
