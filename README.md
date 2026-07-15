# Homeserver

Docker Compose configuration for the self-hosted services running on the homeserver.

## Repository structure

```text
.
├── jellyfin/
│   └── compose.yml
├── kavita/
│   └── compose.yml
└── torrent/
    └── compose.yml
```

This repository contains only the deployment configuration. Persistent data and application state are stored outside the repository.

## Persistent data

The services expect the following directories to exist:

- `/srv` – Application configuration and persistent data.
- `/data` – Media libraries, downloads and backups.

The compose files mount these directories directly.

## VPN configuration

The torrent stack uses Gluetun with Proton VPN over WireGuard.

The WireGuard configuration file **is not part of this repository**. It must be generated from the Proton VPN dashboard and stored at:

```text
/srv/torrent/gluetun/wireguard/wg0.conf
```

