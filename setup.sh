#!/usr/bin/env bash
set -euo pipefail

# Check deps
command -v docker >/dev/null 2>&1 || { echo "[-] Error: docker not found"; exit 1; }
command -v htpasswd >/dev/null 2>&1 || { echo "[-] Error: htpasswd not found (try: sudo apt install apache2-utils)"; exit 1; }

# Create webdav.user if missing
if [ ! -f ./webdav.user ]; then
    echo "[i] No webdav.user found. Create a new file."
    read -rp "[?] Enter username for WebDAV: " USERNAME
    htpasswd -c ./webdav.user "$USERNAME"
else
    echo "[!] webdav.user already exists. Add a new user? [y/N]"
    read -r REPLY
    if [[ "$REPLY" =~ ^[Yy]$ ]]; then
        read -rp "[?] Enter username: " USERNAME
        htpasswd ./webdav.user "$USERNAME"
    fi
fi

# Build image
echo "[i] Building Docker image..."
docker build -t alpine-webdav .

# Ask for backup dir
read -rp "[?] Enter path to backup directory [default: /srv/backups]: " BACKUP_DIR
BACKUP_DIR=${BACKUP_DIR:-/srv/backups}

# Ask for listening port
read -rp "[?] Enter local port to bind to docker container [default: 8080]: " LOCAL_PORT
LOCAL_PORT=${LOCAL_PORT:-8080}

# Run container
echo "[i] Starting container..."
docker run -d --name webdav \
  -p "${LOCAL_PORT}":80 \
  -v "${BACKUP_DIR}":/www/dav \
  -v ./webdav.user:/config/webdav.user:ro \
  alpine-webdav

echo "[+] Done. Try: curl -u <user>:<pass> http://localhost:${LOCAL_PORT}/dav/"
