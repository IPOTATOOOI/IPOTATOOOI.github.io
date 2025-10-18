<%@ page language="java" import="dbtaobao.connDb,java.util.*" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
ArrayList<String[]> list = connDb.index_2();
%>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>淘宝双十一大数据可视化 - 年龄段分析</title>
    <link rel="stylesheet" href="css/style.css">
    <script src="js/echarts.min.js"></script>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>📊 淘宝双十一大数据可视化分析</h1>
            <p>男女各年龄段交易对比分析 - 年龄消费习惯洞察</p>
        </div>
        
        <nav class="nav">
            <a href="index.jsp">消费行为分析</a>
            <a href="index1.jsp">性别对比分析</a>
            <a href="index2.jsp" class="active">年龄段分析</a>
            <a href="index3.jsp">热门商品类别</a>
            <a href="index4.jsp">地域分析</a>
        </nav>
        
        <div class="chart-container">
            <div class="chart-title">男女各年龄段交易量对比图</div>
            <div id="main2"></div>
        </div>
        
        <div class="footer">
            <p>&copy; 2024 淘宝双十一大数据可视化分析系统 | 基于ECharts技术实现</p>
        </div>
    </div>

<script>
// 处理数据
var maleData = [];
var femaleData = [];
var ageRanges = [];

<%
// 用于存储年龄段
Set<String> ageSet = new HashSet<>();
Map<String, Integer> maleMap = new HashMap<>();
Map<String, Integer> femaleMap = new HashMap<>();

for(int i = 0; i < list.size(); i++) {
    String[] data = list.get(i);
    String gender = data[0];
    String ageRange = data[1];
    int count = Integer.parseInt(data[2]);
    
    ageSet.add(ageRange);
    
    if("1".equals(gender)) { // 男性
        maleMap.put(ageRange, count);
    } else { // 女性
        femaleMap.put(ageRange, count);
    }
}

// 转换年龄段显示
String[] ageRangeNames = {"1", "2", "3", "4", "5", "6", "7", "8"};
String[] ageRangeLabels = {"18岁以下", "18-24岁", "25-29岁", "30-34岁", "35-39岁", "40-49岁", "50-59岁", "60岁以上"};

for(int i = 0; i < ageRangeNames.length; i++) {
    String ageRange = ageRangeNames[i];
    String label = ageRangeLabels[i];
    
    if(ageSet.contains(ageRange)) {
%>
        ageRanges.push('<%=label%>');
        maleData.push(<%=maleMap.getOrDefault(ageRange, 0)%>);
        femaleData.push(<%=femaleMap.getOrDefault(ageRange, 0)%>);
<%
    }
}
%>

// 基于准备好的dom，初始化echarts实例
var myChart = echarts.init(document.getElementById('main2'));

// 指定图表的配置项和数据
option = {
    backgroundColor: 'transparent',
    
    title: {
        text: '男女各年龄段交易量对比',
        left: 'center',
        top: 20,
        textStyle: {
            color: '#fff',
            fontSize: 18,
            fontWeight: 'bold'
        }
    },
    
    tooltip: {
        trigger: 'axis',
        axisPointer: {
            type: 'cross',
            crossStyle: {
                color: '#999'
            }
        },
        backgroundColor: 'rgba(0,0,0,0.8)',
        textStyle: {
            color: '#fff'
        }
    },
    
    legend: {
        data: ['男性', '女性'],
        top: 50,
        textStyle: {
            color: '#fff'
        }
    },
    
    grid: {
        left: '3%',
        right: '4%',
        bottom: '3%',
        top: '15%',
        containLabel: true
    },
    
    xAxis: {
        type: 'category',
        data: ageRanges,
        axisPointer: {
            type: 'shadow'
        },
        axisLine: {
            lineStyle: {
                color: '#fff'
            }
        },
        axisLabel: {
            textStyle: {
                color: '#fff',
                fontSize: 12
            },
            rotate: 45
        }
    },
    
    yAxis: {
        type: 'value',
        axisLine: {
            lineStyle: {
                color: '#fff'
            }
        },
        axisLabel: {
            textStyle: {
                color: '#fff'
            }
        },
        splitLine: {
            lineStyle: {
                color: 'rgba(255,255,255,0.2)'
            }
        }
    },
    
    series: [
        {
            name: '男性',
            type: 'bar',
            data: maleData,
            itemStyle: {
                color: new echarts.graphic.LinearGradient(0, 0, 0, 1, [
                    {offset: 0, color: '#4facfe'},
                    {offset: 1, color: '#00f2fe'}
                ])
            },
            animationDelay: function (idx) {
                return idx * 100;
            }
        },
        {
            name: '女性',
            type: 'bar',
            data: femaleData,
            itemStyle: {
                color: new echarts.graphic.LinearGradient(0, 0, 0, 1, [
                    {offset: 0, color: '#f093fb'},
                    {offset: 1, color: '#f5576c'}
                ])
            },
            animationDelay: function (idx) {
                return idx * 100 + 100;
            }
        }
    ],
    
    animationEasing: 'elasticOut',
    animationDelayUpdate: function (idx) {
        return idx * 5;
    }
};

// 使用刚指定的配置项和数据显示图表
myChart.setOption(option);

// 图表自适应
window.addEventListener('resize', function() {
    myChart.resize();
});
</script>
</body>
</html>