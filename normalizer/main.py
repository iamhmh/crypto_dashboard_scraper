import os
import json
import asyncio
import hashlib
import random
from aiokafka import AIOKafkaConsumer, AIOKafkaProducer

BROKERS = os.getenv("KAFKA_BROKERS", "kafka:9092")
IN_TOPIC = os.getenv("KAFKA_PRICES_RAW", "prices-raw")
OUT_TOPIC = os.getenv("KAFKA_PRICES_CLEAN", "prices-clean")
GROUP_ID = os.getenv("GROUP_ID", "normalizer-1")

DLQ_TOPIC = os.getenv("KAFKA_PRICES_DLQ", "prices-dead")
_seen = set()


def normalize(msg: dict) -> dict | None:
    try:
        ts = int(msg["ts"])
        sym = str(msg["symbol"]).upper()
        price = float(msg["price"])
        volume = float(msg.get("volume", 0))  # Volume en USDT
        if price <= 0:
            return None
        k = f"{sym}:{ts}".encode()
        h = hashlib.md5(k).hexdigest()
        if h in _seen:
            return None
        _seen.add(h)
        if len(_seen) > 10000:
            _seen.clear()
        return {
            "ts": ts,
            "symbol": sym,
            "price": round(price, 6),
            "volume": round(volume, 2),
            "source": msg.get("source", ""),
        }
    except Exception:
        return None


async def run():
    consumer = AIOKafkaConsumer(
        IN_TOPIC,
        bootstrap_servers=BROKERS,
        group_id=GROUP_ID,
        value_deserializer=lambda v: json.loads(v.decode()),
        enable_auto_commit=True,
        auto_offset_reset="latest",
    )
    producer = AIOKafkaProducer(
        bootstrap_servers=BROKERS,
        acks="all",
        value_serializer=lambda v: json.dumps(v).encode(),
    )
    await consumer.start()
    await producer.start()
    try:
        async for record in consumer:
            out = normalize(record.value)
            if out:
                await producer.send_and_wait(OUT_TOPIC, out, key=out["symbol"].encode())
            else:
                await producer.send_and_wait(DLQ_TOPIC, record.value)  # DLQ
            await asyncio.sleep(random.uniform(0, 0.02))  # petit jitter

    finally:
        await consumer.stop()
        await producer.stop()


if __name__ == "__main__":
    asyncio.run(run())
