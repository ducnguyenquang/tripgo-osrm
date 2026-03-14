# TripGo OSRM - Multi-stage build for Vietnam routing
# Stage 1: Data preparation (extract, partition, customize)
FROM osrm/osrm-backend:latest AS data-prep
WORKDIR /data

# Copy OSM data (run scripts/download-map.sh first; file goes to data/)
COPY data/vietnam-latest.osm.pbf /data/vietnam-latest.osm.pbf

# Extract with car profile
RUN osrm-extract -p /opt/car.lua /data/vietnam-latest.osm.pbf

# Partition and customize for MLD algorithm
RUN osrm-partition /data/vietnam-latest.osrm
RUN osrm-customize /data/vietnam-latest.osrm

# Stage 2: OSRM server
FROM osrm/osrm-backend:latest
WORKDIR /data

# Copy processed data from stage 1
COPY --from=data-prep /data/vietnam-latest.osrm* /data/

EXPOSE 5000

CMD ["osrm-routed", "--algorithm", "mld", "/data/vietnam-latest.osrm", "--port", "5000"]
