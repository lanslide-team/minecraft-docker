#!/bin/bash

ARENA="${ARENA_NAME:-openworld}"
DELAY="${BEDWARS_RESTART_DELAY:-15}"
LOG_FILE="/mc/logs/latest.log"

export MCRCON_HOST=127.0.0.1
export MCRCON_PORT="${RCON_PORT:-25575}"
export MCRCON_PASS="${RCON_PASSWORD:-}"

echo "[BedWars AutoRestart] Waiting for server log..."

while [ ! -f "$LOG_FILE" ]; do
    sleep 2
done

echo "[BedWars AutoRestart] Monitoring $ARENA"
echo "[BedWars AutoRestart] Restart delay: ${DELAY}s"

tail -n 0 -F "$LOG_FILE" | while IFS= read -r line; do
    if [[ "$line" == *"[Server] BEDWARS_ROUND_COMPLETE"* ]]; then

        echo "[BedWars AutoRestart] Round completed"
        echo "[BedWars AutoRestart] Waiting ${DELAY}s for arena reset"

        sleep "$DELAY"

        mcrcon "say Preparing next BedWars round..."

        mcrcon "bw alljoin $ARENA"

        echo "[BedWars AutoRestart] Rejoin command executed"

    fi
done