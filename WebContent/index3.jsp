<%@ page language="java" import="dbtaobao.connDb,java.util.*" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
ArrayList<String[]> list = connDb.index_3();
%>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>淘宝双十一大数据可视化 - 热门商品类别</title>
    <link rel="stylesheet" href="css/style.css">
    <script src="js/echarts.min.js"></script>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>🛍️ 淘宝双十一大数据可视化分析</h1>
            <p>销量前五商品类别分析 - 热门商品趋势洞察</p>
        </div>
        
        <nav class="nav">
            <a href="index.jsp">消费行为分析</a>
            <a href="index1.jsp">性别对比分析</a>
            <a href="index2.jsp">年龄段分析</a>
            <a href="index3.jsp" class="active">热门商品类别</a>
            <a href="index4.jsp">地域分析</a>
        </nav>
        
        <div class="stats-grid">
            <% 
            // 创建商品类别名称映射
            Map<String, String> categoryNames = new HashMap<>();
            categoryNames.put("1", "🎮 数码电子");
            categoryNames.put("2", "👗 服装鞋帽");
            categoryNames.put("3", "🏠 家居用品");
            categoryNames.put("4", "📚 图书文具");
            categoryNames.put("5", "🍎 食品饮料");
            categoryNames.put("6", "💄 美妆护肤");
            categoryNames.put("7", "🚗 汽车用品");
            categoryNames.put("8", "⚽ 运动户外");
            categoryNames.put("9", "👶 母婴用品");
            categoryNames.put("10", "🎵 音像制品");
            
            for(int i = 0; i < Math.min(4, list.size()); i++) {
                String[] data = list.get(i);
                String catId = data[0];
                String count = data[1];
                String catName = categoryNames.getOrDefault(catId, "类别" + catId);
            %>
            <div class="stat-card">
                <h3><%=catName%></h3>
                <div class="number"><%=count%></div>
                <div class="label">第<%=i+1%>名热销商品</div>
            </div>
            <% } %>
        </div>
        
        <div class="chart-container">
            <div class="chart-title">销量前五商品类别排行榜</div>
            <div id="main3"></div>
        </div>
        
        <div class="footer">
            <p>&copy; 2024 淘宝双十一大数据可视化分析系统 | 基于ECharts技术实现</p>
        </div>
    </div>

<script>
// 处理数据
var categoryData = [];
var categoryNames = {
    '1': '🎮 数码电子',
    '2': '👗 服装鞋帽', 
    '3': '🏠 家居用品',
    '4': '📚 图书文具',
    '5': '🍎 食品饮料',
    '6': '💄 美妆护肤',
    '7': '🚗 汽车用品',
    '8': '⚽ 运动户外',
    '9': '👶 母婴用品',
    '10': '🎵 音像制品'
};

var colors = ['#ff6b6b', '#4ecdc4', '#45b7d1', '#f9ca24', '#f0932b'];

<%
for(int i = 0; i < list.size(); i++) {
    String[] data = list.get(i);
    String catId = data[0];
    String count = data[1];
%>
    categoryData.push({
        name: categoryNames['<%=catId%>'] || '类别<%=catId%>',
        value: <%=count%>,
        itemStyle: {
            color: colors[<%=i%>] || '#95a5a6'
        }
    });
<%
}
%>

// 基于准备好的dom，初始化echarts实例
var myChart = echarts.init(document.getElementById('main3'));

// 指定图表的配置项和数据
option = {
    backgroundColor: 'transparent',
    
    title: {
        text: '销量前五商品类别',
        left: 'center',
        top: 20,
        textStyle: {
            color: '#fff',
            fontSize: 18,
            fontWeight: 'bold'
        }
    },
    
    tooltip: {
        trigger: 'item',
        formatter: '{a} <br/>{b}: {c} ({d}%)',
        backgroundColor: 'rgba(0,0,0,0.8)',
        textStyle: {
            color: '#fff'
        }
    },
    
    legend: {
        orient: 'vertical',
        right: '5%',
        top: 'middle',
        textStyle: {
            color: '#fff',
            fontSize: 12
        }
    },
    
    series: [
        {
            name: '商品类别',
            type: 'pie',
            radius: ['40%', '70%'],
            center: ['40%', '50%'],
            avoidLabelOverlap: false,
            data: categoryData,
            emphasis: {
                itemStyle: {
                    shadowBlur: 10,
                    shadowOffsetX: 0,
                    shadowColor: 'rgba(0, 0, 0, 0.5)'
                }
            },
            label: {
                show: true,
                position: 'outside',
                formatter: '{b}\n{c}',
                textStyle: {
                    color: '#fff',
                    fontSize: 11
                }
            },
            labelLine: {
                show: true,
                lineStyle: {
                    color: 'rgba(255, 255, 255, 0.5)'
                }
            },
            animationType: 'scale',
            animationEasing: 'elasticOut',
            animationDelay: function (idx) {
                return Math.random() * 200;
            }
        }
    ]
};

// 使用刚指定的配置项和数据显示图表
myChart.setOption(option);

// 图表自适应
window.addEventListener('resize', function() {
    myChart.resize();
});

// 添加点击事件
myChart.on('click', function (params) {
    console.log('点击了商品类别：', params.name);
});
</script>
</body>
</html>