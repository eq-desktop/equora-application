#!/usr/bin/env bash
set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

if [[ ! -f "$SCRIPT_DIR/meta.eqa" ]]; then
  echo "meta.eqa not found"
  exit 1
fi

source "$SCRIPT_DIR/meta.eqa"

echo "Uninstalling $APP_DISPLAY_NAME..."

# Require root
if [[ $EUID -ne 0 ]]; then
  echo "Run as root (use sudo)"
  exit 1
fi

rm -f "$BIN_PATH"
rm -f "$DESKTOP_FILE"
rm -rf "$APP_DIR"

echo "Uninstalled successfully."