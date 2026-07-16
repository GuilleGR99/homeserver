# Homeserver

Docker Compose configuration for the self-hosted services running on the homeserver.

## Repository structure

```text
.
├── beszel/
│   └── compose.yml
├── jellyfin/
│   └── compose.yml
├── kavita/
│   └── compose.yml
├── torrent/
│   └── compose.yml
└── README.md
```

| Directory | Purpose |
|----------|---------|
| `beszel/` | Monitoring stack (Beszel hub and agent). |
| `jellyfin/` | Media server deployment. |
| `kavita/` | Digital library server deployment. |
| `torrent/` | qBittorrent, Gluetun and related services. |

This repository contains only the deployment configuration. Persistent data and application state are stored outside the repository.

## Persistent data

The services expect the following directories to exist:

- `/srv` – Application configuration and persistent data.
- `/data` – Media libraries, downloads and backups.

The Compose files mount these directories directly.

## VPN configuration

The torrent stack uses Gluetun with Proton VPN over WireGuard.

The WireGuard configuration file **is not part of this repository**. It must be generated from the Proton VPN dashboard and stored at:

```text
/srv/torrent/gluetun/wireguard/wg0.conf
```
