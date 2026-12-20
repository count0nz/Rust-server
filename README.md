# Rust Server

Phillip's Rust dedicated server — config and scripts.

House rules:
- Full day/night cycle, no skip-night
- Free boat fuel

## Layout
- `start.sh` — update + launch script (Linux)
- `server.cfg` — server settings, copied to `server/<identity>/cfg/server.cfg`
- `users.cfg` — owner/moderator lines (keep SteamIDs out of git if you prefer)
- `plugins/` — Carbon-compatible Oxide plugins

## Plugins
- The server is installed with [Carbon](https://carbonmod.gg/) automatically; `start.sh` loads Carbon's environment before launching Rust.
- Carbon runs most Oxide plugins unchanged. Drop additional `.cs` plugin files in `plugins/`; `install.sh` copies them to `server-files/carbon/plugins/`.
- `plugins/FreeBoatFuel.cs` is installed by default. It prevents boats from consuming fuel.
- See `plugins/PLUGINS.md` for a list of recommended plugins.

## Ports
- 28015/udp — game
- 28016/udp — query
- 28082/tcp — Rust+ (optional)
