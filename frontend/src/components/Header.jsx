import React from 'react';
import { Activity, TrendingUp } from 'lucide-react';

export default function Header() {
  return (
    <header className="bg-dark-card border-b border-dark-border sticky top-0 z-50">
      <div className="px-6 py-4">
        <div className="flex items-center justify-between">
          <div className="flex items-center gap-3">
            <div className="flex items-center justify-center w-10 h-10 bg-trade-green rounded-lg">
              <Activity className="w-6 h-6 text-white" />
            </div>
            <div>
              <h1 className="text-xl font-bold text-white">Crypto Analysis Dashboard</h1>
              <p className="text-xs text-gray-400">Real-time market analysis</p>
            </div>
          </div>

          <div className="flex items-center gap-4">
            <div className="hidden md:flex items-center gap-2 px-4 py-2 bg-dark-hover rounded-lg">
              <div className="w-2 h-2 bg-trade-green rounded-full animate-pulse"></div>
              <span className="text-sm text-gray-300">Live</span>
            </div>

            <div className="flex items-center gap-2 px-4 py-2 bg-dark-hover rounded-lg">
              <TrendingUp className="w-4 h-4 text-trade-green" />
              <span className="text-sm font-medium text-white">Markets</span>
            </div>
          </div>
        </div>
      </div>
    </header>
  );
}
