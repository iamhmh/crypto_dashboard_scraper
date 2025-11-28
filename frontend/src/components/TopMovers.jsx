import React, { useEffect, useState } from 'react';
import { TrendingUp, TrendingDown, Activity } from 'lucide-react';

const API_URL = import.meta.env.VITE_API_URL || 'http://localhost:8000';

export default function TopMovers() {
  const [symbols, setSymbols] = useState([]);
  const [priceData, setPriceData] = useState({});

  useEffect(() => {
    const fetchData = async () => {
      try {
        // Fetch available symbols
        const symbolsResponse = await fetch(`${API_URL}/symbols`);
        const symbolsList = await symbolsResponse.json();
        setSymbols(symbolsList);

        // Fetch latest prices for all symbols
        const prices = {};
        for (const symbol of symbolsList.slice(0, 6)) {
          const response = await fetch(
            `${API_URL}/ohlcv?symbol=${symbol}&window=1%20minute&limit=2`
          );
          const data = await response.json();
          const items = data.items || [];
          if (items.length >= 2) {
            const latest = items[items.length - 1];
            const previous = items[items.length - 2];
            const change = ((latest.close - previous.close) / previous.close) * 100;
            prices[symbol] = {
              price: latest.close,
              change: change,
              volume: latest.volume,
            };
          }
        }
        setPriceData(prices);
      } catch (error) {
        console.error('Error fetching top movers:', error);
      }
    };

    fetchData();
    const interval = setInterval(fetchData, 15000); // Refresh every 15s
    return () => clearInterval(interval);
  }, []);

  const sortedSymbols = Object.entries(priceData)
    .sort(([, a], [, b]) => Math.abs(b.change) - Math.abs(a.change))
    .slice(0, 6);

  return (
    <div className="bg-dark-card border border-dark-border rounded-lg p-4">
      <div className="flex items-center gap-2 mb-4">
        <Activity className="w-5 h-5 text-trade-green" />
        <h3 className="font-bold text-lg">Top Movers 24h</h3>
      </div>
      <div className="space-y-2">
        {sortedSymbols.length === 0 ? (
          <div className="text-center text-gray-500 py-4">Chargement...</div>
        ) : (
          sortedSymbols.map(([symbol, data]) => (
            <div
              key={symbol}
              className="flex items-center justify-between p-3 bg-dark-bg hover:bg-dark-hover rounded-lg transition-colors"
            >
              <div className="flex items-center gap-3">
                <div className="w-10 h-10 bg-gradient-to-br from-trade-green to-trade-green rounded-full flex items-center justify-center font-bold text-sm">
                  {symbol.substring(0, 2)}
                </div>
                <div>
                  <div className="font-semibold">{symbol}</div>
                  <div className="text-xs text-gray-400">
                    Vol: {data.volume && !isNaN(data.volume) ? `$${(data.volume / 1000).toFixed(1)}K` : 'N/A'}
                  </div>
                </div>
              </div>
              <div className="text-right">
                <div className="font-semibold">
                  ${data.price.toLocaleString(undefined, {
                    minimumFractionDigits: 2,
                    maximumFractionDigits: 2,
                  })}
                </div>
                <div
                  className={`text-sm font-semibold flex items-center gap-1 justify-end ${
                    data.change >= 0 ? 'text-trade-green' : 'text-trade-red'
                  }`}
                >
                  {data.change >= 0 ? (
                    <TrendingUp className="w-4 h-4" />
                  ) : (
                    <TrendingDown className="w-4 h-4" />
                  )}
                  {data.change >= 0 ? '+' : ''}
                  {data.change.toFixed(2)}%
                </div>
              </div>
            </div>
          ))
        )}
      </div>
    </div>
  );
}
