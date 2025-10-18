# 淘宝双十一大数据可视化分析系统

## 项目简介

本项目是一个基于Java Web技术栈和ECharts图表库开发的淘宝双十一大数据可视化分析系统。通过对用户行为数据的分析和可视化展示，帮助了解双十一期间用户的消费行为模式、性别分布、年龄结构、商品类别偏好以及地域分布特征。

## 技术栈

- **后端**: Java, JSP, Servlet
- **前端**: HTML5, CSS3, JavaScript, ECharts
- **数据库**: MySQL
- **构建工具**: Maven
- **服务器**: Tomcat

## 功能模块

### 1. 消费行为分析 (index.jsp)
- 展示所有买家的消费行为比例
- 包括：点击、购买、添加购物车、特别关注
- 使用玫瑰图(Rose Chart)进行可视化

### 2. 性别对比分析 (gender.jsp)
- 分析男女买家的交易对比
- 使用柱状图展示性别差异

### 3. 年龄段分析 (age.jsp)
- 分析不同年龄段男女买家的交易情况
- 使用分组柱状图进行对比展示

### 4. 商品类别分析 (category.jsp)
- 展示销量前五的商品类别
- 使用环形饼图进行可视化

### 5. 地域分析 (province.jsp)
- 展示各省份的成交量分布
- 使用中国地图和柱状图双重展示

## 项目结构

```
taobao-double11-visualization/
├── src/
│   └── main/
│       ├── java/
│       │   └── dbtaobao/
│       │       └── connDb.java          # 数据库连接类
│       └── webapp/
│           ├── WEB-INF/
│           │   └── web.xml              # Web应用配置
│           ├── js/
│           │   ├── echarts.min.js       # ECharts主文件
│           │   └── china.js             # 中国地图数据
│           ├── index.jsp                # 消费行为分析页面
│           ├── gender.jsp               # 性别对比分析页面
│           ├── age.jsp                  # 年龄段分析页面
│           ├── category.jsp             # 商品类别分析页面
│           └── province.jsp             # 地域分析页面
├── database/
│   └── init.sql                         # 数据库初始化脚本
├── pom.xml                              # Maven配置文件
└── README.md                            # 项目说明文档
```

## 环境要求

- JDK 8+
- MySQL 5.7+
- Maven 3.6+
- Tomcat 8.5+

## 安装部署

### 1. 数据库配置

```sql
-- 创建数据库
CREATE DATABASE dbtaobao DEFAULT CHARACTER SET utf8mb4;

-- 导入数据
mysql -u root -p dbtaobao < database/init.sql
```

### 2. 修改数据库连接

编辑 `src/main/java/dbtaobao/connDb.java` 文件，修改数据库连接信息：

```java
con = DriverManager.getConnection(
    "jdbc:MySQL://localhost:3306/dbtaobao",
    "your_username", 
    "your_password"
);
```

### 3. 编译打包

```bash
mvn clean compile
mvn package
```

### 4. 部署运行

将生成的 `target/taobao-double11-visualization.war` 文件部署到Tomcat服务器，或使用Maven插件直接运行：

```bash
mvn tomcat7:run
```

访问地址：http://localhost:8080

## 数据表结构

### user_log 表

| 字段名 | 类型 | 说明 |
|--------|------|------|
| id | BIGINT | 主键ID |
| user_id | VARCHAR(50) | 用户ID |
| item_id | VARCHAR(50) | 商品ID |
| cat_id | VARCHAR(10) | 商品类别ID |
| action | VARCHAR(10) | 行为类型(0-点击,1-购买,2-购物车,3-关注) |
| gender | VARCHAR(1) | 性别(0-女,1-男) |
| age_range | VARCHAR(1) | 年龄段(1-7对应不同年龄段) |
| province | VARCHAR(10) | 省份编码(1-10对应不同省份) |
| create_time | TIMESTAMP | 创建时间 |

## 核心功能说明

### 数据查询方法

1. **index()** - 查询所有买家消费行为比例
2. **index_1()** - 查询男女买家交易对比
3. **index_2()** - 查询男女买家各年龄段交易对比
4. **index_3()** - 查询销量前五的商品类别
5. **index_4()** - 查询各省份总成交量对比

### 可视化特性

- 响应式设计，支持不同屏幕尺寸
- 动画效果，提升用户体验
- 交互功能，支持数据钻取
- 现代化UI设计，美观大方

## 扩展功能

可以根据需要扩展以下功能：

1. 用户登录认证
2. 数据导出功能
3. 实时数据更新
4. 更多维度的数据分析
5. 数据预测和趋势分析

## 注意事项

1. 确保MySQL服务正常运行
2. 检查数据库连接配置是否正确
3. 确保所有依赖包已正确下载
4. 建议使用Chrome或Firefox浏览器访问

## 作者信息

项目开发：淘宝双十一大数据可视化分析系统
开发时间：2024年
技术支持：基于ECharts的数据可视化解决方案