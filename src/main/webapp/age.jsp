<%@ page language="java" import="dbtaobao.connDb,java.util.*" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
ArrayList<String[]> list = connDb.index_2();
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>淘宝双十一大数据可视化分析 - 年龄段分析</title>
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
            <a href="age.jsp" class="active">年龄段分析</a>
            <a href="category.jsp">商品类别分析</a>
            <a href="province.jsp">地域分析</a>
        </div>
        
        <div class="chart-container">
            <div id="main"></div>
        </div>
    </div>

<script>
// 基于准备好的dom，初始化echarts实例
var myChart = echarts.init(document.getElementById('main'));

// 处理数据
var data = [];
var categories = [];
var maleData = [];
var femaleData = [];

<%
// 创建数据结构来存储不同年龄段的男女数据
Map<String, Integer> maleMap = new HashMap<>();
Map<String, Integer> femaleMap = new HashMap<>();
Set<String> ageRanges = new HashSet<>();

for(int i = 0; i < list.size(); i++) {
    String gender = list.get(i)[0];
    String ageRange = list.get(i)[1];
    String count = list.get(i)[2];
    
    ageRanges.add(ageRange);
    
    if("0".equals(gender)) { // 女性
        femaleMap.put(ageRange, Integer.parseInt(count));
    } else { // 男性
        maleMap.put(ageRange, Integer.parseInt(count));
    }
}

// 输出年龄段
String[] ageArray = ageRanges.toArray(new String[0]);
Arrays.sort(ageArray);

out.println("var ageRanges = [");
for(int i = 0; i < ageArray.length; i++) {
    if(i > 0) out.print(",");
    String displayAge = "";
    switch(ageArray[i]) {
        case "1": displayAge = "18岁以下"; break;
        case "2": displayAge = "18-24岁"; break;
        case "3": displayAge = "25-29岁"; break;
        case "4": displayAge = "30-34岁"; break;
        case "5": displayAge = "35-39岁"; break;
        case "6": displayAge = "40-49岁"; break;
        case "7": displayAge = "50岁以上"; break;
        default: displayAge = "未知"; break;
    }
    out.print("'" + displayAge + "'");
}
out.println("];");

out.println("var maleData = [");
for(int i = 0; i < ageArray.length; i++) {
    if(i > 0) out.print(",");
    Integer count = maleMap.get(ageArray[i]);
    out.print(count != null ? count : 0);
}
out.println("];");

out.println("var femaleData = [");
for(int i = 0; i < ageArray.length; i++) {
    if(i > 0) out.print(",");
    Integer count = femaleMap.get(ageArray[i]);
    out.print(count != null ? count : 0);
}
out.println("];");
%>

// 指定图表的配置项和数据
option = {
    backgroundColor: '#2c343c',
    title: {
        text: '男女买家各年龄段交易对比',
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
        data: ['男性', '女性'],
        top: 60,
        textStyle: {
            color: '#ccc'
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
        axisTick: {
            alignWithLabel: true
        },
        axisLabel: {
            textStyle: {
                color: '#ccc'
            },
            rotate: 45
        },
        axisLine: {
            lineStyle: {
                color: '#ccc'
            }
        }
    },
    yAxis: {
        type: 'value',
        axisLabel: {
            textStyle: {
                color: '#ccc'
            }
        },
        axisLine: {
            lineStyle: {
                color: '#ccc'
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
            name: '男性',
            type: 'bar',
            data: maleData,
            itemStyle: {
                normal: {
                    color: '#4ECDC4',
                    shadowBlur: 10,
                    shadowColor: 'rgba(0, 0, 0, 0.3)'
                }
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
                normal: {
                    color: '#FF6B9D',
                    shadowBlur: 10,
                    shadowColor: 'rgba(0, 0, 0, 0.3)'
                }
            },
            animationDelay: function (idx) {
                return idx * 100 + 50;
            }
        }
    ],
    animationEasing: 'elasticOut',
    animationDelayUpdate: function (idx) {
        return idx * 5;
    }
};

// 使用刚指定的配置项和数据显示图表。
myChart.setOption(option);

// 窗口大小改变时重新绘制图表
window.addEventListener('resize', function() {
    myChart.resize();
});
</script>
</body>
</html>