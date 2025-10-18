<%@ page language="java" import="dbtaobao.connDb,java.util.*" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
ArrayList<String[]> list = connDb.index_3();
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>淘宝双11大数据分析 - 热门商品类别</title>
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
        <a href="index.jsp">消费行为分析</a>
        <a href="index1.jsp">男女买家对比</a>
        <a href="index2.jsp">年龄段分析</a>
        <a href="index3.jsp" class="active">热门商品类别</a>
        <a href="index4.jsp">地域分布分析</a>
    </div>
    
    <div id="main"></div>
    
    <script>
    // 基于准备好的dom，初始化echarts实例
    var myChart = echarts.init(document.getElementById('main'));
    
    // 准备数据
    var categories = [];
    var values = [];
    
    <% 
    // 商品类别映射（实际项目中应该从数据库读取类别名称）
    String[] categoryNames = {"服装鞋包", "数码家电", "美妆护肤", "食品饮料", "家居生活"};
    
    for(int i = 0; i < list.size() && i < 5; i++) {
        String catId = list.get(i)[0];
        String count = list.get(i)[1];
    %>
        categories.push('<%=categoryNames[i]%>');
        values.push({
            value: <%=count%>,
            name: '<%=categoryNames[i]%>'
        });
    <% 
    }
    %>
    
    // 指定图表的配置项和数据
    option = {
        backgroundColor: '#2c343c',
        
        title: {
            text: '销量TOP5商品类别',
            subtext: '淘宝双11热门商品分析',
            left: 'center',
            top: 20,
            textStyle: {
                color: '#ccc',
                fontSize: 24
            },
            subtextStyle: {
                color: '#aaa',
                fontSize: 16
            }
        },
        
        tooltip: {
            trigger: 'item',
            formatter: '{a} <br/>{b}: {c} ({d}%)'
        },
        
        legend: {
            orient: 'vertical',
            right: '5%',
            top: 'middle',
            data: categories,
            textStyle: {
                color: '#fff',
                fontSize: 14
            }
        },
        
        color: ['#c23531', '#2f4554', '#61a0a8', '#d48265', '#91c7ae'],
        
        series: [
            {
                name: '销量',
                type: 'pie',
                radius: ['0%', '50%'],
                center: ['40%', '55%'],
                roseType: 'radius',
                label: {
                    color: '#fff',
                    formatter: '{b}\n{d}%',
                    fontSize: 14
                },
                labelLine: {
                    lineStyle: {
                        color: 'rgba(255, 255, 255, 0.3)'
                    },
                    smooth: 0.2,
                    length: 10,
                    length2: 20
                },
                data: values,
                animationType: 'scale',
                animationEasing: 'elasticOut',
                animationDelay: function (idx) {
                    return Math.random() * 200;
                }
            },
            {
                name: '销量排名',
                type: 'bar',
                xAxis: {
                    show: false
                },
                yAxis: {
                    show: false
                },
                grid: {
                    left: '65%',
                    right: '5%',
                    top: '25%',
                    bottom: '15%'
                },
                data: [],
                z: -1
            }
        ],
        
        graphic: [
            {
                type: 'group',
                left: '65%',
                top: '25%',
                children: [
                    {
                        type: 'rect',
                        z: 100,
                        left: 'center',
                        top: 'middle',
                        shape: {
                            width: 300,
                            height: 350
                        },
                        style: {
                            fill: 'rgba(0,0,0,0.3)',
                            stroke: 'rgba(255,255,255,0.2)',
                            lineWidth: 2
                        }
                    },
                    {
                        type: 'text',
                        z: 100,
                        left: 'center',
                        top: 20,
                        style: {
                            fill: '#fff',
                            text: '销量排行榜',
                            font: 'bold 18px Microsoft YaHei'
                        }
                    }
                ]
            }
        ]
    };
    
    // 添加排行榜文字
    for(var i = 0; i < values.length; i++) {
        option.graphic[0].children.push({
            type: 'text',
            z: 100,
            left: 20,
            top: 60 + i * 60,
            style: {
                fill: i < 3 ? '#ff9999' : '#ccc',
                text: 'TOP ' + (i + 1),
                font: 'bold 16px Microsoft YaHei'
            }
        });
        option.graphic[0].children.push({
            type: 'text',
            z: 100,
            left: 90,
            top: 60 + i * 60,
            style: {
                fill: '#fff',
                text: values[i].name,
                font: '14px Microsoft YaHei'
            }
        });
        option.graphic[0].children.push({
            type: 'text',
            z: 100,
            left: 200,
            top: 60 + i * 60,
            style: {
                fill: '#61a0a8',
                text: values[i].value,
                font: '14px Microsoft YaHei'
            }
        });
    }
    
    // 使用刚指定的配置项和数据显示图表。
    myChart.setOption(option);
    
    // 自适应窗口大小
    window.addEventListener('resize', function() {
        myChart.resize();
    });
    </script>
</body>
</html>