import React from 'react';
import { X, User, Mail, Shield, CreditCard } from 'lucide-react';

export default function ProfilePanel({ isOpen, onClose }) {
  if (!isOpen) return null;

  return (
    <div className="fixed inset-0 bg-black bg-opacity-50 z-50 flex items-center justify-center">
      <div className="bg-dark-card border border-dark-border rounded-lg w-full max-w-md mx-4 max-h-[80vh] overflow-y-auto">
        {/* Header */}
        <div className="flex items-center justify-between p-4 border-b border-dark-border">
          <div className="flex items-center gap-2">
            <User className="w-5 h-5 text-trade-green" />
            <h2 className="text-xl font-bold">Mon Profil</h2>
          </div>
          <button
            onClick={onClose}
            className="p-2 hover:bg-dark-hover rounded-lg transition-colors"
          >
            <X className="w-5 h-5" />
          </button>
        </div>

        {/* Profile Info */}
        <div className="p-6">
          <div className="flex items-center gap-4 mb-6">
            <div className="w-20 h-20 bg-gradient-to-br from-trade-green to-trade-green rounded-full flex items-center justify-center text-3xl font-bold">
              JD
            </div>
            <div>
              <h3 className="text-xl font-bold">John Doe</h3>
              <p className="text-sm text-gray-400">Membre depuis 2025</p>
              <div className="mt-1 flex items-center gap-2">
                <Shield className="w-4 h-4 text-trade-green" />
                <span className="text-xs text-trade-green font-semibold">Vérifié</span>
              </div>
            </div>
          </div>

          {/* Account Details */}
          <div className="space-y-3">
            <div className="bg-dark-bg rounded-lg p-4">
              <div className="flex items-center gap-3 mb-2">
                <Mail className="w-5 h-5 text-gray-400" />
                <span className="text-sm text-gray-400">Email</span>
              </div>
              <p className="text-white pl-8">john.doe@example.com</p>
            </div>

            <div className="bg-dark-bg rounded-lg p-4">
              <div className="flex items-center gap-3 mb-2">
                <User className="w-5 h-5 text-gray-400" />
                <span className="text-sm text-gray-400">ID Utilisateur</span>
              </div>
              <p className="text-white pl-8 font-mono">USR-2025-4891</p>
            </div>

            <div className="bg-dark-bg rounded-lg p-4">
              <div className="flex items-center gap-3 mb-2">
                <Shield className="w-5 h-5 text-gray-400" />
                <span className="text-sm text-gray-400">Niveau de sécurité</span>
              </div>
              <div className="pl-8">
                <div className="flex items-center gap-2 mb-2">
                  <div className="flex-1 h-2 bg-dark-border rounded-full overflow-hidden">
                    <div className="h-full w-3/4 bg-trade-green"></div>
                  </div>
                  <span className="text-sm text-trade-green font-semibold">Élevé</span>
                </div>
                <p className="text-xs text-gray-400">2FA activé, Email vérifié</p>
              </div>
            </div>

            <div className="bg-dark-bg rounded-lg p-4">
              <div className="flex items-center gap-3 mb-2">
                <CreditCard className="w-5 h-5 text-gray-400" />
                <span className="text-sm text-gray-400">Méthodes de paiement</span>
              </div>
              <p className="text-white pl-8">2 cartes enregistrées</p>
            </div>
          </div>
        </div>

        {/* Footer */}
        <div className="p-4 border-t border-dark-border space-y-2">
          <button className="w-full py-3 bg-trade-green text-dark-bg hover:bg-opacity-80 rounded-lg font-semibold transition-colors">
            Modifier le profil
          </button>
          <button
            onClick={onClose}
            className="w-full py-3 bg-dark-hover hover:bg-dark-border rounded-lg font-semibold transition-colors"
          >
            Fermer
          </button>
        </div>
      </div>
    </div>
  );
}
