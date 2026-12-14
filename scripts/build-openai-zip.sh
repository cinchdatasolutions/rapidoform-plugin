#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PLUGIN_DIR="$ROOT_DIR/plugins/rapidoform"
DIST_DIR="$ROOT_DIR/dist"
OUT_ZIP="$DIST_DIR/rapidoform-openai-plugin.zip"

mkdir -p "$DIST_DIR"
rm -f "$OUT_ZIP"

STAGE_DIR="$(mktemp -d)"
trap 'rm -rf "$STAGE_DIR"' EXIT

cp -R "$PLUGIN_DIR/.codex-plugin" "$STAGE_DIR/"
cp -R "$PLUGIN_DIR/assets" "$STAGE_DIR/"
cp -R "$PLUGIN_DIR/skills" "$STAGE_DIR/"
cp "$PLUGIN_DIR/README.md" "$STAGE_DIR/"
cp "$ROOT_DIR/LICENSE" "$STAGE_DIR/"

(cd "$STAGE_DIR" && zip -qr "$OUT_ZIP" .)
echo "Built OpenAI/Codex plugin ZIP: $OUT_ZIP"
unzip -l "$OUT_ZIP"
