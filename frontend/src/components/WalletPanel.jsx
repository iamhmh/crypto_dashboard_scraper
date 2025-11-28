import React from 'react';
import { X, Wallet, TrendingUp, ArrowUpRight, ArrowDownRight } from 'lucide-react';

export default function WalletPanel({ isOpen, onClose }) {
  if (!isOpen) return null;

  const assets = [
    { symbol: 'BTC', amount: 0.5234, value: 45890, change: 2.34 },
    { symbol: 'ETH', amount: 12.45, value: 32100, change: -1.23 },
    { symbol: 'USDT', amount: 15000, value: 15000, change: 0 },
  ];

  const totalValue = assets.reduce((sum, a) => sum + a.value, 0);

  return (
    <div className="fixed inset-0 bg-black bg-opacity-50 z-50 flex items-center justify-center">
      <div className="bg-dark-card border border-dark-border rounded-lg w-full max-w-lg mx-4 max-h-[80vh] overflow-hidden flex flex-col">
        {/* Header */}
        <div className="flex items-center justify-between p-4 border-b border-dark-border">
          <div className="flex items-center gap-2">
            <Wallet className="w-5 h-5 text-trade-green" />
            <h2 className="text-xl font-bold">Portefeuille</h2>
          </div>
          <button
            onClick={onClose}
            className="p-2 hover:bg-dark-hover rounded-lg transition-colors"
          >
            <X className="w-5 h-5" />
          </button>
        </div>

        {/* Total Balance */}
        <div className="p-6 bg-gradient-to-r from-trade-green/10 to-trade-green/10 border-b border-dark-border">
          <div className="text-sm text-gray-400 mb-1">Valeur totale</div>
          <div className="text-3xl font-bold text-trade-green">
            ${totalValue.toLocaleString(undefined, { minimumFractionDigits: 2 })}
          </div>
          <div className="text-sm text-gray-400 mt-2">≈ {totalValue.toFixed(2)} USDT</div>
        </div>

        {/* Assets List */}
        <div className="flex-1 overflow-y-auto p-4">
          <h3 className="text-sm font-semibold text-gray-400 mb-3">MES ACTIFS</h3>
          <div className="space-y-2">
            {assets.map((asset) => (
              <div
                key={asset.symbol}
                className="bg-dark-bg border border-dark-border rounded-lg p-4 hover:bg-dark-hover transition-colors"
              >
                <div className="flex items-center justify-between mb-2">
                  <div className="flex items-center gap-2">
                    <div className="w-8 h-8 bg-trade-green rounded-full flex items-center justify-center font-bold text-dark-bg text-xs">
                      {asset.symbol.substring(0, 2)}
                    </div>
                    <div>
                      <div className="font-semibold">{asset.symbol}</div>
                      <div className="text-xs text-gray-400">{asset.amount}</div>
                    </div>
                  </div>
                  <div className="text-right">
                    <div className="font-semibold">
                      ${asset.value.toLocaleString()}
                    </div>
                    <div
                      className={`text-xs flex items-center gap-1 ${
                        asset.change >= 0 ? 'text-trade-green' : 'text-trade-red'
                      }`}
                    >
                      {asset.change >= 0 ? (
                        <ArrowUpRight className="w-3 h-3" />
                      ) : (
                        <ArrowDownRight className="w-3 h-3" />
                      )}
                      {Math.abs(asset.change).toFixed(2)}%
                    </div>
                  </div>
                </div>
              </div>
            ))}
          </div>
        </div>

        {/* Footer Actions */}
        <div className="p-4 border-t border-dark-border flex gap-2">
          <button className="flex-1 py-3 bg-trade-green hover:bg-opacity-80 rounded-lg font-semibold transition-colors">
            Déposer
          </button>
          <button className="flex-1 py-3 bg-dark-hover hover:bg-dark-border rounded-lg font-semibold transition-colors">
            Retirer
          </button>
        </div>
      </div>
    </div>
  );
}
