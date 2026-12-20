#!/bin/bash
# Update and start the Rust dedicated server.
set -euo pipefail
cd "$(dirname "$0")"

STEAMCMD="${STEAMCMD:-$HOME/steamcmd/steamcmd.sh}"
INSTALL_DIR="$PWD/server-files"

"$STEAMCMD" +force_install_dir "$INSTALL_DIR" +login anonymous +app_update 258550 validate +quit

cd "$INSTALL_DIR"
# Carbon needs its environment loaded before RustDedicated starts.
source carbon/tools/environment.sh
exec ./RustDedicated -batchmode \
  +server.port 28015 \
  +server.queryport 28016 \
  +server.identity "rust-server" \
  +server.hostname "Phillip's Rust Server" \
  +server.maxplayers 50 \
  +server.worldsize 3500 \
  +server.seed 12345 \
  +server.saveinterval 300 \
  +rcon.port 28017 \
  +rcon.password "${RCON_PASSWORD:?set RCON_PASSWORD in the environment}" \
  +rcon.web 1 \
  -logfile "$PWD/../rust.log"
