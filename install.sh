#!/bin/bash

# Script d'installation et de démarrage de la plateforme de trading

echo "🚀 Installation de la Plateforme de Trading Crypto"
echo "=================================================="

# Couleurs pour les messages
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Fonction pour afficher les messages
log_info() {
    echo -e "${GREEN}✓${NC} $1"
}

log_warning() {
    echo -e "${YELLOW}⚠${NC} $1"
}

log_error() {
    echo -e "${RED}✗${NC} $1"
}

# Vérifier les prérequis
echo ""
echo "📋 Vérification des prérequis..."

# Vérifier Node.js
if command -v node &> /dev/null; then
    NODE_VERSION=$(node -v)
    log_info "Node.js détecté: $NODE_VERSION"
else
    log_error "Node.js n'est pas installé. Veuillez installer Node.js 18+"
    exit 1
fi

# Vérifier npm
if command -v npm &> /dev/null; then
    NPM_VERSION=$(npm -v)
    log_info "npm détecté: $NPM_VERSION"
else
    log_error "npm n'est pas installé"
    exit 1
fi

# Vérifier Docker
if command -v docker &> /dev/null; then
    DOCKER_VERSION=$(docker -v)
    log_info "Docker détecté: $DOCKER_VERSION"
else
    log_warning "Docker n'est pas détecté. L'infrastructure ne pourra pas être démarrée."
fi

# Vérifier Python
if command -v python3 &> /dev/null; then
    PYTHON_VERSION=$(python3 --version)
    log_info "Python détecté: $PYTHON_VERSION"
else
    log_warning "Python3 n'est pas détecté. L'API ne pourra pas être démarrée."
fi

# Installation du frontend
echo ""
echo "📦 Installation des dépendances du frontend..."
cd frontend

if [ ! -d "node_modules" ]; then
    log_info "Installation de lightweight-charts et autres dépendances..."
    npm install
    log_info "Dépendances installées avec succès!"
else
    log_warning "node_modules existe déjà. Lancement de npm install pour vérifier..."
    npm install
fi

# Créer le fichier .env si inexistant
if [ ! -f ".env" ]; then
    log_info "Création du fichier .env..."
    cat > .env << EOF
VITE_API_URL=http://localhost:8000
EOF
    log_info "Fichier .env créé"
else
    log_info "Fichier .env existe déjà"
fi

cd ..

# Instructions de démarrage
echo ""
echo "✅ Installation terminée!"
echo ""
echo "🎯 Pour démarrer la plateforme:"
echo ""
echo "1️⃣  Démarrer l'infrastructure (base de données, Kafka, etc.):"
echo "   ${YELLOW}cd infra && docker-compose up -d${NC}"
echo ""
echo "2️⃣  Démarrer l'API backend:"
echo "   ${YELLOW}cd api && python3 -m uvicorn main:app --reload${NC}"
echo ""
echo "3️⃣  Démarrer le frontend:"
echo "   ${YELLOW}cd frontend && npm run dev${NC}"
echo ""
echo "4️⃣  Ouvrir le navigateur sur:"
echo "   ${GREEN}http://localhost:5173${NC}"
echo ""
echo "📚 Documentation complète: frontend/README_PLATFORM.md"
echo ""

# Proposer de démarrer automatiquement
read -p "Voulez-vous démarrer le frontend maintenant? (y/n) " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    log_info "Démarrage du frontend..."
    cd frontend
    npm run dev
fi
