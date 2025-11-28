import React, { useEffect, useRef, useState } from 'react';
import { createChart } from 'lightweight-charts';
import { Maximize2, TrendingUp, BarChart3 } from 'lucide-react';

export default function ProfessionalChart({ data, symbol, indicators }) {
  const chartContainerRef = useRef(null);
  const chartRef = useRef(null);
  const candlestickSeriesRef = useRef(null);
  const volumeSeriesRef = useRef(null);
  const indicatorSeriesRef = useRef({});
  const [activeIndicators, setActiveIndicators] = useState({
    sma20: true,
    sma50: true,
    ema12: false,
    ema26: false,
  });

  useEffect(() => {
    if (!chartContainerRef.current) return;

    // Create chart with proper configuration for candlesticks
    const chart = createChart(chartContainerRef.current, {
      layout: {
        background: { color: '#0b0e11' },
        textColor: '#848e9c',
        fontSize: 12,
      },
      grid: {
        vertLines: {
          color: '#1e2329',
        },
        horzLines: {
          color: '#1e2329',
        },
      },
      crosshair: {
        mode: 1,
      },
      rightPriceScale: {
        borderColor: '#2b3139',
        scaleMargins: {
          top: 0.1,
          bottom: 0.25,
        },
      },
      timeScale: {
        borderColor: '#2b3139',
        timeVisible: true,
        secondsVisible: false,
      },
      handleScroll: {
        mouseWheel: true,
        pressedMouseMove: true,
      },
      handleScale: {
        axisPressedMouseMove: true,
        mouseWheel: true,
        pinch: true,
      },
    });

    chartRef.current = chart;

    // IMPORTANT: Add candlestick series FIRST with default price scale
    const candlestickSeries = chart.addCandlestickSeries({
      upColor: '#0ecb81',
      downColor: '#f6465d',
      borderUpColor: '#0ecb81',
      borderDownColor: '#f6465d',
      wickUpColor: '#0ecb81',
      wickDownColor: '#f6465d',
    });
    candlestickSeriesRef.current = candlestickSeries;

    // Add volume series AFTER with separate scale
    const volumeSeries = chart.addHistogramSeries({
      priceFormat: {
        type: 'volume',
      },
      priceScaleId: '',
      scaleMargins: {
        top: 0.8,
        bottom: 0,
      },
    });
    volumeSeriesRef.current = volumeSeries;

    // Auto-resize
    const handleResize = () => {
      if (chartContainerRef.current) {
        chart.applyOptions({
          width: chartContainerRef.current.clientWidth,
          height: chartContainerRef.current.clientHeight,
        });
      }
    };

    window.addEventListener('resize', handleResize);

    return () => {
      window.removeEventListener('resize', handleResize);
      chart.remove();
    };
  }, []);

  // Update data
  useEffect(() => {
    if (!candlestickSeriesRef.current || !volumeSeriesRef.current || !data || data.length === 0) {
      return;
    }

    try {
      // Save current time range to preserve zoom
      const timeScale = chartRef.current.timeScale();
      const currentRange = timeScale.getVisibleLogicalRange();

      // Transform data for candlestick
      const candlestickData = data.map(item => ({
        time: Math.floor(new Date(item.ts).getTime() / 1000),
        open: parseFloat(item.open),
        high: parseFloat(item.high),
        low: parseFloat(item.low),
        close: parseFloat(item.close),
      }));

      // Transform data for volume with proper colors
      const volumeData = data.map(item => {
        const open = parseFloat(item.open);
        const close = parseFloat(item.close);
        const volume = parseFloat(item.volume || item.ticks || 0);
        const isUp = close >= open;
        return {
          time: Math.floor(new Date(item.ts).getTime() / 1000),
          value: volume,
          color: isUp ? 'rgba(14, 203, 129, 0.3)' : 'rgba(246, 70, 93, 0.3)',
        };
      });

      // Set data - candlesticks first, then volume
      candlestickSeriesRef.current.setData(candlestickData);
      volumeSeriesRef.current.setData(volumeData);

      // Fit content on first load, preserve zoom otherwise
      if (currentRange) {
        timeScale.setVisibleLogicalRange(currentRange);
      } else {
        timeScale.fitContent();
      }
    } catch (error) {
      console.error('Error updating chart data:', error);
    }
  }, [data]);

  // Update indicators
  useEffect(() => {
    if (!chartRef.current || !indicators) {
      return;
    }

    // Ensure indicators is an array
    const indicatorsArray = Array.isArray(indicators)
      ? indicators
      : (indicators.items || []);

    if (indicatorsArray.length === 0) {
      return;
    }

    // Remove old indicator series
    Object.values(indicatorSeriesRef.current).forEach(series => {
      if (series) {
        try {
          chartRef.current.removeSeries(series);
        } catch (e) {
          // Series might already be removed
        }
      }
    });
    indicatorSeriesRef.current = {};

    try {
      // Add SMA 20
      if (activeIndicators.sma20) {
        const sma20Series = chartRef.current.addLineSeries({
          color: '#f0b90b',
          lineWidth: 2,
          title: 'MA(7)',
          priceLineVisible: false,
          lastValueVisible: false,
        });
        const sma20Data = indicatorsArray
          .filter(i => i.sma20 !== null && i.sma20 !== undefined)
          .map(i => ({
            time: Math.floor(new Date(i.ts).getTime() / 1000),
            value: parseFloat(i.sma20),
          }));
        sma20Series.setData(sma20Data);
        indicatorSeriesRef.current.sma20 = sma20Series;
      }

      // Add SMA 50
      if (activeIndicators.sma50) {
        const sma50Series = chartRef.current.addLineSeries({
          color: '#e740c4',
          lineWidth: 2,
          title: 'MA(25)',
          priceLineVisible: false,
          lastValueVisible: false,
        });
        const sma50Data = indicatorsArray
          .filter(i => i.sma50 !== null && i.sma50 !== undefined)
          .map(i => ({
            time: Math.floor(new Date(i.ts).getTime() / 1000),
            value: parseFloat(i.sma50),
          }));
        sma50Series.setData(sma50Data);
        indicatorSeriesRef.current.sma50 = sma50Series;
      }

      // Add EMA 12
      if (activeIndicators.ema12) {
        const ema12Series = chartRef.current.addLineSeries({
          color: '#2962ff',
          lineWidth: 2,
          title: 'EMA 12',
          priceLineVisible: false,
          lastValueVisible: false,
        });
        const ema12Data = indicatorsArray
          .filter(i => i.ema12 !== null && i.ema12 !== undefined)
          .map(i => ({
            time: Math.floor(new Date(i.ts).getTime() / 1000),
            value: parseFloat(i.ema12),
          }));
        ema12Series.setData(ema12Data);
        indicatorSeriesRef.current.ema12 = ema12Series;
      }

      // Add EMA 26
      if (activeIndicators.ema26) {
        const ema26Series = chartRef.current.addLineSeries({
          color: '#ff6d00',
          lineWidth: 2,
          title: 'EMA 26',
          priceLineVisible: false,
          lastValueVisible: false,
        });
        const ema26Data = indicatorsArray
          .filter(i => i.ema26 !== null && i.ema26 !== undefined)
          .map(i => ({
            time: Math.floor(new Date(i.ts).getTime() / 1000),
            value: parseFloat(i.ema26),
          }));
        ema26Series.setData(ema26Data);
        indicatorSeriesRef.current.ema26 = ema26Series;
      }
    } catch (error) {
      console.error('Error updating indicators:', error);
    }
  }, [indicators, activeIndicators]);

  const toggleIndicator = (indicator) => {
    setActiveIndicators(prev => ({
      ...prev,
      [indicator]: !prev[indicator],
    }));
  };

  const handleFullscreen = () => {
    if (chartContainerRef.current) {
      if (chartContainerRef.current.requestFullscreen) {
        chartContainerRef.current.requestFullscreen();
      }
    }
  };

  if (!data || data.length === 0) {
    return (
      <div className="bg-[#0b0e11] rounded-lg border border-[#2b3139] p-4">
        <div className="flex items-center justify-center h-[500px] text-gray-400">
          <div className="text-center">
            <BarChart3 className="w-12 h-12 mx-auto mb-3 text-gray-600" />
            <p>No chart data available for {symbol}</p>
          </div>
        </div>
      </div>
    );
  }

  return (
    <div className="bg-[#0b0e11] rounded-lg border border-[#2b3139]">
      {/* Chart Header */}
      <div className="p-3 border-b border-[#2b3139]">
        <div className="flex items-center justify-between">
          <div className="flex items-center gap-4">
            <h3 className="text-base font-bold flex items-center gap-2 text-[#eaecef]">
              {symbol}/USDT
            </h3>
            <div className="flex items-center gap-2">
              {Object.entries(activeIndicators).map(([key, isActive]) => (
                <button
                  key={key}
                  onClick={() => toggleIndicator(key)}
                  className={`px-2 py-1 text-xs rounded font-medium transition-all ${
                    isActive
                      ? 'bg-[#0ecb81] text-white'
                      : 'bg-[#2b3139] text-gray-400 hover:text-white hover:bg-[#363c4e]'
                  }`}
                >
                  {key.toUpperCase()}
                </button>
              ))}
            </div>
          </div>
          <button
            onClick={handleFullscreen}
            className="p-2 hover:bg-[#2b3139] rounded-lg transition-colors"
            title="Fullscreen"
          >
            <Maximize2 className="w-5 h-5 text-gray-400" />
          </button>
        </div>
      </div>

      {/* Chart */}
      <div
        ref={chartContainerRef}
        className="relative"
        style={{ height: '500px' }}
      />
    </div>
  );
}
