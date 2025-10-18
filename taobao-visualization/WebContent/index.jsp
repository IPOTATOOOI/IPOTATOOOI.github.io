<%@ page language="java" import="dbtaobao.connDb,java.util.*" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
ArrayList<String[]> list = connDb.index();
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>淘宝双十一 - 买家消费行为分析</title>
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
        <a href="index.jsp" class="active">消费行为分析</a>
        <a href="index_1.jsp">男女买家对比</a>
        <a href="index_2.jsp">年龄段分析</a>
        <a href="index_3.jsp">热门商品类别</a>
        <a href="index_4.jsp">省份成交分布</a>
    </div>
    <div id="main"></div>

<script>
// 基于准备好的dom，初始化echarts实例
var myChart = echarts.init(document.getElementById('main'));
 // 指定图表的配置项和数据
option = {
            backgroundColor: '#2c343c',
 
            title: {
                text: '所有买家消费行为比例图',
                left: 'center',
                top: 20,
                textStyle: {
                    color: '#ccc'
                }
            },
 
            tooltip : {
                trigger: 'item',
                formatter: "{a} <br/>{b} : {c} ({d}%)"
            },
 
            visualMap: {
                show: false,
                min: 80,
                max: 600,
                inRange: {
                    colorLightness: [0, 1]
                }
            },
            series : [
                {
                    name:'消费行为',
                    type:'pie',
                    radius : '55%',
                    center: ['50%', '50%'],
                    data:[
                        {value:<%=list.get(0)[1]%>, name:'特别关注'},
                        {value:<%=list.get(1)[1]%>, name:'购买'},
                        {value:<%=list.get(2)[1]%>, name:'添加购物车'},
                        {value:<%=list.get(3)[1]%>, name:'点击'},
                    ].sort(function (a, b) { return a.value - b.value}),
                    roseType: 'angle',
                    label: {
                        normal: {
                            textStyle: {
                                color: 'rgba(255, 255, 255, 0.3)'
                            }
                        }
                    },
                    labelLine: {
                        normal: {
                            lineStyle: {
                                color: 'rgba(255, 255, 255, 0.3)'
                            },
                            smooth: 0.2,
                            length: 10,
                            length2: 20
                        }
                    },
                    itemStyle: {
                        normal: {
                            color: '#c23531',
                            shadowBlur: 200,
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
 
 // 使用刚指定的配置项和数据显示图表。
 myChart.setOption(option);
</script>
</body>
</html>
