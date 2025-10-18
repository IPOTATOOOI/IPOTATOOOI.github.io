<%@ page language="java" import="dbtaobao.connDb,java.util.*" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
ArrayList<String[]> list = connDb.index_1();
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>男女买家交易对比</title>
<link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="container">
        <h1>淘宝双十一大数据可视化分析</h1>
        <div class="nav">
            <a href="index.jsp">消费行为分析</a>
            <a href="index1.jsp" class="active">性别交易对比</a>
            <a href="index2.jsp">年龄段分析</a>
            <a href="index3.jsp">热门商品类别</a>
            <a href="index4.jsp">省份交易分布</a>
        </div>
        <div id="main" style="width: 1000px; height: 600px;"></div>
    </div>
    
    <script src="js/echarts.min.js"></script>
    <script>
        // 基于准备好的dom，初始化echarts实例
        var myChart = echarts.init(document.getElementById('main'));
        
        // 指定图表的配置项和数据
        var option = {
            backgroundColor: '#2c343c',
            
            title: {
                text: '男女买家交易对比图',
                left: 'center',
                top: 20,
                textStyle: {
                    color: '#ccc',
                    fontSize: 24
                }
            },
            
            tooltip: {
                trigger: 'item',
                formatter: "{a} <br/>{b} : {c} ({d}%)"
            },
            
            legend: {
                orient: 'vertical',
                left: 'left',
                top: 'center',
                data: ['男', '女'],
                textStyle: {
                    color: '#fff'
                }
            },
            
            series: [
                {
                    name: '交易数量',
                    type: 'pie',
                    radius: ['40%', '70%'],
                    center: ['50%', '55%'],
                    avoidLabelOverlap: false,
                    itemStyle: {
                        borderRadius: 10,
                        borderColor: '#fff',
                        borderWidth: 2
                    },
                    label: {
                        show: true,
                        formatter: '{b}: {c}\n({d}%)',
                        color: '#fff',
                        fontSize: 14
                    },
                    emphasis: {
                        label: {
                            show: true,
                            fontSize: 20,
                            fontWeight: 'bold'
                        }
                    },
                    labelLine: {
                        show: true
                    },
                    data: [
                        {
                            value: <%=list.get(0)[1]%>, 
                            name: '<%="0".equals(list.get(0)[0]) ? "女" : "男"%>',
                            itemStyle: {
                                color: '<%="0".equals(list.get(0)[0]) ? "#ff69b4" : "#1e90ff"%>'
                            }
                        },
                        {
                            value: <%=list.get(1)[1]%>, 
                            name: '<%="0".equals(list.get(1)[0]) ? "女" : "男"%>',
                            itemStyle: {
                                color: '<%="0".equals(list.get(1)[0]) ? "#ff69b4" : "#1e90ff"%>'
                            }
                        }
                    ]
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
