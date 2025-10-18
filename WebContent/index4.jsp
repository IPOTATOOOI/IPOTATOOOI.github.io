<%@ page language="java" import="dbtaobao.connDb,java.util.*" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
ArrayList<String[]> list = connDb.index_4();
%>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>淘宝双十一大数据可视化 - 地域分析</title>
    <link rel="stylesheet" href="css/style.css">
    <script src="js/echarts.min.js"></script>
    <script src="js/china.js"></script>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>🗺️ 淘宝双十一大数据可视化分析</h1>
            <p>各省份成交量对比分析 - 地域消费分布洞察</p>
        </div>
        
        <nav class="nav">
            <a href="index.jsp">消费行为分析</a>
            <a href="index1.jsp">性别对比分析</a>
            <a href="index2.jsp">年龄段分析</a>
            <a href="index3.jsp">热门商品类别</a>
            <a href="index4.jsp" class="active">地域分析</a>
        </nav>
        
        <div class="stats-grid">
            <% 
            // 显示前4个省份的数据
            for(int i = 0; i < Math.min(4, list.size()); i++) {
                String[] data = list.get(i);
                String province = data[0];
                String count = data[1];
            %>
            <div class="stat-card">
                <h3>🏆 第<%=i+1%>名</h3>
                <div class="number"><%=province%></div>
                <div class="label">成交量: <%=count%></div>
            </div>
            <% } %>
        </div>
        
        <div class="chart-container">
            <div class="chart-title">全国各省份成交量分布图</div>
            <div id="main4"></div>
        </div>
        
        <div class="chart-container">
            <div class="chart-title">省份成交量排行榜</div>
            <div id="ranking" style="height: 400px;"></div>
        </div>
        
        <div class="footer">
            <p>&copy; 2024 淘宝双十一大数据可视化分析系统 | 基于ECharts技术实现</p>
        </div>
    </div>

<script>
// 处理省份数据
var provinceData = [];
var rankingData = [];

// 省份名称映射（数据库中可能是简称或代码）
var provinceMap = {
    '1': '北京', '2': '上海', '3': '天津', '4': '重庆',
    '5': '河北', '6': '山西', '7': '辽宁', '8': '吉林', '9': '黑龙江',
    '10': '江苏', '11': '浙江', '12': '安徽', '13': '福建', '14': '江西',
    '15': '山东', '16': '河南', '17': '湖北', '18': '湖南', '19': '广东',
    '20': '海南', '21': '四川', '22': '贵州', '23': '云南', '24': '陕西',
    '25': '甘肃', '26': '青海', '27': '台湾', '28': '内蒙古', '29': '广西',
    '30': '西藏', '31': '宁夏', '32': '新疆', '33': '香港', '34': '澳门'
};

<%
for(int i = 0; i < list.size(); i++) {
    String[] data = list.get(i);
    String province = data[0];
    String count = data[1];
%>
    var provinceName = provinceMap['<%=province%>'] || '<%=province%>';
    var value = <%=count%>;
    
    provinceData.push({
        name: provinceName,
        value: value
    });
    
    rankingData.push({
        name: provinceName,
        value: value
    });
<%
}
%>

// 地图图表
var mapChart = echarts.init(document.getElementById('main4'));

// 地图配置
var mapOption = {
    backgroundColor: 'transparent',
    
    title: {
        text: '各省份成交量分布',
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
        formatter: '{b}<br/>成交量: {c}',
        backgroundColor: 'rgba(0,0,0,0.8)',
        textStyle: {
            color: '#fff'
        }
    },
    
    visualMap: {
        min: 0,
        max: Math.max(...provinceData.map(item => item.value)),
        left: 'left',
        top: 'bottom',
        text: ['高', '低'],
        textStyle: {
            color: '#fff'
        },
        inRange: {
            color: ['#50a3ba', '#eac736', '#d94e5d']
        },
        calculable: true
    },
    
    series: [
        {
            name: '成交量',
            type: 'map',
            map: 'china',
            roam: false,
            data: provinceData,
            itemStyle: {
                borderColor: 'rgba(0, 0, 0, 0.2)'
            },
            emphasis: {
                itemStyle: {
                    areaColor: '#f2d5a6',
                    borderWidth: 2
                },
                label: {
                    show: true,
                    textStyle: {
                        color: '#000'
                    }
                }
            }
        }
    ]
};

// 排行榜图表
var rankingChart = echarts.init(document.getElementById('ranking'));

// 排行榜配置
var rankingOption = {
    backgroundColor: 'transparent',
    
    title: {
        text: '省份成交量排行榜',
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
    
    grid: {
        left: '3%',
        right: '4%',
        bottom: '3%',
        top: '15%',
        containLabel: true
    },
    
    xAxis: {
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
    
    yAxis: {
        type: 'category',
        data: rankingData.slice(0, 10).map(item => item.name),
        axisLine: {
            lineStyle: {
                color: '#fff'
            }
        },
        axisLabel: {
            textStyle: {
                color: '#fff',
                fontSize: 12
            }
        }
    },
    
    series: [
        {
            name: '成交量',
            type: 'bar',
            data: rankingData.slice(0, 10).map((item, index) => ({
                value: item.value,
                itemStyle: {
                    color: new echarts.graphic.LinearGradient(0, 0, 1, 0, [
                        {offset: 0, color: index < 3 ? '#ff6b6b' : '#4ecdc4'},
                        {offset: 1, color: index < 3 ? '#ff4757' : '#45b7d1'}
                    ])
                }
            })),
            label: {
                show: true,
                position: 'right',
                textStyle: {
                    color: '#fff',
                    fontSize: 12
                }
            },
            animationDelay: function (idx) {
                return idx * 100;
            }
        }
    ],
    
    animationEasing: 'elasticOut'
};

// 使用配置项显示图表
mapChart.setOption(mapOption);
rankingChart.setOption(rankingOption);

// 图表自适应
window.addEventListener('resize', function() {
    mapChart.resize();
    rankingChart.resize();
});

// 地图点击事件
mapChart.on('click', function (params) {
    console.log('点击了省份：', params.name, '成交量：', params.value);
});
</script>
</body>
</html>