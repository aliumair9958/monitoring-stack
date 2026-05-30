#!/bin/bash
# deploy.sh — spins up the full monitoring stack on any Linux server

echo "🚀 Starting monitoring stack..."

# Blackbox Exporter
docker run -d \
  --name blackbox \
  --restart always \
  -p 9115:9115 \
  prom/blackbox-exporter

# Node Exporter
docker run -d \
  --name node-exporter \
  --restart always \
  -p 9100:9100 \
  --pid="host" \
  -v "/:/host:ro,rslave" \
  prom/node-exporter \
  --path.rootfs=/host

# Prometheus
docker run -d \
  --name prometheus \
  --restart always \
  -p 9090:9090 \
  --link blackbox:blackbox \
  -v $(pwd)/prometheus.yml:/etc/prometheus/prometheus.yml \
  prom/prometheus

# Grafana
docker run -d \
  --name grafana \
  --restart always \
  -p 3000:3000 \
  grafana/grafana

echo "✅ Stack is up!"
echo "  Prometheus  → http://YOUR_IP:9090"
echo "  Grafana     → http://YOUR_IP:3000  (admin/admin)"
echo "  Blackbox    → http://YOUR_IP:9115"
echo "  Node Exporter → http://YOUR_IP:9100/metrics"
