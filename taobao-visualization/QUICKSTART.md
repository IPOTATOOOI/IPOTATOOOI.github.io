# 快速开始指南

## 5分钟快速部署

### 步骤1：下载ECharts库（必需）

**Linux/Mac用户：**
```bash
cd taobao-visualization
./download-echarts.sh
```

**Windows用户：**
```cmd
cd taobao-visualization
download-echarts.bat
```

**或手动下载：**
1. 下载 [echarts.min.js](https://cdn.jsdelivr.net/npm/echarts@5/dist/echarts.min.js)
2. 下载 [china.js](https://cdn.jsdelivr.net/npm/echarts@4/map/js/china.js)
3. 将两个文件放入 `WebContent/js/` 目录

### 步骤2：配置数据库

```bash
# 启动MySQL
sudo service mysql start

# 登录MySQL
mysql -u root -p

# 导入数据库
source /path/to/taobao-visualization/database.sql

# 或者
mysql -u root -p < database.sql
```

### 步骤3：修改数据库连接

编辑 `src/dbtaobao/connDb.java`：
```java
// 第17行，修改为你的MySQL密码
con = DriverManager.getConnection(
    "jdbc:MySQL://localhost:3306/dbtaobao",
    "root",
    "your_password"  // ← 改成你的密码
);
```

### 步骤4：导入项目到IDE

**Eclipse：**
1. File → Import → Existing Projects into Workspace
2. 选择 `taobao-visualization` 目录
3. 添加MySQL驱动到Build Path
4. 配置Tomcat服务器
5. Run As → Run on Server

**IntelliJ IDEA：**
1. File → Open → 选择项目目录
2. 添加MySQL驱动到Libraries
3. 配置Tomcat
4. 点击运行

### 步骤5：访问系统

浏览器打开：
```
http://localhost:8080/taobao-visualization/
```

## 一键测试

访问各个页面验证功能：

| 功能 | URL |
|------|-----|
| 首页 | http://localhost:8080/taobao-visualization/home.jsp |
| 消费行为 | http://localhost:8080/taobao-visualization/index.jsp |
| 男女对比 | http://localhost:8080/taobao-visualization/index_1.jsp |
| 年龄分析 | http://localhost:8080/taobao-visualization/index_2.jsp |
| 热门商品 | http://localhost:8080/taobao-visualization/index_3.jsp |
| 省份分布 | http://localhost:8080/taobao-visualization/index_4.jsp |

## 故障排查

### ✗ 404错误
```bash
# 检查Tomcat是否启动
ps aux | grep tomcat

# 检查项目部署路径
# Eclipse: Servers视图 → 右键服务器 → Properties
```

### ✗ 数据库连接失败
```bash
# 检查MySQL是否运行
sudo service mysql status

# 测试连接
mysql -u root -p -e "USE dbtaobao; SHOW TABLES;"
```

### ✗ 图表不显示
1. 按F12打开浏览器开发者工具
2. 查看Console标签是否有错误
3. 检查Network标签，确认echarts.min.js已加载
4. 确认 `WebContent/js/` 目录下有这两个文件

### ✗ 页面乱码
在Tomcat的 `server.xml` 中添加：
```xml
<Connector port="8080" URIEncoding="UTF-8" />
```

## 常见问题

**Q: MySQL JDBC驱动在哪下载？**

A: https://dev.mysql.com/downloads/connector/j/

**Q: 需要什么版本的Tomcat？**

A: Tomcat 8.0 或更高版本

**Q: 支持哪些浏览器？**

A: Chrome、Firefox、Edge、Safari（推荐Chrome）

**Q: 数据库密码怎么改？**

A: 修改 `connDb.java` 第17行

**Q: 如何添加测试数据？**

A: 执行 `database.sql` 中的INSERT语句，或自行编写

## 开发提示

### 添加新的可视化页面
1. 在 `connDb.java` 添加查询方法
2. 创建新的JSP页面
3. 导入数据并使用ECharts渲染
4. 在导航栏添加链接

### 调试技巧
1. 使用Eclipse的Debug模式
2. 在JSP中打印变量：`<%= variable %>`
3. 查看Tomcat日志：`logs/catalina.out`
4. 使用浏览器开发者工具

### 性能优化
1. 使用数据库连接池（如HikariCP）
2. 添加查询索引
3. 启用Tomcat的Gzip压缩
4. 使用ECharts的懒加载

## 下一步

阅读完整文档：
- [README.md](README.md) - 项目概述
- [INSTALL.md](INSTALL.md) - 详细安装指南
- [PROJECT_STRUCTURE.md](PROJECT_STRUCTURE.md) - 项目结构

---

**遇到问题？** 检查控制台输出和Tomcat日志
