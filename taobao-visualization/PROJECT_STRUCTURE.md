# 项目结构说明

## 完整目录树

```
taobao-visualization/
│
├── src/                                # Java源代码目录
│   └── dbtaobao/
│       └── connDb.java                 # 数据库连接和查询类
│
├── WebContent/                         # Web内容根目录
│   ├── WEB-INF/                        # Web应用配置目录
│   │   └── web.xml                     # Web应用配置文件
│   │
│   ├── js/                             # JavaScript库目录
│   │   ├── echarts.min.js              # ECharts核心库（需下载）
│   │   └── china.js                    # 中国地图数据（需下载）
│   │
│   ├── home.jsp                        # 首页导航页面
│   ├── index.jsp                       # 消费行为分析页面
│   ├── index_1.jsp                     # 男女买家对比页面
│   ├── index_2.jsp                     # 年龄段分析页面
│   ├── index_3.jsp                     # 热门商品类别页面
│   └── index_4.jsp                     # 省份成交分布地图页面
│
├── database.sql                        # 数据库初始化脚本
├── download-echarts.sh                 # ECharts下载脚本(Linux/Mac)
├── download-echarts.bat                # ECharts下载脚本(Windows)
├── README.md                           # 项目说明文档
├── INSTALL.md                          # 安装配置指南
└── PROJECT_STRUCTURE.md                # 本文件
```

## 目录说明

### 1. src/ - Java源代码
包含所有的Java类文件。

#### dbtaobao/connDb.java
- **功能**: 数据库连接和数据查询
- **主要方法**:
  - `startConn()`: 建立数据库连接
  - `endConn()`: 关闭数据库连接
  - `index()`: 查询消费行为数据
  - `index_1()`: 查询男女买家数据
  - `index_2()`: 查询年龄段数据
  - `index_3()`: 查询热门商品类别
  - `index_4()`: 查询省份成交量

### 2. WebContent/ - Web资源

#### WEB-INF/web.xml
- **功能**: Web应用配置文件
- **配置内容**:
  - 欢迎页面设置
  - 字符编码过滤器
  - Servlet映射配置

#### js/ - JavaScript库
- **echarts.min.js**: ECharts图表库核心文件
- **china.js**: 中国地图GeoJSON数据

#### JSP页面详解

##### home.jsp - 首页
- **功能**: 系统首页和导航入口
- **特点**: 
  - 展示系统介绍
  - 提供5个分析模块入口
  - 美观的卡片式布局

##### index.jsp - 消费行为分析
- **数据源**: `connDb.index()`
- **图表类型**: 玫瑰图（Rose Chart）
- **展示内容**: 点击、购买、添加购物车、特别关注的比例
- **技术特点**: 
  - 动态配色
  - 阴影效果
  - 动画展示

##### index_1.jsp - 男女买家对比
- **数据源**: `connDb.index_1()`
- **图表类型**: 柱状图（Bar Chart）
- **展示内容**: 男女买家的交易量对比
- **技术特点**:
  - 性别区分配色（粉色/蓝色）
  - 数据标签显示
  - 交互式提示框

##### index_2.jsp - 年龄段分析
- **数据源**: `connDb.index_2()`
- **图表类型**: 分组柱状图（Grouped Bar Chart）
- **展示内容**: 7个年龄段男女买家的交易量
- **年龄段划分**:
  - 0: 18岁以下
  - 1: 18-24岁
  - 2: 25-29岁
  - 3: 30-34岁
  - 4: 35-39岁
  - 5: 40-49岁
  - 6: 50岁以上

##### index_3.jsp - 热门商品类别
- **数据源**: `connDb.index_3()`
- **图表类型**: 横向柱状图（Horizontal Bar Chart）
- **展示内容**: 销量前5的商品类别
- **技术特点**:
  - 渐变色填充
  - 自动排序
  - 数值标签

##### index_4.jsp - 省份成交分布
- **数据源**: `connDb.index_4()`
- **图表类型**: 地图热力图（Map Heatmap）
- **展示内容**: 中国各省份的成交量分布
- **技术特点**:
  - 地图交互（缩放、拖拽）
  - 热力颜色映射
  - 悬浮提示信息
  - 视觉映射组件

## 文件依赖关系

```
数据流向：
MySQL数据库 
    ↓
connDb.java (查询数据)
    ↓
JSP页面 (接收数据)
    ↓
ECharts (渲染图表)
    ↓
浏览器显示
```

## 页面导航结构

```
home.jsp (首页)
    ├── index.jsp (消费行为)
    ├── index_1.jsp (男女对比)
    ├── index_2.jsp (年龄段分析)
    ├── index_3.jsp (热门商品)
    └── index_4.jsp (省份分布)
    
* 每个页面都有导航栏，可以相互跳转
```

## 数据库结构

### user_log 表
| 字段名 | 类型 | 说明 |
|--------|------|------|
| id | INT | 主键ID |
| user_id | VARCHAR(50) | 用户ID |
| item_id | VARCHAR(50) | 商品ID |
| cat_id | VARCHAR(50) | 商品类别ID |
| action | INT | 用户行为(0-3) |
| gender | INT | 性别(0-女,1-男) |
| age_range | INT | 年龄段(0-6) |
| province | VARCHAR(50) | 省份 |
| log_time | DATETIME | 记录时间 |

## 技术栈详解

### 后端技术
- **Java**: 业务逻辑处理
- **JDBC**: 数据库连接
- **JSP**: 动态页面生成

### 前端技术
- **HTML5**: 页面结构
- **CSS3**: 样式设计
- **JavaScript**: 交互逻辑
- **ECharts**: 数据可视化

### 数据库
- **MySQL**: 数据存储
- **字符集**: utf8mb4
- **引擎**: InnoDB

## 关键技术点

### 1. 数据库连接
```java
// 使用JDBC连接MySQL
Class.forName("com.mysql.jdbc.Driver");
Connection con = DriverManager.getConnection(
    "jdbc:MySQL://localhost:3306/dbtaobao",
    "root", 
    "root"
);
```

### 2. 数据传递
```jsp
<%
// JSP中获取后端数据
ArrayList<String[]> list = connDb.index();
%>

<script>
// 将数据传递给JavaScript
var data = <%=list.get(0)[1]%>;
</script>
```

### 3. ECharts初始化
```javascript
// 初始化图表
var myChart = echarts.init(document.getElementById('main'));
// 设置配置
myChart.setOption(option);
```

## 开发规范

### 命名规范
- **Java类**: 驼峰命名法，首字母大写
- **方法名**: 驼峰命名法，首字母小写
- **变量名**: 驼峰命名法，首字母小写
- **文件名**: 小写+下划线

### 代码规范
- 适当的注释
- 合理的缩进
- 清晰的逻辑结构

### 数据库规范
- 字段名小写+下划线
- 必要的索引
- 适当的约束

## 扩展建议

### 功能扩展
1. 添加时间筛选功能
2. 实现数据导出
3. 增加用户认证
4. 添加数据缓存
5. 实现实时数据更新

### 性能优化
1. 使用数据库连接池
2. 添加查询缓存
3. 优化SQL查询
4. 前端资源压缩
5. 启用Gzip压缩

### UI优化
1. 响应式设计
2. 暗色主题切换
3. 图表联动效果
4. 数据钻取功能
5. 动画效果增强

## 注意事项

1. **数据库连接**: 记得修改connDb.java中的数据库密码
2. **ECharts文件**: 必须下载并放置在正确位置
3. **字符编码**: 确保全项目使用UTF-8编码
4. **浏览器兼容**: 推荐使用Chrome或Firefox浏览器
5. **端口冲突**: 确保8080端口未被占用

## 常用命令

### 启动项目
```bash
# 启动MySQL
sudo service mysql start

# 启动Tomcat
catalina.sh run
# 或在IDE中直接运行
```

### 下载依赖
```bash
# Linux/Mac
./download-echarts.sh

# Windows
download-echarts.bat
```

### 数据库操作
```bash
# 导入数据
mysql -u root -p dbtaobao < database.sql

# 查看数据
mysql -u root -p
use dbtaobao;
select count(*) from user_log;
```

---

**更新时间**: 2024-11-11
**文档版本**: v1.0
