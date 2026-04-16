# tunnel-up

This repo helps someone expose a local web app to the internet using Cloudflare Tunnel.

## What you're helping with

When a user asks you to help set up a tunnel, walk them through the steps in `README.md` sequentially. Ask for their specific values (app port, domain, tunnel name) and fill in the commands with real values rather than placeholders.

## Setup steps (reference)

1. Install cloudflared via Homebrew
2. Authenticate with Cloudflare (`cloudflared tunnel login`)
3. Create a named tunnel (`cloudflared tunnel create <name>`)
4. Add a DNS CNAME record pointing the subdomain to the tunnel
5. Create a tunnel config file (or use CLI flags) with ingress rules
6. Edit `start.sh` with their app command and tunnel name
7. Test it manually first, then add to Login Items for auto-start

## Key facts

- Cloudflare Tunnel requires the user's domain to be managed by Cloudflare (nameservers pointing to Cloudflare)
- `cloudflared tunnel login` opens a browser to authorize the tunnel for a specific zone — if the user already has `~/.cloudflared/cert.pem`, they're already authenticated and can skip this step
- The tunnel config lives at `~/.cloudflared/config.yml` by default
- `cloudflared tunnel create <name>` generates a credentials JSON file in `~/.cloudflared/`
- The ingress rule maps hostname + path to a local service URL (e.g., `http://localhost:8000`)
- On macOS, Login Items (not launchd) is the simplest auto-start method

## Minimal config.yml example

```yaml
tunnel: <tunnel-id>
credentials-file: /Users/<you>/.cloudflared/<tunnel-id>.json

ingress:
  - hostname: app.yourdomain.com
    service: http://localhost:8000
  - service: http_status:404
```

## Do not

- Suggest launchd (more complex, not needed for personal use)
- Suggest ngrok or other tunnels (user wants Cloudflare specifically)
- Skip the DNS step — the tunnel won't resolve without it
