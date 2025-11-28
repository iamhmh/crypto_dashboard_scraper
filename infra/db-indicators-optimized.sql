-- ============================================================================
-- TABLES DES INDICATEURS TECHNIQUES - Séparées par granularité
-- ============================================================================

-- ============================================================================
-- INDICATEURS 1 MINUTE
-- ============================================================================

CREATE TABLE IF NOT EXISTS indicators_1m (
  ts        TIMESTAMPTZ NOT NULL,
  symbol    TEXT        NOT NULL,
  sma20     DOUBLE PRECISION,
  sma50     DOUBLE PRECISION,
  ema12     DOUBLE PRECISION,
  ema26     DOUBLE PRECISION,
  rsi14     DOUBLE PRECISION,
  macd      DOUBLE PRECISION,
  macd_signal DOUBLE PRECISION,
  macd_hist DOUBLE PRECISION,
  bb_upper  DOUBLE PRECISION,  -- Bollinger Band upper
  bb_middle DOUBLE PRECISION,  -- Bollinger Band middle (SMA20)
  bb_lower  DOUBLE PRECISION,  -- Bollinger Band lower
  vol1h     DOUBLE PRECISION,
  PRIMARY KEY (symbol, ts)
);

SELECT create_hypertable(
  'indicators_1m',
  'ts',
  chunk_time_interval => INTERVAL '1 day',
  if_not_exists => TRUE
);

CREATE INDEX IF NOT EXISTS idx_indicators_1m_symbol_ts_desc
  ON indicators_1m (symbol, ts DESC);

CREATE INDEX IF NOT EXISTS idx_indicators_1m_ts_brin
  ON indicators_1m USING BRIN (ts) WITH (pages_per_range = 128);

-- Index pour filtrer par conditions (ex: RSI oversold/overbought)
CREATE INDEX IF NOT EXISTS idx_indicators_1m_rsi
  ON indicators_1m (symbol, ts DESC)
  WHERE rsi14 IS NOT NULL;

-- ============================================================================
-- INDICATEURS 5 MINUTES
-- ============================================================================

CREATE TABLE IF NOT EXISTS indicators_5m (
  ts        TIMESTAMPTZ NOT NULL,
  symbol    TEXT        NOT NULL,
  sma20     DOUBLE PRECISION,
  sma50     DOUBLE PRECISION,
  sma200    DOUBLE PRECISION,
  ema12     DOUBLE PRECISION,
  ema26     DOUBLE PRECISION,
  rsi14     DOUBLE PRECISION,
  macd      DOUBLE PRECISION,
  macd_signal DOUBLE PRECISION,
  macd_hist DOUBLE PRECISION,
  bb_upper  DOUBLE PRECISION,
  bb_middle DOUBLE PRECISION,
  bb_lower  DOUBLE PRECISION,
  vol1h     DOUBLE PRECISION,
  vol24h    DOUBLE PRECISION,
  PRIMARY KEY (symbol, ts)
);

SELECT create_hypertable(
  'indicators_5m',
  'ts',
  chunk_time_interval => INTERVAL '7 days',
  if_not_exists => TRUE
);

CREATE INDEX IF NOT EXISTS idx_indicators_5m_symbol_ts_desc
  ON indicators_5m (symbol, ts DESC);

CREATE INDEX IF NOT EXISTS idx_indicators_5m_ts_brin
  ON indicators_5m USING BRIN (ts) WITH (pages_per_range = 128);

CREATE INDEX IF NOT EXISTS idx_indicators_5m_rsi
  ON indicators_5m (symbol, ts DESC)
  WHERE rsi14 IS NOT NULL;

-- ============================================================================
-- INDICATEURS 1 HEURE
-- ============================================================================

CREATE TABLE IF NOT EXISTS indicators_1h (
  ts        TIMESTAMPTZ NOT NULL,
  symbol    TEXT        NOT NULL,
  sma20     DOUBLE PRECISION,
  sma50     DOUBLE PRECISION,
  sma200    DOUBLE PRECISION,
  ema12     DOUBLE PRECISION,
  ema26     DOUBLE PRECISION,
  rsi14     DOUBLE PRECISION,
  macd      DOUBLE PRECISION,
  macd_signal DOUBLE PRECISION,
  macd_hist DOUBLE PRECISION,
  bb_upper  DOUBLE PRECISION,
  bb_middle DOUBLE PRECISION,
  bb_lower  DOUBLE PRECISION,
  vol24h    DOUBLE PRECISION,
  vol7d     DOUBLE PRECISION,
  PRIMARY KEY (symbol, ts)
);

SELECT create_hypertable(
  'indicators_1h',
  'ts',
  chunk_time_interval => INTERVAL '30 days',
  if_not_exists => TRUE
);

CREATE INDEX IF NOT EXISTS idx_indicators_1h_symbol_ts_desc
  ON indicators_1h (symbol, ts DESC);

CREATE INDEX IF NOT EXISTS idx_indicators_1h_ts_brin
  ON indicators_1h USING BRIN (ts) WITH (pages_per_range = 128);

CREATE INDEX IF NOT EXISTS idx_indicators_1h_rsi
  ON indicators_1h (symbol, ts DESC)
  WHERE rsi14 IS NOT NULL;

-- ============================================================================
-- INDICATEURS 1 JOUR
-- ============================================================================

CREATE TABLE IF NOT EXISTS indicators_1d (
  ts        TIMESTAMPTZ NOT NULL,
  symbol    TEXT        NOT NULL,
  sma20     DOUBLE PRECISION,
  sma50     DOUBLE PRECISION,
  sma200    DOUBLE PRECISION,
  ema12     DOUBLE PRECISION,
  ema26     DOUBLE PRECISION,
  rsi14     DOUBLE PRECISION,
  macd      DOUBLE PRECISION,
  macd_signal DOUBLE PRECISION,
  macd_hist DOUBLE PRECISION,
  bb_upper  DOUBLE PRECISION,
  bb_middle DOUBLE PRECISION,
  bb_lower  DOUBLE PRECISION,
  vol30d    DOUBLE PRECISION,
  vol90d    DOUBLE PRECISION,
  PRIMARY KEY (symbol, ts)
);

SELECT create_hypertable(
  'indicators_1d',
  'ts',
  chunk_time_interval => INTERVAL '365 days',
  if_not_exists => TRUE
);

CREATE INDEX IF NOT EXISTS idx_indicators_1d_symbol_ts_desc
  ON indicators_1d (symbol, ts DESC);

CREATE INDEX IF NOT EXISTS idx_indicators_1d_ts_brin
  ON indicators_1d USING BRIN (ts) WITH (pages_per_range = 128);

CREATE INDEX IF NOT EXISTS idx_indicators_1d_rsi
  ON indicators_1d (symbol, ts DESC)
  WHERE rsi14 IS NOT NULL;

-- ============================================================================
-- COMPRESSION DES INDICATEURS
-- ============================================================================

ALTER TABLE indicators_1m SET (
  timescaledb.compress,
  timescaledb.compress_segmentby = 'symbol',
  timescaledb.compress_orderby = 'ts DESC'
);

SELECT add_compression_policy('indicators_1m', INTERVAL '2 days', if_not_exists => TRUE);

ALTER TABLE indicators_5m SET (
  timescaledb.compress,
  timescaledb.compress_segmentby = 'symbol',
  timescaledb.compress_orderby = 'ts DESC'
);

SELECT add_compression_policy('indicators_5m', INTERVAL '7 days', if_not_exists => TRUE);

ALTER TABLE indicators_1h SET (
  timescaledb.compress,
  timescaledb.compress_segmentby = 'symbol',
  timescaledb.compress_orderby = 'ts DESC'
);

SELECT add_compression_policy('indicators_1h', INTERVAL '14 days', if_not_exists => TRUE);

ALTER TABLE indicators_1d SET (
  timescaledb.compress,
  timescaledb.compress_segmentby = 'symbol',
  timescaledb.compress_orderby = 'ts DESC'
);

SELECT add_compression_policy('indicators_1d', INTERVAL '60 days', if_not_exists => TRUE);

-- ============================================================================
-- RETENTION POLICIES
-- ============================================================================

SELECT add_retention_policy('indicators_1m', INTERVAL '30 days', if_not_exists => TRUE);
SELECT add_retention_policy('indicators_5m', INTERVAL '90 days', if_not_exists => TRUE);
SELECT add_retention_policy('indicators_1h', INTERVAL '180 days', if_not_exists => TRUE);
SELECT add_retention_policy('indicators_1d', INTERVAL '730 days', if_not_exists => TRUE);

-- ============================================================================
-- VUES UTILITAIRES POUR INDICATEURS
-- ============================================================================

-- Vue pour les signaux de trading (RSI extrêmes et MACD cross)
CREATE OR REPLACE VIEW trading_signals AS
WITH macd_with_lag AS (
  SELECT
    symbol,
    ts,
    macd_hist,
    LAG(macd_hist) OVER (PARTITION BY symbol ORDER BY ts) AS prev_macd_hist
  FROM indicators_1h
  WHERE ts > NOW() - INTERVAL '24 hours'
)
SELECT
  symbol,
  ts,
  'RSI Oversold' AS signal_type,
  rsi14 AS value
FROM indicators_1h
WHERE rsi14 < 30 AND ts > NOW() - INTERVAL '24 hours'
UNION ALL
SELECT
  symbol,
  ts,
  'RSI Overbought' AS signal_type,
  rsi14 AS value
FROM indicators_1h
WHERE rsi14 > 70 AND ts > NOW() - INTERVAL '24 hours'
UNION ALL
SELECT
  symbol,
  ts,
  'MACD Bullish Cross' AS signal_type,
  macd_hist AS value
FROM macd_with_lag
WHERE macd_hist > 0 AND prev_macd_hist < 0
ORDER BY ts DESC;

-- Vue pour les derniers indicateurs par symbole
CREATE OR REPLACE VIEW latest_indicators AS
SELECT DISTINCT ON (symbol)
  symbol,
  ts,
  sma20,
  sma50,
  ema12,
  ema26,
  rsi14,
  macd,
  macd_signal,
  macd_hist,
  bb_upper,
  bb_middle,
  bb_lower
FROM indicators_1h
ORDER BY symbol, ts DESC;

-- ============================================================================
-- GRANTS
-- ============================================================================

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO crypto;

-- Grant sur les vues individuellement
GRANT SELECT ON trading_signals TO crypto;
GRANT SELECT ON latest_indicators TO crypto;
