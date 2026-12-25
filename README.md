# Homelab

Self-hosted homelab infrastructure on **Ubuntu Server 26.04.1 LTS** to run web apps with flat cost and zero vendor lock-in.

## Architecture

![Homelab Architecture](assets/architecture-v2.png)

## Repository Structure

```text
homelab/
├── README.md
├── assets/
│   └── architecture-v2.png
└── stacks/
    ├── proxy/                   # Caddy reverse proxy (:2020/metrics) + Caddyfile
    ├── cloudflared/             # Cloudflare Tunnel connector + .env.example
    ├── dashboard/               # Dockge UI + .env.example (Tailscale-only)
    ├── fishora/                 # Fishora full-stack (ONNX INT8 + CPU CV + pgvector)
    ├── watchtower/              # Opt-in pull updater (--label-enable)
    ├── monitoring/              # Prometheus, Grafana, Loki, Alloy, exporters
    ├── uptime/                  # Uptime Kuma v2 (admin Tailscale, read-only status.*)
    └── wolf/                    # Self-hosted cloud gaming (NVIDIA NVENC, Tailscale-only)
├── terraform/
│   └── cloudflare/              # Edge custom WAF & Fishora API rate limiting
└── ansible/
    ├── ansible.cfg
    ├── inventory.ini.example
    ├── site.yml
    └── roles/                   # base, power, security, docker
```

## Security Notes

- No secrets, tokens, private IPs, SSH keys, Terraform state, or `.env` files are committed. Copy `*.example` files locally before applying.
- Admin interfaces (`Dockge`, `Grafana`, `Uptime Kuma` admin) and internal test proxy bind strictly to `TAILSCALE_IP` instead of `0.0.0.0` so Docker's iptables rules cannot bypass UFW.
- Public `status.*` exposes only read-only status page routes; all admin endpoints return `404`.
