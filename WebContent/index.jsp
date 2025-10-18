<%@ page language="java" import="dbtaobao.connDb,java.util.*" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
ArrayList<String[]> list = connDb.index();
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>淘宝双11大数据分析 - 消费行为分析</title>
<script src="js/echarts.min.js"></script>
<style>
    body {
        margin: 0;
        padding: 20px;
        background-color: #1c1c1c;
        color: #fff;
        font-family: "Microsoft YaHei", Arial, sans-serif;
    }
    .header {
        text-align: center;
        margin-bottom: 20px;
    }
    .nav {
        text-align: center;
        margin-bottom: 30px;
    }
    .nav a {
        display: inline-block;
        margin: 0 10px;
        padding: 10px 20px;
        background-color: #3a3a3a;
        color: #fff;
        text-decoration: none;
        border-radius: 5px;
        transition: background-color 0.3s;
    }
    .nav a:hover {
        background-color: #5a5a5a;
    }
    .nav a.active {
        background-color: #c23531;
    }
    #main {
        width: 100%;
        height: 600px;
        margin: 0 auto;
    }
</style>
</head>
<body>
    <div class="header">
        <h1>淘宝双11大数据可视化分析平台</h1>
    </div>
    
    <div class="nav">
        <a href="index.jsp" class="active">消费行为分析</a>
        <a href="index1.jsp">男女买家对比</a>
        <a href="index2.jsp">年龄段分析</a>
        <a href="index3.jsp">热门商品类别</a>
        <a href="index4.jsp">地域分布分析</a>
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
                color: '#ccc',
                fontSize: 24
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
                            color: 'rgba(255, 255, 255, 0.3)',
                            fontSize: 14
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
    
    // 自适应窗口大小
    window.addEventListener('resize', function() {
        myChart.resize();
    });
    </script>
</body>
</html>