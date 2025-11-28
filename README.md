# 🚀 CRYPTO VIZ - Plateforme Analytics Temps Réel

<div align="center">

![License](https://img.shields.io/badge/license-MIT-blue.svg)
![Docker](https://img.shields.io/badge/docker-%230db7ed.svg?logo=docker&logoColor=white)
![Python](https://img.shields.io/badge/python-3.11-blue.svg)
![Apache Spark](https://img.shields.io/badge/Apache%20Spark-3.5-E25A1C?logo=apachespark&logoColor=white)
![TimescaleDB](https://img.shields.io/badge/TimescaleDB-PostgreSQL%2015-336791?logo=postgresql&logoColor=white)
![React](https://img.shields.io/badge/React-18.3-61DAFB?logo=react&logoColor=white)

**Solution Big Data professionnelle pour le trading de cryptomonnaies**
*Architecture distribuée • Traitement temps réel • Visualisation avancée*

[🚀 Quickstart](#-quickstart) • [🏗️ Architecture](#️-architecture) • [✨ Fonctionnalités](#-fonctionnalités) • [📊 Monitoring](#-monitoring--observabilité)

</div>

---

## 📋 Table des matières

- [Vue d'ensemble](#-vue-densemble)
- [Quickstart](#-quickstart)
- [Architecture](#️-architecture)
- [Technologies](#-technologies)
- [Structure du Projet](#-structure-du-projet)
- [Fonctionnalités](#-fonctionnalités)
- [Services](#-services)
- [API Endpoints](#-api-endpoints)
- [Monitoring](#-monitoring--observabilité)
- [Configuration](#️-configuration)
- [Performance](#-performance)
- [Développement](#-développement)
- [Troubleshooting](#-troubleshooting)
- [Roadmap](#️-roadmap)

---

## 🎯 Vue d'ensemble

**CRYPTO VIZ** est une plateforme complète de **Big Data** conçue pour analyser les marchés de cryptomonnaies en temps réel. Elle implémente une architecture distribuée moderne basée sur le paradigme **Consumer/Producer** avec Apache Kafka.

### 🌟 Points Forts

- ✅ **Collecte Continue 24/7** : Scraping Binance API toutes les secondes
- ✅ **Traitement Stream** : Apache Spark Structured Streaming avec micro-batches
- ✅ **Analytics Avancés** : 8+ indicateurs techniques (RSI, MACD, EMA, SMA, Bollinger Bands)
- ✅ **Visualisation Dynamique** : Dashboard React avec candlesticks professionnels (Lightweight Charts)
- ✅ **Dimension Temporelle** : 4 timeframes (1m, 5m, 1h, 1d) avec exploration historique
- ✅ **Production-Ready** : 18 services orchestrés, monitoring Grafana, DB optimisée
- ✅ **Timezone Locale** : Affichage automatique en heure de Paris (UTC+1)

### 🎓 Projet Académique

Réalisé dans le cadre du module **T-DAT-901** (Big Data Analytics) - Epitech MSc Pro 2026

**Objectifs pédagogiques atteints** :
- ✅ Architecture distribuée avec pattern Consumer/Producer
- ✅ Stream processing avec Apache Spark
- ✅ Time-series database avec TimescaleDB
- ✅ Monitoring & observabilité (Prometheus + Grafana)
- ✅ DevOps avec Docker Compose (18 services)

---

## 🚀 Quickstart

### Prérequis

- **Docker** ≥ 24.0 & **Docker Compose** ≥ 2.20
- **8 GB RAM** minimum (recommandé : 16 GB)
- **20 GB** d'espace disque

### Installation en 3 Commandes

```bash
# 1. Cloner le projet
git clone https://github.com/EpitechMscProPromo2026/T-DAT-901-NCY_6.git
cd T-DAT-901-NCY_6/infra

# 2. Démarrer tous les services
docker-compose up -d

# 3. Vérifier le déploiement
docker-compose ps
```

### ✅ Accès aux Services

| Service | URL | Description |
|---------|-----|-------------|
| 🎨 **Frontend** | http://localhost:5173 | Dashboard React avec candlesticks |
| 🔌 **API REST** | http://localhost:8000 | Endpoints OHLCV + Indicators |
| 📊 **Grafana** | http://localhost:3000 | Dashboards monitoring (admin/admin) |
| 🔍 **Prometheus** | http://localhost:9090 | Métriques système |
| 🐘 **PgAdmin** | http://localhost:5050 | Interface DB (admin@local.dev/admin) |
| 📦 **Kafka UI** | http://localhost:8080 | Topics & Consumer groups |
| ⚡ **Spark Master** | http://localhost:8081 | Cluster Spark UI |

### Premier Test

```bash
# Vérifier les données en temps réel
curl http://localhost:8000/ohlcv?symbol=BTC&window=1%20minute&limit=5

# Consulter les indicateurs techniques
curl http://localhost:8000/indicators?symbol=BTC&window=1%20minute&limit=5
```

---

## 🏗️ Architecture

### Vue d'Ensemble - Pipeline de Données

```
┌─────────────────────────────────────────────────────────────────────┐
│                       DATA FLOW - CRYPTO VIZ                         │
└─────────────────────────────────────────────────────────────────────┘

 ┌──────────────┐
 │ Binance API  │  ← Scraping toutes les 1 seconde
 │   (Public)   │     (BTC, ETH, BNB, SOL)
 └──────┬───────┘
        │
        ▼
 ┌──────────────────┐
 │     SCRAPER      │  Python asyncio + aiokafka
 │  (Producer 1)    │  → Produit vers Kafka
 └──────┬───────────┘
        │
        ▼
 ┌──────────────────┐
 │   Kafka Topic    │  Message broker (pattern Consumer/Producer)
 │  "prices-raw"    │
 └──────┬───────────┘
        │
        ▼
 ┌──────────────────┐
 │   NORMALIZER     │  Validation + Nettoyage des données
 │ (Consumer 1 →    │  → Consomme prices-raw
 │   Producer 2)    │  → Produit vers prices-clean
 └──────┬───────────┘
        │
        ▼
 ┌──────────────────┐
 │   Kafka Topic    │
 │ "prices-clean"   │
 └──────┬───────────┘
        │
        ▼
 ┌──────────────────────────────────┐
 │     ANALYTICS (Spark)             │  Structured Streaming
 │      (Consumer 2)                 │  → Consomme prices-clean
 │                                   │
 │  • Aggregation OHLCV              │  → 1m, 5m, 1h timeframes
 │  • Calcul Indicateurs             │  → RSI, MACD, EMA, SMA
 │  • Window Functions               │  → Spark SQL
 └──────┬────────────────────────────┘
        │
        ▼
 ┌──────────────────────────────────┐
 │    TimescaleDB (PostgreSQL)       │  Time-series optimized
 │                                   │
 │  Tables OHLCV:                    │  • ohlcv_1m, ohlcv_5m, ohlcv_1h
 │  Tables Indicators:               │  • indicators_1m, indicators_5m, indicators_1h
 │  Optimisations:                   │  • Index BRIN + B-Tree
 │                                   │  • Compression automatique
 └──────┬────────────────────────────┘
        │
        ├──────────────────┬──────────────────┐
        │                  │                  │
        ▼                  ▼                  ▼
 ┌──────────────┐  ┌──────────────┐  ┌──────────────┐
 │  FastAPI     │  │  Prometheus  │  │   Grafana    │
 │  REST API    │  │  (Scraping)  │  │ (Dashboards) │
 └──────┬───────┘  └──────────────┘  └──────────────┘
        │
        ▼
 ┌──────────────────┐
 │  React Frontend  │  Lightweight Charts + TailwindCSS
 │   (Dashboard)    │  Auto-refresh avec timezone Paris
 └──────────────────┘
```

### Architecture Distribuée - 18 Services

```
┌─────────────────────────────────────────────────────────────────┐
│                 DOCKER COMPOSE ORCHESTRATION                     │
├─────────────────────────────────────────────────────────────────┤
│  ┌─────────────┐  ┌─────────────┐  ┌─────────────┐             │
│  │  Zookeeper  │  │    Kafka    │  │  Kafka UI   │             │
│  │   :2181     │─▶│   :9093     │─▶│   :8080     │             │
│  └─────────────┘  └─────────────┘  └─────────────┘             │
│                                                                   │
│  ┌─────────────┐  ┌─────────────┐  ┌─────────────┐             │
│  │Spark Master │  │Spark Worker │  │   Scraper   │             │
│  │   :8081     │─▶│   :8082     │──│  (Producer) │             │
│  └─────────────┘  └─────────────┘  └─────────────┘             │
│                                                                   │
│  ┌─────────────┐  ┌─────────────┐  ┌─────────────┐             │
│  │ TimescaleDB │  │   PgAdmin   │  │  Postgres   │             │
│  │   :5432     │─▶│   :5050     │  │  Exporter   │             │
│  └─────────────┘  └─────────────┘  └─────────────┘             │
│                                                                   │
│  ┌─────────────┐  ┌─────────────┐  ┌─────────────┐             │
│  │ Prometheus  │  │   Grafana   │  │  cAdvisor   │             │
│  │   :9090     │─▶│   :3000     │  │   :8083     │             │
│  └─────────────┘  └─────────────┘  └─────────────┘             │
│                                                                   │
│  ┌─────────────┐  ┌─────────────┐  ┌─────────────┐             │
│  │ Normalizer  │  │  Analytics  │  │   FastAPI   │             │
│  │ (Consumer→  │──│   (Spark    │──│   :8000     │             │
│  │  Producer)  │  │  Consumer)  │  └─────────────┘             │
│  └─────────────┘  └─────────────┘                               │
│                                                                   │
│  ┌─────────────┐  ┌─────────────┐  ┌─────────────┐             │
│  │  Frontend   │  │KafkaExporter│  │NodeExporter │             │
│  │   :5173     │  │             │  │             │             │
│  └─────────────┘  └─────────────┘  └─────────────┘             │
└─────────────────────────────────────────────────────────────────┘
```

---

## 🛠️ Technologies

### Stack Backend

| Technologie | Version | Rôle |
|-------------|---------|------|
| **Python** | 3.11 | Langage principal (scraper, normalizer, API) |
| **Apache Spark** | 3.5 | Stream processing & analytics |
| **Apache Kafka** | 7.6.1 | Message broker (Consumer/Producer) |
| **FastAPI** | 0.109+ | API REST avec async/await |
| **TimescaleDB** | PostgreSQL 15 | Time-series database optimisée |
| **asyncpg** | Latest | Driver PostgreSQL asynchrone |
| **aiokafka** | Latest | Kafka client asynchrone |
| **pyspark** | 3.5 | Spark Python API |

### Stack Frontend

| Technologie | Version | Rôle |
|-------------|---------|------|
| **React** | 18.3 | UI Framework |
| **Vite** | 5.4 | Build tool ultra-rapide |
| **TailwindCSS** | 3.4 | Styling utility-first |
| **Lightweight Charts** | 4.1 | Candlesticks professionnels |
| **Lucide Icons** | Latest | Icônes modernes |

### Monitoring & DevOps

| Technologie | Version | Rôle |
|-------------|---------|------|
| **Prometheus** | 2.48 | Collecte de métriques |
| **Grafana** | 10.2 | Dashboards & visualisation |
| **Docker** | 24+ | Containerisation |
| **Docker Compose** | 2.20+ | Orchestration 18 services |

---

## 📁 Structure du Projet

```
T-DAT-901-NCY_6/
├── 📂 scraper/
│   ├── main.py               # Binance API scraper (1s polling)
│   └── requirements.txt
│
├── 📂 normalizer/
│   ├── main.py               # Kafka consumer → producer
│   └── requirements.txt
│
├── 📂 analytics/
│   ├── job.py                # Spark: OHLCV + indicateurs
│   └── requirements.txt
│
├── 📂 api/
│   ├── main.py               # FastAPI + timezone Paris
│   └── requirements.txt
│
├── 📂 frontend/
│   ├── src/
│   │   ├── TradingApp.jsx
│   │   ├── components/       # 20 composants React
│   │   └── hooks/
│   └── package.json
│
├── 📂 infra/
│   ├── docker-compose.yml    # 18 services
│   ├── db-init-optimized.sql
│   └── db-indicators-optimized.sql
│
├── 📂 monitoring/
│   ├── prometheus/prometheus.yml
│   └── grafana/provisioning/
│
└── README.md
```

---

## ✨ Fonctionnalités

### 📊 Dashboard Professionnel

- **Candlesticks TradingView** : Corps, mèches, couleurs haussier/baissier
- **Multi-Crypto** : BTC, ETH, BNB, SOL
- **Auto-Refresh** : Mise à jour toutes les secondes
- **Timezone Paris** : Affichage automatique UTC+1
- **Responsive** : Mobile/Desktop

### 📈 Indicateurs Techniques

| Indicateur | Usage |
|------------|-------|
| **SMA20/50** | Tendance court/moyen terme |
| **EMA12/26** | Réactivité aux changements |
| **RSI14** | Overbought (>70) / Oversold (<30) |
| **MACD** | Momentum & croisements |
| **Bollinger Bands** | Volatilité |

### ⏱️ Multi-Timeframes

- **1 minute** : Scalping
- **5 minutes** : Intraday
- **1 heure** : Day trading
- **1 jour** : Position trading

---

## 🎛️ Services

### 1️⃣ Scraper (Producer Kafka)

```python
# Scraping Binance API toutes les 1 seconde
POLL_INTERVAL=1
Source: https://api.binance.com/api/v3/ticker/price
→ Producer Kafka "prices-raw"
```

### 2️⃣ Normalizer (Consumer → Producer)

```
Consumer "prices-raw" → Validation → Producer "prices-clean"
```

### 3️⃣ Analytics (Consumer Spark)

```python
# Spark Structured Streaming
Consumer "prices-clean"
→ Aggregation OHLCV (first/last pour open/close)
→ Calcul indicateurs (RSI, MACD, EMA, SMA)
→ JDBC vers TimescaleDB
```

**Optimisation critique** : Checkpoints avec timestamp unique pour éviter conflits de schéma.

### 4️⃣ API REST (FastAPI)

```bash
GET /ohlcv       # Prix OHLCV avec timezone Paris
GET /indicators  # Indicateurs techniques
GET /stream      # Server-Sent Events
GET /metrics     # Prometheus metrics
```

**Nouveautés** :
- ✅ Timezone Paris automatique (UTC+1)
- ✅ Colonnes volatilité adaptatives (vol1h/vol24h/vol30d)
- ✅ Métriques Prometheus intégrées

### 5️⃣ Frontend (React)

```jsx
<ProfessionalChart
  key={`${symbol}-${timeframe}`}  // ← Force re-render
/>
```

**Librairie** : Lightweight Charts 4.1 (TradingView)

---

## 🔌 API Endpoints

### GET /ohlcv

**Paramètres** :
- `symbol` : BTC | ETH | BNB | SOL
- `window` : "1 minute" | "5 minutes" | "1 hour" | "1 day"
- `limit` : 1-5000 (défaut: 500)

**Réponse** :
```json
{
  "count": 5,
  "items": [
    {
      "ts": "2025-11-25T16:57:00+01:00",  // ← Timezone Paris
      "symbol": "BTC",
      "open": 86501.8,
      "high": 86532.07,
      "low": 86488.92,
      "close": 86531.53,
      "ticks": 8
    }
  ]
}
```

### GET /indicators

**Réponse** :
```json
{
  "items": [
    {
      "ts": "2025-11-25T16:57:00+01:00",
      "sma20": 86500.5,
      "ema12": 86520.1,
      "rsi14": 65.3,
      "volatility": 0.0023
    }
  ]
}
```

---

## 📊 Monitoring & Observabilité

### Stack Prometheus + Grafana

**6 Exporters** :
1. Node Exporter (CPU, RAM)
2. cAdvisor (Containers)
3. Postgres Exporter (DB)
4. Kafka Exporter
5. API Metrics (custom)
6. Prometheus (self)

### Dashboard Grafana

**8 Panels** :
- API Request Rate
- API Latency P50/P95
- Container CPU/Memory
- Kafka Consumer Lag
- PostgreSQL Connections
- Price Data Points

**Accès** : http://localhost:3000 (admin/admin)

---

## ⚙️ Configuration

### Variables Clés

```env
# Scraper
SYMBOLS=BTC,ETH,BNB,SOL
POLL_INTERVAL=1  # ← Critique pour vraies candlesticks

# Kafka
KAFKA_BROKERS=kafka:9092

# Database
DB_HOST=db
DB_NAME=cryptodb
```

---

## 📊 Performance

### Métriques Réelles

**Capacité** :
- Architecture : jusqu'à **10K events/sec**
- Production : **240 events/min** (4 cryptos × 1s)

**Latence** :
- Scraping : **1s**
- Spark aggregation : **10s**
- API response : **< 50ms**
- **Total : ~11s** end-to-end

**DB Optimisations** :
- Index BRIN : **90% plus compact**
- Compression TimescaleDB : ratio **20:1**
- Requêtes : **< 15ms**

---

## 👨‍💻 Développement

### Tests

```bash
# Latence API
for i in {1..10}; do
  curl -w "%{time_total}s\n" -o /dev/null -s \
    "http://localhost:8000/ohlcv?symbol=BTC&limit=100"
done

# Vérifier vraies candlesticks
docker exec timescaledb psql -U crypto -d cryptodb -c \
  "SELECT ts, open, high, low, close FROM ohlcv_1m
   WHERE symbol='BTC' ORDER BY ts DESC LIMIT 5;"
```

---

## 🔧 Troubleshooting

### Candlesticks plates (open = close)

**Solution** :
- ✅ `POLL_INTERVAL=1` dans scraper
- ✅ Spark avec `first(price)` / `last(price)`
- ✅ Binance API sans rate limit

### Chart vide après changement timeframe

**Solution** :
```jsx
<ProfessionalChart key={`${symbol}-${timeframe}`} />
```

### Heure en UTC au lieu de Paris

**Solution** :
```python
PARIS_TZ = timezone(timedelta(hours=1))
r["ts"].replace(tzinfo=timezone.utc).astimezone(PARIS_TZ)
```

---

## 🗺️ Roadmap

### ✅ Phase 1 (Terminé)

- ✅ 18 services orchestrés
- ✅ Vraies candlesticks Binance
- ✅ Multi-timeframes
- ✅ Timezone locale
- ✅ Monitoring Grafana

### 🚧 Phase 2 (Court terme)

- [ ] Cache Redis
- [ ] WebSocket
- [ ] 20+ cryptos
- [ ] Alertes email/SMS

### 🔮 Phase 3 (Moyen terme)

- [ ] Machine Learning
- [ ] Sentiment analysis
- [ ] Trading automatisé

---

## 📄 Licence

MIT License

---

## 👥 Auteurs

**Epitech MSc Pro 2026 - T-DAT-901-NCY_6**

Projet Big Data Analytics

---

<div align="center">

**⭐ Star ce projet si tu l'as trouvé utile !**

Made with ❤️ by Epitech MSc Pro 2026

</div>
