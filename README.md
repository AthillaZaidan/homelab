# Homelab

Self-hosted homelab infrastructure on **Ubuntu Server 26.04.1 LTS** (Lenovo LOQ — i7 13th Gen + RTX 4050) to run web apps with flat cost and zero vendor lock-in.

## Architecture

![Homelab Architecture](assets/architecture.png)

## Repository Structure

```text
homelab/
├── README.md
├── assets/
│   └── architecture.png
└── stacks/
    ├── proxy/                   # Caddy reverse proxy + Caddyfile + .env.example
    ├── cloudflared/             # Cloudflare Tunnel connector + .env.example
    ├── dashboard/               # Dockge UI + .env.example (bound to Tailscale IP only)
    ├── demo-app/                # Verification container (zero host ports, via proxy_net)
    └── wolf/                    # Self-hosted cloud gaming (NVIDIA NVENC, Tailscale-only)
```

## Security Notes

- No secrets, tokens, private IPs, SSH keys, or `.env` files are committed. Copy `.env.example` to `.env` locally on the server.
- `Caddy` (`:8080`) and `Dockge` (`:5001`) bind strictly to `TAILSCALE_IP` instead of `0.0.0.0` because Docker's iptables rules can bypass UFW, and Dockge mounts `/var/run/docker.sock`.
