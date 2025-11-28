import React from 'react';
import { X, Moon, Sun, Globe, Bell, TrendingUp } from 'lucide-react';

export default function SettingsModal({ isOpen, onClose }) {
  if (!isOpen) return null;

  return (
    <div className="fixed inset-0 bg-black bg-opacity-50 z-50 flex items-center justify-center">
      <div className="bg-dark-card border border-dark-border rounded-lg w-full max-w-2xl mx-4 max-h-[90vh] overflow-y-auto">
        {/* Header */}
        <div className="flex items-center justify-between p-4 border-b border-dark-border">
          <h2 className="text-xl font-bold">Paramètres</h2>
          <button
            onClick={onClose}
            className="p-2 hover:bg-dark-hover rounded-lg transition-colors"
          >
            <X className="w-5 h-5" />
          </button>
        </div>

        {/* Content */}
        <div className="p-6 space-y-6">
          {/* Appearance */}
          <div>
            <h3 className="text-lg font-semibold mb-3 flex items-center gap-2">
              <Sun className="w-5 h-5 text-trade-green" />
              Apparence
            </h3>
            <div className="space-y-2">
              <label className="flex items-center justify-between p-3 bg-dark-bg rounded-lg">
                <span>Thème sombre</span>
                <input type="checkbox" defaultChecked className="w-5 h-5" />
              </label>
              <label className="flex items-center justify-between p-3 bg-dark-bg rounded-lg">
                <span>Animations</span>
                <input type="checkbox" defaultChecked className="w-5 h-5" />
              </label>
            </div>
          </div>

          {/* Notifications */}
          <div>
            <h3 className="text-lg font-semibold mb-3 flex items-center gap-2">
              <Bell className="w-5 h-5 text-trade-green" />
              Notifications
            </h3>
            <div className="space-y-2">
              <label className="flex items-center justify-between p-3 bg-dark-bg rounded-lg">
                <span>Alertes de prix</span>
                <input type="checkbox" defaultChecked className="w-5 h-5" />
              </label>
              <label className="flex items-center justify-between p-3 bg-dark-bg rounded-lg">
                <span>Signaux de trading</span>
                <input type="checkbox" className="w-5 h-5" />
              </label>
            </div>
          </div>

          {/* Trading */}
          <div>
            <h3 className="text-lg font-semibold mb-3 flex items-center gap-2">
              <TrendingUp className="w-5 h-5 text-trade-green" />
              Trading
            </h3>
            <div className="space-y-2">
              <label className="flex items-center justify-between p-3 bg-dark-bg rounded-lg">
                <span>Confirmation des ordres</span>
                <input type="checkbox" defaultChecked className="w-5 h-5" />
              </label>
              <label className="flex items-center justify-between p-3 bg-dark-bg rounded-lg">
                <span>Afficher les volumes</span>
                <input type="checkbox" defaultChecked className="w-5 h-5" />
              </label>
            </div>
          </div>

          {/* Language */}
          <div>
            <h3 className="text-lg font-semibold mb-3 flex items-center gap-2">
              <Globe className="w-5 h-5 text-trade-green" />
              Langue
            </h3>
            <select className="w-full p-3 bg-dark-bg border border-dark-border rounded-lg text-white">
              <option>Français</option>
              <option>English</option>
              <option>Español</option>
              <option>Deutsch</option>
            </select>
          </div>
        </div>

        {/* Footer */}
        <div className="flex items-center justify-end gap-3 p-4 border-t border-dark-border">
          <button
            onClick={onClose}
            className="px-4 py-2 bg-dark-hover hover:bg-dark-border rounded-lg transition-colors"
          >
            Annuler
          </button>
          <button
            onClick={onClose}
            className="px-4 py-2 bg-trade-green hover:bg-opacity-80 rounded-lg transition-colors font-semibold"
          >
            Sauvegarder
          </button>
        </div>
      </div>
    </div>
  );
}
