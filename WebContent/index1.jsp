<%@ page language="java" import="dbtaobao.connDb,java.util.*" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
ArrayList<String[]> list = connDb.index_1();
%>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>淘宝双十一大数据可视化 - 性别对比分析</title>
    <link rel="stylesheet" href="css/style.css">
    <script src="js/echarts.min.js"></script>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>👫 淘宝双十一大数据可视化分析</h1>
            <p>男女买家交易对比分析 - 性别消费差异洞察</p>
        </div>
        
        <nav class="nav">
            <a href="index.jsp">消费行为分析</a>
            <a href="index1.jsp" class="active">性别对比分析</a>
            <a href="index2.jsp">年龄段分析</a>
            <a href="index3.jsp">热门商品类别</a>
            <a href="index4.jsp">地域分析</a>
        </nav>
        
        <div class="stats-grid">
            <% 
            int maleCount = 0, femaleCount = 0;
            for(int i = 0; i < list.size(); i++) {
                String[] data = list.get(i);
                if("1".equals(data[0])) { // 假设1代表男性
                    maleCount = Integer.parseInt(data[1]);
                } else if("0".equals(data[0])) { // 假设0代表女性
                    femaleCount = Integer.parseInt(data[1]);
                }
            }
            int total = maleCount + femaleCount;
            double malePercent = total > 0 ? (double)maleCount / total * 100 : 0;
            double femalePercent = total > 0 ? (double)femaleCount / total * 100 : 0;
            %>
            <div class="stat-card">
                <h3>👨 男性用户</h3>
                <div class="number"><%=maleCount%></div>
                <div class="label">占比 <%=String.format("%.1f", malePercent)%>%</div>
            </div>
            <div class="stat-card">
                <h3>👩 女性用户</h3>
                <div class="number"><%=femaleCount%></div>
                <div class="label">占比 <%=String.format("%.1f", femalePercent)%>%</div>
            </div>
            <div class="stat-card">
                <h3>📊 总交易量</h3>
                <div class="number"><%=total%></div>
                <div class="label">全部用户交易</div>
            </div>
            <div class="stat-card">
                <h3>⚖️ 性别比例</h3>
                <div class="number"><%=maleCount > femaleCount ? "男>女" : femaleCount > maleCount ? "女>男" : "相等"%></div>
                <div class="label">消费主力群体</div>
            </div>
        </div>
        
        <div class="chart-container">
            <div class="chart-title">男女买家交易量对比图</div>
            <div id="main1"></div>
        </div>
        
        <div class="footer">
            <p>&copy; 2024 淘宝双十一大数据可视化分析系统 | 基于ECharts技术实现</p>
        </div>
    </div>

<script>
// 基于准备好的dom，初始化echarts实例
var myChart = echarts.init(document.getElementById('main1'));

// 指定图表的配置项和数据
option = {
    backgroundColor: 'transparent',
    
    title: {
        text: '男女买家交易量对比',
        left: 'center',
        top: 20,
        textStyle: {
            color: '#fff',
            fontSize: 18,
            fontWeight: 'bold'
        }
    },
    
    tooltip: {
        trigger: 'axis',
        axisPointer: {
            type: 'shadow'
        },
        backgroundColor: 'rgba(0,0,0,0.8)',
        textStyle: {
            color: '#fff'
        }
    },
    
    legend: {
        data: ['交易量'],
        top: 50,
        textStyle: {
            color: '#fff'
        }
    },
    
    grid: {
        left: '3%',
        right: '4%',
        bottom: '3%',
        top: '15%',
        containLabel: true
    },
    
    xAxis: {
        type: 'category',
        data: ['男性', '女性'],
        axisLine: {
            lineStyle: {
                color: '#fff'
            }
        },
        axisLabel: {
            textStyle: {
                color: '#fff',
                fontSize: 14
            }
        }
    },
    
    yAxis: {
        type: 'value',
        axisLine: {
            lineStyle: {
                color: '#fff'
            }
        },
        axisLabel: {
            textStyle: {
                color: '#fff'
            }
        },
        splitLine: {
            lineStyle: {
                color: 'rgba(255,255,255,0.2)'
            }
        }
    },
    
    series: [
        {
            name: '交易量',
            type: 'bar',
            data: [
                {
                    value: <%=maleCount%>,
                    itemStyle: {
                        color: new echarts.graphic.LinearGradient(0, 0, 0, 1, [
                            {offset: 0, color: '#4facfe'},
                            {offset: 1, color: '#00f2fe'}
                        ])
                    }
                },
                {
                    value: <%=femaleCount%>,
                    itemStyle: {
                        color: new echarts.graphic.LinearGradient(0, 0, 0, 1, [
                            {offset: 0, color: '#f093fb'},
                            {offset: 1, color: '#f5576c'}
                        ])
                    }
                }
            ],
            barWidth: '60%',
            label: {
                show: true,
                position: 'top',
                textStyle: {
                    color: '#fff',
                    fontSize: 14,
                    fontWeight: 'bold'
                }
            },
            animationDelay: function (idx) {
                return idx * 300;
            }
        }
    ],
    
    animationEasing: 'elasticOut',
    animationDelayUpdate: function (idx) {
        return idx * 5;
    }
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