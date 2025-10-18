@echo off
REM 淘宝双十一大数据可视化系统 - ECharts库下载脚本 (Windows版本)
REM 此脚本用于自动下载所需的ECharts库文件

echo ==================================
echo 开始下载ECharts相关文件...
echo ==================================

REM 创建js目录（如果不存在）
if not exist "WebContent\js" mkdir WebContent\js

REM 进入js目录
cd WebContent\js

REM 下载 echarts.min.js
echo.
echo [1/2] 正在下载 echarts.min.js ...
powershell -Command "Invoke-WebRequest -Uri 'https://cdn.jsdelivr.net/npm/echarts@5/dist/echarts.min.js' -OutFile 'echarts.min.js'"

if exist "echarts.min.js" (
    echo √ echarts.min.js 下载成功
) else (
    echo × echarts.min.js 下载失败
    pause
    exit /b 1
)

REM 下载 china.js
echo.
echo [2/2] 正在下载 china.js (中国地图数据) ...
powershell -Command "Invoke-WebRequest -Uri 'https://cdn.jsdelivr.net/npm/echarts@4/map/js/china.js' -OutFile 'china.js'"

if exist "china.js" (
    echo √ china.js 下载成功
) else (
    echo × china.js 下载失败
    pause
    exit /b 1
)

REM 返回项目根目录
cd ..\..

REM 验证文件
echo.
echo ==================================
echo 下载完成！文件列表：
echo ==================================
dir WebContent\js

echo.
echo √ 所有必需文件已下载完成！
echo 现在可以运行项目了。
echo.
pause
