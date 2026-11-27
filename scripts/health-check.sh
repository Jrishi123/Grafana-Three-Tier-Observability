#!/usr/bin/env bash
set -euo pipefail
echo "== Docker Compose status =="
docker compose ps
echo
echo "== API health =="
curl -fsS http://localhost:4000/health
echo
echo "== Prometheus readiness =="
curl -fsS http://localhost:9090/-/ready
echo
echo "Health checks completed."
