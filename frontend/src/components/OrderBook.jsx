import React, { useState, useEffect, useMemo } from 'react';
import { TrendingUp, TrendingDown } from 'lucide-react';

const API_URL = import.meta.env.VITE_API_URL || 'http://localhost:8000';

export default function OrderBook({ symbol, window = '1 minute' }) {
  const [orderBookData, setOrderBookData] = useState({ bids: [], asks: [] });
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    const fetchOrderBook = async () => {
      try {
        const encodedWindow = encodeURIComponent(window);
        const response = await fetch(
          `${API_URL}/orderbook?symbol=${symbol}&window=${encodedWindow}`
        );

        if (!response.ok) {
          if (response.status === 404) {
            console.warn('OrderBook endpoint not available yet');
            setOrderBookData({ bids: [], asks: [] });
          }
          setLoading(false);
          return;
        }

        const data = await response.json();
        setOrderBookData(data);
        setLoading(false);
      } catch (error) {
        console.error('Error fetching order book:', error);
        setOrderBookData({ bids: [], asks: [] });
        setLoading(false);
      }
    };

    fetchOrderBook();
    const interval = setInterval(fetchOrderBook, 3000);

    return () => clearInterval(interval);
  }, [symbol, window]);

  // Calculate depth percentages for visualization
  const { processedBids, processedAsks, maxTotal } = useMemo(() => {
    const bids = orderBookData.bids || [];
    const asks = orderBookData.asks || [];

    // Calculate cumulative totals
    let bidCumulative = 0;
    const processedBids = bids.map(bid => {
      bidCumulative += bid.amount;
      return { ...bid, total: bidCumulative };
    });

    let askCumulative = 0;
    const processedAsks = asks.map(ask => {
      askCumulative += ask.amount;
      return { ...ask, total: askCumulative };
    });

    const maxTotal = Math.max(
      bidCumulative,
      askCumulative,
      1 // prevent division by zero
    );

    return { processedBids, processedAsks, maxTotal };
  }, [orderBookData]);

  if (loading) {
    return (
      <div className="bg-dark-card rounded-lg p-4 border border-dark-border h-full">
        <div className="flex items-center justify-between mb-4">
          <h3 className="text-sm font-bold">Order Book</h3>
          <div className="animate-pulse w-16 h-4 bg-dark-border rounded"></div>
        </div>
        <div className="space-y-1">
          {[...Array(12)].map((_, i) => (
            <div key={i} className="animate-pulse h-6 bg-dark-hover rounded"></div>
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
          <div className="flex items-center gap-1">
            <TrendingUp className="w-4 h-4 text-trade-green" />
            <TrendingDown className="w-4 h-4 text-trade-red" />
          </div>
          Order Book
        </h3>
        <div className="text-xs text-gray-400">
          {symbol}
        </div>
      </div>

      {/* Column Headers */}
      <div className="grid grid-cols-3 gap-2 text-xs text-gray-400 mb-2 pb-2 border-b border-dark-border">
        <div className="text-left">Price (USDT)</div>
        <div className="text-right">Amount (BTC)</div>
        <div className="text-right">Total</div>
      </div>

      {/* Asks (Sell Orders) - Red */}
      <div className="flex-1 overflow-y-auto space-y-0.5 mb-2">
        {processedAsks.slice(0, 12).reverse().map((ask, index) => {
          const depthPercent = (ask.total / maxTotal) * 100;
          return (
            <div
              key={`ask-${index}`}
              className="relative grid grid-cols-3 gap-2 text-xs py-1 hover:bg-dark-hover/50 transition-colors"
            >
              {/* Depth visualization */}
              <div
                className="absolute inset-0 bg-trade-red/10"
                style={{ width: `${depthPercent}%` }}
              />

              <div className="relative text-trade-red font-mono">
                {ask.price.toLocaleString(undefined, {
                  minimumFractionDigits: 2,
                  maximumFractionDigits: 2
                })}
              </div>
              <div className="relative text-right text-gray-300 font-mono">
                {ask.amount.toFixed(6)}
              </div>
              <div className="relative text-right text-gray-400 font-mono text-[10px]">
                {ask.total.toFixed(4)}
              </div>
            </div>
          );
        })}
      </div>

      {/* Current Price */}
      <div className="py-3 my-2 bg-dark-hover/50 rounded-lg">
        <div className="text-center">
          <div className="text-xl font-bold text-trade-green">
            {processedAsks[0]?.price?.toLocaleString(undefined, {
              minimumFractionDigits: 2,
              maximumFractionDigits: 2
            }) || '---'}
          </div>
          <div className="text-xs text-gray-400 mt-1">Current Price</div>
        </div>
      </div>

      {/* Bids (Buy Orders) - Green */}
      <div className="flex-1 overflow-y-auto space-y-0.5 mt-2">
        {processedBids.slice(0, 12).map((bid, index) => {
          const depthPercent = (bid.total / maxTotal) * 100;
          return (
            <div
              key={`bid-${index}`}
              className="relative grid grid-cols-3 gap-2 text-xs py-1 hover:bg-dark-hover/50 transition-colors"
            >
              {/* Depth visualization */}
              <div
                className="absolute inset-0 bg-trade-green/10"
                style={{ width: `${depthPercent}%` }}
              />

              <div className="relative text-trade-green font-mono">
                {bid.price.toLocaleString(undefined, {
                  minimumFractionDigits: 2,
                  maximumFractionDigits: 2
                })}
              </div>
              <div className="relative text-right text-gray-300 font-mono">
                {bid.amount.toFixed(6)}
              </div>
              <div className="relative text-right text-gray-400 font-mono text-[10px]">
                {bid.total.toFixed(4)}
              </div>
            </div>
          );
        })}
      </div>
    </div>
  );
}
