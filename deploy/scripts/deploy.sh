#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${SCRIPT_DIR}/../.." && pwd)"
COMPOSE_DIR="${REPO_ROOT}/deploy/compose"

COMPOSE_FILES=(
  -f "${COMPOSE_DIR}/docker-compose.yml"
  -f "${COMPOSE_DIR}/docker-compose.prod.yml"
)

echo "Pulling latest images..."
docker compose "${COMPOSE_FILES[@]}" pull

echo "Recreating services..."
docker compose "${COMPOSE_FILES[@]}" up -d --remove-orphans

echo "Verifying service health..."
"${SCRIPT_DIR}/healthcheck.sh"

echo "Pruning unused Docker images..."
docker image prune -f

echo "Deployment completed successfully."