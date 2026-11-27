#!/usr/bin/env bash
set -euo pipefail
echo "HTTP 500 INJECTION START"
date
curl -sS -i "http://localhost:4000/api/simulate-500?count=8" || true
echo
echo "Observe the HTTP 5xx alert. Record the time it enters Firing."
echo "Allow the alert to return to Normal before another fault test."
