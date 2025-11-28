import os
import json
import asyncio
import time
import aiohttp
from aiokafka import AIOKafkaProducer

BROKERS = os.getenv("KAFKA_BROKERS", "kafka:9092")
TOPIC = os.getenv("KAFKA_PRICES_RAW", "prices-raw")
SYMBOLS = [s.strip().upper() for s in os.getenv("SYMBOLS", "BTC,ETH").split(",")]
POLL_INTERVAL = float(os.getenv("POLL_INTERVAL", "1"))

# mapping simple pour CoinCap
ASSET_IDS = {
    "BTC": "bitcoin",
    "ETH": "ethereum",
    "BNB": "binancecoin",
    "SOL": "solana",
    "XRP": "ripple",
    "ADA": "cardano",
    "DOGE": "dogecoin",
    "MATIC": "polygon",
    "LTC": "litecoin",
    "DOT": "polkadot",
}

HEADERS = {"Accept": "application/json", "User-Agent": "crypto-dashboard/1.0"}


async def fetch_prices(session: aiohttp.ClientSession):
    """Fetch prices AND volume from Binance API /ticker/24hr (public, no auth needed)"""
    url = "https://api.binance.com/api/v3/ticker/24hr"
    async with session.get(url, timeout=10) as r:
        data = await r.json()
        out = {}
        # Map Binance symbols to our format
        binance_map = {
            "BTCUSDT": "BTC",
            "ETHUSDT": "ETH",
            "BNBUSDT": "BNB",
            "SOLUSDT": "SOL",
            "XRPUSDT": "XRP",
            "ADAUSDT": "ADA",
            "DOGEUSDT": "DOGE",
            "MATICUSDT": "MATIC",
            "LTCUSDT": "LTC",
            "DOTUSDT": "DOT",
        }
        for item in data:
            symbol_pair = item.get("symbol", "")
            if symbol_pair in binance_map:
                symbol = binance_map[symbol_pair]
                if symbol in SYMBOLS and "lastPrice" in item and "quoteVolume" in item:
                    out[symbol] = {
                        "price": float(item["lastPrice"]),
                        "volume": float(item["quoteVolume"]),  # Volume en USDT
                    }
        return out


async def run():
    print(
        f"🚀 Scraper starting... Brokers: {BROKERS}, Topic: {TOPIC}, Symbols: {SYMBOLS}"
    )
    producer = AIOKafkaProducer(
        bootstrap_servers=BROKERS,
        acks="all",
        value_serializer=lambda v: json.dumps(v).encode(),
    )
    print("📡 Connecting to Kafka...")
    await producer.start()
    print("✅ Kafka producer started!")
    try:
        async with aiohttp.ClientSession() as session:
            while True:
                try:
                    prices = await fetch_prices(session)
                    print(f"💰 Fetched {len(prices)} prices")
                    ts = int(time.time() * 1000)
                    for sym, data in prices.items():
                        msg = {
                            "ts": ts,
                            "symbol": sym,
                            "price": round(data["price"], 6),
                            "volume": round(data["volume"], 2),
                            "source": "binance",
                        }
                        await producer.send_and_wait(TOPIC, msg, key=sym.encode())
                        print(
                            f"📤 Sent {sym}: ${data['price']:.2f} (Vol: ${data['volume']/1e6:.2f}M)"
                        )
                    await asyncio.sleep(POLL_INTERVAL)
                except Exception as e:
                    print(f"❌ scraper error: {e}")
                    await asyncio.sleep(2)
    finally:
        await producer.stop()
        print("🛑 Scraper stopped")


if __name__ == "__main__":
    asyncio.run(run())
