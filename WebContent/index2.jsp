<%@ page language="java" import="dbtaobao.connDb,java.util.*" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
ArrayList<String[]> list = connDb.index_2();
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>淘宝双11大数据分析 - 年龄段分析</title>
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
        <a href="index2.jsp" class="active">年龄段分析</a>
        <a href="index3.jsp">热门商品类别</a>
        <a href="index4.jsp">地域分布分析</a>
    </div>
    
    <div id="main"></div>
    
    <script>
    // 基于准备好的dom，初始化echarts实例
    var myChart = echarts.init(document.getElementById('main'));
    
    // 处理数据
    var ageRanges = ['<18', '18-24', '25-29', '30-34', '35-39', '40-49', '50+'];
    var maleData = [0, 0, 0, 0, 0, 0, 0];
    var femaleData = [0, 0, 0, 0, 0, 0, 0];
    
    <% 
    for(String[] row : list) {
        String gender = row[0];
        String ageRange = row[1];
        String count = row[2];
        
        // age_range: 0:<18, 1:18-24, 2:25-29, 3:30-34, 4:35-39, 5:40-49, 6:50+
        int ageIndex = Integer.parseInt(ageRange);
        
        if(gender.equals("0")) { // 女性
    %>
            femaleData[<%=ageIndex%>] = <%=count%>;
    <% 
        } else if(gender.equals("1")) { // 男性
    %>
            maleData[<%=ageIndex%>] = <%=count%>;
    <% 
        }
    }
    %>
    
    // 指定图表的配置项和数据
    option = {
        backgroundColor: '#2c343c',
        
        title: {
            text: '男女买家各年龄段交易对比',
            subtext: '淘宝双11数据分析',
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
            trigger: 'axis',
            axisPointer: {
                type: 'shadow'
            },
            formatter: function(params) {
                var result = params[0].name + '<br/>';
                params.forEach(function(item) {
                    result += item.marker + item.seriesName + ': ' + item.value + '<br/>';
                });
                return result;
            }
        },
        
        legend: {
            data: ['男性买家', '女性买家'],
            top: 60,
            textStyle: {
                color: '#fff',
                fontSize: 14
            }
        },
        
        grid: {
            left: '3%',
            right: '4%',
            bottom: '3%',
            top: '100',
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
                textStyle: {
                    color: '#fff',
                    fontSize: 12
                }
            }
        },
        
        yAxis: {
            type: 'value',
            axisLine: {
                lineStyle: {
                    color: '#ccc'
                }
            },
            axisLabel: {
                textStyle: {
                    color: '#fff',
                    fontSize: 12
                }
            },
            splitLine: {
                lineStyle: {
                    color: 'rgba(255, 255, 255, 0.1)'
                }
            }
        },
        
        series: [
            {
                name: '男性买家',
                type: 'bar',
                data: maleData,
                itemStyle: {
                    color: new echarts.graphic.LinearGradient(0, 0, 0, 1, [
                        {offset: 0, color: '#108ee9'},
                        {offset: 1, color: '#1890ff'}
                    ])
                },
                emphasis: {
                    itemStyle: {
                        color: new echarts.graphic.LinearGradient(0, 0, 0, 1, [
                            {offset: 0, color: '#2db7f5'},
                            {offset: 1, color: '#108ee9'}
                        ])
                    }
                }
            },
            {
                name: '女性买家',
                type: 'bar',
                data: femaleData,
                itemStyle: {
                    color: new echarts.graphic.LinearGradient(0, 0, 0, 1, [
                        {offset: 0, color: '#ff6b9d'},
                        {offset: 1, color: '#ee5a6f'}
                    ])
                },
                emphasis: {
                    itemStyle: {
                        color: new echarts.graphic.LinearGradient(0, 0, 0, 1, [
                            {offset: 0, color: '#ff8fab'},
                            {offset: 1, color: '#ff6b9d'}
                        ])
                    }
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