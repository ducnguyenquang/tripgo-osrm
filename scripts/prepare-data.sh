#!/bin/bash
# TripGo OSRM - Run extract, partition, customize on OSM data
# Requires: vietnam-latest.osm.pbf in /data or DATA_DIR

set -e

DATA_DIR="${DATA_DIR:-/data}"
OSM_FILE="$DATA_DIR/vietnam-latest.osm.pbf"
PROFILE="${PROFILE:-car}"

if [ ! -f "$OSM_FILE" ]; then
    echo "Error: OSM file not found at $OSM_FILE"
    echo "Run download-map.sh first or set DATA_DIR."
    exit 1
fi

echo "Preparing OSRM data (profile: $PROFILE)..."
cd "$DATA_DIR"

echo "  Extracting..."
osrm-extract -p /opt/car.lua "$OSM_FILE"

echo "  Partitioning..."
osrm-partition vietnam-latest.osrm

echo "  Customizing..."
osrm-customize vietnam-latest.osrm

echo "Done. Start server with: osrm-routed --algorithm mld vietnam-latest.osrm --port 5000"
