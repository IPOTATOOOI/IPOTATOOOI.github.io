# 淘宝双十一大数据可视化分析系统

## 项目简介

这是一个基于 Java Web 的淘宝双十一大数据可视化分析系统，使用 JSP + Servlet + MySQL + ECharts 技术栈实现。系统通过可视化图表展示双十一期间的用户消费行为、性别分布、年龄段分析、热门商品类别和省份交易分布等数据。

## 功能特点

- 🎨 **现代化UI设计**：渐变色背景、圆角卡片、阴影效果
- 📊 **多种图表类型**：饼图、柱状图、地图、玫瑰图
- 📱 **响应式布局**：支持不同屏幕尺寸
- 🎭 **动画效果**：图表加载动画，提升用户体验
- 🔄 **实时数据**：从MySQL数据库动态读取数据
- 🗺️ **地图可视化**：中国地图热力图展示省份分布

## 技术栈

### 后端
- Java
- JSP/Servlet
- MySQL 数据库
- JDBC

### 前端
- HTML5 / CSS3
- JavaScript
- ECharts 5.x
- 响应式设计

## 项目结构

```
MyWebApp/
├── Java Resources/
│   └── src/
│       └── dbtaobao/
│           └── connDb.java              # 数据库操作类
├── WebContent/
│   ├── index.jsp                        # 消费行为分析
│   ├── index1.jsp                       # 性别交易对比
│   ├── index2.jsp                       # 年龄段分析
│   ├── index3.jsp                       # 热门商品类别
│   ├── index4.jsp                       # 省份交易分布
│   ├── css/
│   │   └── style.css                    # 样式文件
│   ├── js/
│   │   ├── echarts.min.js              # ECharts库（需下载）
│   │   ├── china.js                     # 中国地图（需下载）
│   │   └── README.txt                   # JS库说明
│   ├── 项目说明.txt                      # 详细说明文档
│   ├── 数据库建表SQL.sql                 # 数据库脚本
│   └── 下载第三方库说明.md               # 库文件下载指南
└── README.md                            # 项目说明（本文件）
```

## 快速开始

### 1. 环境要求

- JDK 1.8 或以上
- MySQL 5.7 或以上
- Tomcat 8.0 或以上
- Maven（可选）

### 2. 数据库配置

```bash
# 创建数据库
mysql -u root -p < WebContent/数据库建表SQL.sql

# 或手动执行
mysql -u root -p
CREATE DATABASE dbtaobao;
USE dbtaobao;
source WebContent/数据库建表SQL.sql;
```

### 3. 修改数据库连接

编辑 `Java Resources/src/dbtaobao/connDb.java`：

```java
con = DriverManager.getConnection(
    "jdbc:MySQL://localhost:3306/dbtaobao",
    "root",      // 修改为你的用户名
    "root"       // 修改为你的密码
);
```

### 4. 下载第三方库

**方法一：使用脚本（推荐）**

Linux/Mac:
```bash
cd WebContent/js
curl -O https://cdn.jsdelivr.net/npm/echarts@5.4.3/dist/echarts.min.js
curl -O https://cdn.jsdelivr.net/npm/echarts@5.4.3/map/js/china.js
```

Windows PowerShell:
```powershell
cd WebContent\js
Invoke-WebRequest -Uri "https://cdn.jsdelivr.net/npm/echarts@5.4.3/dist/echarts.min.js" -OutFile "echarts.min.js"
Invoke-WebRequest -Uri "https://cdn.jsdelivr.net/npm/echarts@5.4.3/map/js/china.js" -OutFile "china.js"
```

**方法二：手动下载**
- ECharts: https://echarts.apache.org/zh/download.html
- 中国地图: https://echarts.apache.org/examples/data/asset/geo/china.js

详细说明请查看：`WebContent/下载第三方库说明.md`

### 5. 部署运行

1. 将项目导入 Eclipse/IDEA
2. 添加 MySQL JDBC 驱动到项目
3. 配置 Tomcat 服务器
4. 启动项目
5. 访问：http://localhost:8080/MyWebApp/index.jsp

## 页面功能

| 页面 | 功能 | 图表类型 |
|------|------|---------|
| index.jsp | 所有买家消费行为比例 | 玫瑰图 |
| index1.jsp | 男女买家交易对比 | 环形饼图 |
| index2.jsp | 男女买家各年龄段交易对比 | 分组柱状图 |
| index3.jsp | 销量前五商品类别排行 | 柱状图 |
| index4.jsp | 各省份成交量分布 | 中国地图热力图 |

## 数据库表结构

### user_log 表

| 字段 | 类型 | 说明 |
|------|------|------|
| id | INT | 主键 |
| user_id | VARCHAR(50) | 用户ID |
| item_id | VARCHAR(50) | 商品ID |
| cat_id | VARCHAR(50) | 商品类别ID |
| action | TINYINT | 用户行为（0-点击,1-购物车,2-购买,3-关注） |
| age_range | TINYINT | 年龄段（1-8） |
| gender | TINYINT | 性别（0-女,1-男） |
| province | VARCHAR(50) | 省份 |

## 截图预览

### 1. 消费行为分析
展示点击、添加购物车、购买、特别关注四种行为的比例分布

### 2. 性别交易对比
蓝色代表男性，粉色代表女性，直观展示性别消费差异

### 3. 年龄段分析
分组柱状图展示不同年龄段的男女消费情况

### 4. 热门商品类别
展示销量最高的TOP5商品类别

### 5. 省份交易分布
中国地图热力图，颜色深浅代表交易量高低

## 常见问题

### Q1: 页面空白或图表不显示？
**A:** 检查以下几点：
1. 确认 `echarts.min.js` 已正确下载并放置
2. 打开浏览器控制台查看错误信息
3. 检查数据库连接是否成功
4. 确认数据库中有数据

### Q2: 中国地图不显示？
**A:** 
1. 确认 `china.js` 已下载
2. 检查 `index4.jsp` 中是否引入了 china.js
3. 浏览器控制台是否有 404 错误

### Q3: 数据库连接失败？
**A:**
1. 检查 MySQL 服务是否启动
2. 验证用户名和密码是否正确
3. 确认数据库名称为 `dbtaobao`
4. 检查 JDBC 驱动是否正确添加

### Q4: 出现乱码？
**A:**
1. 确保所有文件使用 UTF-8 编码
2. MySQL 数据库编码设置为 utf8mb4
3. JSP 页面头部包含 `pageEncoding="UTF-8"`

## 扩展建议

- [ ] 添加日期筛选功能
- [ ] 增加数据导出功能（Excel/PDF）
- [ ] 实现数据实时刷新
- [ ] 添加用户登录和权限管理
- [ ] 增加更多图表类型（折线图、雷达图等）
- [ ] 实现数据钻取功能
- [ ] 添加移动端优化

## 许可证

MIT License

## 联系方式

如有问题或建议，欢迎提Issue。

---

**注意**：本项目仅供学习交流使用，数据为模拟数据。
