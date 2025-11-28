import React, { useState, useEffect } from 'react';
import ProfessionalChart from './components/ProfessionalChart';
import OrderBook from './components/OrderBook';
import RecentTrades from './components/RecentTrades';
import TradingPanel from './components/TradingPanel';
import MarketTicker from './components/MarketTicker';
import ApexVolumeChart from './components/ApexVolumeChart';
import ApexRSIChart from './components/ApexRSIChart';
import MarketStats from './components/MarketStats';
import SettingsModal from './components/SettingsModal';
import NotificationsPanel from './components/NotificationsPanel';
import WalletPanel from './components/WalletPanel';
import ProfilePanel from './components/ProfilePanel';
import TopMovers from './components/TopMovers';
import TradingSignals from './components/TradingSignals';
import MarketOverviewPanel from './components/MarketOverviewPanel';
import { Activity, BarChart3, TrendingUp, Settings, Bell, Wallet, User, ChevronDown } from 'lucide-react';

const API_URL = import.meta.env.VITE_API_URL || 'http://localhost:8000';

export default function App() {
  const [symbols, setSymbols] = useState([]);
  const [selectedSymbol, setSelectedSymbol] = useState('BTC');
  const [timeframe, setTimeframe] = useState('1 minute');
  const [ohlcvData, setOhlcvData] = useState([]);
  const [indicatorsData, setIndicatorsData] = useState([]);
  const [loading, setLoading] = useState(true);
  const [showIndicators, setShowIndicators] = useState(true);
  const [currentPrice, setCurrentPrice] = useState(null);
  const [priceChange, setPriceChange] = useState(0);
  const [showSettings, setShowSettings] = useState(false);
  const [showNotifications, setShowNotifications] = useState(false);
  const [showWallet, setShowWallet] = useState(false);
  const [showProfile, setShowProfile] = useState(false);
  const [tradingMode, setTradingMode] = useState('spot');

  const timeframes = [
    { label: '1m', value: '1 minute' },
    { label: '5m', value: '5 minutes' },
    { label: '1h', value: '1 hour' },
  ];

  // Fetch available symbols
  useEffect(() => {
    fetch(`${API_URL}/symbols`)
      .then(r => r.json())
      .then(data => {
        setSymbols(data);
        if (data.length > 0 && !data.includes('BTC')) {
          setSelectedSymbol(data[0]);
        }
      })
      .catch(console.error);
  }, []);

  // Fetch OHLCV and indicators data
  useEffect(() => {
    const fetchData = async () => {
      try {
        const encodedTimeframe = encodeURIComponent(timeframe);

        // Fetch OHLCV
        const ohlcvResponse = await fetch(
          `${API_URL}/ohlcv?symbol=${selectedSymbol}&window=${encodedTimeframe}&limit=500`
        );
        const ohlcvResult = await ohlcvResponse.json();
        const ohlcvItems = ohlcvResult.items || [];
        setOhlcvData(ohlcvItems);

        // Calculate price change
        if (ohlcvItems.length >= 2) {
          const latest = ohlcvItems[ohlcvItems.length - 1];
          const previous = ohlcvItems[ohlcvItems.length - 2];
          setCurrentPrice(latest.close);
          const change = ((latest.close - previous.close) / previous.close) * 100;
          setPriceChange(change);
        }

        // Fetch indicators
        const indicatorsResponse = await fetch(
          `${API_URL}/indicators?symbol=${selectedSymbol}&window=${encodedTimeframe}&limit=500`
        );
        const indicatorsJson = await indicatorsResponse.json();
        setIndicatorsData(indicatorsJson.items || (Array.isArray(indicatorsJson) ? indicatorsJson : []));

        // Set loading to false only on first load
        if (loading) {
          setLoading(false);
        }
      } catch (error) {
        console.error('Error fetching data:', error);
        if (loading) {
          setLoading(false);
        }
      }
    };

    if (selectedSymbol) {
      fetchData();
      const interval = setInterval(fetchData, 10000); // Refresh every 10s
      return () => clearInterval(interval);
    }
  }, [selectedSymbol, timeframe]);

  return (
    <div className="min-h-screen bg-dark-bg text-white flex flex-col">
      {/* Top Header */}
      <header className="bg-dark-card border-b border-dark-border sticky top-0 z-50">
        <div className="px-4 py-2">
          <div className="flex items-center justify-between">
            {/* Logo and Navigation */}
            <div className="flex items-center gap-6">
              <div className="flex items-center gap-2">
                <Activity className="w-8 h-8 text-trade-green" />
                <h1 className="text-xl font-bold">
                  Crypto <span className="text-trade-green">Viz</span>
                </h1>
              </div>
              <nav className="hidden md:flex items-center gap-4 text-sm">
                <button
                  onClick={() => setTradingMode('spot')}
                  className={tradingMode === 'spot' ? "text-trade-green font-semibold" : "text-gray-400 hover:text-white transition-colors"}
                >
                  Spot
                </button>
                <button
                  onClick={() => setTradingMode('margin')}
                  className={tradingMode === 'margin' ? "text-trade-green font-semibold" : "text-gray-400 hover:text-white transition-colors"}
                >
                  Margin
                </button>
                <button
                  onClick={() => setTradingMode('futures')}
                  className={tradingMode === 'futures' ? "text-trade-green font-semibold" : "text-gray-400 hover:text-white transition-colors"}
                >
                  Futures
                </button>
                <button
                  onClick={() => setTradingMode('options')}
                  className={tradingMode === 'options' ? "text-trade-green font-semibold" : "text-gray-400 hover:text-white transition-colors"}
                >
                  Options
                </button>
              </nav>
            </div>

            {/* Right Side Actions */}
            <div className="flex items-center gap-3">
              <div className="hidden md:flex items-center gap-2 text-xs bg-dark-hover px-3 py-1.5 rounded-lg">
                <div className="w-2 h-2 bg-trade-green rounded-full animate-pulse"></div>
                <span className="text-gray-400">Live</span>
              </div>
              <button
                onClick={() => setShowWallet(true)}
                className="p-2 hover:bg-dark-hover rounded-lg transition-colors"
              >
                <Wallet className="w-5 h-5 text-gray-400" />
              </button>
              <button
                onClick={() => setShowNotifications(true)}
                className="p-2 hover:bg-dark-hover rounded-lg transition-colors relative"
              >
                <Bell className="w-5 h-5 text-gray-400" />
                <span className="absolute top-1 right-1 w-2 h-2 bg-trade-red rounded-full"></span>
              </button>
              <button
                onClick={() => setShowProfile(true)}
                className="p-2 hover:bg-dark-hover rounded-lg transition-colors"
              >
                <User className="w-5 h-5 text-gray-400" />
              </button>
              <button
                onClick={() => setShowSettings(true)}
                className="p-2 hover:bg-dark-hover rounded-lg transition-colors"
              >
                <Settings className="w-5 h-5 text-gray-400" />
              </button>
            </div>
          </div>
        </div>

        {/* Market Ticker Scrollbar */}
        <MarketTicker />
      </header>

      {/* Main Trading Interface */}
      <div className="flex-1 flex flex-col overflow-hidden">
        {/* Symbol and Timeframe Bar */}
        <div className="bg-dark-card border-b border-dark-border px-4 py-2">
          <div className="flex items-center justify-between">
            {/* Symbol Info */}
            <div className="flex items-center gap-4">
              {/* Symbol Selector */}
              <div className="relative group">
                <button className="flex items-center gap-2 px-3 py-2 hover:bg-dark-hover rounded-lg transition-colors">
                  <span className="text-xl font-bold">{selectedSymbol}/USDT</span>
                  <ChevronDown className="w-4 h-4 text-gray-400" />
                </button>

                {/* Dropdown */}
                <div className="absolute left-0 top-full mt-1 bg-dark-card border border-dark-border rounded-lg shadow-xl opacity-0 invisible group-hover:opacity-100 group-hover:visible transition-all z-50 min-w-[200px]">
                  <div className="p-2">
                    <div className="text-xs text-gray-400 px-2 py-1 mb-1">Select Symbol</div>
                    {symbols.map(symbol => (
                      <button
                        key={symbol}
                        onClick={() => setSelectedSymbol(symbol)}
                        className={`w-full text-left px-3 py-2 rounded-lg transition-all ${
                          selectedSymbol === symbol
                            ? 'bg-trade-green text-white font-semibold'
                            : 'text-gray-300 hover:bg-dark-hover'
                        }`}
                      >
                        {symbol}/USDT
                      </button>
                    ))}
                  </div>
                </div>
              </div>

              {/* Current Price */}
              {currentPrice && (
                <div className="flex items-center gap-4">
                  <div>
                    <div className="text-2xl font-bold text-trade-green">
                      ${currentPrice.toLocaleString(undefined, {
                        minimumFractionDigits: 2,
                        maximumFractionDigits: 2
                      })}
                    </div>
                    <div className={`text-sm ${priceChange >= 0 ? 'text-trade-green' : 'text-trade-red'}`}>
                      {priceChange >= 0 ? '+' : ''}{priceChange.toFixed(2)}%
                    </div>
                  </div>
                </div>
              )}
            </div>

            {/* Timeframe Selector */}
            <div className="flex items-center gap-2">
              {timeframes.map(tf => (
                <button
                  key={tf.value}
                  onClick={() => setTimeframe(tf.value)}
                  className={`px-3 py-1.5 rounded-lg text-sm font-medium transition-all ${
                    timeframe === tf.value
                      ? 'bg-trade-green text-dark-bg font-bold'
                      : 'bg-transparent text-gray-400 hover:text-white hover:bg-dark-hover'
                  }`}
                >
                  {tf.label}
                </button>
              ))}
            </div>
          </div>
        </div>

        {/* Main Content Grid */}
        <div className="flex-1 flex flex-col overflow-hidden">
          {/* Additional Dashboard Panels */}
          <div className="grid grid-cols-3 gap-4 p-4 border-b border-dark-border">
            <MarketOverviewPanel
              symbol={selectedSymbol}
              currentPrice={currentPrice}
              priceChange={priceChange}
              ohlcvData={ohlcvData}
            />
            <TopMovers />
            <TradingSignals symbol={selectedSymbol} window={timeframe} />
          </div>

          {/* Main Trading Grid */}
          <div className="flex-1 grid grid-cols-12 gap-0 overflow-hidden">
            {/* Left Side - Order Book */}
            <div className="col-span-2 border-r border-dark-border overflow-y-auto">
              <OrderBook symbol={selectedSymbol} window={timeframe} />
            </div>

            {/* Center - Chart and Market Stats */}
            <div className="col-span-7 flex flex-col overflow-y-auto">
              {/* Market Stats */}
              <div className="p-4 border-b border-dark-border">
                <MarketStats symbol={selectedSymbol} window={timeframe} />
              </div>

              {/* Main Chart */}
              <div className="flex-1 p-4">
                {loading ? (
                  <div className="h-full flex items-center justify-center">
                    <div className="text-center">
                      <div className="inline-block w-12 h-12 border-4 border-trade-green border-t-transparent rounded-full animate-spin mb-4"></div>
                      <p className="text-gray-400">Loading chart data...</p>
                    </div>
                  </div>
                ) : (
                  <ProfessionalChart
                    key={`${selectedSymbol}-${timeframe}`}
                    data={ohlcvData}
                    symbol={selectedSymbol}
                    indicators={showIndicators ? indicatorsData : []}
                  />
                )}
              </div>

            {/* Volume and RSI Charts */}
            {showIndicators && (
              <div className="grid grid-cols-2 gap-4 p-4 border-t border-dark-border">
                <div className="bg-dark-card rounded-lg p-4 border border-dark-border">
                  <ApexVolumeChart data={ohlcvData} symbol={selectedSymbol} />
                </div>
                <div className="bg-dark-card rounded-lg p-4 border border-dark-border">
                  <ApexRSIChart indicators={indicatorsData} />
                </div>
              </div>
            )}
          </div>

          {/* Right Side - Trades and Trading Panel */}
          <div className="col-span-3 border-l border-dark-border overflow-y-auto">
            <div className="grid grid-rows-2 h-full">
              {/* Recent Trades */}
              <div className="border-b border-dark-border overflow-y-auto">
                <RecentTrades symbol={selectedSymbol} window={timeframe} />
              </div>

              {/* Trading Panel */}
              <div className="overflow-y-auto">
                <TradingPanel symbol={selectedSymbol} window={timeframe} />
              </div>
            </div>
          </div>
        </div>
        </div>
      </div>

      {/* Bottom Status Bar */}
      <footer className="bg-dark-card border-t border-dark-border py-2 px-4">
        <div className="flex items-center justify-between text-xs text-gray-500">
          <div className="flex items-center gap-4">
            <span>© 2025 Crypto Viz</span>
            <span>•</span>
            <span>Real-time Market Data</span>
            <span>•</span>
            <span>Powered by Spark & TimescaleDB</span>
          </div>
          <div className="flex items-center gap-2">
            <div className="w-2 h-2 bg-trade-green rounded-full animate-pulse"></div>
            <span>Connected</span>
          </div>
        </div>
      </footer>

      {/* Modals */}
      <SettingsModal isOpen={showSettings} onClose={() => setShowSettings(false)} />
      <NotificationsPanel isOpen={showNotifications} onClose={() => setShowNotifications(false)} />
      <WalletPanel isOpen={showWallet} onClose={() => setShowWallet(false)} />
      <ProfilePanel isOpen={showProfile} onClose={() => setShowProfile(false)} />
    </div>
  );
}
