#!/usr/bin/env bash
# Builds tools/wda-sign into ~/.local/bin/wda-sign, where device.wda_sign_path() finds it.
# wda-sign is go-ios's signer without the phone lookup `ios sign app` does first, so a re-sign works
# with the phone on Wi-Fi only. Needs Go (apt install golang-go).
set -euo pipefail
out="$HOME/.local/bin/wda-sign"
mkdir -p "$(dirname "$out")"
cd "$(dirname "$0")/../tools/wda-sign"
go build -trimpath -o "$out" .
echo "built $out"
