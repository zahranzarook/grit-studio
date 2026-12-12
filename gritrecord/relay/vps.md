# Run a relay on a VPS

Any small Linux server with a public address works: Node 22, a domain pointing at it, and Caddy for https. See
[docs/relay.md](../docs/relay.md) for what a relay is and what it holds.

## 1. Install

```sh
sudo useradd --system --create-home --home-dir /var/lib/gritrecord-relay --shell /usr/sbin/nologin gritrecord
sudo git clone <your GritRecord repository address> /opt/gritrecord   # or copy a release
cd /opt/gritrecord && sudo npm ci && sudo npm run build && sudo npm prune --omit=dev
```

## 2. The service

`/etc/gritrecord-relay.env` (readable by root only: `chmod 600`):

```sh
GRITRECORD_RELAY_URL=https://relay.example.com
GRITRECORD_RELAY_DATA=/var/lib/gritrecord-relay
GRITRECORD_RELAY_TRUST_PROXY=1
PORT=8780
# Optional: seal media at rest. Make one with: openssl rand -base64 32. Keep a copy; sealed media is unreadable without it.
# GRITRECORD_RELAY_SEAL_KEY=
```

`/etc/systemd/system/gritrecord-relay.service`:

```ini
[Unit]
Description=GritRecord relay
After=network-online.target
Wants=network-online.target

[Service]
User=gritrecord
WorkingDirectory=/opt/gritrecord
EnvironmentFile=/etc/gritrecord-relay.env
ExecStart=/usr/bin/node dist/src/cli.js relay
Restart=on-failure
RestartSec=3
NoNewPrivileges=true
ProtectSystem=strict
ProtectHome=true
PrivateTmp=true
ReadWritePaths=/var/lib/gritrecord-relay

[Install]
WantedBy=multi-user.target
```

```sh
sudo systemctl daemon-reload
sudo systemctl enable --now gritrecord-relay
sudo journalctl -u gritrecord-relay -n 20     # the first start prints the enrollment code
```

`GRITRECORD_RELAY_TRUST_PROXY=1` is right when Caddy is the only way in (below), because Caddy sets `X-Forwarded-For`. The relay
listens on every address, so close port 8780 on the firewall and open only 80 and 443:

```sh
sudo ufw allow 80,443/tcp && sudo ufw deny 8780/tcp
```

## 3. https with Caddy

`/etc/caddy/Caddyfile`:

```
relay.example.com {
	encode zstd gzip
	request_body {
		max_size 64MB
	}
	reverse_proxy 127.0.0.1:8780 {
		flush_interval -1
	}
}
```

```sh
sudo systemctl reload caddy
```

Caddy gets and renews the certificate on its own. `max_size` only needs to be above GritRecord's 16 MiB upload chunk.
`flush_interval -1` sends video bytes through as they arrive, which keeps scrubbing smooth.

## 4. Enroll GritRecord

Read the code from the journal, then paste the address and the code into GritRecord, Settings, Relay. For another code later:

```sh
sudo -u gritrecord env GRITRECORD_RELAY_DATA=/var/lib/gritrecord-relay node /opt/gritrecord/dist/src/cli.js relay enroll
```

## Updates and backups

Pull, build, `sudo systemctl restart gritrecord-relay`. Back up `/var/lib/gritrecord-relay` (for example with `restic` or a
nightly `rsync`): it holds the keys in `relay/auth.json`, the published recordings and what viewers did since GritRecord last synced.
