import React, { useMemo } from 'react';
import ReactApexChart from 'react-apexcharts';

export default function ApexVolumeChart({ data, symbol }) {
  const { volumeData, colors } = useMemo(() => {
    if (!data || data.length === 0) return { volumeData: [], colors: [] };

    const volumeData = data.map(item => ({
      x: new Date(item.ts).getTime(),
      y: item.ticks || 0
    }));

    // Color based on price movement (green if close > open, red otherwise)
    const colors = data.map(item => {
      const close = parseFloat(item.close);
      const open = parseFloat(item.open);
      return close >= open ? '#0ecb81' : '#f6465d';
    });

    return { volumeData, colors };
  }, [data]);

  const series = [{
    name: 'Volume',
    data: volumeData
  }];

  const options = {
    chart: {
      type: 'bar',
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
    plotOptions: {
      bar: {
        columnWidth: '80%',
        colors: {
          ranges: [{
            from: 0,
            to: Number.MAX_VALUE,
            color: '#0ecb81'
          }]
        }
      }
    },
    colors: colors,
    dataLabels: {
      enabled: false
    },
    xaxis: {
      type: 'datetime',
      labels: {
        show: false
      },
      axisBorder: {
        show: false
      },
      axisTicks: {
        show: false
      }
    },
    yaxis: {
      labels: {
        style: {
          colors: '#848e9c',
          fontSize: '11px'
        },
        formatter: (value) => {
          if (value >= 1000000) return `${(value / 1000000).toFixed(1)}M`;
          if (value >= 1000) return `${(value / 1000).toFixed(1)}K`;
          return value.toFixed(0);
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
      },
      xaxis: {
        lines: {
          show: false
        }
      }
    },
    tooltip: {
      theme: 'dark',
      x: {
        format: 'dd MMM yyyy HH:mm'
      },
      y: {
        formatter: function(value) {
          return value.toLocaleString() + ' ticks';
        }
      }
    }
  };

  if (!data || data.length === 0) {
    return (
      <div className="flex items-center justify-center h-[150px] text-gray-400 text-sm">
        No volume data
      </div>
    );
  }

  return (
    <div className="apex-chart-wrapper">
      <div className="flex items-center justify-between mb-2 px-2">
        <span className="text-xs font-semibold text-gray-400">VOLUME</span>
        <span className="text-xs text-gray-500">
          Total: {data.reduce((sum, item) => sum + (item.ticks || 0), 0).toLocaleString()} ticks
        </span>
      </div>
      <ReactApexChart
        options={options}
        series={series}
        type="bar"
        height={150}
      />
    </div>
  );
}
