# Grafana Observability & Alerting for a Synthetic Three-Tier Application

A local reliability lab built with Docker Compose, Prometheus, Grafana OSS, a synthetic Node.js API, PostgreSQL, PostgreSQL Exporter, and cAdvisor.

> **Lab only:** all credentials and data in this repository are synthetic local-development values. Do not use them in production. Replace credentials, configure secrets, and review network exposure before adapting this project.

## Architecture

```text
Browser
  |
  v
Synthetic frontend (Nginx) :3000
  |
  v
Synthetic Node.js API :4000 -----> PostgreSQL :5432
  |                                  |
  +---- /metrics                     +---- PostgreSQL Exporter :9187
          |
          v
      Prometheus :9090 <----- cAdvisor :8080
          |
          v
      Grafana OSS :3001
```

## Features

- Three-tier synthetic application: Nginx-served frontend, Node.js/Express API, PostgreSQL.
- Prometheus scraping of the API, PostgreSQL Exporter, and cAdvisor.
- Grafana OSS dashboard provisioning and file-provisioned alert rules.
- Three Grafana-managed alert rules:
  1. API availability failure.
  2. API HTTP 5xx error rate above 5%.
  3. API p95 latency above 500 ms.
- Controlled test endpoints for HTTP 500 and 800 ms latency injection.
- API request counter and duration histogram exposed at `/metrics`.

## Repository layout

```text
grafana-three-tier-observability/
├── docker-compose.yml
├── grafana-alerts.yaml                 # Convenience copy of provisioned alert file
├── grafana-dashboard.json             # Convenience copy of dashboard JSON
├── grafana/
│   ├── dashboards/
│   │   └── grafana-dashboard.json
│   └── provisioning/
│       ├── alerting/
│       │   └── grafana-alerts.yaml
│       ├── dashboards/
│       └── datasources/
├── baseline/
│   ├── inherited-alerts.json
│   └── inherited-dashboard.json
├── prometheus/                         # Prometheus config is generated in Compose
├── scripts/
│   ├── health-check.sh
│   ├── test-latency.sh
│   ├── test-http-500.sh
│   └── test-api-outage.sh
└── docs/
    └── validation-notes.md
```

## Requirements

- Docker Desktop with Docker Compose v2
- Ports 3000, 3001, 4000, and 9090 available

## Start the lab

```bash
docker compose config -q
docker compose up -d
docker compose ps
```

Open:
- Frontend: http://localhost:3000
- API health: http://localhost:4000/health
- Prometheus: http://localhost:9090
- Grafana: http://localhost:3001

Grafana local-lab login:
- Username: `synthetic_admin`
- Password: `synthetic_grafana_password`

These are intentionally synthetic credentials for the local lab only.

## Validate

```bash
./scripts/health-check.sh
```

Grafana should show exactly three provisioned rules in the `Synthetic-Lab-Alerts` folder and `synthetic-three-tier-reliability` group.

## Fault-injection endpoints

### HTTP 500
```bash
curl -i "http://localhost:4000/api/simulate-500?count=8"
```

This emits synthetic 500 counter increments for alert testing. The endpoint itself also returns HTTP 500.

### Latency
```bash
curl -sS http://localhost:4000/api/latency-on
for i in {1..40}; do
  curl -sS -o /dev/null http://localhost:4000/api/items
done
curl -sS http://localhost:4000/api/latency-off
```

The latency endpoint adds an 800 ms delay to `/api/items`. Always turn it off after testing.

### API availability
```bash
docker compose stop synthetic-node-api
# Observe the Grafana availability alert.
docker compose start synthetic-node-api
curl -sS http://localhost:4000/health
```

Run fault tests one at a time and allow the relevant alert to return to Normal before starting another test.

## Alert configuration

The final tested p95 configuration is:
- Prometheus query range: 1 minute (`rate(...[1m])`)
- Pending period: 30 seconds
- Evaluation interval: 20 seconds
- Threshold: 500 ms

The availability and HTTP 5xx rules retain their own pending periods in the YAML. Validate their detection timing independently; do not infer their timing from the latency rehearsal.

## Stop the lab

```bash
docker compose down
```

To remove persistent database data too:

```bash
docker compose down -v
```

## Git setup

```bash
git init
git add .
git commit -m "Add Grafana observability and alerting lab"
git branch -M main
git remote add origin https://github.com/<YOUR_USERNAME>/<YOUR_REPOSITORY>.git
git push -u origin main
```

Before pushing, inspect the files and ensure no real credentials, tokens, private endpoints, or personal data are present.
