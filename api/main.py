import os
import asyncpg
from typing import Optional, List, Literal
from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from fastapi.responses import StreamingResponse, Response
import asyncio
import json
from datetime import timezone, timedelta
from prometheus_client import (
    Counter,
    Histogram,
    Gauge,
    generate_latest,
    CONTENT_TYPE_LATEST,
)

DB_HOST = os.getenv("DB_HOST", "db")
DB_PORT = int(os.getenv("DB_PORT", "5432"))
DB_NAME = os.getenv("DB_NAME", "cryptodb")
DB_USER = os.getenv("DB_USER", "crypto")
DB_PASSWORD = os.getenv("DB_PASSWORD", "crypto")

# Fuseau horaire Europe/Paris (UTC+1 hiver, UTC+2 été)
PARIS_TZ = timezone(timedelta(hours=1))

# Mapping des fenêtres vers les noms de tables
WINDOW_TO_TABLE = {
    "1 minute": "ohlcv_1m",
    "5 minutes": "ohlcv_5m",
    "1 hour": "ohlcv_1h",
    "1 day": "ohlcv_1d",
}

WINDOW_TO_INDICATORS_TABLE = {
    "1 minute": "indicators_1m",
    "5 minutes": "indicators_5m",
    "1 hour": "indicators_1h",
    "1 day": "indicators_1d",
}

# Métriques Prometheus
REQUEST_COUNT = Counter(
    "api_requests_total", "Total number of requests", ["method", "endpoint", "status"]
)
REQUEST_DURATION = Histogram(
    "api_request_duration_seconds",
    "Request duration in seconds",
    ["method", "endpoint"],
)
DB_QUERY_DURATION = Histogram(
    "api_db_query_duration_seconds",
    "Database query duration in seconds",
    ["query_type"],
)
ACTIVE_CONNECTIONS = Gauge(
    "api_db_active_connections", "Number of active database connections"
)
PRICE_DATA_POINTS = Gauge(
    "api_price_data_points_returned",
    "Number of price data points returned",
    ["symbol", "window"],
)

app = FastAPI(title="Crypto API")
app.add_middleware(
    CORSMiddleware, allow_origins=["*"], allow_methods=["*"], allow_headers=["*"]
)

pool: asyncpg.Pool | None = None


@app.middleware("http")
async def metrics_middleware(request, call_next):
    """Middleware pour capturer les métriques de chaque requête"""
    import time

    start_time = time.time()

    response = await call_next(request)

    duration = time.time() - start_time
    REQUEST_COUNT.labels(
        method=request.method, endpoint=request.url.path, status=response.status_code
    ).inc()
    REQUEST_DURATION.labels(method=request.method, endpoint=request.url.path).observe(
        duration
    )

    return response


@app.on_event("startup")
async def start():
    global pool
    pool = await asyncpg.create_pool(
        host=DB_HOST,
        port=DB_PORT,
        user=DB_USER,
        password=DB_PASSWORD,
        database=DB_NAME,
        min_size=1,
        max_size=5,
    )


@app.on_event("shutdown")
async def stop():
    if pool:
        await pool.close()


@app.get("/metrics")
async def metrics():
    """Endpoint pour Prometheus scraping"""
    return Response(content=generate_latest(), media_type=CONTENT_TYPE_LATEST)


@app.get("/health")
async def health():
    return {"status": "ok"}


@app.get("/symbols", response_model=List[str])
async def symbols():
    async with pool.acquire() as c:
        rows = await c.fetch("SELECT DISTINCT symbol FROM ohlcv_1m ORDER BY symbol;")
    return [r["symbol"] for r in rows]


@app.get("/windows", response_model=List[str])
async def windows():
    return ["1 minute", "5 minutes", "1 hour", "1 day"]


@app.get("/ohlcv")
async def ohlcv(
    symbol: str,
    window: Literal["1 minute", "5 minutes", "1 hour", "1 day"] = "1 minute",
    limit: int = 500,
    since: Optional[str] = None,  # "2025-08-20T15:00:00Z"
    until: Optional[str] = None,
):
    limit = max(1, min(int(limit), 5000))  # borne côté serveur

    # Récupérer le nom de la table selon la granularité
    table_name = WINDOW_TO_TABLE.get(window, "ohlcv_1m")

    base = (
        f"SELECT ts, symbol, open, high, low, close, volume, ticks "
        f"FROM {table_name} WHERE symbol = $1"
    )
    args = [symbol.upper()]
    i = 2
    if since:
        base += f" AND ts >= ${i}"
        args.append(since)
        i += 1
    if until:
        base += f" AND ts <= ${i}"
        args.append(until)
        i += 1
    sql = base + f" ORDER BY ts DESC LIMIT {limit}"

    import time

    start_time = time.time()
    async with pool.acquire() as c:
        rows = await c.fetch(sql, *args)
    DB_QUERY_DURATION.labels(query_type="ohlcv").observe(time.time() - start_time)

    data = [
        {
            "ts": r["ts"].replace(tzinfo=timezone.utc).astimezone(PARIS_TZ).isoformat(),
            "symbol": r["symbol"],
            "window": window,  # Ajout de window pour compatibilité frontend
            "open": r["open"],
            "high": r["high"],
            "low": r["low"],
            "close": r["close"],
            "volume": (
                r["volume"] if r["volume"] and not (r["volume"] != r["volume"]) else 0
            ),  # Convert NaN to 0
            "ticks": r["ticks"],
        }
        for r in reversed(rows)
    ]

    # Mise à jour métrique Prometheus
    PRICE_DATA_POINTS.labels(symbol=symbol.upper(), window=window).set(len(data))

    return {"count": len(data), "items": data}


@app.get("/indicators")
async def indicators(
    symbol: str,
    window: Literal["1 minute", "5 minutes", "1 hour", "1 day"] = "1 minute",
    limit: int = 500,
):
    try:
        limit = max(1, min(limit, 5000))

        # Récupérer le nom de la table selon la granularité
        table_name = WINDOW_TO_INDICATORS_TABLE.get(window, "indicators_1m")

        # Sélectionner les colonnes de volatilité selon la table
        vol_columns = {
            "indicators_1m": "vol1h",
            "indicators_5m": "vol1h",
            "indicators_1h": "vol24h",
            "indicators_1d": "vol30d",
        }
        vol_col = vol_columns.get(table_name, "vol1h")

        print(f"DEBUG: window={window}, table_name={table_name}, vol_col={vol_col}")

        sql = (
            f"SELECT ts, symbol, sma20, sma50, ema12, ema26, rsi14, {vol_col} as volatility "
            f"FROM {table_name} WHERE symbol=$1 "
            f"ORDER BY ts DESC LIMIT {limit}"
        )
        print(f"DEBUG: SQL={sql}")
    except Exception as e:
        print(f"ERROR in indicators setup: {e}")
        raise

    import time

    start_time = time.time()
    async with pool.acquire() as c:
        rows = await c.fetch(sql, symbol.upper())
    DB_QUERY_DURATION.labels(query_type="indicators").observe(time.time() - start_time)

    def safe_float(val):
        """Convert NaN/Infinity to None for JSON compliance"""
        if val is None:
            return None
        try:
            if not (-1e308 < float(val) < 1e308):  # Check for infinity
                return None
            if val != val:  # Check for NaN
                return None
            return float(val)
        except (ValueError, TypeError):
            return None

    items = [
        {
            "ts": r["ts"].replace(tzinfo=timezone.utc).astimezone(PARIS_TZ).isoformat(),
            "symbol": r["symbol"],
            "window": window,  # Ajout de window pour compatibilité
            "sma20": safe_float(r["sma20"]),
            "sma50": safe_float(r["sma50"]),
            "ema12": safe_float(r["ema12"]),
            "ema26": safe_float(r["ema26"]),
            "rsi14": safe_float(r["rsi14"]),
            "volatility": safe_float(r["volatility"]),
        }
        for r in reversed(rows)
    ]
    return {"count": len(items), "items": items}


@app.get("/stream")
async def stream(
    symbol: str,
    window: Literal["1 minute", "5 minutes", "1 hour", "1 day"] = "1 minute",
):
    # Récupérer les noms de tables
    ohlcv_table = WINDOW_TO_TABLE.get(window, "ohlcv_1m")
    indicators_table = WINDOW_TO_INDICATORS_TABLE.get(window, "indicators_1m")

    async def gen():
        while True:
            async with pool.acquire() as c:
                r1 = await c.fetchrow(
                    f"SELECT ts, close FROM {ohlcv_table} WHERE symbol=$1 ORDER BY ts DESC LIMIT 1",
                    symbol.upper(),
                )
                r2 = await c.fetchrow(
                    f"SELECT ts, ema12, ema26, rsi14 FROM {indicators_table} WHERE symbol=$1 ORDER BY ts DESC LIMIT 1",
                    symbol.upper(),
                )
            payload = {"symbol": symbol.upper(), "window": window}
            if r1:
                payload["last_close"] = {
                    "ts": r1["ts"]
                    .replace(tzinfo=timezone.utc)
                    .astimezone(PARIS_TZ)
                    .isoformat(),
                    "close": r1["close"],
                }
            if r2:
                payload["last_ind"] = {
                    "ts": r2["ts"]
                    .replace(tzinfo=timezone.utc)
                    .astimezone(PARIS_TZ)
                    .isoformat(),
                    "ema12": r2["ema12"],
                    "ema26": r2["ema26"],
                    "rsi14": r2["rsi14"],
                }
            yield f"data: {json.dumps(payload)}\n\n"
            await asyncio.sleep(2)

    return StreamingResponse(gen(), media_type="text/event-stream")


@app.get("/orderbook")
async def orderbook(
    symbol: str,
    window: Literal["1 minute", "5 minutes", "1 hour", "1 day"] = "1 minute",
):
    """
    Simule un order book à partir des données OHLCV
    Génère des niveaux de prix autour du prix actuel
    """
    table_name = WINDOW_TO_TABLE.get(window, "ohlcv_1m")

    async with pool.acquire() as c:
        # Récupérer le dernier prix
        last_row = await c.fetchrow(
            f"SELECT close FROM {table_name} WHERE symbol=$1 ORDER BY ts DESC LIMIT 1",
            symbol.upper(),
        )

    if not last_row:
        return {"bids": [], "asks": []}

    current_price = float(last_row["close"])

    # Générer des niveaux de prix autour du prix actuel
    import random

    bids = []
    asks = []

    # Génération de 15 niveaux d'achats (bids) - prix décroissants
    for i in range(15):
        price = current_price * (1 - (i + 1) * 0.0005)  # -0.05% par niveau
        amount = random.uniform(0.01, 2.0)
        bids.append({"price": price, "amount": amount})

    # Génération de 15 niveaux de ventes (asks) - prix croissants
    for i in range(15):
        price = current_price * (1 + (i + 1) * 0.0005)  # +0.05% par niveau
        amount = random.uniform(0.01, 2.0)
        asks.append({"price": price, "amount": amount})

    return {"bids": bids, "asks": asks}


@app.get("/recent-trades")
async def recent_trades(
    symbol: str,
    window: Literal["1 minute", "5 minutes", "1 hour", "1 day"] = "1 minute",
    limit: int = 50,
):
    """
    Simule des trades récents à partir des données OHLCV
    """
    limit = max(1, min(limit, 100))
    table_name = WINDOW_TO_TABLE.get(window, "ohlcv_1m")

    async with pool.acquire() as c:
        rows = await c.fetch(
            f"SELECT ts, close, high, low, ticks FROM {table_name} "
            f"WHERE symbol=$1 ORDER BY ts DESC LIMIT $2",
            symbol.upper(),
            limit,
        )

    import random

    trades = []
    for row in rows:
        # Simuler plusieurs trades par candle
        num_trades = random.randint(1, 3)
        for _ in range(num_trades):
            price = random.uniform(float(row["low"]), float(row["high"]))
            amount = random.uniform(0.001, 0.5)
            side = random.choice(["buy", "sell"])
            trades.append(
                {
                    "timestamp": row["ts"]
                    .replace(tzinfo=timezone.utc)
                    .astimezone(PARIS_TZ)
                    .isoformat(),
                    "price": price,
                    "amount": amount,
                    "side": side,
                }
            )

    # Trier par timestamp décroissant (plus récent en premier)
    trades.sort(key=lambda x: x["timestamp"], reverse=True)

    return {"count": len(trades), "trades": trades[:limit]}


@app.get("/ticker-24h")
async def ticker_24h():
    """
    Retourne le ticker 24h pour tous les symboles
    """
    async with pool.acquire() as c:
        symbols = await c.fetch("SELECT DISTINCT symbol FROM ohlcv_1m ORDER BY symbol")

    tickers = []

    for symbol_row in symbols:
        symbol = symbol_row["symbol"]

        async with pool.acquire() as c:
            # Récupérer les données des dernières 24h (1440 minutes)
            rows = await c.fetch(
                "SELECT ts, close, high, low, ticks FROM ohlcv_1m "
                "WHERE symbol=$1 AND ts >= NOW() - INTERVAL '24 hours' "
                "ORDER BY ts DESC",
                symbol,
            )

        if len(rows) < 2:
            continue

        latest = rows[0]
        oldest = rows[-1]

        last_price = float(latest["close"])
        first_price = float(oldest["close"])
        price_change = last_price - first_price
        price_change_percent = (
            (price_change / first_price) * 100 if first_price > 0 else 0
        )

        high_24h = max(float(r["high"]) for r in rows)
        low_24h = min(float(r["low"]) for r in rows)
        volume_24h = sum(r["ticks"] or 0 for r in rows)

        tickers.append(
            {
                "symbol": symbol,
                "lastPrice": last_price,
                "priceChange": price_change,
                "priceChangePercent": price_change_percent,
                "high24h": high_24h,
                "low24h": low_24h,
                "volume": volume_24h,
            }
        )

    return {"count": len(tickers), "tickers": tickers}
