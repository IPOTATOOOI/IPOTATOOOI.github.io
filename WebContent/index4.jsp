<%@ page language="java" import="dbtaobao.connDb,java.util.*" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
ArrayList<String[]> list = connDb.index_4();
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>各省份成交量对比</title>
<link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="container">
        <h1>淘宝双十一大数据可视化分析</h1>
        <div class="nav">
            <a href="index.jsp">消费行为分析</a>
            <a href="index1.jsp">性别交易对比</a>
            <a href="index2.jsp">年龄段分析</a>
            <a href="index3.jsp">热门商品类别</a>
            <a href="index4.jsp" class="active">省份交易分布</a>
        </div>
        <div id="main" style="width: 1400px; height: 800px;"></div>
    </div>
    
    <script src="js/echarts.min.js"></script>
    <script src="js/china.js"></script>
    <script>
        // 基于准备好的dom，初始化echarts实例
        var myChart = echarts.init(document.getElementById('main'));
        
        // 处理数据
        var mapData = [];
        
        <%
        for(int i = 0; i < list.size(); i++) {
            String[] data = list.get(i);
        %>
            mapData.push({
                name: '<%=data[0]%>',
                value: parseInt('<%=data[1]%>')
            });
        <%
        }
        %>
        
        // 指定图表的配置项和数据
        var option = {
            backgroundColor: '#2c343c',
            
            title: {
                text: '各省份成交量分布图',
                subtext: '数据来源：淘宝双十一',
                left: 'center',
                top: 20,
                textStyle: {
                    color: '#ccc',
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
                    color: ['#e0ffff', '#006edd']
                },
                textStyle: {
                    color: '#fff'
                },
                left: 'left',
                bottom: '10%'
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
                            borderColor: '#111'
                        },
                        emphasis: {
                            areaColor: '#2a333d',
                            borderColor: '#fff',
                            borderWidth: 1
                        }
                    },
                    label: {
                        normal: {
                            show: true,
                            color: '#fff',
                            fontSize: 10
                        },
                        emphasis: {
                            show: true,
                            color: '#fff',
                            fontSize: 12
                        }
                    },
                    data: mapData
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
