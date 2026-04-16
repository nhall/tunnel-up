#!/bin/bash
# start.sh — Launch your local app and a Cloudflare tunnel together.
#
# Usage:
#   1. Set the variables below to match your setup.
#   2. chmod +x start.sh
#   3. Run it manually, or add it to macOS Login Items for auto-start.
#      System Settings > General > Login Items > Open at Login

# --- Configure these ---
APP_CMD="uvicorn myapp:app --host 0.0.0.0 --port 8000"    # Command to start your app
TUNNEL_NAME="my-tunnel"                                   # Name you gave your tunnel (cloudflared tunnel create <name>)
LOG_DIR="$HOME/logs/tunnel-up"
# -----------------------

mkdir -p "$LOG_DIR"

echo "[$(date)] Starting app..." >> "$LOG_DIR/app.log"
$APP_CMD >> "$LOG_DIR/app.log" 2>&1 &

echo "[$(date)] Starting tunnel..." >> "$LOG_DIR/tunnel.log"
cloudflared tunnel run "$TUNNEL_NAME" >> "$LOG_DIR/tunnel.log" 2>&1 &

echo "App and tunnel started. Logs in $LOG_DIR"
