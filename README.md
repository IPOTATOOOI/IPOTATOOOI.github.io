# 淘宝双十一大数据可视化分析系统

## 项目简介

本项目是一个基于Java Web技术栈的淘宝双十一大数据可视化分析系统，使用ECharts图表库实现数据的可视化展示。

## 技术栈

- **后端**: Java, JSP, MySQL
- **前端**: HTML5, CSS3, JavaScript, ECharts
- **服务器**: Tomcat
- **数据库**: MySQL

## 项目结构

```
workspace/
├── Java Resources/
│   └── src/
│       └── dbtaobao/
│           └── connDb.java          # 数据库连接和查询类
├── WebContent/
│   ├── css/
│   │   └── style.css               # 样式文件
│   ├── js/
│   │   ├── echarts.min.js          # ECharts核心库
│   │   └── china.js                # 中国地图数据
│   ├── WEB-INF/
│   │   ├── lib/                    # 依赖库目录
│   │   └── web.xml                 # Web应用配置文件
│   ├── index.jsp                   # 消费行为分析页面
│   ├── index1.jsp                  # 性别对比分析页面
│   ├── index2.jsp                  # 年龄段分析页面
│   ├── index3.jsp                  # 热门商品类别页面
│   └── index4.jsp                  # 地域分析页面
└── README.md                       # 项目说明文档
```

## 功能模块

### 1. 消费行为分析 (index.jsp)
- 展示用户的四种消费行为：特别关注、购买、添加购物车、点击
- 使用玫瑰图(Rose Chart)展示各行为的比例分布
- 提供统计卡片显示具体数据

### 2. 性别对比分析 (index1.jsp)
- 对比男女用户的交易量差异
- 使用柱状图展示性别消费对比
- 计算并显示性别比例和消费主力群体

### 3. 年龄段分析 (index2.jsp)
- 分析不同年龄段男女用户的消费情况
- 使用分组柱状图展示年龄段消费分布
- 支持8个年龄段的详细对比

### 4. 热门商品类别 (index3.jsp)
- 展示销量前五的商品类别
- 使用环形饼图展示商品类别分布
- 提供商品类别排行榜

### 5. 地域分析 (index4.jsp)
- 展示全国各省份的成交量分布
- 使用中国地图可视化地域数据
- 提供省份成交量排行榜

## 数据库设计

### user_log 表结构
```sql
CREATE TABLE user_log (
    id INT PRIMARY KEY AUTO_INCREMENT,
    action VARCHAR(10),          -- 消费行为 (0:点击, 1:购买, 2:加购物车, 3:特别关注)
    gender VARCHAR(1),           -- 性别 (0:女, 1:男)
    age_range VARCHAR(1),        -- 年龄段 (1-8代表不同年龄段)
    cat_id VARCHAR(10),          -- 商品类别ID
    province VARCHAR(10)         -- 省份编码
);
```

## 安装和部署

### 环境要求
- JDK 1.8+
- Tomcat 8.0+
- MySQL 5.7+
- Maven 3.6+ (可选)

### 部署步骤

1. **数据库配置**
   ```sql
   -- 创建数据库
   CREATE DATABASE dbtaobao CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
   
   -- 创建用户表 (根据实际需求调整)
   USE dbtaobao;
   CREATE TABLE user_log (
       id INT PRIMARY KEY AUTO_INCREMENT,
       action VARCHAR(10),
       gender VARCHAR(1),
       age_range VARCHAR(1),
       cat_id VARCHAR(10),
       province VARCHAR(10)
   );
   ```

2. **修改数据库连接**
   
   编辑 `connDb.java` 文件中的数据库连接信息：
   ```java
   con = DriverManager.getConnection("jdbc:MySQL://localhost:3306/dbtaobao","root","root");
   ```

3. **下载依赖库**
   
   将以下JAR文件放入 `WebContent/WEB-INF/lib/` 目录：
   - mysql-connector-java-8.0.x.jar

4. **下载ECharts文件**
   
   从 [ECharts官网](https://echarts.apache.org/zh/download.html) 下载：
   - `echarts.min.js` - 替换 `WebContent/js/echarts.min.js`
   - `china.js` - 中国地图数据，替换 `WebContent/js/china.js`

5. **部署到Tomcat**
   
   将整个项目部署到Tomcat的webapps目录下

6. **启动访问**
   
   启动Tomcat，访问：`http://localhost:8080/项目名/`

## 使用说明

1. **导航菜单**: 页面顶部提供5个分析模块的导航链接
2. **数据统计**: 每个页面都提供关键数据的统计卡片
3. **图表交互**: 支持鼠标悬停查看详细数据，部分图表支持点击交互
4. **响应式设计**: 支持PC和移动设备访问

## 自定义配置

### 修改商品类别映射
在 `index3.jsp` 中修改 `categoryNames` 对象：
```javascript
var categoryNames = {
    '1': '🎮 数码电子',
    '2': '👗 服装鞋帽',
    // 添加更多类别...
};
```

### 修改省份映射
在 `index4.jsp` 中修改 `provinceMap` 对象：
```javascript
var provinceMap = {
    '1': '北京',
    '2': '上海',
    // 添加更多省份...
};
```

### 自定义样式
修改 `css/style.css` 文件来调整页面样式和主题色彩。

## 注意事项

1. **数据库连接**: 确保MySQL服务正常运行，数据库连接信息正确
2. **ECharts版本**: 建议使用ECharts 5.x版本以获得最佳兼容性
3. **浏览器兼容**: 建议使用现代浏览器(Chrome, Firefox, Safari, Edge)
4. **数据格式**: 确保数据库中的数据格式与代码中的处理逻辑一致

## 扩展功能

可以考虑添加以下功能：
- 实时数据更新
- 数据导出功能
- 更多图表类型
- 用户权限管理
- 数据钻取分析

## 许可证

本项目仅用于学习和教育目的。

## 联系方式

如有问题请联系开发团队。