CREATE TABLE IF NOT EXISTS indicators (
  ts        TIMESTAMPTZ NOT NULL,
  symbol    TEXT        NOT NULL,
  "window"  TEXT        NOT NULL,
  sma20     DOUBLE PRECISION,
  sma50     DOUBLE PRECISION,
  ema12     DOUBLE PRECISION,
  ema26     DOUBLE PRECISION,
  rsi14     DOUBLE PRECISION,
  vol1h     DOUBLE PRECISION
);
SELECT create_hypertable('indicators','ts', if_not_exists => TRUE);
CREATE UNIQUE INDEX IF NOT EXISTS ux_indicators ON indicators(symbol, "window", ts);

-- Enable compression
ALTER TABLE ohlcv SET (
  timescaledb.compress,
  timescaledb.compress_segmentby = 'symbol,"window"'
);
ALTER TABLE indicators SET (
  timescaledb.compress,
  timescaledb.compress_segmentby = 'symbol,"window"'
);

-- Policies
SELECT add_retention_policy('ohlcv', INTERVAL '30 days', if_not_exists => TRUE);
SELECT add_retention_policy('indicators', INTERVAL '30 days', if_not_exists => TRUE);
SELECT add_compression_policy('ohlcv', INTERVAL '7 days', if_not_exists => TRUE);
SELECT add_compression_policy('indicators', INTERVAL '7 days', if_not_exists => TRUE);
