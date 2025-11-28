import React, { useEffect, useState } from 'react';
import { AlertTriangle, TrendingUp, TrendingDown, Activity } from 'lucide-react';

const API_URL = import.meta.env.VITE_API_URL || 'http://localhost:8000';

export default function TradingSignals({ symbol, window }) {
  const [signals, setSignals] = useState([]);

  useEffect(() => {
    const fetchSignals = async () => {
      try {
        const response = await fetch(
          `${API_URL}/indicators?symbol=${symbol}&window=${encodeURIComponent(window)}&limit=1`
        );
        const data = await response.json();
        const items = data.items || [];

        if (items.length > 0) {
          const latest = items[0];
          const newSignals = [];

          // RSI signals
          if (latest.rsi14 && !isNaN(latest.rsi14)) {
            if (latest.rsi14 < 30) {
              newSignals.push({
                type: 'buy',
                indicator: 'RSI',
                message: `RSI oversold (${latest.rsi14.toFixed(2)})`,
                strength: 'strong',
              });
            } else if (latest.rsi14 > 70) {
              newSignals.push({
                type: 'sell',
                indicator: 'RSI',
                message: `RSI overbought (${latest.rsi14.toFixed(2)})`,
                strength: 'strong',
              });
            } else if (latest.rsi14 >= 30 && latest.rsi14 < 40) {
              newSignals.push({
                type: 'neutral',
                indicator: 'RSI',
                message: `RSI neutre-bas (${latest.rsi14.toFixed(2)})`,
                strength: 'weak',
              });
            } else if (latest.rsi14 > 60 && latest.rsi14 <= 70) {
              newSignals.push({
                type: 'neutral',
                indicator: 'RSI',
                message: `RSI neutre-haut (${latest.rsi14.toFixed(2)})`,
                strength: 'weak',
              });
            }
          }

          // SMA crossover signals
          if (latest.sma20 && latest.sma50) {
            const diff = ((latest.sma20 - latest.sma50) / latest.sma50) * 100;
            if (diff > 0.1) {
              newSignals.push({
                type: 'buy',
                indicator: 'SMA',
                message: `SMA20 > SMA50 (+${diff.toFixed(3)}%)`,
                strength: diff > 1 ? 'strong' : 'medium',
              });
            } else if (diff < -0.1) {
              newSignals.push({
                type: 'sell',
                indicator: 'SMA',
                message: `SMA20 < SMA50 (${diff.toFixed(3)}%)`,
                strength: diff < -1 ? 'strong' : 'medium',
              });
            } else {
              newSignals.push({
                type: 'neutral',
                indicator: 'SMA',
                message: 'SMA20 ≈ SMA50 (Consolidation)',
                strength: 'weak',
              });
            }
          }

          // EMA signals
          if (latest.ema12 && latest.ema26) {
            const emaDiff = ((latest.ema12 - latest.ema26) / latest.ema26) * 100;
            if (emaDiff > 0.01) {
              newSignals.push({
                type: 'buy',
                indicator: 'EMA',
                message: `EMA12 > EMA26 (+${emaDiff.toFixed(4)}%)`,
                strength: emaDiff > 0.1 ? 'medium' : 'weak',
              });
            } else if (emaDiff < -0.01) {
              newSignals.push({
                type: 'sell',
                indicator: 'EMA',
                message: `EMA12 < EMA26 (${emaDiff.toFixed(4)}%)`,
                strength: emaDiff < -0.1 ? 'medium' : 'weak',
              });
            } else {
              newSignals.push({
                type: 'neutral',
                indicator: 'EMA',
                message: 'EMA12 ≈ EMA26 (Neutre)',
                strength: 'weak',
              });
            }
          } else {
            // RSI not available - add informational signal
            newSignals.push({
              type: 'neutral',
              indicator: 'RSI',
              message: 'RSI en cours de calcul...',
              strength: 'weak',
            });
          }

          setSignals(newSignals);
        }
      } catch (error) {
        console.error('Error fetching signals:', error);
      }
    };

    fetchSignals();
    const interval = setInterval(fetchSignals, 20000); // Refresh every 20s
    return () => clearInterval(interval);
  }, [symbol, window]);

  const getSignalColor = (type) => {
    if (type === 'buy') return 'text-trade-green';
    if (type === 'sell') return 'text-trade-red';
    return 'text-gray-400';  // neutral
  };

  const getSignalIcon = (type) => {
    if (type === 'buy') return TrendingUp;
    if (type === 'sell') return TrendingDown;
    return Activity;  // neutral
  };

  const getStrengthBadge = (strength) => {
    const colors = {
      strong: 'bg-trade-green text-dark-bg',
      medium: 'bg-blue-500 text-white',
      weak: 'bg-gray-500 text-white',
    };
    return colors[strength] || colors.weak;
  };

  return (
    <div className="bg-dark-card border border-dark-border rounded-lg p-4">
      <div className="flex items-center gap-2 mb-4">
        <Activity className="w-5 h-5 text-trade-green" />
        <h3 className="font-bold text-lg">Signaux de Trading</h3>
      </div>

      {signals.length === 0 ? (
        <div className="text-center py-6 text-gray-500">
          <AlertTriangle className="w-8 h-8 mx-auto mb-2 opacity-50" />
          <p className="text-sm">Aucun signal détecté</p>
        </div>
      ) : (
        <div className="space-y-3">
          {signals.map((signal, idx) => {
            const Icon = getSignalIcon(signal.type);
            return (
              <div
                key={idx}
                className="flex items-start gap-3 p-3 bg-dark-bg rounded-lg border border-dark-border hover:border-trade-green/30 transition-colors"
              >
                <Icon className={`w-5 h-5 mt-0.5 ${getSignalColor(signal.type)}`} />
                <div className="flex-1">
                  <div className="flex items-center gap-2 mb-1">
                    <span className="text-xs font-mono text-gray-400">
                      {signal.indicator}
                    </span>
                    <span
                      className={`text-xs px-2 py-0.5 rounded-full ${getStrengthBadge(
                        signal.strength
                      )}`}
                    >
                      {signal.strength.toUpperCase()}
                    </span>
                  </div>
                  <p className={`text-sm font-semibold ${getSignalColor(signal.type)}`}>
                    {signal.type === 'buy' ? '📈 ACHAT' : signal.type === 'sell' ? '📉 VENTE' : '⚖️ NEUTRE'}
                  </p>
                  <p className="text-xs text-gray-400 mt-1">{signal.message}</p>
                </div>
              </div>
            );
          })}
        </div>
      )}
    </div>
  );
}
