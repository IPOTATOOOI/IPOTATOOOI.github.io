#!/bin/bash

# 淘宝双十一大数据可视化系统 - ECharts库下载脚本
# 此脚本用于自动下载所需的ECharts库文件

echo "=================================="
echo "开始下载ECharts相关文件..."
echo "=================================="

# 创建js目录（如果不存在）
mkdir -p WebContent/js

# 进入js目录
cd WebContent/js

# 下载 echarts.min.js
echo ""
echo "[1/2] 正在下载 echarts.min.js ..."
if command -v curl &> /dev/null; then
    curl -L -o echarts.min.js https://cdn.jsdelivr.net/npm/echarts@5/dist/echarts.min.js
elif command -v wget &> /dev/null; then
    wget -O echarts.min.js https://cdn.jsdelivr.net/npm/echarts@5/dist/echarts.min.js
else
    echo "错误：未找到 curl 或 wget 命令，请手动下载文件"
    exit 1
fi

if [ -f "echarts.min.js" ]; then
    echo "✓ echarts.min.js 下载成功"
else
    echo "✗ echarts.min.js 下载失败"
    exit 1
fi

# 下载 china.js
echo ""
echo "[2/2] 正在下载 china.js (中国地图数据) ..."
if command -v curl &> /dev/null; then
    curl -L -o china.js https://cdn.jsdelivr.net/npm/echarts@4/map/js/china.js
elif command -v wget &> /dev/null; then
    wget -O china.js https://cdn.jsdelivr.net/npm/echarts@4/map/js/china.js
fi

if [ -f "china.js" ]; then
    echo "✓ china.js 下载成功"
else
    echo "✗ china.js 下载失败"
    exit 1
fi

# 返回项目根目录
cd ../..

# 验证文件
echo ""
echo "=================================="
echo "下载完成！文件列表："
echo "=================================="
ls -lh WebContent/js/

echo ""
echo "✓ 所有必需文件已下载完成！"
echo "现在可以运行项目了。"
echo ""
