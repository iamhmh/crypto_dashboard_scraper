import React, { useState, useEffect, useRef } from 'react';
import { TrendingUp, TrendingDown } from 'lucide-react';

const API_URL = import.meta.env.VITE_API_URL || 'http://localhost:8000';

export default function MarketTicker() {
  const [tickers, setTickers] = useState([]);
  const [loading, setLoading] = useState(true);
  const scrollRef = useRef(null);

  useEffect(() => {
    const fetchTickers = async () => {
      try {
        const response = await fetch(`${API_URL}/ticker-24h`);

        if (!response.ok) {
          if (response.status === 404) {
            console.warn('Ticker 24h endpoint not available yet');
            setTickers([]);
          }
          setLoading(false);
          return;
        }

        const data = await response.json();
        setTickers(data.tickers || []);
        setLoading(false);
      } catch (error) {
        console.error('Error fetching tickers:', error);
        setTickers([]);
        setLoading(false);
      }
    };

    fetchTickers();
    const interval = setInterval(fetchTickers, 10000);

    return () => clearInterval(interval);
  }, []);

  if (loading) {
    return (
      <div className="bg-dark-card border-b border-dark-border py-3">
        <div className="animate-pulse flex gap-4 px-4">
          {[...Array(6)].map((_, i) => (
            <div key={i} className="flex items-center gap-2">
              <div className="w-16 h-4 bg-dark-hover rounded"></div>
              <div className="w-20 h-4 bg-dark-hover rounded"></div>
            </div>
          ))}
        </div>
      </div>
    );
  }

  return (
    <div className="bg-dark-card border-b border-dark-border py-3 overflow-hidden">
      <div
        ref={scrollRef}
        className="flex gap-6 px-4 overflow-x-auto scrollbar-thin scrollbar-thumb-dark-hover scrollbar-track-transparent hover:scrollbar-thumb-dark-border"
        style={{ scrollbarWidth: 'thin' }}
      >
        {tickers.map((ticker, index) => {
          const isPositive = ticker.priceChange >= 0;
          return (
            <div
              key={`${ticker.symbol}-${index}`}
              className="flex items-center gap-3 min-w-fit hover:bg-dark-hover/50 px-3 py-1 rounded-lg transition-colors cursor-pointer"
            >
              <div className="flex items-center gap-2">
                <span className="font-bold text-white text-sm">
                  {ticker.symbol}/USDT
                </span>
                {isPositive ? (
                  <TrendingUp className="w-3 h-3 text-trade-green" />
                ) : (
                  <TrendingDown className="w-3 h-3 text-trade-red" />
                )}
              </div>
              <div className="flex items-center gap-3">
                <span className="font-mono font-semibold text-white text-sm">
                  ${ticker.lastPrice.toLocaleString(undefined, {
                    minimumFractionDigits: 2,
                    maximumFractionDigits: 2
                  })}
                </span>
                <span
                  className={`font-mono font-semibold text-xs ${
                    isPositive ? 'text-trade-green' : 'text-trade-red'
                  }`}
                >
                  {isPositive ? '+' : ''}{ticker.priceChangePercent.toFixed(2)}%
                </span>
              </div>
              <div className="text-xs text-gray-500">
                Vol: {ticker.volume.toLocaleString(undefined, { maximumFractionDigits: 0 })}
              </div>
            </div>
          );
        })}
      </div>
    </div>
  );
}
