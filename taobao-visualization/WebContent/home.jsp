<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>淘宝双十一大数据可视化分析系统</title>
<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
    }
    body {
        margin: 0;
        padding: 0;
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        font-family: "Microsoft YaHei", Arial, sans-serif;
        min-height: 100vh;
    }
    .header {
        background-color: rgba(0, 0, 0, 0.3);
        padding: 30px;
        text-align: center;
        color: #fff;
        box-shadow: 0 2px 10px rgba(0,0,0,0.3);
    }
    .header h1 {
        margin: 0;
        font-size: 36px;
        text-shadow: 2px 2px 4px rgba(0,0,0,0.5);
        animation: fadeInDown 1s;
    }
    .header p {
        margin-top: 10px;
        font-size: 16px;
        opacity: 0.9;
    }
    .container {
        max-width: 1200px;
        margin: 50px auto;
        padding: 0 20px;
    }
    .intro {
        background: rgba(255, 255, 255, 0.95);
        padding: 30px;
        border-radius: 10px;
        box-shadow: 0 5px 20px rgba(0,0,0,0.2);
        margin-bottom: 40px;
        animation: fadeIn 1s;
    }
    .intro h2 {
        color: #667eea;
        margin-bottom: 15px;
        font-size: 28px;
    }
    .intro p {
        color: #555;
        line-height: 1.8;
        font-size: 16px;
    }
    .cards {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
        gap: 25px;
        margin-top: 30px;
    }
    .card {
        background: rgba(255, 255, 255, 0.95);
        padding: 30px;
        border-radius: 10px;
        box-shadow: 0 5px 20px rgba(0,0,0,0.2);
        text-decoration: none;
        color: #333;
        transition: transform 0.3s, box-shadow 0.3s;
        animation: fadeInUp 1s;
    }
    .card:hover {
        transform: translateY(-10px);
        box-shadow: 0 10px 30px rgba(0,0,0,0.3);
    }
    .card h3 {
        color: #667eea;
        margin-bottom: 15px;
        font-size: 22px;
    }
    .card p {
        color: #666;
        line-height: 1.6;
        font-size: 14px;
    }
    .card .icon {
        font-size: 48px;
        margin-bottom: 15px;
        display: block;
    }
    .footer {
        text-align: center;
        padding: 30px;
        color: #fff;
        margin-top: 50px;
    }
    @keyframes fadeIn {
        from {
            opacity: 0;
        }
        to {
            opacity: 1;
        }
    }
    @keyframes fadeInDown {
        from {
            opacity: 0;
            transform: translateY(-20px);
        }
        to {
            opacity: 1;
            transform: translateY(0);
        }
    }
    @keyframes fadeInUp {
        from {
            opacity: 0;
            transform: translateY(20px);
        }
        to {
            opacity: 1;
            transform: translateY(0);
        }
    }
</style>
</head>
<body>
    <div class="header">
        <h1>🎉 淘宝双十一大数据可视化分析系统 🎉</h1>
        <p>基于淘宝双11真实交易数据的全方位可视化分析平台</p>
    </div>
    
    <div class="container">
        <div class="intro">
            <h2>📊 系统介绍</h2>
            <p>
                本系统基于淘宝双十一购物狂欢节的真实交易数据，通过多维度的数据分析和可视化展示，
                帮助用户深入了解双11期间的消费行为、用户画像、商品销售等关键指标。
                系统采用Java后端 + JSP前端 + ECharts可视化技术栈，提供直观、美观的数据展示效果。
            </p>
        </div>
        
        <div class="cards">
            <a href="index.jsp" class="card">
                <span class="icon">📈</span>
                <h3>消费行为分析</h3>
                <p>展示所有买家的消费行为比例，包括点击、购买、添加购物车、特别关注等行为的占比分布。</p>
            </a>
            
            <a href="index_1.jsp" class="card">
                <span class="icon">👫</span>
                <h3>男女买家对比</h3>
                <p>对比分析男性买家和女性买家的交易量差异，了解不同性别用户的消费特征。</p>
            </a>
            
            <a href="index_2.jsp" class="card">
                <span class="icon">👥</span>
                <h3>年龄段分析</h3>
                <p>展示男女买家在各个年龄段的交易量分布，深入了解不同年龄层的消费能力。</p>
            </a>
            
            <a href="index_3.jsp" class="card">
                <span class="icon">🏆</span>
                <h3>热门商品类别</h3>
                <p>统计销量排名前五的商品类别，发现最受欢迎的商品品类。</p>
            </a>
            
            <a href="index_4.jsp" class="card">
                <span class="icon">🗺️</span>
                <h3>省份成交分布</h3>
                <p>通过中国地图展示各省份的成交量分布情况，了解地域消费差异。</p>
            </a>
        </div>
    </div>
    
    <div class="footer">
        <p>© 2024 淘宝双十一大数据可视化分析系统</p>
        <p>技术栈：Java + JSP + MySQL + ECharts</p>
    </div>
</body>
</html>
