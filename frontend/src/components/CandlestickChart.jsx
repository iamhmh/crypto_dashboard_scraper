import React, { useMemo } from 'react';
import {
  AreaChart,
  Area,
  XAxis,
  YAxis,
  CartesianGrid,
  Tooltip,
  ResponsiveContainer,
} from 'recharts';
import { format } from 'date-fns';

export default function CandlestickChart({ data, symbol }) {
  const chartData = useMemo(() => {
    if (!data || !data.length) return [];

    return data.map(item => {
      const isUp = item.close >= item.open;
      return {
        ts: new Date(item.ts).getTime(),
        open: item.open,
        close: item.close,
        high: item.high,
        low: item.low,
        change: item.close - item.open,
        isUp,
      };
    });
  }, [data]);

  // Calculate Y-axis domain with padding - zoom on actual variation
  const yDomain = useMemo(() => {
    if (!data || data.length === 0) return ['dataMin', 'dataMax'];

    const allHighs = data.map(d => d.high).filter(v => v != null);
    const allLows = data.map(d => d.low).filter(v => v != null);

    if (allHighs.length === 0 || allLows.length === 0) return ['dataMin', 'dataMax'];

    const min = Math.min(...allLows);
    const max = Math.max(...allHighs);
    const range = max - min;

    // Toujours ajouter au minimum 2% de padding pour voir les variations
    const padding = Math.max(range * 0.5, (min + max) / 2 * 0.02);

    const domain = [min - padding, max + padding];
    console.log('CandlestickChart yDomain:', domain, 'min:', min, 'max:', max, 'range:', range);
    return domain;
  }, [data]);

  const CustomTooltip = ({ active, payload }) => {
    if (!active || !payload || !payload.length) return null;

    const data = payload[0].payload;
    return (
      <div className="bg-dark-card border border-dark-border rounded-lg p-3 shadow-xl">
        <p className="text-xs text-gray-400 mb-2">
          {format(data.ts, 'MMM dd, HH:mm')}
        </p>
        <div className="space-y-1 text-xs">
          <div className="flex justify-between gap-4">
            <span className="text-gray-400">Open:</span>
            <span className="text-white font-bold">${data.open.toFixed(2)}</span>
          </div>
          <div className="flex justify-between gap-4">
            <span className="text-gray-400">High:</span>
            <span className="text-trade-green font-bold">${data.high.toFixed(2)}</span>
          </div>
          <div className="flex justify-between gap-4">
            <span className="text-gray-400">Low:</span>
            <span className="text-trade-red font-bold">${data.low.toFixed(2)}</span>
          </div>
          <div className="flex justify-between gap-4">
            <span className="text-gray-400">Close:</span>
            <span className="text-white font-bold">${data.close.toFixed(2)}</span>
          </div>
          <div className="flex justify-between gap-4 pt-1 border-t border-dark-border">
            <span className="text-gray-400">Change:</span>
            <span className="text-text-trade-green font-bold">${data.close.toFixed(2)}</span>
          </div>
          <div className="flex justify-between gap-4 pt-1 border-t border-dark-border">
            <span className="text-gray-400">Change:</span>
            <span className={`font-bold ${data.isUp ? 'text-trade-green' : 'text-trade-red'}`}>
              {data.isUp ? '+' : ''}{data.change.toFixed(2)}
            </span>
          </div>
        </div>
      </div>
    );
  };

  if (!chartData.length) {
    return (
      <div className="h-full flex items-center justify-center text-gray-500">
        <p>No data available</p>
      </div>
    );
  }

  return (
    <ResponsiveContainer width="100%" height="100%">
      <AreaChart data={chartData} margin={{ top: 10, right: 30, left: 0, bottom: 0 }}>
        <defs>
          <linearGradient id="colorHigh" x1="0" y1="0" x2="0" y2="1">
            <stop offset="5%" stopColor="#0ecb81" stopOpacity={0.3} />
            <stop offset="95%" stopColor="#0ecb81" stopOpacity={0.05} />
          </linearGradient>
          <linearGradient id="colorLow" x1="0" y1="0" x2="0" y2="1">
            <stop offset="5%" stopColor="#f6465d" stopOpacity={0.05} />
            <stop offset="95%" stopColor="#f6465d" stopOpacity={0.3} />
          </linearGradient>
        </defs>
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
          domain={yDomain}
          type="number"
        />
        <Tooltip content={<CustomTooltip />} />

        {/* Zone High/Low pour montrer la variation */}
        <Area
          type="monotone"
          dataKey="high"
          stroke="#0ecb81"
          strokeWidth={1}
          fill="url(#colorHigh)"
          dot={false}
        />
        <Area
          type="monotone"
          dataKey="low"
          stroke="#f6465d"
          strokeWidth={1}
          fill="url(#colorLow)"
          dot={false}
        />
        {/* Ligne de prix de clôture */}
        <Area
          type="monotone"
          dataKey="close"
          stroke="#fcd535"
          strokeWidth={2}
          fill="transparent"
          dot={false}
        />
      </AreaChart>
    </ResponsiveContainer>
  );
}
