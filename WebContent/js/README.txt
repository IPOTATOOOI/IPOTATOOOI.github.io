JavaScript 库文件目录
=====================

此目录需要包含以下文件：

1. echarts.min.js
   - ECharts 可视化库核心文件
   - 大小：约 900KB - 1.5MB
   - 下载地址：https://echarts.apache.org/zh/download.html
   - 或使用 CDN：https://cdn.jsdelivr.net/npm/echarts@5.4.3/dist/echarts.min.js

2. china.js
   - 中国地图数据文件
   - 大小：约 400KB - 600KB
   - 下载地址：https://echarts.apache.org/examples/data/asset/geo/china.js
   - 或使用 CDN：https://cdn.jsdelivr.net/npm/echarts@5.4.3/map/js/china.js

快速下载命令（Linux/Mac）：
--------------------------
cd WebContent/js
curl -O https://cdn.jsdelivr.net/npm/echarts@5.4.3/dist/echarts.min.js
curl -O https://cdn.jsdelivr.net/npm/echarts@5.4.3/map/js/china.js

Windows PowerShell：
------------------
Invoke-WebRequest -Uri "https://cdn.jsdelivr.net/npm/echarts@5.4.3/dist/echarts.min.js" -OutFile "echarts.min.js"
Invoke-WebRequest -Uri "https://cdn.jsdelivr.net/npm/echarts@5.4.3/map/js/china.js" -OutFile "china.js"

注意事项：
---------
- 确保文件名正确
- 确保文件完整下载（不是HTML错误页面）
- 如果下载失败，可以尝试使用浏览器直接访问链接并保存
- 也可以使用 CDN 方式，直接在 JSP 中引用在线地址
