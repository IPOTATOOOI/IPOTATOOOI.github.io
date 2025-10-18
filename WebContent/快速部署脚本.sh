#!/bin/bash

echo "======================================"
echo "  淘宝双十一大数据可视化分析系统"
echo "  快速部署脚本"
echo "======================================"
echo ""

# 颜色定义
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# 步骤1：检查Java环境
echo -e "${YELLOW}[步骤 1/5] 检查Java环境...${NC}"
if command -v java &> /dev/null; then
    JAVA_VERSION=$(java -version 2>&1 | awk -F '"' '/version/ {print $2}')
    echo -e "${GREEN}✓ 已安装 Java: $JAVA_VERSION${NC}"
else
    echo -e "${RED}✗ 未检测到Java，请先安装JDK 1.8或以上版本${NC}"
    exit 1
fi
echo ""

# 步骤2：检查MySQL
echo -e "${YELLOW}[步骤 2/5] 检查MySQL...${NC}"
if command -v mysql &> /dev/null; then
    echo -e "${GREEN}✓ 已安装 MySQL${NC}"
    read -p "是否需要创建数据库？(y/n): " create_db
    if [ "$create_db" = "y" ] || [ "$create_db" = "Y" ]; then
        read -p "请输入MySQL root密码: " -s mysql_password
        echo ""
        mysql -u root -p"$mysql_password" < 数据库建表SQL.sql
        if [ $? -eq 0 ]; then
            echo -e "${GREEN}✓ 数据库创建成功${NC}"
        else
            echo -e "${RED}✗ 数据库创建失败，请检查密码或手动创建${NC}"
        fi
    fi
else
    echo -e "${RED}✗ 未检测到MySQL，请先安装MySQL${NC}"
fi
echo ""

# 步骤3：下载ECharts库
echo -e "${YELLOW}[步骤 3/5] 下载ECharts库文件...${NC}"
if [ ! -f "js/echarts.min.js" ]; then
    echo "正在下载 echarts.min.js..."
    curl -L -o js/echarts.min.js https://cdn.jsdelivr.net/npm/echarts@5.4.3/dist/echarts.min.js
    if [ $? -eq 0 ]; then
        echo -e "${GREEN}✓ echarts.min.js 下载成功${NC}"
    else
        echo -e "${RED}✗ 下载失败，请手动下载或检查网络连接${NC}"
    fi
else
    echo -e "${GREEN}✓ echarts.min.js 已存在${NC}"
fi

if [ ! -f "js/china.js" ]; then
    echo "正在下载 china.js..."
    curl -L -o js/china.js https://cdn.jsdelivr.net/npm/echarts@5.4.3/map/js/china.js
    if [ $? -eq 0 ]; then
        echo -e "${GREEN}✓ china.js 下载成功${NC}"
    else
        echo -e "${RED}✗ 下载失败，请手动下载或检查网络连接${NC}"
    fi
else
    echo -e "${GREEN}✓ china.js 已存在${NC}"
fi
echo ""

# 步骤4：检查JDBC驱动
echo -e "${YELLOW}[步骤 4/5] 检查JDBC驱动...${NC}"
if [ -d "../WEB-INF/lib" ]; then
    JDBC_COUNT=$(find ../WEB-INF/lib -name "mysql-connector-java*.jar" | wc -l)
    if [ $JDBC_COUNT -gt 0 ]; then
        echo -e "${GREEN}✓ 已找到MySQL JDBC驱动${NC}"
    else
        echo -e "${YELLOW}⚠ 未找到MySQL JDBC驱动，请手动添加到 WEB-INF/lib/ 目录${NC}"
    fi
else
    echo -e "${YELLOW}⚠ WEB-INF/lib 目录不存在，请在项目中创建${NC}"
fi
echo ""

# 步骤5：文件完整性检查
echo -e "${YELLOW}[步骤 5/5] 检查文件完整性...${NC}"

files=(
    "index.jsp"
    "index1.jsp"
    "index2.jsp"
    "index3.jsp"
    "index4.jsp"
    "css/style.css"
)

all_exist=true
for file in "${files[@]}"; do
    if [ -f "$file" ]; then
        echo -e "${GREEN}✓${NC} $file"
    else
        echo -e "${RED}✗${NC} $file ${RED}缺失${NC}"
        all_exist=false
    fi
done

echo ""
echo "======================================"
if [ "$all_exist" = true ]; then
    echo -e "${GREEN}部署检查完成！${NC}"
    echo ""
    echo "接下来的步骤："
    echo "1. 将项目导入Eclipse/IDEA"
    echo "2. 添加Tomcat服务器"
    echo "3. 修改 connDb.java 中的数据库连接信息"
    echo "4. 启动Tomcat"
    echo "5. 访问 http://localhost:8080/MyWebApp/index.jsp"
else
    echo -e "${RED}发现缺失文件，请检查项目完整性${NC}"
fi
echo "======================================"
