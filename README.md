# tunnel-up

Put a local web app on the internet with Cloudflare Tunnel and a domain you control.

This is a setup guide and a startup script. Takes about 10 minutes, then your app auto-starts on login.

## Prerequisites

- A domain with nameservers pointing to Cloudflare
- `cloudflared` installed ([see below](#1-install-cloudflared))
- A local web app running on some port

---

## Setup

### 1. Install cloudflared

**macOS (Homebrew):**

```bash
brew install cloudflare/cloudflare/cloudflared
```

**Other platforms:** [Official install docs](https://developers.cloudflare.com/cloudflare-one/connections/connect-networks/downloads/)

### 2. Authenticate

```bash
cloudflared tunnel login
```

This opens a browser. Pick your domain. Cloudflare writes a certificate to `~/.cloudflared/cert.pem`.

### 3. Create a tunnel

```bash
cloudflared tunnel create my-tunnel
```

Call it whatever you want. This creates `~/.cloudflared/<tunnel-id>.json` and prints the tunnel ID.

### 4. Configure the tunnel

Create `~/.cloudflared/config.yml`:

```yaml
tunnel: <tunnel-id>
credentials-file: /Users/<you>/.cloudflared/<tunnel-id>.json

ingress:
  - hostname: app.yourdomain.com
    service: http://localhost:8000
  - service: http_status:404
```

Fill in your tunnel ID, username, subdomain, and port. The catch-all 404 rule at the end is required.

### 5. Add a DNS record

```bash
cloudflared tunnel route dns my-tunnel app.yourdomain.com
```

Creates a CNAME pointing your subdomain to the tunnel. Check the Cloudflare dashboard under DNS if you want to verify.

### 6. Test it

Start your app, then:

```bash
cloudflared tunnel run my-tunnel
```

Visit `https://app.yourdomain.com`.

### 7. Configure auto-start

Edit `start.sh`:

```bash
APP_CMD="<your app start command>"
TUNNEL_NAME="my-tunnel"
```

```bash
chmod +x start.sh
```

**System Settings → General → Login Items → Open at Login → add `start.sh`**

Logs go to `~/logs/tunnel-up/`.

---

## Notes

Your Mac makes an outbound connection to Cloudflare—nothing listens on a public port. Cloudflare terminates TLS, so your local app can run plain HTTP.

Multiple apps: add more `ingress` entries with different subdomains and ports.

```bash
cloudflared tunnel list          # see your tunnels
cloudflared tunnel info my-tunnel # check status
```

---

## CLAUDE.md

There's a `CLAUDE.md` in this repo with context if you want to use Claude Code to fill in the config values for your setup.
