import React, { useState, useEffect } from 'react';
import Header from './components/Header';
import MarketOverview from './components/MarketOverview';
import TradingChart from './components/TradingChart';
import CandlestickChart from './components/CandlestickChart';
import IndicatorsPanel from './components/IndicatorsPanel';
import SymbolSelector from './components/SymbolSelector';
import TimeframeSelector from './components/TimeframeSelector';
import { useCryptoPrice } from './hooks/useCryptoData';
import { BarChart3, LineChart as LineChartIcon, Activity } from 'lucide-react';

const API_URL = import.meta.env.VITE_API_URL || 'http://localhost:8000';

export default function App() {
  const [availableSymbols, setAvailableSymbols] = useState([]);
  const [selectedSymbols, setSelectedSymbols] = useState(['BTC', 'ETH']);
  const [timeframe, setTimeframe] = useState('1 minute');
  const [viewMode, setViewMode] = useState('compare'); // 'compare' or 'detailed'
  const [detailedSymbol, setDetailedSymbol] = useState('BTC');

  const { data, loading } = useCryptoPrice(
    viewMode === 'compare' ? selectedSymbols : [detailedSymbol],
    timeframe,
    1440  // 1440 minutes = 24h pour window="1 minute", ajusté automatiquement pour autres
  );

  // Load available symbols
  useEffect(() => {
    fetch(`${API_URL}/symbols`)
      .then(r => r.json())
      .then(symbols => {
        setAvailableSymbols(symbols);
        if (symbols.length > 0 && !symbols.includes('BTC')) {
          setSelectedSymbols([symbols[0]]);
          setDetailedSymbol(symbols[0]);
        }
      })
      .catch(console.error);
  }, []);

  const handleSymbolClick = (symbol) => {
    setDetailedSymbol(symbol);
    setViewMode('detailed');
  };

  return (
    <div className="min-h-screen bg-dark-bg">
      <Header />

      <main className="container mx-auto px-4 py-6 max-w-[1920px]">
        <div className="grid grid-cols-1 lg:grid-cols-12 gap-6">
          {/* Left Sidebar - Market Overview */}
          <div className="lg:col-span-3 space-y-4">
            <MarketOverview onSymbolClick={handleSymbolClick} />

            <SymbolSelector
              symbols={availableSymbols}
              selectedSymbols={selectedSymbols}
              onToggle={setSelectedSymbols}
              maxSelection={4}
            />

            <TimeframeSelector
              selected={timeframe}
              onChange={setTimeframe}
            />

            {/* View Mode Selector */}
            <div className="card">
              <h3 className="text-sm font-bold text-white mb-3">View Mode</h3>
              <div className="grid grid-cols-2 gap-2">
                <button
                  onClick={() => setViewMode('compare')}
                  className={`
                    flex items-center justify-center gap-2 px-3 py-2 rounded-lg text-sm font-medium
                    transition-all duration-200
                    ${viewMode === 'compare'
                      ? 'bg-trade-green text-white'
                      : 'bg-dark-hover text-gray-300 hover:bg-dark-border'
                    }
                  `}
                >
                  <LineChartIcon className="w-4 h-4" />
                  <span>Compare</span>
                </button>
                <button
                  onClick={() => setViewMode('detailed')}
                  className={`
                    flex items-center justify-center gap-2 px-3 py-2 rounded-lg text-sm font-medium
                    transition-all duration-200
                    ${viewMode === 'detailed'
                      ? 'bg-trade-green text-white'
                      : 'bg-dark-hover text-gray-300 hover:bg-dark-border'
                    }
                  `}
                >
                  <BarChart3 className="w-4 h-4" />
                  <span>Detailed</span>
                </button>
              </div>
            </div>

            {viewMode === 'detailed' && (
              <div className="card">
                <h3 className="text-sm font-bold text-white mb-3">Detailed View</h3>
                <select
                  value={detailedSymbol}
                  onChange={(e) => setDetailedSymbol(e.target.value)}
                  className="w-full px-3 py-2 bg-dark-hover border border-dark-border rounded-lg text-white focus:outline-none focus:border-trade-green"
                >
                  {availableSymbols.map(symbol => (
                    <option key={symbol} value={symbol}>{symbol}</option>
                  ))}
                </select>
              </div>
            )}
          </div>

          {/* Main Content Area */}
          <div className="lg:col-span-9 space-y-6">
            {/* Price Stats Bar */}
            {viewMode === 'compare' && selectedSymbols.length > 0 && (
              <div className="grid grid-cols-2 md:grid-cols-4 gap-4">
                {selectedSymbols.map(symbol => {
                  const symbolData = data[symbol];
                  if (!symbolData || symbolData.length === 0) return null;

                  const latest = symbolData[symbolData.length - 1];
                  const previous = symbolData[symbolData.length - 2];
                  const change = previous
                    ? ((latest.close - previous.close) / previous.close) * 100
                    : 0;

                  return (
                    <div key={symbol} className="card">
                      <div className="flex items-center justify-between mb-2">
                        <span className="text-sm font-bold text-white">{symbol}</span>
                        <Activity className="w-4 h-4 text-gray-400" />
                      </div>
                      <div className="text-2xl font-bold text-white mb-1">
                        ${latest.close.toLocaleString(undefined, {
                          minimumFractionDigits: 2,
                          maximumFractionDigits: 2
                        })}
                      </div>
                      <div className={`text-sm font-semibold ${change >= 0 ? 'text-trade-green' : 'text-trade-red'}`}>
                        {change >= 0 ? '+' : ''}{change.toFixed(2)}%
                      </div>
                    </div>
                  );
                })}
              </div>
            )}

            {/* Main Chart */}
            <div className="card">
              <div className="flex items-center justify-between mb-4">
                <h2 className="text-lg font-bold text-white">
                  {viewMode === 'compare'
                    ? `Multi-Asset Comparison (${selectedSymbols.join(', ')})`
                    : `${detailedSymbol} - Candlestick Chart`
                  }
                </h2>
                <div className="flex items-center gap-2 text-xs text-gray-400">
                  <div className="w-2 h-2 bg-trade-green rounded-full animate-pulse"></div>
                  <span>Live • {timeframe}</span>
                </div>
              </div>

              {loading ? (
                <div className="h-[500px] flex items-center justify-center">
                  <div className="text-center">
                    <div className="inline-block w-8 h-8 border-4 border-trade-green border-t-transparent rounded-full animate-spin mb-2"></div>
                    <p className="text-sm text-gray-400">Loading market data...</p>
                  </div>
                </div>
              ) : viewMode === 'compare' ? (
                <div className="h-[500px]">
                  <TradingChart
                    data={data}
                    symbols={selectedSymbols}
                    showIndicators={true}
                  />
                </div>
              ) : (
                <div className="h-[500px]">
                  <CandlestickChart
                    data={data[detailedSymbol] || []}
                    symbol={detailedSymbol}
                  />
                </div>
              )}
            </div>

            {/* Technical Indicators - Only in detailed view */}
            {viewMode === 'detailed' && (
              <div className="space-y-4">
                <div className="flex items-center gap-2">
                  <Activity className="w-5 h-5 text-trade-green" />
                  <h2 className="text-lg font-bold text-white">Technical Indicators</h2>
                </div>
                <IndicatorsPanel symbol={detailedSymbol} window={timeframe} />
              </div>
            )}

            {/* Additional Stats */}
            {viewMode === 'detailed' && data[detailedSymbol]?.length > 0 && (
              <div className="grid grid-cols-2 md:grid-cols-4 gap-4">
                {(() => {
                  const symbolData = data[detailedSymbol];
                  const latest = symbolData[symbolData.length - 1];
                  const high24h = Math.max(...symbolData.map(d => d.high));
                  const low24h = Math.min(...symbolData.map(d => d.low));
                  const volume = symbolData.reduce((sum, d) => sum + (d.ticks || 0), 0);

                  return (
                    <>
                      <div className="card">
                        <div className="text-xs text-gray-400 mb-1">24h High</div>
                        <div className="text-xl font-bold text-trade-green">
                          ${high24h.toFixed(2)}
                        </div>
                      </div>
                      <div className="card">
                        <div className="text-xs text-gray-400 mb-1">24h Low</div>
                        <div className="text-xl font-bold text-trade-red">
                          ${low24h.toFixed(2)}
                        </div>
                      </div>
                      <div className="card">
                        <div className="text-xs text-gray-400 mb-1">Volume</div>
                        <div className="text-xl font-bold text-white">
                          {volume.toLocaleString()}
                        </div>
                      </div>
                      <div className="card">
                        <div className="text-xs text-gray-400 mb-1">Last Update</div>
                        <div className="text-sm font-bold text-white">
                          {new Date(latest.ts).toLocaleTimeString()}
                        </div>
                      </div>
                    </>
                  );
                })()}
              </div>
            )}
          </div>
        </div>
      </main>

      {/* Footer */}
      <footer className="border-t border-dark-border py-4 mt-12">
        <div className="container mx-auto px-4 text-center text-sm text-gray-500">
          <p>Crypto Analysis Dashboard • Real-time market data • Updates every 5 seconds</p>
        </div>
      </footer>
    </div>
  );
}
