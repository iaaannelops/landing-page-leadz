#!/usr/bin/env bash

set -euo pipefail

SOURCE_DIR="${1:-$(pwd)}"
TARGET_DIR="${2:-/var/www/leadz}"

if [ ! -f "$SOURCE_DIR/index.html" ]; then
  echo "index.html not found in source directory: $SOURCE_DIR" >&2
  exit 1
fi

sudo mkdir -p "$TARGET_DIR"

sudo rsync -av --delete \
  --include='index.html' \
  --include='logo-leadz.png' \
  --include='404.html' \
  --include='.nojekyll' \
  --exclude='*' \
  "$SOURCE_DIR/" "$TARGET_DIR/"

sudo find "$TARGET_DIR" -type d -exec chmod 755 {} \;
sudo find "$TARGET_DIR" -type f -exec chmod 644 {} \;

echo "Leadz static files synced to $TARGET_DIR"
