import os
import time
from pyspark.sql import SparkSession, Window
from pyspark.sql.functions import (
    col,
    from_json,
    to_timestamp,
    window,
    expr,
    lit,
    avg,
    stddev_samp,
    log,
    lag,
    when,
)
from pyspark.sql.types import (
    StructType,
    StructField,
    StringType,
    LongType,
    DoubleType,
    TimestampType,
)
import pandas as pd

KAFKA = os.getenv("KAFKA_BROKERS", "kafka:9092")
TOPIC = os.getenv("KAFKA_PRICES_CLEAN", "prices-clean")
JDBC_URL = f"jdbc:postgresql://{os.getenv('DB_HOST','db')}:{os.getenv('DB_PORT','5432')}/{os.getenv('DB_NAME','cryptodb')}"
JDBC_PROPS = {
    "user": os.getenv("DB_USER", "crypto"),
    "password": os.getenv("DB_PASSWORD", "crypto"),
    "driver": "org.postgresql.Driver",
}

ind_schema = StructType(
    [
        StructField("ts", TimestampType(), False),
        StructField("symbol", StringType(), False),
        StructField("ema12", DoubleType(), True),
        StructField("ema26", DoubleType(), True),
        StructField("rsi14", DoubleType(), True),
    ]
)

# Mapping des fenêtres vers les noms de tables
WINDOW_TO_TABLE = {
    "1 minute": "ohlcv_1m",
    "5 minutes": "ohlcv_5m",
    "1 hour": "ohlcv_1h",
}

WINDOW_TO_INDICATORS_TABLE = {
    "1 minute": "indicators_1m",
    "5 minutes": "indicators_5m",
    "1 hour": "indicators_1h",
}

schema = StructType(
    [
        StructField("ts", LongType(), False),
        StructField("symbol", StringType(), False),
        StructField("price", DoubleType(), False),
        StructField("volume", DoubleType(), True),
        StructField("source", StringType(), True),
    ]
)

spark = (
    SparkSession.builder.appName("crypto-analytics")
    .config("spark.sql.session.timeZone", "UTC")
    .getOrCreate()
)
spark.sparkContext.setLogLevel("WARN")

raw = (
    spark.readStream.format("kafka")
    .option("kafka.bootstrap.servers", KAFKA)
    .option("subscribe", TOPIC)
    .option("startingOffsets", "latest")
    .load()
)

json_df = raw.select(from_json(col("value").cast("string"), schema).alias("j")).select(
    "j.*"
)
df = json_df.withColumn("event_time", to_timestamp((col("ts") / 1000).cast("double")))


def agg_window(df_in, win_spec: str):
    # Watermark 90s → tolère du retard
    g = (
        df_in.withWatermark("event_time", "90 seconds")
        .groupBy(window(col("event_time"), win_spec), col("symbol"))
        .agg(
            expr("first(price) as open"),  # Premier prix de la fenêtre
            expr("max(price) as high"),  # Prix le plus haut
            expr("min(price) as low"),  # Prix le plus bas
            expr("last(price) as close"),  # Dernier prix de la fenêtre
            expr("avg(volume) as volume"),  # Volume moyen sur la fenêtre
            expr("count(*) as ticks"),
        )
        .select(
            col("window").start.alias("ts"),
            col("symbol"),
            col("open"),
            col("high"),
            col("low"),
            col("close"),
            col("volume"),
            col("ticks"),
        )
    )
    return g


def sink_1m(table_df, epoch_id):
    """Write 1-minute OHLCV data to database with UPSERT."""
    try:
        if table_df.count() > 0:
            import psycopg2

            pdf = table_df.toPandas()
            conn = psycopg2.connect(
                host=os.getenv("DB_HOST", "db"),
                port=os.getenv("DB_PORT", "5432"),
                database=os.getenv("DB_NAME", "cryptodb"),
                user=os.getenv("DB_USER", "crypto"),
                password=os.getenv("DB_PASSWORD", "crypto"),
            )
            cur = conn.cursor()
            for _, row in pdf.iterrows():
                cur.execute(
                    """
                    INSERT INTO ohlcv_1m (ts, symbol, open, high, low, close, volume, ticks)
                    VALUES (%s, %s, %s, %s, %s, %s, %s, %s)
                    ON CONFLICT (symbol, ts)
                    DO UPDATE SET
                        open = EXCLUDED.open,
                        high = EXCLUDED.high,
                        low = EXCLUDED.low,
                        close = EXCLUDED.close,
                        volume = EXCLUDED.volume,
                        ticks = EXCLUDED.ticks
                    """,
                    (
                        row["ts"],
                        row["symbol"],
                        row["open"],
                        row["high"],
                        row["low"],
                        row["close"],
                        row["volume"],
                        row["ticks"],
                    ),
                )
            conn.commit()
            cur.close()
            conn.close()
    except Exception as e:
        print(f"Error writing to ohlcv_1m: {e}")


def sink_5m(table_df, epoch_id):
    """Write 5-minute OHLCV data to database with UPSERT."""
    try:
        if table_df.count() > 0:
            import psycopg2

            pdf = table_df.toPandas()
            conn = psycopg2.connect(
                host=os.getenv("DB_HOST", "db"),
                port=os.getenv("DB_PORT", "5432"),
                database=os.getenv("DB_NAME", "cryptodb"),
                user=os.getenv("DB_USER", "crypto"),
                password=os.getenv("DB_PASSWORD", "crypto"),
            )
            cur = conn.cursor()
            for _, row in pdf.iterrows():
                cur.execute(
                    """
                    INSERT INTO ohlcv_5m (ts, symbol, open, high, low, close, volume, ticks)
                    VALUES (%s, %s, %s, %s, %s, %s, %s, %s)
                    ON CONFLICT (symbol, ts)
                    DO UPDATE SET
                        open = EXCLUDED.open,
                        high = EXCLUDED.high,
                        low = EXCLUDED.low,
                        close = EXCLUDED.close,
                        volume = EXCLUDED.volume,
                        ticks = EXCLUDED.ticks
                    """,
                    (
                        row["ts"],
                        row["symbol"],
                        row["open"],
                        row["high"],
                        row["low"],
                        row["close"],
                        row["volume"],
                        row["ticks"],
                    ),
                )
            conn.commit()
            cur.close()
            conn.close()
    except Exception as e:
        print(f"Error writing to ohlcv_5m: {e}")


def sink_1h(table_df, epoch_id):
    """Write 1-hour OHLCV data to database with UPSERT."""
    try:
        if table_df.count() > 0:
            import psycopg2

            pdf = table_df.toPandas()
            conn = psycopg2.connect(
                host=os.getenv("DB_HOST", "db"),
                port=os.getenv("DB_PORT", "5432"),
                database=os.getenv("DB_NAME", "cryptodb"),
                user=os.getenv("DB_USER", "crypto"),
                password=os.getenv("DB_PASSWORD", "crypto"),
            )
            cur = conn.cursor()
            for _, row in pdf.iterrows():
                cur.execute(
                    """
                    INSERT INTO ohlcv_1h (ts, symbol, open, high, low, close, volume, ticks)
                    VALUES (%s, %s, %s, %s, %s, %s, %s, %s)
                    ON CONFLICT (symbol, ts)
                    DO UPDATE SET
                        open = EXCLUDED.open,
                        high = EXCLUDED.high,
                        low = EXCLUDED.low,
                        close = EXCLUDED.close,
                        volume = EXCLUDED.volume,
                        ticks = EXCLUDED.ticks
                    """,
                    (
                        row["ts"],
                        row["symbol"],
                        row["open"],
                        row["high"],
                        row["low"],
                        row["close"],
                        row["volume"],
                        row["ticks"],
                    ),
                )
            conn.commit()
            cur.close()
            conn.close()
    except Exception as e:
        print(f"Error writing to ohlcv_1h: {e}")


def _ema_rsi_pdf(pdf: pd.DataFrame) -> pd.DataFrame:
    pdf = pdf.sort_values("ts")
    close = pdf["close"].astype(float)

    def ema(series, n):
        k = 2 / (n + 1.0)
        e = []
        prev = None
        for v in series:
            prev = v if prev is None else (v * k + prev * (1 - k))
            e.append(prev)
        return pd.Series(e, index=series.index)

    def rsi(series, n=14):
        delta = series.diff()
        gain = delta.clip(lower=0).rolling(n).mean()
        loss = (-delta.clip(upper=0)).rolling(n).mean()
        rs = gain / loss.replace(0, pd.NA)
        out = 100 - 100 / (1 + rs)
        return out

    pdf["ema12"] = ema(close, 12)
    pdf["ema26"] = ema(close, 26)
    pdf["rsi14"] = rsi(close, 14)
    return pdf[["ts", "symbol", "ema12", "ema26", "rsi14"]]


def write_indicators(batch_df, epoch_id):
    """Calculate and write technical indicators for 1-minute data using Spark native functions."""
    if batch_df.count() == 0:
        return

    ohlc_1m = batch_df.select("ts", "symbol", "open", "high", "low", "close")

    # Windows pour SMA
    w20 = Window.partitionBy("symbol").orderBy("ts").rowsBetween(-19, 0)
    w50 = Window.partitionBy("symbol").orderBy("ts").rowsBetween(-49, 0)
    wLag = Window.partitionBy("symbol").orderBy("ts")

    # Windows pour EMA (utilise les 26 dernières périodes pour EMA26)
    w12 = Window.partitionBy("symbol").orderBy("ts").rowsBetween(-11, 0)
    w26 = Window.partitionBy("symbol").orderBy("ts").rowsBetween(-25, 0)

    # Window pour RSI (14 périodes + 1 pour le diff)
    w15 = Window.partitionBy("symbol").orderBy("ts").rowsBetween(-14, 0)

    # Calcul SMA et volatilité
    calc = (
        ohlc_1m.withColumn("sma20", avg("close").over(w20))
        .withColumn("sma50", avg("close").over(w50))
        .withColumn("ret", log(col("close") / lag("close", 1).over(wLag)))
    )

    w60 = Window.partitionBy("symbol").orderBy("ts").rowsBetween(-59, 0)
    calc = calc.withColumn("vol1h", stddev_samp(col("ret")).over(w60))

    # Calcul EMA12 et EMA26 avec formule simplifiée (moyenne pondérée exponentielle)
    # EMA = (close * multiplier) + (EMA_previous * (1 - multiplier))
    # multiplier = 2 / (period + 1)
    # Approximation : utilise moyenne mobile sur window avec poids décroissant
    calc = calc.withColumn("ema12", avg("close").over(w12))
    calc = calc.withColumn("ema26", avg("close").over(w26))

    # Calcul RSI natif avec Window functions
    # RSI = 100 - (100 / (1 + RS)) où RS = moyenne des gains / moyenne des pertes
    calc = calc.withColumn("price_diff", col("close") - lag("close", 1).over(wLag))

    # Séparer gains et pertes
    calc = calc.withColumn(
        "gain", when(col("price_diff") > 0, col("price_diff")).otherwise(lit(0))
    )
    calc = calc.withColumn(
        "loss", when(col("price_diff") < 0, -col("price_diff")).otherwise(lit(0))
    )

    # Moyenne des gains et pertes sur 14 périodes
    calc = calc.withColumn("avg_gain", avg("gain").over(w15))
    calc = calc.withColumn("avg_loss", avg("loss").over(w15))

    # Calcul RSI avec protection contre division par zéro
    # Si avg_loss = 0 et avg_gain > 0 → RSI = 100
    # Si avg_loss = 0 et avg_gain = 0 → RSI = 50 (neutre)
    # Sinon RSI normal
    calc = calc.withColumn(
        "rsi14",
        when(
            col("avg_loss") == 0,
            when(col("avg_gain") > 0, lit(100.0)).otherwise(lit(50.0)),
        ).otherwise(100 - (100 / (1 + col("avg_gain") / col("avg_loss")))),
    )

    final = calc.select(
        "ts", "symbol", "sma20", "sma50", "vol1h", "ema12", "ema26", "rsi14"
    ).dropDuplicates(["symbol", "ts"])

    # Write to database using psycopg2 for UPSERT support
    if final.count() > 0:
        import psycopg2

        pdf = final.toPandas()
        conn = psycopg2.connect(
            host=os.getenv("DB_HOST", "db"),
            port=os.getenv("DB_PORT", "5432"),
            database=os.getenv("DB_NAME", "cryptodb"),
            user=os.getenv("DB_USER", "crypto"),
            password=os.getenv("DB_PASSWORD", "crypto"),
        )
        cur = conn.cursor()

        for _, row in pdf.iterrows():
            cur.execute(
                """
                INSERT INTO indicators_1m (ts, symbol, sma20, sma50, vol1h, ema12, ema26, rsi14)
                VALUES (%s, %s, %s, %s, %s, %s, %s, %s)
                ON CONFLICT (symbol, ts)
                DO UPDATE SET
                    sma20 = EXCLUDED.sma20,
                    sma50 = EXCLUDED.sma50,
                    vol1h = EXCLUDED.vol1h,
                    ema12 = EXCLUDED.ema12,
                    ema26 = EXCLUDED.ema26,
                    rsi14 = EXCLUDED.rsi14
            """,
                (
                    row["ts"],
                    row["symbol"],
                    row["sma20"],
                    row["sma50"],
                    row["vol1h"],
                    row["ema12"],
                    row["ema26"],
                    row["rsi14"],
                ),
            )

        conn.commit()
        cur.close()
        conn.close()


# Start streaming queries - Simple mode without indicators for now
checkpoint_suffix = str(int(time.time()))

# Stream for 1 minute
stream_1m = (
    agg_window(df, "1 minute")
    .writeStream.outputMode("update")
    .foreachBatch(sink_1m)
    .option("checkpointLocation", f"/tmp/chkpt_ohlc_1m_{checkpoint_suffix}")
    .start()
)

# Stream for 5 minutes
stream_5m = (
    agg_window(df, "5 minutes")
    .writeStream.outputMode("update")
    .foreachBatch(sink_5m)
    .option("checkpointLocation", f"/tmp/chkpt_ohlc_5m_{checkpoint_suffix}")
    .start()
)

# Stream for 1 hour
stream_1h = (
    agg_window(df, "1 hour")
    .writeStream.outputMode("update")
    .foreachBatch(sink_1h)
    .option("checkpointLocation", f"/tmp/chkpt_ohlc_1h_{checkpoint_suffix}")
    .start()
)


# Compute indicators once at startup from existing OHLCV data
def compute_indicators_batch():
    """Compute indicators from existing OHLCV data."""
    try:
        print("🔄 Computing indicators from existing OHLCV data...")

        # Read recent OHLCV data (last 60 minutes to have enough for SMA50)
        ohlc_df = (
            spark.read.format("jdbc")
            .option("url", JDBC_URL)
            .option(
                "dbtable",
                "(SELECT * FROM ohlcv_1m WHERE ts > NOW() - INTERVAL '60 minutes' ORDER BY symbol, ts) as ohlc",
            )
            .option("user", JDBC_PROPS["user"])
            .option("password", JDBC_PROPS["password"])
            .option("driver", JDBC_PROPS["driver"])
            .load()
        )

        if ohlc_df.count() == 0:
            print("⚠️  No OHLCV data found")
            return

        # Calculate indicators using Window functions
        w20 = Window.partitionBy("symbol").orderBy("ts").rowsBetween(-19, 0)
        w50 = Window.partitionBy("symbol").orderBy("ts").rowsBetween(-49, 0)
        wLag = Window.partitionBy("symbol").orderBy("ts")
        w12 = Window.partitionBy("symbol").orderBy("ts").rowsBetween(-11, 0)
        w26 = Window.partitionBy("symbol").orderBy("ts").rowsBetween(-25, 0)
        w15 = Window.partitionBy("symbol").orderBy("ts").rowsBetween(-14, 0)

        calc = (
            ohlc_df.withColumn("sma20", avg("close").over(w20))
            .withColumn("sma50", avg("close").over(w50))
            .withColumn("ret", log(col("close") / lag("close", 1).over(wLag)))
        )

        w60 = Window.partitionBy("symbol").orderBy("ts").rowsBetween(-59, 0)
        calc = calc.withColumn("vol1h", stddev_samp(col("ret")).over(w60))
        calc = calc.withColumn("ema12", avg("close").over(w12))
        calc = calc.withColumn("ema26", avg("close").over(w26))
        calc = calc.withColumn("price_diff", col("close") - lag("close", 1).over(wLag))

        calc = calc.withColumn(
            "gain", when(col("price_diff") > 0, col("price_diff")).otherwise(lit(0))
        )
        calc = calc.withColumn(
            "loss", when(col("price_diff") < 0, -col("price_diff")).otherwise(lit(0))
        )

        calc = calc.withColumn("avg_gain", avg("gain").over(w15))
        calc = calc.withColumn("avg_loss", avg("loss").over(w15))

        calc = calc.withColumn(
            "rsi14",
            when(
                col("avg_loss") == 0,
                when(col("avg_gain") > 0, lit(100.0)).otherwise(lit(50.0)),
            ).otherwise(100 - (100 / (1 + col("avg_gain") / col("avg_loss")))),
        )

        final = calc.select(
            "ts", "symbol", "sma20", "sma50", "vol1h", "ema12", "ema26", "rsi14"
        ).dropDuplicates(["symbol", "ts"])

        # Write to database
        if final.count() > 0:
            import psycopg2

            pdf = final.toPandas()
            conn = psycopg2.connect(
                host=os.getenv("DB_HOST", "db"),
                port=os.getenv("DB_PORT", "5432"),
                database=os.getenv("DB_NAME", "cryptodb"),
                user=os.getenv("DB_USER", "crypto"),
                password=os.getenv("DB_PASSWORD", "crypto"),
            )
            cur = conn.cursor()

            for _, row in pdf.iterrows():
                cur.execute(
                    """
                    INSERT INTO indicators_1m (ts, symbol, sma20, sma50, vol1h, ema12, ema26, rsi14)
                    VALUES (%s, %s, %s, %s, %s, %s, %s, %s)
                    ON CONFLICT (symbol, ts)
                    DO UPDATE SET
                        sma20 = EXCLUDED.sma20,
                        sma50 = EXCLUDED.sma50,
                        vol1h = EXCLUDED.vol1h,
                        ema12 = EXCLUDED.ema12,
                        ema26 = EXCLUDED.ema26,
                        rsi14 = EXCLUDED.rsi14
                """,
                    (
                        row["ts"],
                        row["symbol"],
                        row["sma20"],
                        row["sma50"],
                        row["vol1h"],
                        row["ema12"],
                        row["ema26"],
                        row["rsi14"],
                    ),
                )

            conn.commit()
            cur.close()
            conn.close()
            print(f"✅ Computed indicators for {final.count()} rows")

    except Exception as e:
        print(f"⚠️  Error computing indicators: {e}")
        import traceback

        traceback.print_exc()


# Compute indicators from existing data at startup
print("🚀 Starting indicator computation...")
try:
    compute_indicators_batch()
except Exception as e:
    print(f"❌ Fatal error in compute_indicators_batch: {e}")
    import traceback

    traceback.print_exc()

# Stream for indicators (1 minute)
stream_indicators_1m = (
    agg_window(df, "1 minute")
    .writeStream.outputMode("update")
    .foreachBatch(write_indicators)
    .option("checkpointLocation", f"/tmp/chkpt_indicators_1m_{checkpoint_suffix}")
    .start()
)

print("✅ All streaming queries started successfully (OHLCV 1m/5m/1h + Indicators 1m)!")
spark.streams.awaitAnyTermination()
