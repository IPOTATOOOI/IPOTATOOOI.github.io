# 淘宝双十一大数据可视化分析系统 - 安装指南

## 一、环境准备

### 1. 必需软件
- **JDK**: 1.8 或更高版本
- **Apache Tomcat**: 8.0 或更高版本
- **MySQL**: 5.7 或更高版本
- **IDE**: Eclipse 或 IntelliJ IDEA

### 2. 检查环境
```bash
# 检查Java版本
java -version

# 检查MySQL版本
mysql --version
```

## 二、下载依赖文件

### 1. MySQL JDBC驱动
下载地址：https://dev.mysql.com/downloads/connector/j/

推荐版本：mysql-connector-java-5.1.47.jar

### 2. ECharts库文件
需要下载以下两个文件并放入 `WebContent/js/` 目录：

#### echarts.min.js
- **在线CDN**: https://cdn.jsdelivr.net/npm/echarts@5/dist/echarts.min.js
- **下载方式**: 
  ```bash
  cd WebContent/js/
  wget https://cdn.jsdelivr.net/npm/echarts@5/dist/echarts.min.js
  ```
  或在浏览器中访问上述链接，右键保存为 `echarts.min.js`

#### china.js (中国地图数据)
- **在线CDN**: https://cdn.jsdelivr.net/npm/echarts@4/map/js/china.js
- **下载方式**: 
  ```bash
  cd WebContent/js/
  wget https://cdn.jsdelivr.net/npm/echarts@4/map/js/china.js
  ```
  或在浏览器中访问上述链接，右键保存为 `china.js`

### 3. 验证文件结构
确保以下文件存在：
```
WebContent/
├── js/
│   ├── echarts.min.js    ← 必须存在
│   └── china.js          ← 必须存在
```

## 三、数据库配置

### 1. 启动MySQL服务
```bash
# Linux/Mac
sudo service mysql start
# 或
sudo systemctl start mysql

# Windows
net start mysql
```

### 2. 创建数据库
```bash
# 登录MySQL
mysql -u root -p

# 执行SQL脚本
source /path/to/database.sql
```

或者手动执行：
```sql
CREATE DATABASE IF NOT EXISTS dbtaobao DEFAULT CHARACTER SET utf8mb4;
USE dbtaobao;
-- 然后执行 database.sql 中的其他语句
```

### 3. 配置数据库连接
编辑 `src/dbtaobao/connDb.java`，修改数据库连接信息：
```java
con = DriverManager.getConnection(
    "jdbc:MySQL://localhost:3306/dbtaobao",  // 数据库地址
    "root",                                   // 你的MySQL用户名
    "your_password"                           // 你的MySQL密码
);
```

## 四、项目导入与配置

### 使用Eclipse

#### 1. 导入项目
1. 打开Eclipse
2. File → Import → Existing Projects into Workspace
3. 选择项目目录 `taobao-visualization`
4. 点击 Finish

#### 2. 配置构建路径
1. 右键项目 → Properties → Java Build Path
2. 点击 "Libraries" 标签
3. 点击 "Add External JARs"
4. 选择 MySQL JDBC驱动 jar 文件
5. 点击 Apply and Close

#### 3. 配置Tomcat
1. 在Eclipse底部找到 "Servers" 视图
2. 右键 → New → Server
3. 选择 Apache Tomcat 版本
4. 设置Tomcat安装目录
5. 点击 Next，将项目添加到服务器
6. 点击 Finish

#### 4. 配置项目Facets
1. 右键项目 → Properties → Project Facets
2. 确保勾选：
   - Java (1.8+)
   - Dynamic Web Module (3.1)
3. 点击 Apply and Close

### 使用IntelliJ IDEA

#### 1. 导入项目
1. 打开IntelliJ IDEA
2. File → Open
3. 选择项目目录 `taobao-visualization`
4. 选择 "Import project from external model" → Web Application
5. 点击 Finish

#### 2. 配置库依赖
1. File → Project Structure → Libraries
2. 点击 "+" → Java
3. 选择 MySQL JDBC驱动 jar 文件
4. 点击 OK

#### 3. 配置Tomcat
1. Run → Edit Configurations
2. 点击 "+" → Tomcat Server → Local
3. 配置Tomcat安装目录
4. 在 "Deployment" 标签添加项目
5. 设置 Application context 为 `/taobao-visualization`
6. 点击 OK

## 五、运行项目

### 1. 启动服务器
- **Eclipse**: 右键项目 → Run As → Run on Server
- **IntelliJ IDEA**: 点击运行按钮或 Shift+F10

### 2. 访问应用
在浏览器中访问：
```
http://localhost:8080/taobao-visualization/
```

## 六、测试验证

### 1. 测试数据库连接
访问任意页面，如果能看到图表数据，说明数据库连接成功。

### 2. 测试各个功能模块
- 首页：http://localhost:8080/taobao-visualization/home.jsp
- 消费行为分析：http://localhost:8080/taobao-visualization/index.jsp
- 男女买家对比：http://localhost:8080/taobao-visualization/index_1.jsp
- 年龄段分析：http://localhost:8080/taobao-visualization/index_2.jsp
- 热门商品类别：http://localhost:8080/taobao-visualization/index_3.jsp
- 省份成交分布：http://localhost:8080/taobao-visualization/index_4.jsp

## 七、常见问题

### 1. 404错误
- 检查Tomcat是否正确启动
- 检查项目部署路径是否正确
- 清理Tomcat工作目录并重新部署

### 2. 数据库连接失败
```
解决方案：
1. 确认MySQL服务已启动
2. 检查数据库名称、用户名、密码是否正确
3. 检查MySQL JDBC驱动是否已添加到项目
4. 检查MySQL端口是否为3306
```

### 3. 页面乱码
```
解决方案：
1. 确保JSP页面编码为UTF-8
2. 修改Tomcat配置文件 server.xml：
   <Connector port="8080" URIEncoding="UTF-8"/>
3. 确保数据库字符集为utf8mb4
```

### 4. 图表不显示
```
解决方案：
1. 检查echarts.min.js和china.js是否正确加载
2. 打开浏览器开发者工具（F12）查看Console错误
3. 确认数据查询是否返回结果
4. 清除浏览器缓存
```

### 5. 地图无法显示
```
解决方案：
1. 确认china.js文件已正确下载并放置在 js 目录
2. 检查浏览器Console是否有JS错误
3. 尝试使用其他浏览器（推荐Chrome或Firefox）
```

## 八、开发建议

### 1. 开发环境配置
- 启用自动重新加载（Eclipse: Project → Build Automatically）
- 配置Tomcat热部署
- 使用Chrome开发者工具调试前端

### 2. 性能优化
- 为数据库表添加索引
- 使用连接池管理数据库连接
- 启用ECharts的动画效果

### 3. 安全建议
- 不要在生产环境使用root账户
- 使用参数化查询防止SQL注入
- 添加输入验证

## 九、联系支持

如遇到其他问题，请检查：
1. 控制台错误日志
2. Tomcat日志文件（logs/catalina.out）
3. MySQL错误日志

---

**祝您使用愉快！**
