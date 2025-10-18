<%@ page language="java" import="dbtaobao.connDb,java.util.*" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
ArrayList<String[]> list = connDb.index_4();
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>淘宝双十一大数据可视化分析 - 地域分析</title>
    <script src="js/echarts.min.js"></script>
    <script src="js/china.js"></script>
    <style>
        body {
            margin: 0;
            padding: 0;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            font-family: 'Microsoft YaHei', Arial, sans-serif;
        }
        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 20px;
        }
        .header {
            text-align: center;
            color: white;
            margin-bottom: 30px;
        }
        .header h1 {
            font-size: 2.5em;
            margin-bottom: 10px;
            text-shadow: 2px 2px 4px rgba(0,0,0,0.3);
        }
        .nav {
            text-align: center;
            margin-bottom: 30px;
        }
        .nav a {
            display: inline-block;
            margin: 0 15px;
            padding: 10px 20px;
            background: rgba(255,255,255,0.2);
            color: white;
            text-decoration: none;
            border-radius: 25px;
            transition: all 0.3s ease;
        }
        .nav a:hover {
            background: rgba(255,255,255,0.3);
            transform: translateY(-2px);
        }
        .nav a.active {
            background: rgba(255,255,255,0.4);
        }
        .chart-container {
            background: white;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.2);
            padding: 20px;
            margin-bottom: 30px;
        }
        .chart-row {
            display: flex;
            gap: 20px;
        }
        .chart-col {
            flex: 1;
        }
        #mapChart {
            width: 100%;
            height: 500px;
        }
        #barChart {
            width: 100%;
            height: 500px;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>淘宝双十一大数据可视化分析</h1>
            <p>基于用户行为数据的深度分析与可视化展示</p>
        </div>
        
        <div class="nav">
            <a href="index.jsp">消费行为分析</a>
            <a href="gender.jsp">性别对比分析</a>
            <a href="age.jsp">年龄段分析</a>
            <a href="category.jsp">商品类别分析</a>
            <a href="province.jsp" class="active">地域分析</a>
        </div>
        
        <div class="chart-container">
            <div class="chart-row">
                <div class="chart-col">
                    <div id="mapChart"></div>
                </div>
                <div class="chart-col">
                    <div id="barChart"></div>
                </div>
            </div>
        </div>
    </div>

<script>
// 基于准备好的dom，初始化echarts实例
var mapChart = echarts.init(document.getElementById('mapChart'));
var barChart = echarts.init(document.getElementById('barChart'));

// 处理省份数据
var provinceData = [];
var barData = [];
var barCategories = [];

<%
// 省份名称映射
Map<String, String> provinceMap = new HashMap<>();
provinceMap.put("1", "北京");
provinceMap.put("2", "上海");
provinceMap.put("3", "广东");
provinceMap.put("4", "浙江");
provinceMap.put("5", "江苏");
provinceMap.put("6", "山东");
provinceMap.put("7", "河南");
provinceMap.put("8", "四川");
provinceMap.put("9", "湖北");
provinceMap.put("10", "湖南");

out.println("var rawData = [");
for(int i = 0; i < list.size() && i < 10; i++) {
    if(i > 0) out.print(",");
    String provinceId = list.get(i)[0];
    String provinceName = provinceMap.get(provinceId);
    if(provinceName == null) provinceName = "省份" + provinceId;
    out.print("{name:'" + provinceName + "', value:" + list.get(i)[1] + "}");
}
out.println("];");
%>

// 地图配置
var mapOption = {
    backgroundColor: '#2c343c',
    title: {
        text: '各省份成交量分布图',
        left: 'center',
        top: 20,
        textStyle: {
            color: '#ccc',
            fontSize: 18
        }
    },
    tooltip: {
        trigger: 'item',
        formatter: '{b}<br/>{c} 笔交易'
    },
    visualMap: {
        min: 0,
        max: Math.max.apply(Math, rawData.map(function(item) { return item.value; })),
        left: 'left',
        top: 'bottom',
        text: ['高', '低'],
        textStyle: {
            color: '#ccc'
        },
        calculable: true,
        inRange: {
            color: ['#50a3ba', '#eac736', '#d94e5d']
        }
    },
    series: [
        {
            name: '成交量',
            type: 'map',
            mapType: 'china',
            roam: false,
            label: {
                show: true,
                textStyle: {
                    color: '#ccc'
                }
            },
            data: rawData,
            itemStyle: {
                normal: {
                    borderColor: 'rgba(0, 0, 0, 0.2)'
                },
                emphasis: {
                    shadowOffsetX: 0,
                    shadowOffsetY: 0,
                    shadowBlur: 20,
                    borderWidth: 0,
                    shadowColor: 'rgba(0, 0, 0, 0.5)'
                }
            }
        }
    ]
};

// 柱状图配置
var barOption = {
    backgroundColor: '#2c343c',
    title: {
        text: '成交量排行榜',
        left: 'center',
        top: 20,
        textStyle: {
            color: '#ccc',
            fontSize: 18
        }
    },
    tooltip: {
        trigger: 'axis',
        axisPointer: {
            type: 'shadow'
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
        axisLabel: {
            textStyle: {
                color: '#ccc'
            }
        },
        axisLine: {
            lineStyle: {
                color: '#ccc'
            }
        },
        splitLine: {
            lineStyle: {
                color: 'rgba(255,255,255,0.1)'
            }
        }
    },
    yAxis: {
        type: 'category',
        data: rawData.map(function(item) { return item.name; }),
        axisLabel: {
            textStyle: {
                color: '#ccc'
            }
        },
        axisLine: {
            lineStyle: {
                color: '#ccc'
            }
        }
    },
    series: [
        {
            name: '成交量',
            type: 'bar',
            data: rawData.map(function(item) { return item.value; }),
            itemStyle: {
                normal: {
                    color: function(params) {
                        var colorList = [
                            '#FF6B9D', '#4ECDC4', '#45B7D1', '#96CEB4', '#FFEAA7',
                            '#DDA0DD', '#98D8C8', '#F7DC6F', '#BB8FCE', '#85C1E9'
                        ];
                        return colorList[params.dataIndex % colorList.length];
                    },
                    shadowBlur: 10,
                    shadowColor: 'rgba(0, 0, 0, 0.3)'
                }
            },
            animationDelay: function (idx) {
                return idx * 100;
            }
        }
    ],
    animationEasing: 'elasticOut',
    animationDelayUpdate: function (idx) {
        return idx * 5;
    }
};

// 使用刚指定的配置项和数据显示图表
mapChart.setOption(mapOption);
barChart.setOption(barOption);

// 窗口大小改变时重新绘制图表
window.addEventListener('resize', function() {
    mapChart.resize();
    barChart.resize();
});

// 地图点击事件
mapChart.on('click', function (params) {
    console.log('点击了：', params.name, '成交量：', params.value);
});
</script>
</body>
</html>