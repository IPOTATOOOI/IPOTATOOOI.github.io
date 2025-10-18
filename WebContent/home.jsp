<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>淘宝双11大数据可视化分析平台</title>
<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
    }
    
    body {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        min-height: 100vh;
        font-family: "Microsoft YaHei", Arial, sans-serif;
        display: flex;
        justify-content: center;
        align-items: center;
    }
    
    .container {
        width: 90%;
        max-width: 1200px;
    }
    
    .header {
        text-align: center;
        margin-bottom: 50px;
        animation: fadeInDown 1s ease-out;
    }
    
    .header h1 {
        color: #fff;
        font-size: 48px;
        margin-bottom: 20px;
        text-shadow: 2px 2px 4px rgba(0,0,0,0.3);
    }
    
    .header p {
        color: rgba(255,255,255,0.9);
        font-size: 20px;
    }
    
    .cards-container {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
        gap: 30px;
        animation: fadeInUp 1s ease-out;
    }
    
    .card {
        background: rgba(255,255,255,0.95);
        border-radius: 15px;
        padding: 30px;
        text-align: center;
        transition: transform 0.3s ease, box-shadow 0.3s ease;
        cursor: pointer;
        text-decoration: none;
        color: inherit;
        position: relative;
        overflow: hidden;
    }
    
    .card:hover {
        transform: translateY(-10px);
        box-shadow: 0 20px 40px rgba(0,0,0,0.2);
    }
    
    .card-icon {
        width: 80px;
        height: 80px;
        margin: 0 auto 20px;
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        border-radius: 50%;
        display: flex;
        justify-content: center;
        align-items: center;
        font-size: 36px;
        color: #fff;
    }
    
    .card h3 {
        font-size: 24px;
        margin-bottom: 15px;
        color: #333;
    }
    
    .card p {
        font-size: 16px;
        color: #666;
        line-height: 1.5;
    }
    
    .card::before {
        content: "";
        position: absolute;
        top: 0;
        left: -100%;
        width: 100%;
        height: 100%;
        background: linear-gradient(90deg, transparent, rgba(255,255,255,0.3), transparent);
        transition: left 0.5s ease;
    }
    
    .card:hover::before {
        left: 100%;
    }
    
    @keyframes fadeInDown {
        from {
            opacity: 0;
            transform: translateY(-30px);
        }
        to {
            opacity: 1;
            transform: translateY(0);
        }
    }
    
    @keyframes fadeInUp {
        from {
            opacity: 0;
            transform: translateY(30px);
        }
        to {
            opacity: 1;
            transform: translateY(0);
        }
    }
    
    .footer {
        text-align: center;
        margin-top: 50px;
        color: rgba(255,255,255,0.8);
        animation: fadeIn 2s ease-out;
    }
    
    @keyframes fadeIn {
        from {
            opacity: 0;
        }
        to {
            opacity: 1;
        }
    }
</style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>🛒 淘宝双11大数据可视化分析平台</h1>
            <p>深度洞察消费行为，助力商业决策</p>
        </div>
        
        <div class="cards-container">
            <a href="index.jsp" class="card">
                <div class="card-icon">📊</div>
                <h3>消费行为分析</h3>
                <p>分析用户的点击、购买、收藏、添加购物车等行为，深入了解用户购物习惯</p>
            </a>
            
            <a href="index1.jsp" class="card">
                <div class="card-icon">👥</div>
                <h3>男女买家对比</h3>
                <p>对比分析男性和女性买家的购买行为差异，精准定位目标用户群体</p>
            </a>
            
            <a href="index2.jsp" class="card">
                <div class="card-icon">📈</div>
                <h3>年龄段分析</h3>
                <p>不同年龄段买家的消费特征分析，制定差异化营销策略</p>
            </a>
            
            <a href="index3.jsp" class="card">
                <div class="card-icon">🏆</div>
                <h3>热门商品类别</h3>
                <p>展示销量TOP5商品类别，掌握市场热点和消费趋势</p>
            </a>
            
            <a href="index4.jsp" class="card">
                <div class="card-icon">🗺️</div>
                <h3>地域分布分析</h3>
                <p>各省份成交量对比分析，了解区域市场差异化特征</p>
            </a>
            
            <a href="#" class="card" onclick="alert('更多功能开发中，敬请期待！'); return false;">
                <div class="card-icon">➕</div>
                <h3>更多分析</h3>
                <p>时间序列分析、用户画像、商品推荐等更多功能即将上线</p>
            </a>
        </div>
        
        <div class="footer">
            <p>© 2024 淘宝双11大数据分析平台 - Powered by ECharts</p>
        </div>
    </div>
</body>
</html>