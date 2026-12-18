#!/bin/sh
# Deploy this checkout (/opt/libretv/repo) on the server: sudo sh /opt/libretv/repo/perper/update.sh
# Secrets live only in /opt/libretv/.env (PASSWORD, PROXY_SECRET) and /etc/caddy/libretv.env (LIBRETV_SESSION).
set -eu
cd /opt/libretv/repo
git pull --ff-only -q
nice docker compose -f perper/compose.yaml up -d --build --quiet-pull
caddy validate --config /etc/caddy/Caddyfile >/dev/null && systemctl reload caddy
echo "libretv updated to $(git log -1 --format='%h %s')"
