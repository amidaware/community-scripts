#!/usr/bin/env bash
# Linux_DogWatch_Install.sh
# Downloads DogWatch, a free MIT-licensed server watchdog (one bash script,
# zero dependencies, 5-minute systemd health probe with auto-restart,
# SHA256 file-integrity checks, rogue-miner / suspicious egress alerts),
# and prints its SHA256 for review. It does NOT run DogWatch automatically.
#
# Affiliation disclosure: contributed by Demetrius James, Julie Security
# Network (DogWatch is our project). Contact: admin@juliesecuritynetwork.com
# Source: https://juliesecuritynetwork.com/dogwatch.sh
set -euo pipefail

URL="https://juliesecuritynetwork.com/dogwatch.sh"
DEST="/usr/local/bin/dogwatch.sh"

if [ "$(id -u)" -ne 0 ]; then
  echo "Run as root (sudo) to install to $DEST" >&2
  exit 1
fi

tmp="$(mktemp)"
trap 'rm -f "$tmp"' EXIT

if command -v curl >/dev/null 2>&1; then
  curl -fsSL "$URL" -o "$tmp"
elif command -v wget >/dev/null 2>&1; then
  wget -qO "$tmp" "$URL"
else
  echo "curl or wget is required" >&2
  exit 1
fi

echo "Downloaded DogWatch SHA256:"
sha256sum "$tmp"
install -m 0755 "$tmp" "$DEST"
echo "Installed to $DEST (not executed). Review it, then run: sudo $DEST"
