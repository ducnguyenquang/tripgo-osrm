# TripGo OSRM

OSRM (Open Source Routing Machine) service for **TripGo**, providing turn-by-turn routing for Vietnam.

## Build and Run

### Prerequisites

- Docker
- Vietnam OSM data (see Data Preparation)

### Data Preparation

1. **Download Vietnam OSM data** from Geofabrik:

```bash
./scripts/download-map.sh
```

This downloads `vietnam-latest.osm.pbf` to the `data/` directory.

2. **Prepare data** (extract, partition, customize):

```bash
./scripts/prepare-data.sh
```

Or with custom data directory:

```bash
DATA_DIR=/path/to/data ./scripts/prepare-data.sh
```

### Docker Build

The Dockerfile uses a multi-stage build. You must have `vietnam-latest.osm.pbf` in the build context:

```bash
# Ensure data is in place
./scripts/download-map.sh

# Copy or symlink to repo root for Docker build context
cp data/vietnam-latest.osm.pbf ./

# Build
docker build -t tripgo-osrm .

# Run
docker run -p 5000:5000 tripgo-osrm
```

### Using the Entrypoint (with volume)

For development with persistent data:

```bash
# Download and prepare data first
./scripts/download-map.sh
docker run --rm -v $(pwd)/data:/data osrm/osrm-backend \
  sh -c "osrm-extract -p /opt/car.lua /data/vietnam-latest.osm.pbf && \
         osrm-partition /data/vietnam-latest.osrm && \
         osrm-customize /data/vietnam-latest.osrm"

# Run with entrypoint (checks for data, starts server)
docker run -p 5000:5000 -v $(pwd)/data:/data tripgo-osrm
```

### Test

```bash
curl "http://localhost:5000/route/v1/driving/105.7872,10.0346;105.7294,10.0892?overview=false"
```

## Railway Deployment

1. Ensure `vietnam-latest.osm.pbf` is available at build time (e.g. via build-time download or included in repo).
2. Deploy using `railway.toml` configuration.
3. Expose port 5000.

**Note:** The OSM file is ~400MB+. For Railway, consider:
- A build step that downloads the file during image build
- Or a persistent volume with pre-processed data
