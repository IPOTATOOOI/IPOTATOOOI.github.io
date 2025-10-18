<%@ page language="java" import="dbtaobao.connDb,java.util.*" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
ArrayList<String[]> list = connDb.index_2();
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>男女买家各年龄段交易对比</title>
<link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="container">
        <h1>淘宝双十一大数据可视化分析</h1>
        <div class="nav">
            <a href="index.jsp">消费行为分析</a>
            <a href="index1.jsp">性别交易对比</a>
            <a href="index2.jsp" class="active">年龄段分析</a>
            <a href="index3.jsp">热门商品类别</a>
            <a href="index4.jsp">省份交易分布</a>
        </div>
        <div id="main" style="width: 1200px; height: 600px;"></div>
    </div>
    
    <script src="js/echarts.min.js"></script>
    <script>
        // 基于准备好的dom，初始化echarts实例
        var myChart = echarts.init(document.getElementById('main'));
        
        // 处理数据
        var ageRanges = ['1', '2', '3', '4', '5', '6', '7', '8'];
        var ageLabels = ['18岁以下', '18-24岁', '25-29岁', '30-34岁', '35-39岁', '40-49岁', '50岁以上', '未知'];
        var maleData = new Array(8).fill(0);
        var femaleData = new Array(8).fill(0);
        
        <%
        for(int i = 0; i < list.size(); i++) {
            String[] data = list.get(i);
            String gender = data[0];
            String ageRange = data[1];
            String num = data[2];
        %>
            var gender = '<%=gender%>';
            var ageRange = '<%=ageRange%>';
            var num = parseInt('<%=num%>');
            var index = ageRanges.indexOf(ageRange);
            if(index !== -1) {
                if(gender === '1') {
                    maleData[index] = num;
                } else {
                    femaleData[index] = num;
                }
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
                data: ['男', '女'],
                top: 60,
                textStyle: {
                    color: '#fff'
                }
            },
            
            grid: {
                left: '3%',
                right: '4%',
                bottom: '3%',
                top: 100,
                containLabel: true
            },
            
            xAxis: {
                type: 'category',
                data: ageLabels,
                axisLabel: {
                    color: '#fff',
                    interval: 0,
                    rotate: 30
                },
                axisLine: {
                    lineStyle: {
                        color: '#fff'
                    }
                }
            },
            
            yAxis: {
                type: 'value',
                name: '交易数量',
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
                    name: '男',
                    type: 'bar',
                    data: maleData,
                    itemStyle: {
                        color: '#1e90ff'
                    },
                    label: {
                        show: true,
                        position: 'top',
                        color: '#fff'
                    }
                },
                {
                    name: '女',
                    type: 'bar',
                    data: femaleData,
                    itemStyle: {
                        color: '#ff69b4'
                    },
                    label: {
                        show: true,
                        position: 'top',
                        color: '#fff'
                    }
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
