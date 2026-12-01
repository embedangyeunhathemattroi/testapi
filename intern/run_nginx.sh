#!/bin/sh
set -eu

site_dir="$(pwd -W 2>/dev/null || pwd)/intern/site"

if docker container inspect web-tinh >/dev/null 2>&1; then
    docker rm -f web-tinh
fi

MSYS_NO_PATHCONV=1 docker run -d --name web-tinh \
    --restart unless-stopped \
    -p 8081:80 \
    --mount "type=bind,source=$site_dir,target=/usr/share/nginx/html,readonly" \
    nginx:1.27-alpine