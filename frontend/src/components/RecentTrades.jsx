import React, { useState, useEffect } from 'react';
import { Clock, TrendingUp, TrendingDown } from 'lucide-react';

const API_URL = import.meta.env.VITE_API_URL || 'http://localhost:8000';

export default function RecentTrades({ symbol, window = '1 minute' }) {
  const [trades, setTrades] = useState([]);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    const fetchTrades = async () => {
      try {
        const encodedWindow = encodeURIComponent(window);
        const response = await fetch(
          `${API_URL}/recent-trades?symbol=${symbol}&window=${encodedWindow}&limit=30`
        );

        if (!response.ok) {
          if (response.status === 404) {
            console.warn('Recent trades endpoint not available yet');
            setTrades([]);
          }
          setLoading(false);
          return;
        }

        const data = await response.json();
        setTrades(data.trades || []);
        setLoading(false);
      } catch (error) {
        console.error('Error fetching trades:', error);
        setTrades([]);
        setLoading(false);
      }
    };

    fetchTrades();
    const interval = setInterval(fetchTrades, 2000);

    return () => clearInterval(interval);
  }, [symbol, window]);

  if (loading) {
    return (
      <div className="bg-dark-card rounded-lg p-4 border border-dark-border h-full">
        <div className="flex items-center justify-between mb-4">
          <h3 className="text-sm font-bold">Market Trades</h3>
          <div className="animate-pulse w-16 h-4 bg-dark-border rounded"></div>
        </div>
        <div className="space-y-1">
          {[...Array(10)].map((_, i) => (
            <div key={i} className="animate-pulse h-8 bg-dark-hover rounded"></div>
          ))}
        </div>
      </div>
    );
  }

  return (
    <div className="bg-dark-card rounded-lg p-4 border border-dark-border h-full flex flex-col">
      {/* Header */}
      <div className="flex items-center justify-between mb-4">
        <h3 className="text-sm font-bold flex items-center gap-2">
          <Clock className="w-4 h-4 text-trade-green" />
          Market Trades
        </h3>
        <div className="text-xs text-gray-400">
          {trades.length} trades
        </div>
      </div>

      {/* Column Headers */}
      <div className="grid grid-cols-3 gap-2 text-xs text-gray-400 mb-2 pb-2 border-b border-dark-border">
        <div className="text-left">Price (USDT)</div>
        <div className="text-right">Amount (BTC)</div>
        <div className="text-right">Time</div>
      </div>

      {/* Trades List */}
      <div className="flex-1 overflow-y-auto space-y-0.5">
        {trades.length === 0 ? (
          <div className="text-center text-gray-500 py-8">
            No recent trades
          </div>
        ) : (
          trades.map((trade, index) => {
            const isBuy = trade.side === 'buy';
            const time = new Date(trade.timestamp);
            const timeStr = time.toLocaleTimeString('en-US', {
              hour: '2-digit',
              minute: '2-digit',
              second: '2-digit',
              hour12: false
            });

            return (
              <div
                key={`${trade.timestamp}-${index}`}
                className={`grid grid-cols-3 gap-2 text-xs py-1.5 hover:bg-dark-hover/50 transition-colors rounded ${
                  index === 0 ? 'animate-fade-in' : ''
                }`}
              >
                <div className={`font-mono font-semibold flex items-center gap-1 ${
                  isBuy ? 'text-trade-green' : 'text-trade-red'
                }`}>
                  {isBuy ? (
                    <TrendingUp className="w-3 h-3" />
                  ) : (
                    <TrendingDown className="w-3 h-3" />
                  )}
                  {trade.price.toLocaleString(undefined, {
                    minimumFractionDigits: 2,
                    maximumFractionDigits: 2
                  })}
                </div>
                <div className="text-right text-gray-300 font-mono">
                  {trade.amount.toFixed(6)}
                </div>
                <div className="text-right text-gray-400 text-[10px] font-mono">
                  {timeStr}
                </div>
              </div>
            );
          })
        )}
      </div>
    </div>
  );
}
