<%@ page language="java" import="dbtaobao.connDb,java.util.*" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
ArrayList<String[]> list = connDb.index_4();
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>淘宝双十一 - 各省份成交量分布地图</title>
<script src="js/echarts.min.js"></script>
<script src="js/china.js"></script>
<style>
    body {
        margin: 0;
        padding: 0;
        background-color: #2c343c;
        font-family: "Microsoft YaHei", Arial, sans-serif;
    }
    .header {
        background-color: #1a1f26;
        padding: 20px;
        text-align: center;
        color: #fff;
        box-shadow: 0 2px 4px rgba(0,0,0,0.5);
    }
    .header h1 {
        margin: 0;
        font-size: 28px;
    }
    .nav {
        background-color: #23282e;
        padding: 10px;
        text-align: center;
    }
    .nav a {
        color: #fff;
        text-decoration: none;
        padding: 10px 20px;
        margin: 0 5px;
        border-radius: 4px;
        display: inline-block;
        transition: background-color 0.3s;
    }
    .nav a:hover {
        background-color: #c23531;
    }
    .nav a.active {
        background-color: #c23531;
    }
    #main {
        width: 90%;
        height: 700px;
        margin: 30px auto;
    }
</style>
</head>
<body>
    <div class="header">
        <h1>淘宝双十一大数据可视化分析系统</h1>
    </div>
    <div class="nav">
        <a href="home.jsp">首页</a>
        <a href="index.jsp">消费行为分析</a>
        <a href="index_1.jsp">男女买家对比</a>
        <a href="index_2.jsp">年龄段分析</a>
        <a href="index_3.jsp">热门商品类别</a>
        <a href="index_4.jsp" class="active">省份成交分布</a>
    </div>
    <div id="main"></div>

<script>
// 基于准备好的dom，初始化echarts实例
var myChart = echarts.init(document.getElementById('main'));

// 处理数据
var mapData = [];
<%
for(int i = 0; i < list.size(); i++) {
    String province = list.get(i)[0];
    String num = list.get(i)[1];
%>
    mapData.push({name: '<%=province%>', value: <%=num%>});
<%
}
%>

// 指定图表的配置项和数据
var option = {
    backgroundColor: '#2c343c',
    title: {
        text: '各省份成交量分布地图',
        subtext: '数据来源：淘宝双11交易数据',
        left: 'center',
        top: 20,
        textStyle: {
            color: '#fff',
            fontSize: 24
        },
        subtextStyle: {
            color: '#aaa',
            fontSize: 14
        }
    },
    tooltip: {
        trigger: 'item',
        formatter: function(params) {
            if(params.value) {
                return params.name + '<br/>成交量: ' + params.value;
            } else {
                return params.name + '<br/>暂无数据';
            }
        }
    },
    visualMap: {
        min: 0,
        max: Math.max.apply(Math, mapData.map(function(item) { return item.value; })),
        text: ['高', '低'],
        realtime: false,
        calculable: true,
        inRange: {
            color: ['#e0f3f8', '#abd9e9', '#74add1', '#4575b4', '#313695']
        },
        textStyle: {
            color: '#fff'
        },
        left: 'left',
        top: 'bottom'
    },
    series: [
        {
            name: '成交量',
            type: 'map',
            map: 'china',
            roam: true,
            itemStyle: {
                normal: {
                    areaColor: '#323c48',
                    borderColor: '#404a59'
                },
                emphasis: {
                    areaColor: '#c23531',
                    shadowOffsetX: 0,
                    shadowOffsetY: 0,
                    shadowBlur: 20,
                    borderWidth: 0,
                    shadowColor: 'rgba(0, 0, 0, 0.5)'
                }
            },
            label: {
                normal: {
                    show: false
                },
                emphasis: {
                    show: true,
                    textStyle: {
                        color: '#fff'
                    }
                }
            },
            data: mapData
        }
    ]
};

// 使用刚指定的配置项和数据显示图表。
myChart.setOption(option);

// 响应式
window.addEventListener('resize', function() {
    myChart.resize();
});
</script>
</body>
</html>
