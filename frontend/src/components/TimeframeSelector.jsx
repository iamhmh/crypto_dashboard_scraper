import React from 'react';
import { Clock } from 'lucide-react';

const WINDOWS = [
  { value: '1 minute', label: '1m' },
  { value: '5 minutes', label: '5m' },
  { value: '1 hour', label: '1h' },
];

export default function TimeframeSelector({ selected, onChange }) {
  return (
    <div className="card">
      <div className="flex items-center gap-2 mb-4">
        <Clock className="w-4 h-4 text-gray-400" />
        <h3 className="text-sm font-bold text-white">Timeframe</h3>
      </div>

      <div className="grid grid-cols-3 gap-2">
        {WINDOWS.map(({ value, label }) => (
          <button
            key={value}
            onClick={() => onChange(value)}
            className={`
              px-4 py-2 rounded-lg font-medium text-sm
              transition-all duration-200
              ${selected === value
                ? 'bg-trade-green text-white shadow-lg shadow-trade-green/20'
                : 'bg-dark-hover text-gray-300 hover:bg-dark-border'
              }
            `}
          >
            {label}
          </button>
        ))}
      </div>
    </div>
  );
}
