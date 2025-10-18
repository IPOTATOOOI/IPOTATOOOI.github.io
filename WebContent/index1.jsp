<%@ page language="java" import="dbtaobao.connDb,java.util.*" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
ArrayList<String[]> list = connDb.index_1();
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>淘宝双11大数据分析 - 男女买家对比</title>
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
        <a href="index1.jsp" class="active">男女买家对比</a>
        <a href="index2.jsp">年龄段分析</a>
        <a href="index3.jsp">热门商品类别</a>
        <a href="index4.jsp">地域分布分析</a>
    </div>
    
    <div id="main"></div>
    
    <script>
    // 基于准备好的dom，初始化echarts实例
    var myChart = echarts.init(document.getElementById('main'));
    
    // 处理数据
    var maleData = 0;
    var femaleData = 0;
    <% 
    for(String[] row : list) {
        if(row[0].equals("0")) { // 0表示女性
    %>
            femaleData = <%=row[1]%>;
    <% 
        } else if(row[0].equals("1")) { // 1表示男性
    %>
            maleData = <%=row[1]%>;
    <% 
        }
    }
    %>
    
    // 指定图表的配置项和数据
    option = {
        backgroundColor: '#2c343c',
        
        title: {
            text: '男女买家交易对比',
            subtext: '淘宝双11数据',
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
            formatter: "{a} <br/>{b}: {c} ({d}%)"
        },
        
        legend: {
            orient: 'vertical',
            left: 'left',
            top: 'middle',
            data: ['男性买家', '女性买家'],
            textStyle: {
                color: '#fff',
                fontSize: 14
            }
        },
        
        series: [
            {
                name: '性别分布',
                type: 'pie',
                radius: ['40%', '70%'],
                center: ['55%', '55%'],
                avoidLabelOverlap: false,
                label: {
                    show: true,
                    position: 'center',
                    formatter: function(params) {
                        return params.name + '\n' + params.percent + '%';
                    },
                    textStyle: {
                        fontSize: 20,
                        fontWeight: 'bold',
                        color: '#fff'
                    }
                },
                emphasis: {
                    label: {
                        show: true,
                        fontSize: '30',
                        fontWeight: 'bold'
                    }
                },
                labelLine: {
                    show: false
                },
                data: [
                    {
                        value: maleData,
                        name: '男性买家',
                        itemStyle: {
                            color: new echarts.graphic.LinearGradient(0, 0, 0, 1, [
                                {offset: 0, color: '#108ee9'},
                                {offset: 1, color: '#1890ff'}
                            ])
                        }
                    },
                    {
                        value: femaleData,
                        name: '女性买家',
                        itemStyle: {
                            color: new echarts.graphic.LinearGradient(0, 0, 0, 1, [
                                {offset: 0, color: '#ff6b9d'},
                                {offset: 1, color: '#ee5a6f'}
                            ])
                        }
                    }
                ]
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