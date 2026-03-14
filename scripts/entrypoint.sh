#!/bin/sh
# TripGo OSRM - Docker entrypoint
# If processed data doesn't exist, run prepare-data.sh, then start osrm-routed

set -e

DATA_DIR="${DATA_DIR:-/data}"
OSRM_FILE="$DATA_DIR/vietnam-latest.osrm"

if [ ! -f "$OSRM_FILE" ]; then
    echo "Processed OSRM data not found. Running prepare-data.sh..."
    if [ -f /scripts/prepare-data.sh ]; then
        sh /scripts/prepare-data.sh
    else
        echo "Error: prepare-data.sh not found and no preprocessed data at $OSRM_FILE"
        exit 1
    fi
fi

echo "Starting OSRM routed..."
exec osrm-routed --algorithm mld "$OSRM_FILE" --port 5000
