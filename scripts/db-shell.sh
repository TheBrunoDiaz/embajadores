#!/usr/bin/env bash
set -e
docker compose exec postgres psql -U embajadores_user -d embajadores_db
