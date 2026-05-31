#!/usr/bin/env bash
# deploy.sh — publish public/ to the OpenResty-served index dir
# Usage: ./deploy.sh  (idempotent, safe to re-run)
set -euo pipefail

REPO_DIR="$(cd "$(dirname "$0")" && pwd)"
SRC="${REPO_DIR}/public/"
DEST="/opt/1panel/apps/openresty/openresty/www/sites/coleserver.tech/index/"

echo "Deploying ${SRC} → ${DEST}"
sudo rsync -a --delete --chown=root:root "$SRC" "$DEST"

# Restore SELinux labels on any newly-copied files (SELinux is Enforcing on this host)
sudo restorecon -R "$DEST" 2>/dev/null || true

echo "Deployed at $(date -Is)"
