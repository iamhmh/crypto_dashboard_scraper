-- ============================================================================
-- CRYPTO VIZ - DATABASE SCHEMA OPTIMIZED
-- Séparation par granularité + indexation avancée
-- ============================================================================

CREATE EXTENSION IF NOT EXISTS timescaledb;

-- ============================================================================
-- TABLE PRINCIPALE : OHLCV 1 MINUTE (source de vérité)
-- ============================================================================

CREATE TABLE IF NOT EXISTS ohlcv_1m (
  ts          TIMESTAMPTZ NOT NULL,
  symbol      TEXT        NOT NULL,
  open        DOUBLE PRECISION,
  high        DOUBLE PRECISION,
  low         DOUBLE PRECISION,
  close       DOUBLE PRECISION,
  volume      DOUBLE PRECISION,
  ticks       BIGINT,
  PRIMARY KEY (symbol, ts)
);

-- Convertir en hypertable avec chunking optimisé (1 jour par chunk)
SELECT create_hypertable(
  'ohlcv_1m',
  'ts',
  chunk_time_interval => INTERVAL '1 day',
  if_not_exists => TRUE
);

-- Index composites pour requêtes fréquentes
CREATE INDEX IF NOT EXISTS idx_ohlcv_1m_symbol_ts_desc
  ON ohlcv_1m (symbol, ts DESC);

CREATE INDEX IF NOT EXISTS idx_ohlcv_1m_ts_symbol
  ON ohlcv_1m (ts DESC, symbol);

-- Index BRIN sur timestamp pour scan rapide (très efficace sur données temporelles)
CREATE INDEX IF NOT EXISTS idx_ohlcv_1m_ts_brin
  ON ohlcv_1m USING BRIN (ts) WITH (pages_per_range = 128);

-- ============================================================================
-- TABLES AGRÉGÉES : 5 MINUTES, 1 HEURE, 1 JOUR
-- ============================================================================

CREATE TABLE IF NOT EXISTS ohlcv_5m (
  ts          TIMESTAMPTZ NOT NULL,
  symbol      TEXT        NOT NULL,
  open        DOUBLE PRECISION,
  high        DOUBLE PRECISION,
  low         DOUBLE PRECISION,
  close       DOUBLE PRECISION,
  volume      DOUBLE PRECISION,
  ticks       BIGINT,
  PRIMARY KEY (symbol, ts)
);

SELECT create_hypertable(
  'ohlcv_5m',
  'ts',
  chunk_time_interval => INTERVAL '7 days',
  if_not_exists => TRUE
);

CREATE INDEX IF NOT EXISTS idx_ohlcv_5m_symbol_ts_desc
  ON ohlcv_5m (symbol, ts DESC);

CREATE INDEX IF NOT EXISTS idx_ohlcv_5m_ts_brin
  ON ohlcv_5m USING BRIN (ts) WITH (pages_per_range = 128);

-- Table 1 heure
CREATE TABLE IF NOT EXISTS ohlcv_1h (
  ts          TIMESTAMPTZ NOT NULL,
  symbol      TEXT        NOT NULL,
  open        DOUBLE PRECISION,
  high        DOUBLE PRECISION,
  low         DOUBLE PRECISION,
  close       DOUBLE PRECISION,
  volume      DOUBLE PRECISION,
  ticks       BIGINT,
  PRIMARY KEY (symbol, ts)
);

SELECT create_hypertable(
  'ohlcv_1h',
  'ts',
  chunk_time_interval => INTERVAL '30 days',
  if_not_exists => TRUE
);

CREATE INDEX IF NOT EXISTS idx_ohlcv_1h_symbol_ts_desc
  ON ohlcv_1h (symbol, ts DESC);

CREATE INDEX IF NOT EXISTS idx_ohlcv_1h_ts_brin
  ON ohlcv_1h USING BRIN (ts) WITH (pages_per_range = 128);

-- Table 1 jour
CREATE TABLE IF NOT EXISTS ohlcv_1d (
  ts          TIMESTAMPTZ NOT NULL,
  symbol      TEXT        NOT NULL,
  open        DOUBLE PRECISION,
  high        DOUBLE PRECISION,
  low         DOUBLE PRECISION,
  close       DOUBLE PRECISION,
  volume      DOUBLE PRECISION,
  ticks       BIGINT,
  PRIMARY KEY (symbol, ts)
);

SELECT create_hypertable(
  'ohlcv_1d',
  'ts',
  chunk_time_interval => INTERVAL '365 days',
  if_not_exists => TRUE
);

CREATE INDEX IF NOT EXISTS idx_ohlcv_1d_symbol_ts_desc
  ON ohlcv_1d (symbol, ts DESC);

CREATE INDEX IF NOT EXISTS idx_ohlcv_1d_ts_brin
  ON ohlcv_1d USING BRIN (ts) WITH (pages_per_range = 128);

-- ============================================================================
-- CONTINUOUS AGGREGATES (pré-calcul automatique)
-- ============================================================================

-- Agrégation automatique 1m -> 5m
CREATE MATERIALIZED VIEW IF NOT EXISTS ohlcv_5m_cagg
WITH (timescaledb.continuous) AS
SELECT
  time_bucket('5 minutes', ts) AS ts,
  symbol,
  FIRST(open, ts) AS open,
  MAX(high) AS high,
  MIN(low) AS low,
  LAST(close, ts) AS close,
  SUM(volume) AS volume,
  SUM(ticks) AS ticks
FROM ohlcv_1m
GROUP BY time_bucket('5 minutes', ts), symbol
WITH NO DATA;

-- Refresh policy automatique (toutes les 5 minutes)
SELECT add_continuous_aggregate_policy(
  'ohlcv_5m_cagg',
  start_offset => INTERVAL '1 hour',
  end_offset => INTERVAL '5 minutes',
  schedule_interval => INTERVAL '5 minutes',
  if_not_exists => TRUE
);

-- Agrégation automatique 5m -> 1h
CREATE MATERIALIZED VIEW IF NOT EXISTS ohlcv_1h_cagg
WITH (timescaledb.continuous) AS
SELECT
  time_bucket('1 hour', ts) AS ts,
  symbol,
  FIRST(open, ts) AS open,
  MAX(high) AS high,
  MIN(low) AS low,
  LAST(close, ts) AS close,
  SUM(volume) AS volume,
  SUM(ticks) AS ticks
FROM ohlcv_5m
GROUP BY time_bucket('1 hour', ts), symbol
WITH NO DATA;

SELECT add_continuous_aggregate_policy(
  'ohlcv_1h_cagg',
  start_offset => INTERVAL '1 day',
  end_offset => INTERVAL '1 hour',
  schedule_interval => INTERVAL '1 hour',
  if_not_exists => TRUE
);

-- Agrégation automatique 1h -> 1d
CREATE MATERIALIZED VIEW IF NOT EXISTS ohlcv_1d_cagg
WITH (timescaledb.continuous) AS
SELECT
  time_bucket('1 day', ts) AS ts,
  symbol,
  FIRST(open, ts) AS open,
  MAX(high) AS high,
  MIN(low) AS low,
  LAST(close, ts) AS close,
  SUM(volume) AS volume,
  SUM(ticks) AS ticks
FROM ohlcv_1h
GROUP BY time_bucket('1 day', ts), symbol
WITH NO DATA;

SELECT add_continuous_aggregate_policy(
  'ohlcv_1d_cagg',
  start_offset => INTERVAL '7 days',
  end_offset => INTERVAL '1 day',
  schedule_interval => INTERVAL '1 day',
  if_not_exists => TRUE
);

-- ============================================================================
-- COMPRESSION (économie de stockage)
-- ============================================================================

-- Compression pour ohlcv_1m (après 1 jour)
ALTER TABLE ohlcv_1m SET (
  timescaledb.compress,
  timescaledb.compress_segmentby = 'symbol',
  timescaledb.compress_orderby = 'ts DESC'
);

SELECT add_compression_policy('ohlcv_1m', INTERVAL '1 day', if_not_exists => TRUE);

-- Compression pour ohlcv_5m (après 3 jours)
ALTER TABLE ohlcv_5m SET (
  timescaledb.compress,
  timescaledb.compress_segmentby = 'symbol',
  timescaledb.compress_orderby = 'ts DESC'
);

SELECT add_compression_policy('ohlcv_5m', INTERVAL '3 days', if_not_exists => TRUE);

-- Compression pour ohlcv_1h (après 7 jours)
ALTER TABLE ohlcv_1h SET (
  timescaledb.compress,
  timescaledb.compress_segmentby = 'symbol',
  timescaledb.compress_orderby = 'ts DESC'
);

SELECT add_compression_policy('ohlcv_1h', INTERVAL '7 days', if_not_exists => TRUE);

-- Compression pour ohlcv_1d (après 30 jours)
ALTER TABLE ohlcv_1d SET (
  timescaledb.compress,
  timescaledb.compress_segmentby = 'symbol',
  timescaledb.compress_orderby = 'ts DESC'
);

SELECT add_compression_policy('ohlcv_1d', INTERVAL '30 days', if_not_exists => TRUE);

-- ============================================================================
-- RETENTION POLICIES (nettoyage automatique)
-- ============================================================================

SELECT add_retention_policy('ohlcv_1m', INTERVAL '30 days', if_not_exists => TRUE);
SELECT add_retention_policy('ohlcv_5m', INTERVAL '90 days', if_not_exists => TRUE);
SELECT add_retention_policy('ohlcv_1h', INTERVAL '180 days', if_not_exists => TRUE);
SELECT add_retention_policy('ohlcv_1d', INTERVAL '730 days', if_not_exists => TRUE); -- 2 ans

-- ============================================================================
-- VUES UTILITAIRES
-- ============================================================================

-- Vue pour récupérer les derniers prix (optimisée)
CREATE OR REPLACE VIEW latest_prices AS
SELECT DISTINCT ON (symbol)
  symbol,
  ts,
  close AS price,
  high AS high_24h,
  low AS low_24h,
  volume
FROM ohlcv_1m
WHERE ts > NOW() - INTERVAL '24 hours'
ORDER BY symbol, ts DESC;

-- Vue pour les statistiques par symbole
CREATE OR REPLACE VIEW symbol_stats AS
SELECT
  symbol,
  COUNT(*) AS data_points,
  MIN(ts) AS first_data,
  MAX(ts) AS last_data,
  MAX(close) AS all_time_high,
  MIN(close) AS all_time_low
FROM ohlcv_1m
GROUP BY symbol;

-- ============================================================================
-- GRANTS (sécurité)
-- ============================================================================

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO crypto;
GRANT USAGE ON SCHEMA public TO crypto;

-- Grant sur les vues individuellement
GRANT SELECT ON latest_prices TO crypto;
GRANT SELECT ON symbol_stats TO crypto;
