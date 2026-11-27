#!/usr/bin/env bash
set -euo pipefail
echo "API OUTAGE START"
date
docker compose stop synthetic-node-api
echo "Observe the API availability alert. Record the time it enters Firing."
read -r -p "After observing Firing, press Enter to restore the API..."
docker compose start synthetic-node-api
echo "API RESTORE COMMAND COMPLETED"
date
until curl -fsS http://localhost:4000/health >/dev/null; do
  sleep 2
done
echo "API health endpoint is responding."
