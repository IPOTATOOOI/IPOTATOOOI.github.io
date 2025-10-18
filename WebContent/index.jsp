<%@ page language="java" import="dbtaobao.connDb,java.util.*" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
ArrayList<String[]> list = connDb.index();
%>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>淘宝双十一大数据可视化 - 消费行为分析</title>
    <link rel="stylesheet" href="css/style.css">
    <script src="js/echarts.min.js"></script>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>🛒 淘宝双十一大数据可视化分析</h1>
            <p>消费行为比例分析 - 洞察用户购买习惯</p>
        </div>
        
        <nav class="nav">
            <a href="index.jsp" class="active">消费行为分析</a>
            <a href="index1.jsp">性别对比分析</a>
            <a href="index2.jsp">年龄段分析</a>
            <a href="index3.jsp">热门商品类别</a>
            <a href="index4.jsp">地域分析</a>
        </nav>
        
        <div class="stats-grid">
            <div class="stat-card">
                <h3>特别关注</h3>
                <div class="number"><%=list.get(0)[1]%></div>
                <div class="label">用户关注次数</div>
            </div>
            <div class="stat-card">
                <h3>购买行为</h3>
                <div class="number"><%=list.get(1)[1]%></div>
                <div class="label">实际购买次数</div>
            </div>
            <div class="stat-card">
                <h3>购物车</h3>
                <div class="number"><%=list.get(2)[1]%></div>
                <div class="label">加购物车次数</div>
            </div>
            <div class="stat-card">
                <h3>浏览点击</h3>
                <div class="number"><%=list.get(3)[1]%></div>
                <div class="label">商品点击次数</div>
            </div>
        </div>
        
        <div class="chart-container">
            <div class="chart-title">双十一消费行为比例分布图</div>
            <div id="main"></div>
        </div>
        
        <div class="footer">
            <p>&copy; 2024 淘宝双十一大数据可视化分析系统 | 基于ECharts技术实现</p>
        </div>
    </div>

<script>
// 基于准备好的dom，初始化echarts实例
var myChart = echarts.init(document.getElementById('main'));

// 指定图表的配置项和数据
option = {
    backgroundColor: 'transparent',
    
    title: {
        text: '所有买家消费行为比例图',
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
        formatter: "{a} <br/>{b} : {c} ({d}%)",
        backgroundColor: 'rgba(0,0,0,0.8)',
        textStyle: {
            color: '#fff'
        }
    },
    
    legend: {
        orient: 'horizontal',
        bottom: '5%',
        textStyle: {
            color: '#fff'
        }
    },
    
    visualMap: {
        show: false,
        min: 80,
        max: 600,
        inRange: {
            colorLightness: [0, 1]
        }
    },
    
    series: [
        {
            name: '消费行为',
            type: 'pie',
            radius: ['30%', '70%'],
            center: ['50%', '50%'],
            data: [
                {value: <%=list.get(0)[1]%>, name: '特别关注', itemStyle: {color: '#ff6b6b'}},
                {value: <%=list.get(1)[1]%>, name: '购买', itemStyle: {color: '#4ecdc4'}},
                {value: <%=list.get(2)[1]%>, name: '添加购物车', itemStyle: {color: '#45b7d1'}},
                {value: <%=list.get(3)[1]%>, name: '点击', itemStyle: {color: '#f9ca24'}}
            ].sort(function (a, b) { return a.value - b.value}),
            roseType: 'radius',
            label: {
                normal: {
                    textStyle: {
                        color: '#fff',
                        fontSize: 12
                    }
                }
            },
            labelLine: {
                normal: {
                    lineStyle: {
                        color: 'rgba(255, 255, 255, 0.5)'
                    },
                    smooth: 0.2,
                    length: 10,
                    length2: 20
                }
            },
            itemStyle: {
                normal: {
                    shadowBlur: 20,
                    shadowColor: 'rgba(0, 0, 0, 0.5)'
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
</script>
</body>
</html>