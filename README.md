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
- `deploy/` — systemd units (system service, runs from `/opt/Rust-server`)

## Plugins
- The server is installed with [Carbon](https://carbonmod.gg/) automatically; `start.sh` loads Carbon's environment before launching Rust.
- Carbon runs most Oxide plugins unchanged. Drop additional `.cs` plugin files in `plugins/`; `install.sh` copies them to `server-files/carbon/plugins/`.
- `plugins/FreeBoatFuel.cs` is installed by default. It prevents boats from consuming fuel.
- See `plugins/PLUGINS.md` for a list of recommended plugins.

## Run with systemd (from /opt)
The server lives in `/opt/Rust-server` and runs as a system service.
It is manual-start only — it does not start at boot. Only the backup timer is enabled.

The systemd units use `User=phillip`; the `sed` line below swaps that for
your own username, so this works on any machine, not just Phillip's:

```
sudo mkdir -p /opt/Rust-server
sudo cp -a . /opt/Rust-server/
sudo chown -R "$USER:$USER" /opt/Rust-server
echo 'RCON_PASSWORD=change-me' | sudo tee /etc/rust-server.env
sudo chmod 600 /etc/rust-server.env
sed -i "s/^User=phillip/User=$USER/" /opt/Rust-server/deploy/rust-server.service /opt/Rust-server/deploy/rust-backup.service
sudo cp /opt/Rust-server/deploy/rust-server.service /opt/Rust-server/deploy/rust-backup.service /opt/Rust-server/deploy/rust-backup.timer /etc/systemd/system/
sudo systemctl daemon-reload
sudo systemctl enable --now rust-backup.timer
sudo systemctl start rust-server.service
```

Start and stop it by hand with `sudo systemctl start rust-server` and
`sudo systemctl stop rust-server`.
Check it with `systemctl status rust-server` and `journalctl -u rust-server -f`.
Set a real `RCON_PASSWORD` in `/etc/rust-server.env` — never commit it.

## Ports
- 28015/udp — game
- 28016/udp — query
- 28082/tcp — Rust+ (optional)
