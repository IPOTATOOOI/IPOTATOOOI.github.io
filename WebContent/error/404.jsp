<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>404 - 页面未找到</title>
<style>
    body {
        margin: 0;
        padding: 0;
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        min-height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        font-family: "Microsoft YaHei", Arial, sans-serif;
    }
    .error-container {
        text-align: center;
        color: #fff;
    }
    .error-code {
        font-size: 120px;
        font-weight: bold;
        margin: 0;
        text-shadow: 2px 2px 4px rgba(0,0,0,0.3);
    }
    .error-message {
        font-size: 24px;
        margin: 20px 0;
    }
    .back-btn {
        display: inline-block;
        margin-top: 30px;
        padding: 12px 30px;
        background: rgba(255,255,255,0.9);
        color: #764ba2;
        text-decoration: none;
        border-radius: 25px;
        font-size: 16px;
        transition: all 0.3s ease;
    }
    .back-btn:hover {
        background: #fff;
        transform: translateY(-2px);
        box-shadow: 0 10px 20px rgba(0,0,0,0.2);
    }
</style>
</head>
<body>
    <div class="error-container">
        <h1 class="error-code">404</h1>
        <p class="error-message">抱歉，您访问的页面不存在！</p>
        <a href="<%=request.getContextPath()%>/home.jsp" class="back-btn">返回首页</a>
    </div>
</body>
</html>