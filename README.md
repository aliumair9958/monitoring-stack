# 📊 Centralised Monitoring & Alerting Stack

> **Production-grade observability stack** built with Prometheus · Grafana · Blackbox Exporter · Node Exporter · AWS EC2 (Free Tier)

![Prometheus](https://img.shields.io/badge/Prometheus-scraping-E6522C?logo=prometheus&logoColor=white)
![Grafana](https://img.shields.io/badge/Grafana-dashboards-F46800?logo=grafana&logoColor=white)
![Docker](https://img.shields.io/badge/Docker-containerised-2496ED?logo=docker&logoColor=white)
![AWS](https://img.shields.io/badge/AWS-EC2%20Free%20Tier-FF9900?logo=amazonaws&logoColor=white)

---

## 📐 Architecture

```
Flask App (port 5000)
        │
        ├──► Prometheus (scrapes /metrics every 15s)
        │         │
        │         ├── Node Exporter  → CPU, RAM, Disk, Network
        │         ├── Blackbox       → HTTP uptime, response time
        │         └── Flask metrics  → Request count, latency, errors
        │
        └──► Grafana (visualises all metrics)
                  │
                  ├── Node Exporter Full Dashboard
                  └── Flask HTTP Requests Dashboard
```

---

## 🛠 Stack

| Tool | Purpose | Port |
|---|---|---|
| Prometheus | Metrics scraping & storage | 9090 |
| Grafana | Dashboards & visualisation | 3000 |
| Blackbox Exporter | HTTP uptime monitoring | 9115 |
| Node Exporter | System metrics (CPU/RAM/Disk) | 9100 |

---

## 📁 Project Structure

```
monitoring-stack/
├── prometheus.yml    # Scrape configs for all targets
├── deploy.sh         # One-script deployment
└── screenshots/
    ├── node-exporter.png   # System metrics dashboard
    └── flask-metrics.png   # Flask HTTP requests dashboard
```

---

## 🚀 Deploy in 2 minutes

### Prerequisites
- Docker installed
- Linux server (AWS EC2 t3.micro works fine)

### Steps

```bash
git clone https://github.com/aliumair9958/monitoring-stack.git
cd monitoring-stack
chmod +x deploy.sh
./deploy.sh
```

Then open Grafana at `http://YOUR_IP:3000` → login `admin/admin` → import dashboard ID `1860` (Node Exporter Full).

---

## 📸 Dashboards

### Node Exporter — System Metrics
![Node Exporter](screenshots/node-exporter.png)

### Flask App — HTTP Request Metrics
![Flask Metrics](screenshots/flask-metrics.png)

---

## 💡 Key Concepts Demonstrated

- **Metrics scraping** — Prometheus pulls metrics from all targets every 15s
- **Blackbox monitoring** — external HTTP probe checks if app is up and measures response time
- **Node-level observability** — CPU, memory, disk, and network via Node Exporter
- **App-level observability** — HTTP request rates, status codes, latency via prometheus-flask-exporter
- **Containerised stack** — entire monitoring stack runs as Docker containers with `--restart always`
- **Grafana dashboards** — pre-built and custom dashboards for instant visibility

---

## 👤 Author

**Umair Ali** — [LinkedIn](https://www.linkedin.com/in/iumairali/) · [GitHub](https://github.com/aliumair9958)

---

*Built entirely on AWS Free Tier. Zero cost.*
