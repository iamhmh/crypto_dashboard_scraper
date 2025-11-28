import React, { useState, useEffect } from 'react';
import { DollarSign, Percent, TrendingUp, TrendingDown, Wallet } from 'lucide-react';

const API_URL = import.meta.env.VITE_API_URL || 'http://localhost:8000';

export default function TradingPanel({ symbol, window = '1 minute' }) {
  const [activeTab, setActiveTab] = useState('buy'); // 'buy' or 'sell'
  const [orderType, setOrderType] = useState('limit'); // 'limit', 'market', 'stop-limit'
  const [price, setPrice] = useState('');
  const [amount, setAmount] = useState('');
  const [total, setTotal] = useState('');
  const [currentPrice, setCurrentPrice] = useState(0);
  const [percentage, setPercentage] = useState(0);

  // Mock balances
  const [balances] = useState({
    USDT: 10000,
    BTC: 0.5
  });

  useEffect(() => {
    const fetchPrice = async () => {
      try {
        const encodedWindow = encodeURIComponent(window);
        const response = await fetch(
          `${API_URL}/ohlcv?symbol=${symbol}&window=${encodedWindow}&limit=1`
        );
        const result = await response.json();
        if (result.items && result.items.length > 0) {
          const latestPrice = result.items[result.items.length - 1].close;
          setCurrentPrice(latestPrice);
          if (!price) {
            setPrice(latestPrice.toFixed(2));
          }
        }
      } catch (error) {
        console.error('Error fetching price:', error);
      }
    };

    fetchPrice();
    const interval = setInterval(fetchPrice, 5000);
    return () => clearInterval(interval);
  }, [symbol, window]);

  // Calculate total when price or amount changes
  useEffect(() => {
    if (price && amount) {
      const calculatedTotal = parseFloat(price) * parseFloat(amount);
      setTotal(calculatedTotal.toFixed(2));
    }
  }, [price, amount]);

  // Calculate amount when percentage changes
  const handlePercentageChange = (percent) => {
    setPercentage(percent);
    if (activeTab === 'buy' && price) {
      const availableUSDT = balances.USDT;
      const calculatedAmount = (availableUSDT * percent) / 100 / parseFloat(price);
      setAmount(calculatedAmount.toFixed(6));
    } else if (activeTab === 'sell') {
      const availableBTC = balances[symbol] || balances.BTC;
      const calculatedAmount = (availableBTC * percent) / 100;
      setAmount(calculatedAmount.toFixed(6));
    }
  };

  const handleSubmit = (e) => {
    e.preventDefault();
    // This would normally send the order to the backend
    alert(`${activeTab.toUpperCase()} Order Placed!\nType: ${orderType}\nPrice: ${price}\nAmount: ${amount}\nTotal: ${total}`);
  };

  const isBuyTab = activeTab === 'buy';

  return (
    <div className="bg-dark-card rounded-lg border border-dark-border h-full flex flex-col">
      {/* Tabs */}
      <div className="grid grid-cols-2 gap-0 p-1">
        <button
          onClick={() => setActiveTab('buy')}
          className={`py-3 rounded-lg font-semibold transition-all flex items-center justify-center gap-2 ${
            isBuyTab
              ? 'bg-trade-green text-white'
              : 'bg-transparent text-gray-400 hover:text-white'
          }`}
        >
          <TrendingUp className="w-4 h-4" />
          Buy
        </button>
        <button
          onClick={() => setActiveTab('sell')}
          className={`py-3 rounded-lg font-semibold transition-all flex items-center justify-center gap-2 ${
            !isBuyTab
              ? 'bg-trade-red text-white'
              : 'bg-transparent text-gray-400 hover:text-white'
          }`}
        >
          <TrendingDown className="w-4 h-4" />
          Sell
        </button>
      </div>

      <div className="p-4 flex-1 flex flex-col">
        {/* Balance */}
        <div className="mb-4 p-3 bg-dark-bg/50 rounded-lg">
          <div className="flex items-center justify-between text-sm">
            <span className="text-gray-400 flex items-center gap-2">
              <Wallet className="w-4 h-4" />
              Available
            </span>
            <span className="font-bold text-white">
              {isBuyTab
                ? `${balances.USDT.toLocaleString()} USDT`
                : `${balances[symbol] || balances.BTC} ${symbol}`
              }
            </span>
          </div>
        </div>

        {/* Order Type Selector */}
        <div className="mb-4">
          <div className="grid grid-cols-3 gap-2">
            {['limit', 'market', 'stop-limit'].map((type) => (
              <button
                key={type}
                onClick={() => setOrderType(type)}
                className={`py-2 text-xs font-medium rounded-lg transition-all ${
                  orderType === type
                    ? 'bg-dark-hover text-white'
                    : 'bg-transparent text-gray-400 hover:text-white'
                }`}
              >
                {type.charAt(0).toUpperCase() + type.slice(1)}
              </button>
            ))}
          </div>
        </div>

        <form onSubmit={handleSubmit} className="flex-1 flex flex-col">
          {/* Price Input */}
          {orderType !== 'market' && (
            <div className="mb-4">
              <label className="text-xs text-gray-400 mb-2 block">Price</label>
              <div className="relative">
                <input
                  type="number"
                  step="0.01"
                  value={price}
                  onChange={(e) => setPrice(e.target.value)}
                  className="w-full bg-dark-hover border border-dark-border rounded-lg px-3 py-2 text-white font-mono focus:outline-none focus:border-trade-green"
                  placeholder="0.00"
                />
                <span className="absolute right-3 top-1/2 -translate-y-1/2 text-gray-400 text-sm">
                  USDT
                </span>
              </div>
            </div>
          )}

          {/* Amount Input */}
          <div className="mb-4">
            <label className="text-xs text-gray-400 mb-2 block">Amount</label>
            <div className="relative">
              <input
                type="number"
                step="0.000001"
                value={amount}
                onChange={(e) => setAmount(e.target.value)}
                className="w-full bg-dark-hover border border-dark-border rounded-lg px-3 py-2 text-white font-mono focus:outline-none focus:border-trade-green"
                placeholder="0.000000"
              />
              <span className="absolute right-3 top-1/2 -translate-y-1/2 text-gray-400 text-sm">
                {symbol}
              </span>
            </div>
          </div>

          {/* Percentage Slider */}
          <div className="mb-4">
            <div className="grid grid-cols-4 gap-2">
              {[25, 50, 75, 100].map((percent) => (
                <button
                  key={percent}
                  type="button"
                  onClick={() => handlePercentageChange(percent)}
                  className={`py-1.5 text-xs rounded-lg transition-all ${
                    percentage === percent
                      ? isBuyTab
                        ? 'bg-trade-green text-white'
                        : 'bg-trade-red text-white'
                      : 'bg-dark-hover text-gray-400 hover:text-white'
                  }`}
                >
                  {percent}%
                </button>
              ))}
            </div>
          </div>

          {/* Total */}
          <div className="mb-6">
            <label className="text-xs text-gray-400 mb-2 block">Total</label>
            <div className="relative">
              <input
                type="number"
                step="0.01"
                value={total}
                onChange={(e) => setTotal(e.target.value)}
                className="w-full bg-dark-hover border border-dark-border rounded-lg px-3 py-2 text-white font-mono focus:outline-none focus:border-trade-green"
                placeholder="0.00"
              />
              <span className="absolute right-3 top-1/2 -translate-y-1/2 text-gray-400 text-sm">
                USDT
              </span>
            </div>
          </div>

          {/* Submit Button */}
          <button
            type="submit"
            className={`w-full py-3 rounded-lg font-bold text-white transition-all mt-auto ${
              isBuyTab
                ? 'bg-trade-green hover:bg-trade-green/90'
                : 'bg-trade-red hover:bg-trade-red/90'
            }`}
          >
            {isBuyTab ? 'Buy' : 'Sell'} {symbol}
          </button>
        </form>
      </div>
    </div>
  );
}
