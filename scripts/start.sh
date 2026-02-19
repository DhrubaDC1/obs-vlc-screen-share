#!/usr/bin/env bash
set -euo pipefail

docker compose up -d mediamtx
docker compose ps
