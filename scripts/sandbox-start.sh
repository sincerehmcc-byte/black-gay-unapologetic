#!/bin/sh
# Preview the static site in a sandbox. No Caddyfile or dependencies needed.
# Production is built by Railpack, which generates its own server config,
# so do not add a root Caddyfile just for previews.
cd "$(dirname "$0")/.." && exec python3 -m http.server "${PORT:-8080}" --bind 0.0.0.0
