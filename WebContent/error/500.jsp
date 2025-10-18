<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>500 - 服务器错误</title>
<style>
    body {
        margin: 0;
        padding: 0;
        background: linear-gradient(135deg, #e74c3c 0%, #c0392b 100%);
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
        color: #c0392b;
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
        <h1 class="error-code">500</h1>
        <p class="error-message">服务器内部错误，请稍后再试！</p>
        <a href="<%=request.getContextPath()%>/home.jsp" class="back-btn">返回首页</a>
    </div>
</body>
</html>