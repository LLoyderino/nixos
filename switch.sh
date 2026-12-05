#!/usr/bin/env bash
set -euo pipefail

if [ -f .env ]; then
    export $(grep -v '^#' .env | xargs)
fi

HOST="${1:-${NIXOS_HOST:-laptop}}"
CONFIG_PATH="$(realpath "$(dirname "$0")/hosts/$HOST/configuration.nix")"

if [ ! -f "$CONFIG_PATH" ]; then
    echo "Error: Configuration for host '$HOST' not found at $CONFIG_PATH" >&2
    exit 1
fi

echo "Rebuilding and switching NixOS for host: $HOST"
sudo NIXOS_CONFIG="$CONFIG_PATH" nixos-rebuild switch
