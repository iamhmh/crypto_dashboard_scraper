import React, { useState, useEffect } from 'react';
import { TrendingUp, BarChart3, Percent, Activity } from 'lucide-react';

const API_URL = import.meta.env.VITE_API_URL || 'http://localhost:8000';

export default function MarketStats({ symbol, window = '1 minute' }) {
  const [stats, setStats] = useState(null);
  const [indicators, setIndicators] = useState(null);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    const fetchStats = async () => {
      try {
        const encodedWindow = encodeURIComponent(window);

        // Fetch OHLCV data
        const ohlcvResponse = await fetch(
          `${API_URL}/ohlcv?symbol=${symbol}&window=${encodedWindow}&limit=60`
        );
        const ohlcvResult = await ohlcvResponse.json();
        const ohlcvData = ohlcvResult.items || [];

        // Fetch indicators
        const indicatorsResponse = await fetch(
          `${API_URL}/indicators?symbol=${symbol}&window=${encodedWindow}&limit=10`
        );
        const indicatorsData = await indicatorsResponse.json();

        if (ohlcvData && ohlcvData.length > 0) {
          const data = ohlcvData;
          const latest = data[data.length - 1];
          const previous = data[data.length - 2];

          // Calculate stats
          const priceChange = previous
            ? ((latest.close - previous.close) / previous.close) * 100
            : 0;

          const high = Math.max(...data.map(d => d.high));
          const low = Math.min(...data.map(d => d.low));
          const priceRange = ((high - low) / low) * 100;

          const totalVolume = data.reduce((sum, d) => sum + (d.ticks || 0), 0);
          const avgVolume = totalVolume / data.length;

          // Calculate volatility (simple standard deviation of returns)
          const returns = data.slice(1).map((d, i) =>
            (d.close - data[i].close) / data[i].close
          );
          const avgReturn = returns.reduce((a, b) => a + b, 0) / returns.length;
          const variance = returns.reduce((sum, r) => sum + Math.pow(r - avgReturn, 2), 0) / returns.length;
          const volatility = Math.sqrt(variance) * 100;

          setStats({
            priceChange,
            high,
            low,
            priceRange,
            totalVolume,
            avgVolume,
            volatility
          });
        }

        if (indicatorsData && indicatorsData.items && indicatorsData.items.length > 0) {
          setIndicators(indicatorsData.items[indicatorsData.items.length - 1]);
        }

        setLoading(false);
      } catch (error) {
        console.error('Error fetching stats:', error);
        setLoading(false);
      }
    };

    fetchStats();
    const interval = setInterval(fetchStats, 10000); // Update every 10 seconds

    return () => clearInterval(interval);
  }, [symbol, window]);

  if (loading) {
    return (
      <div className="grid grid-cols-2 gap-4">
        {[1, 2, 3, 4].map(i => (
          <div key={i} className="animate-pulse bg-dark-hover rounded-lg p-4">
            <div className="h-4 bg-dark-border rounded mb-2"></div>
            <div className="h-6 bg-dark-border rounded"></div>
          </div>
        ))}
      </div>
    );
  }

  if (!stats) {
    return null;
  }

  const statCards = [
    {
      icon: TrendingUp,
      label: 'Price Change (24h)',
      value: `${stats.priceChange >= 0 ? '+' : ''}${stats.priceChange.toFixed(2)}%`,
      color: stats.priceChange >= 0 ? 'text-trade-green' : 'text-trade-red',
      bgColor: stats.priceChange >= 0 ? 'bg-trade-green/10' : 'bg-trade-red/10'
    },
    {
      icon: BarChart3,
      label: 'Total Volume',
      value: stats.totalVolume.toLocaleString(),
      subValue: `Avg: ${Math.round(stats.avgVolume).toLocaleString()}`,
      color: 'text-blue-400',
      bgColor: 'bg-blue-400/10'
    },
    {
      icon: Percent,
      label: 'Volatility',
      value: `${stats.volatility.toFixed(2)}%`,
      subValue: `Range: ${stats.priceRange.toFixed(2)}%`,
      color: 'text-green-400',
      bgColor: 'bg-green-400/10'
    },
    {
      icon: Activity,
      label: 'RSI (14)',
      value: indicators?.rsi14 !== null && indicators?.rsi14 !== undefined && !isNaN(indicators?.rsi14)
        ? indicators.rsi14.toFixed(2)
        : 'N/A',
      subValue: indicators?.rsi14 !== null && !isNaN(indicators?.rsi14)
        ? (indicators.rsi14 > 70 ? 'Overbought' : indicators.rsi14 < 30 ? 'Oversold' : 'Neutral')
        : 'Calculating...',
      color: 'text-purple-400',
      bgColor: 'bg-purple-400/10'
    }
  ];

  return (
    <div className="grid grid-cols-2 md:grid-cols-4 gap-4">
      {statCards.map((stat, index) => (
        <div
          key={index}
          className="bg-dark-card rounded-lg p-4 border border-dark-border hover:border-dark-hover transition-all"
        >
          <div className="flex items-center justify-between mb-2">
            <span className="text-xs text-gray-400">{stat.label}</span>
            <div className={`p-1.5 rounded-lg ${stat.bgColor}`}>
              <stat.icon className={`w-4 h-4 ${stat.color}`} />
            </div>
          </div>
          <div className={`text-xl font-bold ${stat.color} mb-1`}>
            {stat.value}
          </div>
          {stat.subValue && (
            <div className="text-xs text-gray-500">
              {stat.subValue}
            </div>
          )}
        </div>
      ))}
    </div>
  );
}
