#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="/root/TrapValueGame"
IMAGE_TAG="${1:-latest}"

if [[ "$IMAGE_TAG" != "latest" && "$IMAGE_TAG" != sha-* ]]; then
  IMAGE_TAG="sha-$IMAGE_TAG"
fi

mkdir -p /root/trapvaluegame-data/shared

cd "$REPO_DIR"
git pull --ff-only
IMAGE_TAG="$IMAGE_TAG" docker compose -f docker-compose.prod.yml pull app api
IMAGE_TAG="$IMAGE_TAG" docker compose -f docker-compose.prod.yml up -d app api
