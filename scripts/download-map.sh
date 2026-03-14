#!/bin/bash
# TripGo OSRM - Download Vietnam OSM data from Geofabrik

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
DATA_DIR="${DATA_DIR:-$REPO_ROOT/data}"
URL="https://download.geofabrik.de/asia/vietnam-latest.osm.pbf"
OUTPUT_FILE="$DATA_DIR/vietnam-latest.osm.pbf"

mkdir -p "$DATA_DIR"

echo "Downloading Vietnam OSM data from Geofabrik..."
echo "  URL: $URL"
echo "  Output: $OUTPUT_FILE"

if command -v wget &> /dev/null; then
    wget -O "$OUTPUT_FILE" "$URL"
elif command -v curl &> /dev/null; then
    curl -L -o "$OUTPUT_FILE" "$URL"
else
    echo "Error: Neither wget nor curl found. Please install one of them."
    exit 1
fi

echo "Download complete: $OUTPUT_FILE"
