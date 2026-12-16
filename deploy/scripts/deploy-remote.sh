#!/usr/bin/env bash
set -euo pipefail

: "${DEPLOY_PATH:?DEPLOY_PATH não definido}"
: "${GHCR_USERNAME:?GHCR_USERNAME não definido}"
: "${GHCR_TOKEN:?GHCR_TOKEN não definido}"
: "${API_IMAGE:?API_IMAGE não definido}"
: "${WEB_IMAGE:?WEB_IMAGE não definido}"
: "${DEPLOY_SHA:?DEPLOY_SHA não definido}"

cd "$DEPLOY_PATH"

if [ ! -f docker-compose.yml ]; then
  echo "docker-compose.yml não encontrado em DEPLOY_PATH=$DEPLOY_PATH." >&2
  exit 1
fi

if [ ! -f .env ]; then
  echo ".env não encontrado em DEPLOY_PATH=$DEPLOY_PATH. Configure as variáveis do ambiente." >&2
  exit 1
fi

if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  if [ -n "$(git status --porcelain)" ]; then
    echo "O diretório de deploy possui alterações locais não commitadas; abortando." >&2
    exit 1
  fi
  git fetch --prune origin
  git checkout --detach "$DEPLOY_SHA"
fi

export SGIAA_API_IMAGE="$API_IMAGE"
export SGIAA_WEB_IMAGE="$WEB_IMAGE"

echo "$GHCR_TOKEN" | docker login ghcr.io -u "$GHCR_USERNAME" --password-stdin >/dev/null
docker compose pull api web
docker logout ghcr.io >/dev/null 2>&1 || true

docker compose up -d --no-build --remove-orphans api web

wait_healthy() {
  local service="$1"
  local container status
  for _ in $(seq 1 30); do
    container="$(docker compose ps -q "$service" || true)"
    if [ -n "$container" ]; then
      status="$(docker inspect -f '{{if .State.Health}}{{.State.Health.Status}}{{else}}{{.State.Status}}{{end}}' "$container")"
      if [ "$status" = "healthy" ] || [ "$status" = "running" ]; then
        echo "$service: $status"
        return 0
      fi
    fi
    sleep 2
  done

  echo "Serviço $service não ficou saudável no prazo." >&2
  docker compose logs --tail=100 "$service" >&2 || true
  return 1
}

wait_healthy api
wait_healthy web
docker compose ps
