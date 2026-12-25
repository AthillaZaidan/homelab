# Homelab

Self-hosted homelab infrastructure on **Ubuntu Server 26.04.1 LTS** (Lenovo LOQ — i7 13th Gen + RTX 4050) to run web apps with flat cost and zero vendor lock-in.

## Architecture

```text
[Public Client]
       │  HTTPS + CDN Cache + WAF / Rate Limit
       ▼
[Cloudflare Edge] ──(cloudflared)──▶ [Ubuntu Server]
                                        ├── Docker Engine + Compose (`proxy_net`)
                                        ├── Caddy (Reverse Proxy, manual Caddyfile)
                                        ├── Dockge (Compose Dashboard, Tailscale-only)
                                        └── Apps + Databases (resource-limited, no host ports)
                                        ▲
                              Tailscale │ (private SSH & admin access)
                                  [Admin Device]
```

## Repository Structure

```text
homelab/
├── README.md
└── stacks/
    ├── proxy/                   # Caddy reverse proxy + Caddyfile + .env.example
    ├── cloudflared/             # Cloudflare Tunnel connector + .env.example
    ├── dashboard/               # Dockge UI + .env.example (bound to Tailscale IP only)
    └── demo-app/                # Verification container (zero host ports, via proxy_net)
```

## Security Notes

- No secrets, tokens, private IPs, SSH keys, or `.env` files are committed. Copy `.env.example` to `.env` locally on the server.
- `Caddy` (`:8080`) and `Dockge` (`:5001`) bind strictly to `TAILSCALE_IP` instead of `0.0.0.0` because Docker's iptables rules can bypass UFW, and Dockge mounts `/var/run/docker.sock`.
