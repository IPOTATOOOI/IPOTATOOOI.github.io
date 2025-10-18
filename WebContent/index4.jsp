<%@ page language="java" import="dbtaobao.connDb,java.util.*" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
ArrayList<String[]> list = connDb.index_4();
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>淘宝双11大数据分析 - 地域分布分析</title>
<script src="js/echarts.min.js"></script>
<script src="js/china.js"></script>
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
        height: 700px;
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
        <a href="index3.jsp">热门商品类别</a>
        <a href="index4.jsp" class="active">地域分布分析</a>
    </div>
    
    <div id="main"></div>
    
    <script>
    // 基于准备好的dom，初始化echarts实例
    var myChart = echarts.init(document.getElementById('main'));
    
    // 准备数据
    var mapData = [];
    var maxValue = 0;
    
    <% 
    // 省份名称映射
    Map<String, String> provinceMap = new HashMap<>();
    provinceMap.put("110000", "北京");
    provinceMap.put("120000", "天津");
    provinceMap.put("130000", "河北");
    provinceMap.put("140000", "山西");
    provinceMap.put("150000", "内蒙古");
    provinceMap.put("210000", "辽宁");
    provinceMap.put("220000", "吉林");
    provinceMap.put("230000", "黑龙江");
    provinceMap.put("310000", "上海");
    provinceMap.put("320000", "江苏");
    provinceMap.put("330000", "浙江");
    provinceMap.put("340000", "安徽");
    provinceMap.put("350000", "福建");
    provinceMap.put("360000", "江西");
    provinceMap.put("370000", "山东");
    provinceMap.put("410000", "河南");
    provinceMap.put("420000", "湖北");
    provinceMap.put("430000", "湖南");
    provinceMap.put("440000", "广东");
    provinceMap.put("450000", "广西");
    provinceMap.put("460000", "海南");
    provinceMap.put("500000", "重庆");
    provinceMap.put("510000", "四川");
    provinceMap.put("520000", "贵州");
    provinceMap.put("530000", "云南");
    provinceMap.put("540000", "西藏");
    provinceMap.put("610000", "陕西");
    provinceMap.put("620000", "甘肃");
    provinceMap.put("630000", "青海");
    provinceMap.put("640000", "宁夏");
    provinceMap.put("650000", "新疆");
    provinceMap.put("710000", "台湾");
    provinceMap.put("810000", "香港");
    provinceMap.put("820000", "澳门");
    
    for(String[] row : list) {
        String provinceCode = row[0];
        String count = row[1];
        String provinceName = provinceMap.get(provinceCode);
        if(provinceName != null) {
    %>
        mapData.push({
            name: '<%=provinceName%>',
            value: <%=count%>
        });
        if(<%=count%> > maxValue) {
            maxValue = <%=count%>;
        }
    <% 
        }
    }
    %>
    
    // 指定图表的配置项和数据
    option = {
        backgroundColor: '#2c343c',
        
        title: {
            text: '各省份总成交量分布图',
            subtext: '淘宝双11地域数据分析',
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
            max: maxValue,
            text: ['高', '低'],
            realtime: false,
            calculable: true,
            inRange: {
                color: ['#313695', '#4575b4', '#74add1', '#abd9e9', '#e0f3f8', '#fee090', '#fdae61', '#f46d43', '#d73027', '#a50026']
            },
            textStyle: {
                color: '#fff'
            },
            left: 'left',
            bottom: '10%'
        },
        
        geo: {
            map: 'china',
            roam: true,
            zoom: 1.2,
            label: {
                emphasis: {
                    show: true,
                    color: '#fff',
                    fontSize: 12
                }
            },
            itemStyle: {
                normal: {
                    areaColor: '#323c48',
                    borderColor: '#111'
                },
                emphasis: {
                    areaColor: '#2a333d'
                }
            }
        },
        
        series: [
            {
                name: '成交量',
                type: 'map',
                mapType: 'china',
                roam: true,
                zoom: 1.2,
                label: {
                    normal: {
                        show: false
                    },
                    emphasis: {
                        show: true,
                        color: '#fff',
                        fontSize: 12
                    }
                },
                itemStyle: {
                    emphasis: {
                        areaColor: '#ffa500',
                        borderColor: '#fff',
                        borderWidth: 1
                    }
                },
                data: mapData
            },
            {
                name: 'TOP5',
                type: 'effectScatter',
                coordinateSystem: 'geo',
                data: convertData(mapData.sort(function (a, b) {
                    return b.value - a.value;
                }).slice(0, 5)),
                symbolSize: function (val) {
                    return val[2] / (maxValue/20) + 10;
                },
                showEffectOn: 'render',
                rippleEffect: {
                    brushType: 'stroke'
                },
                hoverAnimation: true,
                label: {
                    normal: {
                        formatter: '{b}',
                        position: 'right',
                        show: true,
                        color: '#fff',
                        fontSize: 12
                    }
                },
                itemStyle: {
                    normal: {
                        color: '#ffa500',
                        shadowBlur: 10,
                        shadowColor: '#ffa500'
                    }
                },
                zlevel: 1
            }
        ]
    };
    
    // 城市坐标数据（简化版，实际项目中应该有完整的城市坐标）
    var geoCoordMap = {
        '北京': [116.405285, 39.904989],
        '天津': [117.190182, 39.125596],
        '上海': [121.472644, 31.231706],
        '重庆': [106.504962, 29.533155],
        '河北': [114.502461, 38.045474],
        '山西': [112.549248, 37.857014],
        '辽宁': [123.429096, 41.796767],
        '吉林': [125.3245, 43.886841],
        '黑龙江': [126.642464, 45.756967],
        '江苏': [118.767413, 32.041544],
        '浙江': [120.153576, 30.287459],
        '安徽': [117.283042, 31.86119],
        '福建': [119.306239, 26.075302],
        '江西': [115.892151, 28.676493],
        '山东': [117.000923, 36.675807],
        '河南': [113.665412, 34.757975],
        '湖北': [114.298572, 30.584355],
        '湖南': [112.982279, 28.19409],
        '广东': [113.280637, 23.125178],
        '海南': [110.33119, 20.031971],
        '四川': [104.065735, 30.659462],
        '贵州': [106.713478, 26.578343],
        '云南': [102.712251, 25.040609],
        '陕西': [108.948024, 34.263161],
        '甘肃': [103.823557, 36.058039],
        '青海': [101.778916, 36.623178],
        '台湾': [121.509062, 25.044332],
        '内蒙古': [111.670801, 40.818311],
        '广西': [108.320004, 22.82402],
        '西藏': [91.132212, 29.660361],
        '宁夏': [106.278179, 38.46637],
        '新疆': [87.617733, 43.792818],
        '香港': [114.173355, 22.320048],
        '澳门': [113.549134, 22.198951]
    };
    
    function convertData(data) {
        var res = [];
        for (var i = 0; i < data.length; i++) {
            var geoCoord = geoCoordMap[data[i].name];
            if (geoCoord) {
                res.push({
                    name: data[i].name,
                    value: geoCoord.concat(data[i].value)
                });
            }
        }
        return res;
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