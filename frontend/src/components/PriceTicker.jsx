import React, { useState, useEffect } from 'react';
import { TrendingUp, TrendingDown, Activity } from 'lucide-react';

const API_URL = import.meta.env.VITE_API_URL || 'http://localhost:8000';

export default function PriceTicker({ symbol, window = '1 minute' }) {
  const [priceData, setPriceData] = useState(null);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    const fetchPrice = async () => {
      try {
        const encodedWindow = encodeURIComponent(window);
        const response = await fetch(
          `${API_URL}/ohlcv?symbol=${symbol}&window=${encodedWindow}&limit=20`
        );
        const result = await response.json();
        const data = result.items || [];

        if (data && data.length > 0) {
          const latest = data[data.length - 1];
          const previous = data[data.length - 2];

          const change = previous
            ? ((latest.close - previous.close) / previous.close) * 100
            : 0;

          const high24h = Math.max(...data.map(d => d.high));
          const low24h = Math.min(...data.map(d => d.low));

          setPriceData({
            price: latest.close,
            change,
            high24h,
            low24h,
            volume: data.reduce((sum, d) => sum + (d.ticks || 0), 0),
            timestamp: new Date(latest.ts)
          });
        }
        setLoading(false);
      } catch (error) {
        console.error('Error fetching price:', error);
        setLoading(false);
      }
    };

    fetchPrice();
    const interval = setInterval(fetchPrice, 5000); // Update every 5 seconds

    return () => clearInterval(interval);
  }, [symbol, window]);

  if (loading) {
    return (
      <div className="animate-pulse bg-dark-hover rounded-lg p-4">
        <div className="h-8 bg-dark-border rounded mb-2"></div>
        <div className="h-4 bg-dark-border rounded w-1/2"></div>
      </div>
    );
  }

  if (!priceData) {
    return null;
  }

  const isPositive = priceData.change >= 0;

  return (
    <div className="bg-gradient-to-br from-dark-card to-dark-hover rounded-lg p-4 border border-dark-border">
      <div className="flex items-start justify-between mb-3">
        <div>
          <div className="flex items-center gap-2 mb-1">
            <h3 className="text-2xl font-bold text-white">{symbol}</h3>
            <Activity className="w-4 h-4 text-trade-green animate-pulse" />
          </div>
          <span className="text-xs text-gray-400">
            Last update: {priceData.timestamp.toLocaleTimeString()}
          </span>
        </div>
        {isPositive ? (
          <TrendingUp className="w-6 h-6 text-trade-green" />
        ) : (
          <TrendingDown className="w-6 h-6 text-trade-red" />
        )}
      </div>

      <div className="mb-4">
        <div className="text-3xl font-bold text-white mb-1">
          ${priceData.price.toLocaleString(undefined, {
            minimumFractionDigits: 2,
            maximumFractionDigits: 2
          })}
        </div>
        <div className={`text-lg font-semibold flex items-center gap-1 ${
          isPositive ? 'text-trade-green' : 'text-trade-red'
        }`}>
          {isPositive ? '+' : ''}{priceData.change.toFixed(2)}%
          <span className="text-sm text-gray-400">24h</span>
        </div>
      </div>

      <div className="grid grid-cols-2 gap-3">
        <div className="bg-dark-bg/50 rounded-lg p-2">
          <div className="text-xs text-gray-400 mb-1">24h High</div>
          <div className="text-sm font-bold text-trade-green">
            ${priceData.high24h.toFixed(2)}
          </div>
        </div>
        <div className="bg-dark-bg/50 rounded-lg p-2">
          <div className="text-xs text-gray-400 mb-1">24h Low</div>
          <div className="text-sm font-bold text-trade-red">
            ${priceData.low24h.toFixed(2)}
          </div>
        </div>
        <div className="bg-dark-bg/50 rounded-lg p-2 col-span-2">
          <div className="text-xs text-gray-400 mb-1">24h Volume</div>
          <div className="text-sm font-bold text-white">
            {priceData.volume.toLocaleString()} ticks
          </div>
        </div>
      </div>
    </div>
  );
}
