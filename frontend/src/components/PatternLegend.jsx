import React from 'react';
import { TrendingUp, TrendingDown, Minus } from 'lucide-react';

export default function PatternLegend({ patterns, data }) {
  if (!patterns || Object.keys(patterns).length === 0) {
    return null;
  }

  // Grouper les patterns par type
  const patternsByType = { bullish: [], bearish: [], neutral: [] };
  const patternCounts = {};

  Object.entries(patterns).forEach(([index, patternList]) => {
    patternList.forEach(pattern => {
      patternsByType[pattern.type].push({
        ...pattern,
        index: parseInt(index),
        candle: data[parseInt(index)]
      });

      patternCounts[pattern.name] = (patternCounts[pattern.name] || 0) + 1;
    });
  });

  // Trier les patterns par fréquence
  const sortedPatterns = Object.entries(patternCounts)
    .sort((a, b) => b[1] - a[1])
    .slice(0, 10); // Top 10

  const getPatternType = (patternName) => {
    const allPatterns = [...patternsByType.bullish, ...patternsByType.bearish, ...patternsByType.neutral];
    return allPatterns.find(p => p.name === patternName)?.type || 'neutral';
  };

  const getIcon = (type) => {
    switch(type) {
      case 'bullish': return <TrendingUp className="w-4 h-4" />;
      case 'bearish': return <TrendingDown className="w-4 h-4" />;
      default: return <Minus className="w-4 h-4" />;
    }
  };

  const getColorClass = (type) => {
    switch(type) {
      case 'bullish': return 'text-trade-green bg-trade-green/10 border-trade-green/20';
      case 'bearish': return 'text-trade-red bg-trade-red/10 border-trade-red/20';
      default: return 'text-green-400 bg-green-400/10 border-green-400/20';
    }
  };

  return (
    <div className="bg-dark-card rounded-lg p-4 border border-dark-border">
      <div className="flex items-center gap-2 mb-4">
        <h3 className="text-sm font-bold text-white">Pattern Recognition</h3>
        <span className="px-2 py-0.5 bg-trade-green/20 text-trade-green text-xs font-bold rounded">
          {Object.values(patternCounts).reduce((a, b) => a + b, 0)} detected
        </span>
      </div>

      <div className="space-y-2">
        {sortedPatterns.map(([patternName, count]) => {
          const type = getPatternType(patternName);
          return (
            <div
              key={patternName}
              className={`flex items-center justify-between p-2 rounded-lg border ${getColorClass(type)}`}
            >
              <div className="flex items-center gap-2">
                {getIcon(type)}
                <span className="text-sm font-medium">{patternName}</span>
              </div>
              <div className="flex items-center gap-3">
                <span className="text-xs font-bold px-2 py-1 bg-dark-bg/50 rounded">
                  ×{count}
                </span>
              </div>
            </div>
          );
        })}
      </div>

      {/* Statistiques */}
      <div className="mt-4 pt-4 border-t border-dark-border grid grid-cols-3 gap-2">
        <div className="text-center">
          <div className="text-xs text-gray-400 mb-1">Bullish</div>
          <div className="text-lg font-bold text-trade-green">
            {patternsByType.bullish.length}
          </div>
        </div>
        <div className="text-center">
          <div className="text-xs text-gray-400 mb-1">Bearish</div>
          <div className="text-lg font-bold text-trade-red">
            {patternsByType.bearish.length}
          </div>
        </div>
        <div className="text-center">
          <div className="text-xs text-gray-400 mb-1">Neutral</div>
          <div className="text-lg font-bold text-green-400">
            {patternsByType.neutral.length}
          </div>
        </div>
      </div>

      {/* Description des patterns les plus importants */}
      <div className="mt-4 pt-4 border-t border-dark-border">
        <div className="text-xs text-gray-400 mb-2">Pattern Descriptions:</div>
        <div className="space-y-1 text-xs text-gray-500">
          <div><strong className="text-trade-green">Hammer:</strong> Bullish reversal at bottom</div>
          <div><strong className="text-trade-red">Hanging Man:</strong> Bearish reversal at top</div>
          <div><strong className="text-trade-green">Bullish Engulfing:</strong> Strong buy signal</div>
          <div><strong className="text-trade-red">Bearish Engulfing:</strong> Strong sell signal</div>
          <div><strong className="text-green-400">Doji:</strong> Market indecision</div>
        </div>
      </div>
    </div>
  );
}
