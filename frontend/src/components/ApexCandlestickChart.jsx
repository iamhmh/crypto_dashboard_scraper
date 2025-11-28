import React, { useMemo } from 'react';
import ReactApexChart from 'react-apexcharts';

export default function ApexCandlestickChart({ data, symbol, indicators }) {
  const chartData = useMemo(() => {
    if (!data || data.length === 0) return [];

    return data.map(item => ({
      x: new Date(item.ts).getTime(),
      y: [
        parseFloat(item.open),
        parseFloat(item.high),
        parseFloat(item.low),
        parseFloat(item.close)
      ]
    }));
  }, [data]);

  const volumeData = useMemo(() => {
    if (!data || data.length === 0) return [];

    return data.map(item => ({
      x: new Date(item.ts).getTime(),
      y: item.ticks || 0
    }));
  }, [data]);

  // Extract indicator series if provided
  const indicatorSeries = useMemo(() => {
    if (!indicators || !Array.isArray(indicators) || indicators.length === 0) return [];

    const series = [];

    // SMA20
    if (indicators.some(i => i.sma20 !== null && i.sma20 !== undefined)) {
      series.push({
        name: 'SMA 20',
        type: 'line',
        data: indicators.map(i => ({
          x: new Date(i.ts).getTime(),
          y: i.sma20 ? parseFloat(i.sma20) : null
        }))
      });
    }

    // SMA50
    if (indicators.some(i => i.sma50 !== null && i.sma50 !== undefined)) {
      series.push({
        name: 'SMA 50',
        type: 'line',
        data: indicators.map(i => ({
          x: new Date(i.ts).getTime(),
          y: i.sma50 ? parseFloat(i.sma50) : null
        }))
      });
    }

    // EMA12
    if (indicators.some(i => i.ema12 !== null && i.ema12 !== undefined)) {
      series.push({
        name: 'EMA 12',
        type: 'line',
        data: indicators.map(i => ({
          x: new Date(i.ts).getTime(),
          y: i.ema12 ? parseFloat(i.ema12) : null
        }))
      });
    }

    // EMA26
    if (indicators.some(i => i.ema26 !== null && i.ema26 !== undefined)) {
      series.push({
        name: 'EMA 26',
        type: 'line',
        data: indicators.map(i => ({
          x: new Date(i.ts).getTime(),
          y: i.ema26 ? parseFloat(i.ema26) : null
        }))
      });
    }

    return series;
  }, [indicators]);

  const series = useMemo(() => [
    {
      name: symbol,
      type: 'candlestick',
      data: chartData
    },
    ...indicatorSeries
  ], [symbol, chartData, indicatorSeries]);

  const options = {
    chart: {
      type: 'candlestick',
      height: 400,
      background: 'transparent',
      toolbar: {
        show: true,
        tools: {
          download: true,
          selection: true,
          zoom: true,
          zoomin: true,
          zoomout: true,
          pan: true,
          reset: true
        }
      },
      animations: {
        enabled: false,
        dynamicAnimation: {
          enabled: false
        }
      }
    },
    theme: {
      mode: 'dark'
    },
    plotOptions: {
      candlestick: {
        colors: {
          upward: '#0ecb81',
          downward: '#f6465d'
        },
        wick: {
          useFillColor: true
        }
      }
    },
    xaxis: {
      type: 'datetime',
      labels: {
        style: {
          colors: '#848e9c'
        },
        datetimeFormatter: {
          year: 'yyyy',
          month: 'MMM \'yy',
          day: 'dd MMM',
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
      tooltip: {
        enabled: true
      },
      labels: {
        style: {
          colors: '#848e9c'
        },
        formatter: (value) => {
          return value ? `$${value.toFixed(2)}` : '';
        }
      }
    },
    grid: {
      borderColor: '#2b3139',
      strokeDashArray: 3
    },
    tooltip: {
      theme: 'dark',
      x: {
        format: 'dd MMM yyyy HH:mm'
      },
      y: {
        formatter: function(value) {
          return value ? `$${value.toFixed(2)}` : '';
        }
      }
    },
    legend: {
      show: indicatorSeries.length > 0,
      position: 'top',
      horizontalAlign: 'left',
      labels: {
        colors: '#848e9c'
      },
      markers: {
        width: 12,
        height: 12,
        strokeWidth: 0,
        radius: 12
      }
    },
    stroke: {
      width: [1, 2, 2, 2, 2],
      curve: 'smooth'
    },
    colors: ['#f0b90b', '#fcd535', '#0ecb81', '#f6465d']
  };

  if (!data || data.length === 0) {
    return (
      <div className="flex items-center justify-center h-[400px] text-gray-400">
        No data available for {symbol}
      </div>
    );
  }

  return (
    <div className="apex-chart-wrapper">
      <ReactApexChart
        options={options}
        series={series}
        type="candlestick"
        height={400}
      />
    </div>
  );
}
