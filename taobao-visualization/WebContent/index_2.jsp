<%@ page language="java" import="dbtaobao.connDb,java.util.*" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
ArrayList<String[]> list = connDb.index_2();
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>淘宝双十一 - 男女买家各年龄段交易对比</title>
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
        <a href="index_2.jsp" class="active">年龄段分析</a>
        <a href="index_3.jsp">热门商品类别</a>
        <a href="index_4.jsp">省份成交分布</a>
    </div>
    <div id="main"></div>

<script>
// 基于准备好的dom，初始化echarts实例
var myChart = echarts.init(document.getElementById('main'));

// 处理数据
var ageRanges = ['18岁以下', '18-24岁', '25-29岁', '30-34岁', '35-39岁', '40-49岁', '50岁以上'];
var maleData = [0, 0, 0, 0, 0, 0, 0];
var femaleData = [0, 0, 0, 0, 0, 0, 0];

<%
for(int i = 0; i < list.size(); i++) {
    String gender = list.get(i)[0];
    String ageRange = list.get(i)[1];
    String count = list.get(i)[2];
    int ageIndex = Integer.parseInt(ageRange);
%>
    if('<%=gender%>' == '1') {
        maleData[<%=ageIndex%>] = <%=count%>;
    } else {
        femaleData[<%=ageIndex%>] = <%=count%>;
    }
<%
}
%>

// 指定图表的配置项和数据
var option = {
    backgroundColor: '#2c343c',
    title: {
        text: '男女买家各年龄段交易对比图',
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
    legend: {
        data: ['男性买家', '女性买家'],
        top: 60,
        textStyle: {
            color: '#ccc'
        }
    },
    grid: {
        left: '3%',
        right: '4%',
        bottom: '3%',
        containLabel: true
    },
    xAxis: {
        type: 'category',
        data: ageRanges,
        axisLine: {
            lineStyle: {
                color: '#ccc'
            }
        },
        axisLabel: {
            fontSize: 12,
            rotate: 30
        }
    },
    yAxis: {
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
    series: [
        {
            name: '男性买家',
            type: 'bar',
            data: maleData,
            itemStyle: {
                color: '#1e90ff',
                barBorderRadius: [5, 5, 0, 0]
            }
        },
        {
            name: '女性买家',
            type: 'bar',
            data: femaleData,
            itemStyle: {
                color: '#ff69b4',
                barBorderRadius: [5, 5, 0, 0]
            }
        }
    ]
};

// 使用刚指定的配置项和数据显示图表。
myChart.setOption(option);
</script>
</body>
</html>
