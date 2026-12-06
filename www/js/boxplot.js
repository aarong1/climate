//(() => {
  document.addEventListener('DOMContentLoaded', function () {
    
    
const Icons = {

  Scotland  : './icons/scot.png',
  Wales : './icons/wales.png',
  London  :  './icons/england.png',
  NI :'./icons/NI.png',
};

    const chartNode = document.getElementById('temperature-boxplot-chart');
    
    const regions = ['London', 'NI', 'Wales', 'Scotland'];
    const rows = [
      { name: 'NI', min: -6.9, p1: -0.5, p9: 2.9, p60: 10.0, p93: 14.3, p99: 16.3, max: 18.9 },
      { name: 'London', min: -3.7, p1: -0.5, p9: 3.8, p60: 13.3, p93: 19.2, p99: 22.5, max: 26.8 },
      { name: 'Wales', min: -5.0, p1: -0.7, p9: 3.2, p60: 10.9, p93: 15.6, p99: 18.2, max: 21.3 },
      { name: 'Scotland', min: -6.0, p1: -1.5, p9: 2.0, p60: 9.2, p93: 13.5, p99: 15.7, max: 18.8 }
    ];
    
    const chart = echarts.init(chartNode, null, { renderer: 'canvas' });
    
  
   // function render() {
  
      
      chart.setOption({
        animationDuration: 550,
        
        grid: { left: 118, right: 24, top: 18, bottom: 54, containLabel: false },
        tooltip: {
          trigger: 'item',
          confine: true,
          
          formatter(params) {
            const row = rows[params.dataIndex];
            if (!row) return '';
            return [
              '<strong>' + row.name + '</strong>',
              'Minimum: ' + row.min.toFixed(1) + ' °C',
              '1st percentile: ' + row.p1.toFixed(1) + ' °C',
              '9th percentile: ' + row.p9.toFixed(1) + ' °C',
              '60th percentile: ' + row.p60.toFixed(1) + ' °C',
              '93rd percentile: ' + row.p93.toFixed(1) + ' °C',
              '99th percentile: ' + row.p99.toFixed(1) + ' °C',
              'Maximum: ' + row.max.toFixed(1) + ' °C'
            ].join('<br>');
          }
        },
            axisLabel: {
           align: 'right',
            textStyle: {
        align: 'right'
      },
      formatter: function (value) {
        return '{' + value + '| }{value|'  + '}';
      },
      margin: 20,
      rich: {
        value: {
          lineHeight: 5,
          align: 'right',
          color: '#888888',
                                                                 fontWeight: 'light'
                                                                 },

Wales: {
  height: 50,
  align: 'right',
  backgroundColor: {
    image: Icons.Wales
  },
  borderRadius: 10,
  borderWidth: 0,
  borderColor: '#ff8811'
},
Scotland: {
  height: 50,
  align: 'right',
  backgroundColor: {
    image: Icons.Scotland
  },
  borderRadius: 10,
  borderWidth: 0,
  borderColor: '#ff8811'
},
London: {
  height: 50,
  align: 'right',
  backgroundColor: {
    image: Icons.London
  },
  borderRadius: 10,
  borderWidth: 0,
  borderColor: '#ff8811'
},
NI: {
  height: 50,
  align: 'right',
  backgroundColor: {
    image: Icons.NI
  },
  borderRadius: 10,
  borderWidth: 0,
  borderColor: '#ff8811'
}
}
},
        xAxis: {
          show: false
          //type: 'value',
          //min: -10,
          //max: 30,
          //interval: 5,
          //name: 'Temperature (°C)',
          //nameLocation: 'middle',
          //nameGap: 34,
   
        },
        yAxis: {
          type: 'category',
          data: regions,
          inverse: true,
          axisLine: { show: false },
          axisTick: { show: false }
        },
        series: [
          {
            name: 'Percentile range',
            type: 'boxplot',
            data: rows.map(row => [row.p1, row.p9, row.p60, row.p93, row.p99]),
            boxWidth: [22, 42],
            itemStyle: {
              borderColor:'black',
              borderWidth: 2,
              opacity: 0.82
            },
            emphasis: { itemStyle: { opacity: 1 } },
            z: 2
          },
          {
            name: 'Minimum',
            type: 'scatter',
            data: rows.map((row, index) => [row.min, index]),
            symbol: 'circle',
            symbolSize: 9,
            color:'black',

            z: 3
          },
          {
            name: 'Maximum',
            type: 'scatter',
            data: rows.map((row, index) => [row.max, index]),
            symbol: 'circle',
            symbolSize: 9,
            color:'darkgrey',

            z: 3
          }
        ]
      }, true);
      
  })
  //}
  
//  render();
//  const observer = new MutationObserver(render);
//  observer.observe(document.documentElement, { attributes: true, attributeFilter: ['class', 'data-theme'] });
//  window.addEventListener('resize', () => chart.resize());
//})();