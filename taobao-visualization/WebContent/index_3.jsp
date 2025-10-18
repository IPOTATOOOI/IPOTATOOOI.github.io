<%@ page language="java" import="dbtaobao.connDb,java.util.*" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
ArrayList<String[]> list = connDb.index_3();
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>淘宝双十一 - 销量前五商品类别</title>
<script src="js/echarts.min.js"></script>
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
        height: 600px;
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
        <a href="index_3.jsp" class="active">热门商品类别</a>
        <a href="index_4.jsp">省份成交分布</a>
    </div>
    <div id="main"></div>

<script>
// 基于准备好的dom，初始化echarts实例
var myChart = echarts.init(document.getElementById('main'));

// 处理数据
var categories = [];
var salesData = [];
<%
for(int i = 0; i < list.size(); i++) {
    String catId = list.get(i)[0];
    String num = list.get(i)[1];
%>
    categories.push('商品类别 <%=catId%>');
    salesData.push(<%=num%>);
<%
}
%>

// 指定图表的配置项和数据
var option = {
    backgroundColor: '#2c343c',
    title: {
        text: '销量前五的商品类别排行',
        left: 'center',
        top: 20,
        textStyle: {
            color: '#ccc',
            fontSize: 24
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
        containLabel: true
    },
    xAxis: {
        type: 'value',
        axisLine: {
            lineStyle: {
                color: '#ccc'
            }
        },
        splitLine: {
            lineStyle: {
                color: '#3a4149'
            }
        }
    },
    yAxis: {
        type: 'category',
        data: categories,
        axisLine: {
            lineStyle: {
                color: '#ccc'
            }
        },
        axisLabel: {
            fontSize: 14
        }
    },
    series: [{
        name: '销量',
        type: 'bar',
        data: salesData,
        itemStyle: {
            color: new echarts.graphic.LinearGradient(0, 0, 1, 0, [
                {offset: 0, color: '#c23531'},
                {offset: 0.5, color: '#d48265'},
                {offset: 1, color: '#91c7ae'}
            ]),
            barBorderRadius: [0, 5, 5, 0]
        },
        label: {
            show: true,
            position: 'right',
            textStyle: {
                color: '#fff',
                fontSize: 14
            }
        },
        barWidth: '50%'
    }]
};

// 使用刚指定的配置项和数据显示图表。
myChart.setOption(option);
</script>
</body>
</html>
