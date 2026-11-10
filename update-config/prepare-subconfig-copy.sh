#!/usr/bin/env bash
set -euo pipefail

SUBCONVERTER_DIR="${SUBCONVERTER_DIR:-subconverter}"
SUBCONVERTER_BASE_PATH="${SUBCONVERTER_BASE_PATH:-_SubConfig}"
SUBCONFIG_DIR="${SUBCONFIG_DIR:-$SUBCONVERTER_DIR/$SUBCONVERTER_BASE_PATH}"

mkdir -p "$SUBCONFIG_DIR"
rsync -a --delete --delete-excluded \
    --include='*.ini' --include='*.list' --include='*.txt' \
    --include='base*.yml' --include='base*.yaml' \
    --include='base*.json' --include='base*.conf' \
    --exclude='*' ./ "$SUBCONFIG_DIR/"
echo "配置副本已准备：$SUBCONFIG_DIR"
