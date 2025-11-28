-- ============================================================================
-- MIGRATION SCRIPT: Ancienne structure -> Nouvelle structure optimisée
-- ============================================================================
-- Ce script migre les données de l'ancienne table "ohlcv" vers les nouvelles
-- tables séparées par granularité (ohlcv_1m, ohlcv_5m, ohlcv_1h, ohlcv_1d)
-- ============================================================================

-- Vérifier si l'ancienne table existe
DO $$
BEGIN
    IF EXISTS (SELECT 1 FROM information_schema.tables WHERE table_name = 'ohlcv') THEN
        RAISE NOTICE 'Ancienne table "ohlcv" détectée. Démarrage de la migration...';

        -- ================================================================
        -- MIGRATION DES DONNÉES OHLCV
        -- ================================================================

        -- Migrer les données 1 minute
        INSERT INTO ohlcv_1m (ts, symbol, open, high, low, close, volume, ticks)
        SELECT ts, symbol, open, high, low, close, volume, ticks
        FROM ohlcv
        WHERE "window" = '1 minute'
        ON CONFLICT (symbol, ts) DO NOTHING;

        RAISE NOTICE 'Migration ohlcv_1m terminée: % lignes',
            (SELECT COUNT(*) FROM ohlcv WHERE "window" = '1 minute');

        -- Migrer les données 5 minutes
        INSERT INTO ohlcv_5m (ts, symbol, open, high, low, close, volume, ticks)
        SELECT ts, symbol, open, high, low, close, volume, ticks
        FROM ohlcv
        WHERE "window" = '5 minutes'
        ON CONFLICT (symbol, ts) DO NOTHING;

        RAISE NOTICE 'Migration ohlcv_5m terminée: % lignes',
            (SELECT COUNT(*) FROM ohlcv WHERE "window" = '5 minutes');

        -- Migrer les données 1 heure
        INSERT INTO ohlcv_1h (ts, symbol, open, high, low, close, volume, ticks)
        SELECT ts, symbol, open, high, low, close, volume, ticks
        FROM ohlcv
        WHERE "window" = '1 hour'
        ON CONFLICT (symbol, ts) DO NOTHING;

        RAISE NOTICE 'Migration ohlcv_1h terminée: % lignes',
            (SELECT COUNT(*) FROM ohlcv WHERE "window" = '1 hour');

        -- ================================================================
        -- MIGRATION DES INDICATEURS
        -- ================================================================

        IF EXISTS (SELECT 1 FROM information_schema.tables WHERE table_name = 'indicators') THEN
            RAISE NOTICE 'Table "indicators" détectée. Migration des indicateurs...';

            -- Migrer les indicateurs 1 minute
            INSERT INTO indicators_1m (ts, symbol, sma20, sma50, ema12, ema26, rsi14, vol1h)
            SELECT ts, symbol, sma20, sma50, ema12, ema26, rsi14, vol1h
            FROM indicators
            WHERE "window" = '1 minute'
            ON CONFLICT (symbol, ts) DO NOTHING;

            RAISE NOTICE 'Migration indicators_1m terminée: % lignes',
                (SELECT COUNT(*) FROM indicators WHERE "window" = '1 minute');

            -- Migrer les indicateurs 5 minutes
            INSERT INTO indicators_5m (ts, symbol, sma20, sma50, ema12, ema26, rsi14, vol1h)
            SELECT ts, symbol, sma20, sma50, ema12, ema26, rsi14, vol1h
            FROM indicators
            WHERE "window" = '5 minutes'
            ON CONFLICT (symbol, ts) DO NOTHING;

            RAISE NOTICE 'Migration indicators_5m terminée: % lignes',
                (SELECT COUNT(*) FROM indicators WHERE "window" = '5 minutes');

            -- Migrer les indicateurs 1 heure
            INSERT INTO indicators_1h (ts, symbol, sma20, sma50, ema12, ema26, rsi14, vol24h)
            SELECT ts, symbol, sma20, sma50, ema12, ema26, rsi14, vol1h
            FROM indicators
            WHERE "window" = '1 hour'
            ON CONFLICT (symbol, ts) DO NOTHING;

            RAISE NOTICE 'Migration indicators_1h terminée: % lignes',
                (SELECT COUNT(*) FROM indicators WHERE "window" = '1 hour');
        END IF;

        -- ================================================================
        -- BACKUP ET CLEANUP
        -- ================================================================

        -- Créer des tables de backup
        CREATE TABLE IF NOT EXISTS ohlcv_backup AS SELECT * FROM ohlcv;

        IF EXISTS (SELECT 1 FROM information_schema.tables WHERE table_name = 'indicators') THEN
            CREATE TABLE IF NOT EXISTS indicators_backup AS SELECT * FROM indicators;
        END IF;

        RAISE NOTICE 'Backup créé: ohlcv_backup, indicators_backup';
        RAISE NOTICE 'Migration terminée avec succès!';
        RAISE NOTICE 'Pour supprimer les anciennes tables: DROP TABLE ohlcv, indicators CASCADE;';

    ELSE
        RAISE NOTICE 'Aucune ancienne table à migrer. Schéma déjà optimisé.';
    END IF;
END $$;

-- ============================================================================
-- STATISTIQUES POST-MIGRATION
-- ============================================================================

SELECT
    'ohlcv_1m' AS table_name,
    COUNT(*) AS rows,
    MIN(ts) AS first_record,
    MAX(ts) AS last_record,
    COUNT(DISTINCT symbol) AS symbols
FROM ohlcv_1m

UNION ALL

SELECT
    'ohlcv_5m',
    COUNT(*),
    MIN(ts),
    MAX(ts),
    COUNT(DISTINCT symbol)
FROM ohlcv_5m

UNION ALL

SELECT
    'ohlcv_1h',
    COUNT(*),
    MIN(ts),
    MAX(ts),
    COUNT(DISTINCT symbol)
FROM ohlcv_1h

UNION ALL

SELECT
    'indicators_1m',
    COUNT(*),
    MIN(ts),
    MAX(ts),
    COUNT(DISTINCT symbol)
FROM indicators_1m

UNION ALL

SELECT
    'indicators_5m',
    COUNT(*),
    MIN(ts),
    MAX(ts),
    COUNT(DISTINCT symbol)
FROM indicators_5m

UNION ALL

SELECT
    'indicators_1h',
    COUNT(*),
    MIN(ts),
    MAX(ts),
    COUNT(DISTINCT symbol)
FROM indicators_1h;
