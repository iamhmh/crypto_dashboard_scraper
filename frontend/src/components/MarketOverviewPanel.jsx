import React from 'react';
import { TrendingUp, TrendingDown, DollarSign, Activity, Zap } from 'lucide-react';

export default function MarketOverviewPanel({ symbol, currentPrice, priceChange, ohlcvData }) {
  const calculateStats = () => {
    if (!ohlcvData || ohlcvData.length === 0) {
      return { high24h: 0, low24h: 0, volume24h: 0, avgVolume: 0 };
    }

    const high24h = Math.max(...ohlcvData.map((d) => d.high));
    const low24h = Math.min(...ohlcvData.map((d) => d.low));
    // Filter out NaN values before summing
    const validVolumes = ohlcvData.filter((d) => d.volume && !isNaN(d.volume)).map((d) => d.volume);
    const volume24h = validVolumes.length > 0 ? validVolumes.reduce((sum, v) => sum + v, 0) : 0;
    const avgVolume = validVolumes.length > 0 ? volume24h / validVolumes.length : 0;

    return { high24h, low24h, volume24h, avgVolume };
  };

  const stats = calculateStats();

  const StatCard = ({ icon: Icon, label, value, color = 'text-white', subValue = null }) => (
    <div className="bg-dark-bg border border-dark-border rounded-lg p-4 hover:border-trade-green/30 transition-colors">
      <div className="flex items-center gap-2 mb-2">
        <Icon className={`w-4 h-4 ${color}`} />
        <span className="text-xs text-gray-400 uppercase">{label}</span>
      </div>
      <div className={`text-xl font-bold ${color}`}>{value}</div>
      {subValue && <div className="text-xs text-gray-500 mt-1">{subValue}</div>}
    </div>
  );

  return (
    <div className="bg-dark-card border border-dark-border rounded-lg p-4">
      <div className="flex items-center gap-2 mb-4">
        <Activity className="w-5 h-5 text-trade-green" />
        <h3 className="font-bold text-lg">Aperçu du Marché</h3>
      </div>

      <div className="grid grid-cols-2 md:grid-cols-3 gap-3">
        <StatCard
          icon={DollarSign}
          label="Prix Actuel"
          value={`$${currentPrice?.toLocaleString(undefined, {
            minimumFractionDigits: 2,
            maximumFractionDigits: 2,
          }) || '0.00'}`}
          color={priceChange >= 0 ? 'text-trade-green' : 'text-trade-red'}
          subValue={`${priceChange >= 0 ? '+' : ''}${priceChange?.toFixed(2) || '0.00'}%`}
        />

        <StatCard
          icon={TrendingUp}
          label="Plus Haut 24h"
          value={`$${stats.high24h.toLocaleString(undefined, {
            minimumFractionDigits: 2,
            maximumFractionDigits: 2,
          })}`}
          color="text-trade-green"
        />

        <StatCard
          icon={TrendingDown}
          label="Plus Bas 24h"
          value={`$${stats.low24h.toLocaleString(undefined, {
            minimumFractionDigits: 2,
            maximumFractionDigits: 2,
          })}`}
          color="text-trade-red"
        />

        <StatCard
          icon={Activity}
          label="Volume 24h"
          value={`$${(stats.volume24h / 1000000).toFixed(2)}M`}
          color="text-trade-green"
        />

        <StatCard
          icon={Zap}
          label="Volume Moyen"
          value={`$${(stats.avgVolume / 1000).toFixed(1)}K`}
          color="text-blue-400"
        />

        <StatCard
          icon={Activity}
          label="Symbole"
          value={symbol}
          color="text-white"
          subValue="USDT Pair"
        />
      </div>
    </div>
  );
}
