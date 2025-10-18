<%@ page language="java" import="dbtaobao.connDb,java.util.*" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
ArrayList<String[]> list = connDb.index_3();
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>淘宝双十一大数据可视化分析 - 商品类别分析</title>
    <script src="js/echarts.min.js"></script>
    <style>
        body {
            margin: 0;
            padding: 0;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            font-family: 'Microsoft YaHei', Arial, sans-serif;
        }
        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 20px;
        }
        .header {
            text-align: center;
            color: white;
            margin-bottom: 30px;
        }
        .header h1 {
            font-size: 2.5em;
            margin-bottom: 10px;
            text-shadow: 2px 2px 4px rgba(0,0,0,0.3);
        }
        .nav {
            text-align: center;
            margin-bottom: 30px;
        }
        .nav a {
            display: inline-block;
            margin: 0 15px;
            padding: 10px 20px;
            background: rgba(255,255,255,0.2);
            color: white;
            text-decoration: none;
            border-radius: 25px;
            transition: all 0.3s ease;
        }
        .nav a:hover {
            background: rgba(255,255,255,0.3);
            transform: translateY(-2px);
        }
        .nav a.active {
            background: rgba(255,255,255,0.4);
        }
        .chart-container {
            background: white;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.2);
            padding: 20px;
            margin-bottom: 30px;
        }
        #main {
            width: 100%;
            height: 600px;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>淘宝双十一大数据可视化分析</h1>
            <p>基于用户行为数据的深度分析与可视化展示</p>
        </div>
        
        <div class="nav">
            <a href="index.jsp">消费行为分析</a>
            <a href="gender.jsp">性别对比分析</a>
            <a href="age.jsp">年龄段分析</a>
            <a href="category.jsp" class="active">商品类别分析</a>
            <a href="province.jsp">地域分析</a>
        </div>
        
        <div class="chart-container">
            <div id="main"></div>
        </div>
    </div>

<script>
// 基于准备好的dom，初始化echarts实例
var myChart = echarts.init(document.getElementById('main'));

// 指定图表的配置项和数据
option = {
    backgroundColor: '#2c343c',
    title: {
        text: '销量前五的商品类别',
        subtext: '基于双十一用户行为数据统计',
        left: 'center',
        top: 20,
        textStyle: {
            color: '#ccc',
            fontSize: 24
        },
        subtextStyle: {
            color: '#999',
            fontSize: 14
        }
    },
    tooltip: {
        trigger: 'item',
        formatter: '{a} <br/>{b}: {c} ({d}%)'
    },
    legend: {
        orient: 'vertical',
        left: 10,
        top: 100,
        textStyle: {
            color: '#ccc'
        },
        data: [
            <%
            for(int i = 0; i < list.size(); i++) {
                if(i > 0) out.print(",");
                out.print("'类别" + list.get(i)[0] + "'");
            }
            %>
        ]
    },
    series: [
        {
            name: '商品类别',
            type: 'pie',
            radius: ['50%', '70%'],
            center: ['60%', '55%'],
            avoidLabelOverlap: false,
            label: {
                show: false,
                position: 'center'
            },
            emphasis: {
                label: {
                    show: true,
                    fontSize: '18',
                    fontWeight: 'bold',
                    color: '#fff'
                }
            },
            labelLine: {
                show: false
            },
            data: [
                <%
                for(int i = 0; i < list.size(); i++) {
                    if(i > 0) out.print(",");
                    out.print("{value:" + list.get(i)[1] + ", name:'类别" + list.get(i)[0] + "'}");
                }
                %>
            ],
            itemStyle: {
                normal: {
                    color: function(params) {
                        var colorList = [
                            '#FF6B9D', '#4ECDC4', '#45B7D1', 
                            '#96CEB4', '#FFEAA7'
                        ];
                        return colorList[params.dataIndex];
                    },
                    shadowBlur: 10,
                    shadowOffsetX: 0,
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

// 添加点击事件
myChart.on('click', function (params) {
    console.log('点击了：', params.name, '销量：', params.value);
});

// 窗口大小改变时重新绘制图表
window.addEventListener('resize', function() {
    myChart.resize();
});
</script>
</body>
</html>