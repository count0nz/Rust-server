#!/bin/bash
# Archive the current map/save and start fresh with a new seed.
# Stop the server first: systemctl --user stop rust-server
set -euo pipefail
cd "$(dirname "$0")"

SEED="${1:-$RANDOM$RANDOM}"
mkdir -p backups
tar -czf "backups/pre-wipe-$(date +%Y%m%d-%H%M%S).tar.gz" server-files/server
rm -f server-files/server/rust-server/*.sav server-files/server/rust-server/*.map
sed -i "s/+server.seed [0-9]*/+server.seed $SEED/" start.sh
echo "Wiped. New seed: $SEED"
echo "Start again: systemctl --user start rust-server"
