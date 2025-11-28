#!/usr/bin/env bash
set -euo pipefail

KAFKA_CONTAINER="${KAFKA_CONTAINER:-kafka}"
BROKER="${BROKER:-kafka:9092}"

create_topic() {
  local name="$1" partitions="${2:-6}" retention_ms="${3:-604800000}"  # 7j par défaut
  echo "→ Creating topic $name (partitions=$partitions, retention.ms=$retention_ms)"
  docker exec -i "$KAFKA_CONTAINER" kafka-topics \
    --bootstrap-server "$BROKER" \
    --create --if-not-exists \
    --topic "$name" \
    --partitions "$partitions" \
    --replication-factor 1
  docker exec -i "$KAFKA_CONTAINER" kafka-configs \
    --bootstrap-server "$BROKER" \
    --alter --entity-type topics --entity-name "$name" \
    --add-config "retention.ms=$retention_ms"
}

# Topics projet
create_topic prices-raw   6 86400000      # 24h pour debug/replay
create_topic prices-clean 6 604800000     # 7j
create_topic metrics-agg  6 604800000     # 7j
create_topic prices-dead 3 604800000

echo "✔ Topics prêts."
