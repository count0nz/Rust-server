# Rust Server

Phillip's Rust dedicated server — config and scripts.

House rules:
- Full day/night cycle, no skip-night
- Free boat fuel

## Layout
- `start.sh` — update + launch script (Linux)
- `server.cfg` — server settings, copied to `server/<identity>/cfg/server.cfg`
- `users.cfg` — owner/moderator lines (keep SteamIDs out of git if you prefer)

## Ports
- 28015/udp — game
- 28016/udp — query
- 28082/tcp — Rust+ (optional)
