CREATE EXTENSION IF NOT EXISTS timescaledb;
CREATE TABLE IF NOT EXISTS ohlcv (
  ts          TIMESTAMPTZ NOT NULL,
  symbol      TEXT        NOT NULL,
  "window"    TEXT        NOT NULL,     -- "1 minute", "5 minutes", "1 hour"
  open        DOUBLE PRECISION,
  high        DOUBLE PRECISION,
  low         DOUBLE PRECISION,
  close       DOUBLE PRECISION,
  volume      DOUBLE PRECISION,         -- NULL (pas de volume API pour l'instant)
  ticks       BIGINT                    -- nb d'updates dans la fenêtre (diagnostic)
);
SELECT create_hypertable('ohlcv','ts', if_not_exists => TRUE);
CREATE INDEX IF NOT EXISTS idx_ohlcv_sym_ts ON ohlcv(symbol, ts DESC);
