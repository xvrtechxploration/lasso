#!/usr/bin/env bash

set -euo pipefail

APP_DIR="$HOME/.local/share/lasso"
BIN_DIR="$HOME/.local/bin"

mkdir -p "$APP_DIR"
mkdir -p "$BIN_DIR"

cp src/lasso "$APP_DIR/lasso"
rm -rf "$APP_DIR/commands"
cp -r src/commands "$APP_DIR/commands"

chmod +x "$APP_DIR/lasso"
chmod +x "$APP_DIR/commands/"*.sh

ln -sf "$APP_DIR/lasso" "$BIN_DIR/lasso"

echo "Installed lasso:"
echo "  executable: $BIN_DIR/lasso"
echo "  app files:  $APP_DIR"
