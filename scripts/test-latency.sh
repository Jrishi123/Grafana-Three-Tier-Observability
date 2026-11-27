#!/usr/bin/env bash
set -euo pipefail
echo "LATENCY INJECTION START"
date
curl -fsS http://localhost:4000/api/latency-on
echo
for i in {1..40}; do
  curl -fsS -o /dev/null http://localhost:4000/api/items
  printf 'Delayed request %s completed\n' "$i"
done
echo "Wait for the p95 alert to show Firing in Grafana."
read -r -p "After observing Firing, press Enter to turn latency OFF..."
echo "LATENCY INJECTION OFF"
date
curl -fsS http://localhost:4000/api/latency-off
echo
echo "Wait for the p95 alert to return to Normal, then record date."
