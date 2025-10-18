# 淘宝双11大数据可视化分析平台

## 项目简介
这是一个基于Java Web和ECharts的淘宝双11大数据可视化分析平台，通过对用户行为数据的多维度分析，提供直观的数据可视化展示。

## 技术栈
- **后端**: Java + JSP + JDBC
- **前端**: HTML5 + CSS3 + JavaScript
- **可视化**: ECharts 5.0
- **数据库**: MySQL 5.7+

## 项目结构
```
项目根目录/
├── Java Resources/
│   └── src/
│       └── dbtaobao/
│           └── connDb.java          # 数据库连接和查询类
├── WebContent/
│   ├── js/
│   │   ├── echarts.min.js          # ECharts核心库
│   │   └── china.js                 # 中国地图数据
│   ├── WEB-INF/
│   │   ├── lib/
│   │   │   └── mysql-connector-java-5.1.45-bin.jar
│   │   └── web.xml                  # Web应用配置文件
│   ├── error/
│   │   ├── 404.jsp                  # 404错误页面
│   │   └── 500.jsp                  # 500错误页面
│   ├── home.jsp                     # 首页导航
│   ├── index.jsp                    # 消费行为分析
│   ├── index1.jsp                   # 男女买家对比
│   ├── index2.jsp                   # 年龄段分析
│   ├── index3.jsp                   # 热门商品类别
│   └── index4.jsp                   # 地域分布分析
└── database/
    └── create_tables.sql            # 数据库建表脚本
```

## 功能模块

### 1. 消费行为分析 (index.jsp)
- 展示用户的点击、购买、收藏、添加购物车等行为比例
- 使用玫瑰饼图展示各种消费行为的占比

### 2. 男女买家对比 (index1.jsp)
- 对比男性和女性买家的购买数量
- 使用环形饼图展示性别分布

### 3. 年龄段分析 (index2.jsp)
- 展示不同年龄段男女买家的交易对比
- 使用柱状图展示各年龄段的数据分布

### 4. 热门商品类别 (index3.jsp)
- 展示销量前五的商品类别
- 结合饼图和排行榜展示热门商品

### 5. 地域分布分析 (index4.jsp)
- 展示各省份的总成交量
- 使用中国地图热力图展示地域分布

## 安装部署

### 1. 环境要求
- JDK 1.8 或以上
- Apache Tomcat 8.0 或以上
- MySQL 5.7 或以上
- Eclipse 或 IntelliJ IDEA（可选）

### 2. 数据库配置
1. 创建数据库：
```sql
CREATE DATABASE dbtaobao CHARACTER SET utf8mb4;
```

2. 执行建表脚本：
```bash
mysql -u root -p dbtaobao < database/create_tables.sql
```

3. 修改数据库连接配置（如果需要）：
编辑 `Java Resources/src/dbtaobao/connDb.java` 文件中的连接参数：
```java
con = DriverManager.getConnection("jdbc:MySQL://localhost:3306/dbtaobao","root","root");
```

### 3. 依赖配置
1. 下载并添加以下依赖到 `WebContent/WEB-INF/lib/` 目录：
   - mysql-connector-java-5.1.45-bin.jar（或更高版本）

2. 下载并添加ECharts到 `WebContent/js/` 目录：
   - [ECharts官网下载](https://echarts.apache.org/zh/download.html)
   - 需要下载 `echarts.min.js` 和 `china.js`（中国地图）

### 4. 部署运行
1. 将项目导入到IDE中（Eclipse/IntelliJ IDEA）
2. 配置Tomcat服务器
3. 部署项目到Tomcat
4. 启动Tomcat服务器
5. 访问 `http://localhost:8080/项目名/home.jsp`

## 注意事项

1. **数据库连接**：确保MySQL服务正在运行，并且用户名密码正确
2. **字符编码**：所有JSP页面都使用UTF-8编码，确保中文显示正常
3. **浏览器兼容**：建议使用Chrome、Firefox、Edge等现代浏览器
4. **测试数据**：SQL脚本中包含了生成测试数据的存储过程，会自动生成10000条测试数据

## 项目特色

1. **响应式设计**：所有页面都支持窗口自适应
2. **动画效果**：图表加载时有动画效果，提升用户体验
3. **统一导航**：每个页面都有统一的导航栏，方便切换
4. **美观UI**：采用渐变色和现代化设计风格
5. **数据可视化**：使用ECharts实现丰富的图表展示

## 扩展建议

1. **实时数据**：可以接入实时数据流，实现实时数据分析
2. **更多维度**：添加时间维度分析，如按小时、按日期的趋势分析
3. **用户画像**：基于现有数据构建用户画像系统
4. **预测分析**：加入机器学习算法，预测销售趋势
5. **导出功能**：添加数据和图表导出功能

## 常见问题

### Q1: 页面显示乱码？
A: 检查数据库字符集是否为utf8mb4，JSP页面编码是否为UTF-8

### Q2: 图表不显示？
A: 检查echarts.min.js是否正确引入，浏览器控制台是否有错误信息

### Q3: 地图不显示？
A: 需要额外下载china.js文件，放在js目录下

### Q4: 数据库连接失败？
A: 检查MySQL服务是否启动，用户名密码是否正确，端口是否为3306

## 作者
淘宝双11大数据可视化分析团队

## 许可证
MIT License