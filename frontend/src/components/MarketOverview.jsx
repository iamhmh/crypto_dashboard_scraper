import React from 'react';
import { useMarketStats } from '../hooks/useCryptoData';
import { TrendingUp, TrendingDown } from 'lucide-react';

export default function MarketOverview({ onSymbolClick }) {
  const { stats, loading } = useMarketStats();

  if (loading) {
    return (
      <div className="card animate-pulse">
        <div className="h-6 bg-dark-hover rounded w-1/3 mb-4"></div>
        <div className="space-y-3">
          {[1, 2, 3, 4].map(i => (
            <div key={i} className="h-16 bg-dark-hover rounded"></div>
          ))}
        </div>
      </div>
    );
  }

  return (
    <div className="card">
      <h2 className="text-lg font-bold mb-4 text-white">Market Overview</h2>
      <div className="space-y-2">
        {stats.map(({ symbol, price, change, high, low, volume }) => (
          <div
            key={symbol}
            onClick={() => onSymbolClick?.(symbol)}
            className="p-3 bg-dark-hover hover:bg-dark-border rounded-lg cursor-pointer transition-all duration-200 group"
          >
            <div className="flex items-center justify-between">
              <div className="flex-1">
                <div className="flex items-center gap-2">
                  <span className="font-bold text-white">{symbol}</span>
                  {change > 0 ? (
                    <TrendingUp className="w-3 h-3 text-trade-green" />
                  ) : (
                    <TrendingDown className="w-3 h-3 text-trade-red" />
                  )}
                </div>
                <div className="text-xs text-gray-400 mt-1">
                  Vol: {volume.toLocaleString()}
                </div>
              </div>

              <div className="text-right">
                <div className="text-sm font-bold text-white">
                  ${price.toLocaleString(undefined, { minimumFractionDigits: 2, maximumFractionDigits: 2 })}
                </div>
                <div className={`text-xs font-semibold ${change >= 0 ? 'text-trade-green' : 'text-trade-red'}`}>
                  {change >= 0 ? '+' : ''}{change.toFixed(2)}%
                </div>
              </div>
            </div>

            <div className="flex gap-2 mt-2 text-xs">
              <div className="flex-1">
                <span className="text-gray-500">H:</span>
                <span className="text-gray-300 ml-1">${high.toFixed(2)}</span>
              </div>
              <div className="flex-1">
                <span className="text-gray-500">L:</span>
                <span className="text-gray-300 ml-1">${low.toFixed(2)}</span>
              </div>
            </div>
          </div>
        ))}
      </div>
    </div>
  );
}
