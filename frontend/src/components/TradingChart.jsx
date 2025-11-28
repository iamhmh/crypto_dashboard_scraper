import React, { useMemo } from 'react';
import {
  AreaChart,
  Area,
  XAxis,
  YAxis,
  CartesianGrid,
  Tooltip,
  ResponsiveContainer,
  Legend,
  ReferenceLine,
} from 'recharts';
import { format } from 'date-fns';

const COLORS = ['#0ecb81', '#f6465d', '#fcd535', '#3b82f6', '#8b5cf6', '#ec4899'];

export default function TradingChart({ data, symbols, showIndicators = true }) {
  const chartData = useMemo(() => {
    if (!symbols.length || !data) return [];

    // Get all unique timestamps
    const timestampSet = new Set();
    symbols.forEach(symbol => {
      if (data[symbol]) {
        data[symbol].forEach(item => timestampSet.add(item.ts));
      }
    });

    const timestamps = Array.from(timestampSet).sort();

    // Create chart data
    return timestamps.map(ts => {
      const point = { ts, time: new Date(ts).getTime() };
      symbols.forEach(symbol => {
        if (data[symbol]) {
          const item = data[symbol].find(d => d.ts === ts);
          if (item) {
            point[symbol] = item.close;
            point[`${symbol}_open`] = item.open;
            point[`${symbol}_high`] = item.high;
            point[`${symbol}_low`] = item.low;
          }
        }
      });
      return point;
    });
  }, [data, symbols]);

  // Calculate Y-axis domain with padding
  const yDomain = useMemo(() => {
    if (!chartData || chartData.length === 0) return ['dataMin', 'dataMax'];

    let min = Infinity;
    let max = -Infinity;

    chartData.forEach(point => {
      symbols.forEach(symbol => {
        const value = point[symbol];
        if (value != null) {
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
  }, [chartData, symbols]);

  const CustomTooltip = ({ active, payload, label }) => {
    if (!active || !payload || !payload.length) return null;

    return (
      <div className="bg-dark-card border border-dark-border rounded-lg p-3 shadow-xl">
        <p className="text-xs text-gray-400 mb-2">
          {format(new Date(label), 'MMM dd, HH:mm:ss')}
        </p>
        {payload.map((entry, index) => (
          <div key={index} className="flex items-center justify-between gap-4 mb-1">
            <span className="text-xs font-medium" style={{ color: entry.color }}>
              {entry.name}:
            </span>
            <span className="text-xs font-bold text-white">
              ${entry.value?.toFixed(2)}
            </span>
          </div>
        ))}
      </div>
    );
  };

  if (!chartData.length) {
    return (
      <div className="h-full flex items-center justify-center text-gray-500">
        <p>Select cryptocurrencies to compare</p>
      </div>
    );
  }

  return (
    <ResponsiveContainer width="100%" height="100%">
      <AreaChart data={chartData} margin={{ top: 10, right: 30, left: 0, bottom: 0 }}>
        <defs>
          {symbols.map((symbol, index) => (
            <linearGradient key={symbol} id={`gradient-${symbol}`} x1="0" y1="0" x2="0" y2="1">
              <stop offset="5%" stopColor={COLORS[index % COLORS.length]} stopOpacity={0.3} />
              <stop offset="95%" stopColor={COLORS[index % COLORS.length]} stopOpacity={0} />
            </linearGradient>
          ))}
        </defs>
        <CartesianGrid strokeDasharray="3 3" stroke="#1e2329" />
        <XAxis
          dataKey="time"
          type="number"
          domain={['dataMin', 'dataMax']}
          tickFormatter={(ts) => format(new Date(ts), 'HH:mm')}
          stroke="#6b7280"
          style={{ fontSize: 12 }}
        />
        <YAxis
          stroke="#6b7280"
          style={{ fontSize: 12 }}
          tickFormatter={(value) => `$${value.toFixed(0)}`}
          domain={yDomain}
          allowDataOverflow={false}
          scale="linear"
          type="number"
          includeHidden={false}
        />
        <Tooltip content={<CustomTooltip />} />
        <Legend
          wrapperStyle={{ fontSize: 12 }}
          iconType="line"
        />
        {symbols.map((symbol, index) => (
          <Area
            key={symbol}
            type="monotone"
            dataKey={symbol}
            stroke={COLORS[index % COLORS.length]}
            strokeWidth={2}
            fill={`url(#gradient-${symbol})`}
            dot={false}
            activeDot={{ r: 4 }}
          />
        ))}
      </AreaChart>
    </ResponsiveContainer>
  );
}
