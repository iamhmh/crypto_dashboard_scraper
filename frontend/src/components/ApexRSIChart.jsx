import React, { useMemo } from 'react';
import ReactApexChart from 'react-apexcharts';
import { Activity } from 'lucide-react';

export default function ApexRSIChart({ indicators }) {
  const rsiData = useMemo(() => {
    if (!indicators || !Array.isArray(indicators) || indicators.length === 0) return [];

    return indicators
      .filter(i => i.rsi14 !== null && i.rsi14 !== undefined && !isNaN(i.rsi14))
      .map(item => ({
        x: new Date(item.ts).getTime(),
        y: parseFloat(item.rsi14)
      }));
  }, [indicators]);

  const series = [{
    name: 'RSI (14)',
    data: rsiData
  }];

  const options = {
    chart: {
      type: 'line',
      height: 150,
      background: 'transparent',
      toolbar: {
        show: false
      },
      animations: {
        enabled: true,
        easing: 'easeinout',
        speed: 500
      }
    },
    theme: {
      mode: 'dark'
    },
    stroke: {
      width: 2,
      curve: 'smooth'
    },
    colors: ['#f0b90b'],
    dataLabels: {
      enabled: false
    },
    xaxis: {
      type: 'datetime',
      labels: {
        style: {
          colors: '#848e9c',
          fontSize: '10px'
        },
        datetimeFormatter: {
          hour: 'HH:mm'
        }
      },
      axisBorder: {
        color: '#2b3139'
      },
      axisTicks: {
        color: '#2b3139'
      }
    },
    yaxis: {
      min: 0,
      max: 100,
      tickAmount: 4,
      labels: {
        style: {
          colors: '#848e9c',
          fontSize: '11px'
        }
      }
    },
    grid: {
      borderColor: '#2b3139',
      strokeDashArray: 3,
      yaxis: {
        lines: {
          show: true
        }
      }
    },
    annotations: {
      yaxis: [
        {
          y: 70,
          borderColor: '#f6465d',
          strokeDashArray: 2,
          label: {
            borderColor: '#f6465d',
            style: {
              color: '#fff',
              background: '#f6465d',
              fontSize: '10px'
            },
            text: 'Overbought (70)'
          }
        },
        {
          y: 30,
          borderColor: '#0ecb81',
          strokeDashArray: 2,
          label: {
            borderColor: '#0ecb81',
            style: {
              color: '#fff',
              background: '#0ecb81',
              fontSize: '10px'
            },
            text: 'Oversold (30)'
          }
        },
        {
          y: 50,
          borderColor: '#848e9c',
          strokeDashArray: 5,
          opacity: 0.3
        }
      ]
    },
    tooltip: {
      theme: 'dark',
      x: {
        format: 'dd MMM yyyy HH:mm'
      },
      y: {
        formatter: function(value) {
          return value ? value.toFixed(2) : '';
        }
      }
    }
  };

  if (!indicators || indicators.length === 0 || rsiData.length === 0) {
    return (
      <div className="flex flex-col items-center justify-center h-[150px] text-gray-400 text-sm gap-2">
        <Activity className="w-8 h-8 opacity-30" />
        <div className="text-center">
          <p className="font-semibold">RSI indisponible</p>
          <p className="text-xs mt-1">Nécessite 14+ minutes de données historiques</p>
        </div>
      </div>
    );
  }

  const latestRSI = rsiData[rsiData.length - 1]?.y;
  const rsiStatus = latestRSI > 70 ? 'Overbought' : latestRSI < 30 ? 'Oversold' : 'Neutral';
  const rsiColor = latestRSI > 70 ? 'text-trade-red' : latestRSI < 30 ? 'text-trade-green' : 'text-gray-400';

  return (
    <div className="apex-chart-wrapper">
      <div className="flex items-center justify-between mb-2 px-2">
        <span className="text-xs font-semibold text-gray-400">RSI (14)</span>
        <div className="flex items-center gap-2">
          <span className={`text-sm font-bold ${rsiColor}`}>
            {latestRSI?.toFixed(2)}
          </span>
          <span className={`text-xs px-2 py-0.5 rounded ${
            latestRSI > 70 ? 'bg-trade-red/20 text-trade-red' :
            latestRSI < 30 ? 'bg-trade-green/20 text-trade-green' :
            'bg-gray-700 text-gray-400'
          }`}>
            {rsiStatus}
          </span>
        </div>
      </div>
      <ReactApexChart
        options={options}
        series={series}
        type="line"
        height={150}
      />
    </div>
  );
}
