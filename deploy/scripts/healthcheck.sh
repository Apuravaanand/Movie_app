#!/usr/bin/env bash
set -euo pipefail

APP_URL="${APP_URL:-http://127.0.0.1:80}"
HEALTH_ENDPOINT="${HEALTH_ENDPOINT:-${APP_URL}/health}"
RETRIES="${RETRIES:-15}"
SLEEP_SECONDS="${SLEEP_SECONDS:-3}"

echo "Running post-deploy health check against ${HEALTH_ENDPOINT}..."

for attempt in $(seq 1 "$RETRIES"); do
  if curl -fsS --max-time 5 "$HEALTH_ENDPOINT" >/dev/null; then
    echo "Health check passed on attempt ${attempt}/${RETRIES}."
    curl -fsS --max-time 5 "$APP_URL" >/dev/null && echo "Frontend reachable."
    exit 0
  fi
  echo "Attempt ${attempt}/${RETRIES} failed. Retrying in ${SLEEP_SECONDS}s..."
  sleep "$SLEEP_SECONDS"
done

echo "ERROR: Health check failed after ${RETRIES} attempts." >&2
exit 1