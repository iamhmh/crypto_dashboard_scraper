import React, { useEffect, useRef } from 'react';
import { createChart } from 'lightweight-charts';
import { Activity } from 'lucide-react';

export default function RSIChart({ indicators }) {
  const chartContainerRef = useRef(null);
  const chartRef = useRef(null);
  const rsiSeriesRef = useRef(null);

  useEffect(() => {
    if (!chartContainerRef.current) return;

    // Create chart
    const chart = createChart(chartContainerRef.current, {
      layout: {
        background: { color: '#161a1e' },
        textColor: '#848e9c',
      },
      grid: {
        vertLines: { color: '#1e2329' },
        horzLines: { color: '#1e2329' },
      },
      height: 150,
      timeScale: {
        borderColor: '#2b3139',
        timeVisible: true,
        secondsVisible: false,
      },
      rightPriceScale: {
        borderColor: '#2b3139',
        scaleMargins: {
          top: 0.1,
          bottom: 0.1,
        },
      },
    });

    chartRef.current = chart;

    // Add RSI line series
    const rsiSeries = chart.addLineSeries({
      color: '#f0b90b',
      lineWidth: 2,
      priceLineVisible: false,
    });
    rsiSeriesRef.current = rsiSeries;

    // Add horizontal lines for overbought/oversold
    const overboughtLine = chart.addLineSeries({
      color: '#f6465d',
      lineWidth: 1,
      lineStyle: 2, // Dashed
      priceLineVisible: false,
    });

    const oversoldLine = chart.addLineSeries({
      color: '#0ecb81',
      lineWidth: 1,
      lineStyle: 2, // Dashed
      priceLineVisible: false,
    });

    // Add middle line at 50
    const middleLine = chart.addLineSeries({
      color: '#848e9c',
      lineWidth: 1,
      lineStyle: 3, // Dotted
      priceLineVisible: false,
    });

    // Auto-resize
    const handleResize = () => {
      if (chartContainerRef.current) {
        chart.applyOptions({
          width: chartContainerRef.current.clientWidth,
        });
      }
    };

    window.addEventListener('resize', handleResize);

    return () => {
      window.removeEventListener('resize', handleResize);
      chart.remove();
    };
  }, []);

  // Update RSI data
  useEffect(() => {
    if (!rsiSeriesRef.current || !indicators || indicators.length === 0) {
      return;
    }

    try {
      const rsiData = indicators
        .filter(i => i.rsi14 !== null && i.rsi14 !== undefined)
        .map(i => ({
          time: Math.floor(new Date(i.ts).getTime() / 1000),
          value: parseFloat(i.rsi14),
        }));

      if (rsiData.length > 0) {
        rsiSeriesRef.current.setData(rsiData);
        chartRef.current.timeScale().fitContent();
      }
    } catch (error) {
      console.error('Error updating RSI chart:', error);
    }
  }, [indicators]);

  const getLatestRSI = () => {
    if (!indicators || indicators.length === 0) return null;
    const latest = indicators[indicators.length - 1];
    return latest?.rsi14 ? parseFloat(latest.rsi14) : null;
  };

  const latestRSI = getLatestRSI();
  const getRSIStatus = (rsi) => {
    if (rsi >= 70) return { text: 'Overbought', color: 'text-trade-red' };
    if (rsi <= 30) return { text: 'Oversold', color: 'text-trade-green' };
    return { text: 'Neutral', color: 'text-gray-400' };
  };

  const status = latestRSI ? getRSIStatus(latestRSI) : null;

  return (
    <div>
      <div className="flex items-center justify-between mb-3">
        <h4 className="text-sm font-bold flex items-center gap-2">
          <Activity className="w-4 h-4 text-trade-green" />
          RSI (14)
        </h4>
        {latestRSI && status && (
          <div className="flex items-center gap-3">
            <span className="text-lg font-bold text-white">
              {latestRSI.toFixed(2)}
            </span>
            <span className={`text-xs font-semibold px-2 py-1 rounded ${status.color} bg-opacity-10`}>
              {status.text}
            </span>
          </div>
        )}
      </div>

      <div ref={chartContainerRef} className="relative" />

      <div className="flex items-center justify-between mt-2 text-xs text-gray-500">
        <div className="flex items-center gap-1">
          <div className="w-3 h-0.5 bg-trade-red"></div>
          <span>Overbought (70)</span>
        </div>
        <div className="flex items-center gap-1">
          <div className="w-3 h-0.5 bg-gray-500"></div>
          <span>Neutral (50)</span>
        </div>
        <div className="flex items-center gap-1">
          <div className="w-3 h-0.5 bg-trade-green"></div>
          <span>Oversold (30)</span>
        </div>
      </div>
    </div>
  );
}
