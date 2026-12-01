#!/bin/sh
set -eu

if docker container inspect db-thu >/dev/null 2>&1; then
    docker rm -f db-thu
fi

MSYS_NO_PATHCONV=1 docker run -d --name db-thu \
    --restart unless-stopped \
    -p 5433:5432 \
    -e POSTGRES_DB=shoplite \
    -e POSTGRES_USER=shoplite \
    -e POSTGRES_PASSWORD=thu123 \
    -v pgdata-thu:/var/lib/postgresql/data \
    postgres:16-alpine

attempt=0
until docker exec db-thu pg_isready -h 127.0.0.1 -U shoplite -d shoplite >/dev/null 2>&1; do
    attempt=$((attempt + 1))
    if [ "$attempt" -ge 60 ]; then
        docker logs --tail 30 db-thu
        exit 1
    fi
    sleep 1
done