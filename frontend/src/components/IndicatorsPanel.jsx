import React, { useMemo } from 'react';
import { useIndicators } from '../hooks/useCryptoData';
import {
  LineChart,
  Line,
  XAxis,
  YAxis,
  CartesianGrid,
  Tooltip,
  ResponsiveContainer,
  ReferenceLine,
  Legend,
} from 'recharts';
import { format } from 'date-fns';

export default function IndicatorsPanel({ symbol, window }) {
  const { indicators, loading } = useIndicators(symbol, window, 100);

  const chartData = useMemo(() => {
    if (!indicators.length) return [];

    return indicators.map(item => ({
      ts: new Date(item.ts).getTime(),
      rsi: item.rsi14,
      sma20: item.sma20,
      sma50: item.sma50,
      ema12: item.ema12,
      ema26: item.ema26,
    }));
  }, [indicators]);

  // Calculate Y-axis domain for moving averages
  const maDomain = useMemo(() => {
    if (!chartData || chartData.length === 0) return ['dataMin', 'dataMax'];

    let min = Infinity;
    let max = -Infinity;

    chartData.forEach(point => {
      ['sma20', 'sma50', 'ema12', 'ema26'].forEach(key => {
        const value = point[key];
        if (value != null && !isNaN(value)) {
          min = Math.min(min, value);
          max = Math.max(max, value);
        }
      });
    });

    if (min === Infinity || max === -Infinity) return ['dataMin', 'dataMax'];

    const range = max - min;
    // Toujours ajouter au minimum 2% de padding pour voir les variations
    const padding = Math.max(range * 0.5, (min + max) / 2 * 0.02);

    return [min - padding, max + padding];
  }, [chartData]);

  const CustomTooltip = ({ active, payload, label }) => {
    if (!active || !payload || !payload.length) return null;

    return (
      <div className="bg-dark-card border border-dark-border rounded-lg p-3 shadow-xl">
        <p className="text-xs text-gray-400 mb-2">
          {format(new Date(label), 'MMM dd, HH:mm')}
        </p>
        {payload.map((entry, index) => (
          <div key={index} className="flex items-center justify-between gap-4 mb-1">
            <span className="text-xs font-medium" style={{ color: entry.color }}>
              {entry.name}:
            </span>
            <span className="text-xs font-bold text-white">
              {entry.value?.toFixed(2)}
            </span>
          </div>
        ))}
      </div>
    );
  };

  if (loading) {
    return (
      <div className="grid grid-cols-1 gap-4">
        {[1, 2].map(i => (
          <div key={i} className="card animate-pulse">
            <div className="h-6 bg-dark-hover rounded w-1/4 mb-4"></div>
            <div className="h-48 bg-dark-hover rounded"></div>
          </div>
        ))}
      </div>
    );
  }

  if (!chartData.length) {
    return (
      <div className="card">
        <p className="text-gray-500 text-center py-8">No indicators data available</p>
      </div>
    );
  }

  return (
    <div className="grid grid-cols-1 gap-4">
      {/* RSI Chart */}
      <div className="card">
        <div className="flex items-center justify-between mb-4">
          <h3 className="text-sm font-bold text-white">RSI (14)</h3>
          <div className="flex gap-2 text-xs">
            <span className="px-2 py-1 bg-trade-red bg-opacity-10 text-trade-red rounded">Oversold: 30</span>
            <span className="px-2 py-1 bg-trade-green bg-opacity-10 text-trade-green rounded">Overbought: 70</span>
          </div>
        </div>
        <ResponsiveContainer width="100%" height={200}>
          <LineChart data={chartData} margin={{ top: 5, right: 20, left: 0, bottom: 5 }}>
            <CartesianGrid strokeDasharray="3 3" stroke="#1e2329" />
            <XAxis
              dataKey="ts"
              type="number"
              domain={['dataMin', 'dataMax']}
              tickFormatter={(ts) => format(new Date(ts), 'HH:mm')}
              stroke="#6b7280"
              style={{ fontSize: 11 }}
            />
            <YAxis
              domain={[0, 100]}
              stroke="#6b7280"
              style={{ fontSize: 11 }}
            />
            <Tooltip content={<CustomTooltip />} />
            <ReferenceLine y={70} stroke="#f6465d" strokeDasharray="3 3" />
            <ReferenceLine y={30} stroke="#0ecb81" strokeDasharray="3 3" />
            <ReferenceLine y={50} stroke="#6b7280" strokeDasharray="2 2" />
            <Line
              type="monotone"
              dataKey="rsi"
              stroke="#fcd535"
              strokeWidth={2}
              dot={false}
              name="RSI"
            />
          </LineChart>
        </ResponsiveContainer>
      </div>

      {/* Moving Averages Chart */}
      <div className="card">
        <div className="flex items-center justify-between mb-4">
          <h3 className="text-sm font-bold text-white">Moving Averages</h3>
          <div className="flex gap-2 text-xs">
            <div className="flex items-center gap-1">
              <div className="w-3 h-0.5 bg-trade-green"></div>
              <span className="text-gray-400">SMA20</span>
            </div>
            <div className="flex items-center gap-1">
              <div className="w-3 h-0.5 bg-trade-red"></div>
              <span className="text-gray-400">SMA50</span>
            </div>
            <div className="flex items-center gap-1">
              <div className="w-3 h-0.5 bg-blue-400"></div>
              <span className="text-gray-400">EMA12</span>
            </div>
            <div className="flex items-center gap-1">
              <div className="w-3 h-0.5 bg-purple-400"></div>
              <span className="text-gray-400">EMA26</span>
            </div>
          </div>
        </div>
        <ResponsiveContainer width="100%" height={200}>
          <LineChart data={chartData} margin={{ top: 5, right: 20, left: 0, bottom: 5 }}>
            <CartesianGrid strokeDasharray="3 3" stroke="#1e2329" />
            <XAxis
              dataKey="ts"
              type="number"
              domain={['dataMin', 'dataMax']}
              tickFormatter={(ts) => format(new Date(ts), 'HH:mm')}
              stroke="#6b7280"
              style={{ fontSize: 11 }}
            />
            <YAxis
              stroke="#6b7280"
              style={{ fontSize: 11 }}
              tickFormatter={(value) => `$${value.toFixed(0)}`}
              domain={maDomain}
              allowDataOverflow={false}
              scale="linear"
              type="number"
              includeHidden={false}
            />
            <Tooltip content={<CustomTooltip />} />
            <Legend wrapperStyle={{ fontSize: 11 }} />
            <Line type="monotone" dataKey="sma20" stroke="#0ecb81" strokeWidth={1.5} dot={false} name="SMA 20" />
            <Line type="monotone" dataKey="sma50" stroke="#f6465d" strokeWidth={1.5} dot={false} name="SMA 50" />
            <Line type="monotone" dataKey="ema12" stroke="#3b82f6" strokeWidth={1.5} dot={false} name="EMA 12" />
            <Line type="monotone" dataKey="ema26" stroke="#8b5cf6" strokeWidth={1.5} dot={false} name="EMA 26" />
          </LineChart>
        </ResponsiveContainer>
      </div>
    </div>
  );
}
