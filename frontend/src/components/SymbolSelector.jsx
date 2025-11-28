import React from 'react';
import { Check } from 'lucide-react';

export default function SymbolSelector({ symbols = [], selectedSymbols = [], onToggle, maxSelection = 4 }) {
  const handleToggle = (symbol) => {
    if (selectedSymbols.includes(symbol)) {
      onToggle(selectedSymbols.filter(s => s !== symbol));
    } else if (selectedSymbols.length < maxSelection) {
      onToggle([...selectedSymbols, symbol]);
    }
  };

  return (
    <div className="card">
      <div className="flex items-center justify-between mb-4">
        <h3 className="text-sm font-bold text-white">Select Assets</h3>
        <span className="text-xs text-gray-400">
          {selectedSymbols.length}/{maxSelection} selected
        </span>
      </div>

      <div className="grid grid-cols-2 gap-2">
        {symbols.map(symbol => {
          const isSelected = selectedSymbols.includes(symbol);
          const isDisabled = !isSelected && selectedSymbols.length >= maxSelection;

          return (
            <button
              key={symbol}
              onClick={() => handleToggle(symbol)}
              disabled={isDisabled}
              className={`
                relative px-4 py-3 rounded-lg font-medium text-sm
                transition-all duration-200
                ${isSelected
                  ? 'bg-trade-green text-white shadow-lg shadow-trade-green/20'
                  : isDisabled
                  ? 'bg-dark-hover text-gray-600 cursor-not-allowed'
                  : 'bg-dark-hover text-gray-300 hover:bg-dark-border'
                }
              `}
            >
              <div className="flex items-center justify-between">
                <span>{symbol}</span>
                {isSelected && (
                  <Check className="w-4 h-4" />
                )}
              </div>
            </button>
          );
        })}
      </div>

      {selectedSymbols.length > 0 && (
        <div className="mt-4 pt-4 border-t border-dark-border">
          <button
            onClick={() => onToggle([])}
            className="w-full px-4 py-2 bg-dark-hover hover:bg-dark-border text-gray-300 rounded-lg text-sm transition-colors"
          >
            Clear Selection
          </button>
        </div>
      )}
    </div>
  );
}
