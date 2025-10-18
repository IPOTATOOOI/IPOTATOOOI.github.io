/*
 * 中国地图数据 (简化版本)
 * 实际项目中请从ECharts官网下载完整的中国地图数据文件
 */
// 实际项目中请从 https://echarts.apache.org/examples/data/asset/geo/china.json 下载
console.log("请从ECharts官网下载完整的china.js地图数据文件");

// 简化的中国地图数据占位符
if (typeof echarts !== 'undefined') {
    echarts.registerMap = echarts.registerMap || function(name, data) {
        console.log("注册地图:", name);
    };
}