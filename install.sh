#!/bin/bash
# Install everything needed for the Rust dedicated server (Debian/Ubuntu).
set -euo pipefail
cd "$(dirname "$0")"

echo "Installing 32-bit libraries Rust/SteamCMD need..."
sudo dpkg --add-architecture i386
sudo apt-get update
sudo apt-get install -y lib32gcc-s1 lib32stdc++6 libsdl2-2.0-0:i386 curl tar

if [ ! -x "$HOME/steamcmd/steamcmd.sh" ]; then
  echo "Installing SteamCMD..."
  mkdir -p "$HOME/steamcmd"
  curl -fsSL https://steamcdn-a.akamaihd.net/client/installer/steamcmd_linux.tar.gz \
    | tar -xz -C "$HOME/steamcmd"
fi

echo "Downloading/updating the Rust server (this is several GB)..."
"$HOME/steamcmd/steamcmd.sh" +force_install_dir "$PWD/server-files" \
  +login anonymous +app_update 258550 validate +quit

mkdir -p server-files/server/rust-server/cfg
cp server.cfg server-files/server/rust-server/cfg/server.cfg

cat <<'NEXT'

Done. To start the server:
  export RCON_PASSWORD='choose-a-strong-password'
  ./start.sh
NEXT
