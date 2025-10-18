@echo off
chcp 65001 >nul
cls

echo ======================================
echo   淘宝双十一大数据可视化分析系统
echo   快速部署脚本 (Windows)
echo ======================================
echo.

:: 步骤1：检查Java环境
echo [步骤 1/5] 检查Java环境...
java -version >nul 2>&1
if %errorlevel% equ 0 (
    echo [√] 已安装 Java
    java -version
) else (
    echo [×] 未检测到Java，请先安装JDK 1.8或以上版本
    pause
    exit /b 1
)
echo.

:: 步骤2：检查MySQL
echo [步骤 2/5] 检查MySQL...
mysql --version >nul 2>&1
if %errorlevel% equ 0 (
    echo [√] 已安装 MySQL
    set /p create_db="是否需要创建数据库？(y/n): "
    if /i "%create_db%"=="y" (
        set /p mysql_password="请输入MySQL root密码: "
        mysql -u root -p%mysql_password% < 数据库建表SQL.sql
        if %errorlevel% equ 0 (
            echo [√] 数据库创建成功
        ) else (
            echo [×] 数据库创建失败，请手动创建
        )
    )
) else (
    echo [×] 未检测到MySQL
)
echo.

:: 步骤3：下载ECharts库
echo [步骤 3/5] 下载ECharts库文件...

if not exist "js\echarts.min.js" (
    echo 正在下载 echarts.min.js...
    powershell -Command "try { Invoke-WebRequest -Uri 'https://cdn.jsdelivr.net/npm/echarts@5.4.3/dist/echarts.min.js' -OutFile 'js\echarts.min.js'; Write-Host '[√] echarts.min.js 下载成功' } catch { Write-Host '[×] 下载失败' }"
) else (
    echo [√] echarts.min.js 已存在
)

if not exist "js\china.js" (
    echo 正在下载 china.js...
    powershell -Command "try { Invoke-WebRequest -Uri 'https://cdn.jsdelivr.net/npm/echarts@5.4.3/map/js/china.js' -OutFile 'js\china.js'; Write-Host '[√] china.js 下载成功' } catch { Write-Host '[×] 下载失败' }"
) else (
    echo [√] china.js 已存在
)
echo.

:: 步骤4：检查JDBC驱动
echo [步骤 4/5] 检查JDBC驱动...
if exist "..\WEB-INF\lib\mysql-connector-java*.jar" (
    echo [√] 已找到MySQL JDBC驱动
) else (
    echo [!] 未找到MySQL JDBC驱动，请手动添加到 WEB-INF\lib\ 目录
)
echo.

:: 步骤5：文件完整性检查
echo [步骤 5/5] 检查文件完整性...

set all_exist=true

if exist "index.jsp" (echo [√] index.jsp) else (echo [×] index.jsp 缺失 & set all_exist=false)
if exist "index1.jsp" (echo [√] index1.jsp) else (echo [×] index1.jsp 缺失 & set all_exist=false)
if exist "index2.jsp" (echo [√] index2.jsp) else (echo [×] index2.jsp 缺失 & set all_exist=false)
if exist "index3.jsp" (echo [√] index3.jsp) else (echo [×] index3.jsp 缺失 & set all_exist=false)
if exist "index4.jsp" (echo [√] index4.jsp) else (echo [×] index4.jsp 缺失 & set all_exist=false)
if exist "css\style.css" (echo [√] css\style.css) else (echo [×] css\style.css 缺失 & set all_exist=false)

echo.
echo ======================================

if "%all_exist%"=="true" (
    echo 部署检查完成！
    echo.
    echo 接下来的步骤：
    echo 1. 将项目导入Eclipse/IDEA
    echo 2. 添加Tomcat服务器
    echo 3. 修改 connDb.java 中的数据库连接信息
    echo 4. 启动Tomcat
    echo 5. 访问 http://localhost:8080/MyWebApp/index.jsp
) else (
    echo 发现缺失文件，请检查项目完整性
)

echo ======================================
pause
