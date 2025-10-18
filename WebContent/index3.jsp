<%@ page language="java" import="dbtaobao.connDb,java.util.*" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
ArrayList<String[]> list = connDb.index_3();
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>销量前五商品类别</title>
<link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="container">
        <h1>淘宝双十一大数据可视化分析</h1>
        <div class="nav">
            <a href="index.jsp">消费行为分析</a>
            <a href="index1.jsp">性别交易对比</a>
            <a href="index2.jsp">年龄段分析</a>
            <a href="index3.jsp" class="active">热门商品类别</a>
            <a href="index4.jsp">省份交易分布</a>
        </div>
        <div id="main" style="width: 1200px; height: 600px;"></div>
    </div>
    
    <script src="js/echarts.min.js"></script>
    <script>
        // 基于准备好的dom，初始化echarts实例
        var myChart = echarts.init(document.getElementById('main'));
        
        // 处理数据
        var categories = [];
        var values = [];
        
        <%
        for(int i = 0; i < list.size(); i++) {
            String[] data = list.get(i);
        %>
            categories.push('商品类别 <%=data[0]%>');
            values.push(parseInt('<%=data[1]%>'));
        <%
        }
        %>
        
        // 指定图表的配置项和数据
        var option = {
            backgroundColor: '#2c343c',
            
            title: {
                text: '销量前五商品类别排行',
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
                },
                formatter: function(params) {
                    return params[0].name + '<br/>' + 
                           '销量: ' + params[0].value;
                }
            },
            
            grid: {
                left: '3%',
                right: '4%',
                bottom: '3%',
                top: 80,
                containLabel: true
            },
            
            xAxis: {
                type: 'category',
                data: categories,
                axisLabel: {
                    color: '#fff',
                    fontSize: 12
                },
                axisLine: {
                    lineStyle: {
                        color: '#fff'
                    }
                }
            },
            
            yAxis: {
                type: 'value',
                name: '销量',
                nameTextStyle: {
                    color: '#fff'
                },
                axisLabel: {
                    color: '#fff'
                },
                axisLine: {
                    lineStyle: {
                        color: '#fff'
                    }
                },
                splitLine: {
                    lineStyle: {
                        color: 'rgba(255,255,255,0.1)'
                    }
                }
            },
            
            series: [
                {
                    name: '销量',
                    type: 'bar',
                    data: values,
                    itemStyle: {
                        color: new echarts.graphic.LinearGradient(0, 0, 0, 1, [
                            {offset: 0, color: '#83bff6'},
                            {offset: 0.5, color: '#188df0'},
                            {offset: 1, color: '#188df0'}
                        ])
                    },
                    emphasis: {
                        itemStyle: {
                            color: new echarts.graphic.LinearGradient(0, 0, 0, 1, [
                                {offset: 0, color: '#2378f7'},
                                {offset: 0.7, color: '#2378f7'},
                                {offset: 1, color: '#83bff6'}
                            ])
                        }
                    },
                    label: {
                        show: true,
                        position: 'top',
                        color: '#fff',
                        fontSize: 14,
                        fontWeight: 'bold'
                    },
                    barWidth: '40%'
                }
            ]
        };
        
        // 使用刚指定的配置项和数据显示图表
        myChart.setOption(option);
        
        // 自适应窗口大小
        window.addEventListener('resize', function() {
            myChart.resize();
        });
    </script>
</body>
</html>
