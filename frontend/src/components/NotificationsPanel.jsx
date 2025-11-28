import React from 'react';
import { X, Bell, TrendingUp, TrendingDown, AlertTriangle } from 'lucide-react';

const mockNotifications = [
  {
    id: 1,
    type: 'price-alert',
    symbol: 'BTC',
    message: 'Bitcoin a dépassé 88 000 $',
    time: 'Il y a 2 min',
    icon: TrendingUp,
    color: 'text-trade-green',
  },
  {
    id: 2,
    type: 'signal',
    symbol: 'ETH',
    message: 'Signal d\'achat RSI < 30',
    time: 'Il y a 15 min',
    icon: Bell,
    color: 'text-trade-green',
  },
  {
    id: 3,
    type: 'warning',
    symbol: 'BTC',
    message: 'Forte volatilité détectée',
    time: 'Il y a 1h',
    icon: AlertTriangle,
    color: 'text-orange-500',
  },
];

export default function NotificationsPanel({ isOpen, onClose }) {
  if (!isOpen) return null;

  return (
    <div className="fixed inset-0 bg-black bg-opacity-50 z-50 flex items-center justify-center">
      <div className="bg-dark-card border border-dark-border rounded-lg w-full max-w-md mx-4 max-h-[70vh] overflow-hidden flex flex-col">
        {/* Header */}
        <div className="flex items-center justify-between p-4 border-b border-dark-border">
          <div className="flex items-center gap-2">
            <Bell className="w-5 h-5 text-trade-green" />
            <h2 className="text-xl font-bold">Notifications</h2>
            <span className="bg-trade-red text-white text-xs px-2 py-1 rounded-full">
              {mockNotifications.length}
            </span>
          </div>
          <button
            onClick={onClose}
            className="p-2 hover:bg-dark-hover rounded-lg transition-colors"
          >
            <X className="w-5 h-5" />
          </button>
        </div>

        {/* Notifications List */}
        <div className="flex-1 overflow-y-auto">
          {mockNotifications.map((notif) => {
            const Icon = notif.icon;
            return (
              <div
                key={notif.id}
                className="p-4 border-b border-dark-border hover:bg-dark-hover transition-colors cursor-pointer"
              >
                <div className="flex items-start gap-3">
                  <Icon className={`w-5 h-5 ${notif.color} mt-1`} />
                  <div className="flex-1">
                    <div className="flex items-center gap-2 mb-1">
                      <span className="font-semibold">{notif.symbol}</span>
                      <span className="text-xs text-gray-500">{notif.time}</span>
                    </div>
                    <p className="text-sm text-gray-300">{notif.message}</p>
                  </div>
                </div>
              </div>
            );
          })}
        </div>

        {/* Footer */}
        <div className="p-3 border-t border-dark-border">
          <button
            onClick={onClose}
            className="w-full py-2 text-sm text-trade-green hover:bg-dark-hover rounded-lg transition-colors"
          >
            Tout marquer comme lu
          </button>
        </div>
      </div>
    </div>
  );
}
