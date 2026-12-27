#!/usr/bin/env bash
# Runs once on the server (deploy.ps1 -Setup does it for you). Safe to run again.
# Argument: the domain name or IP address people will use.
set -euo pipefail
site=${1:?usage: server-setup.sh <domain-or-ip>}

if ! command -v docker >/dev/null || ! sudo docker compose version >/dev/null 2>&1; then
  sudo apt-get update -q
  sudo DEBIAN_FRONTEND=noninteractive apt-get install -y -q docker.io docker-compose-v2 openssl
  sudo systemctl enable --now docker
fi

mkdir -p ~/inflation/api ~/inflation/migrations
cd ~/inflation

# The secrets are made here, once, and stay on the server. Back up this file: without it the database cannot be opened.
if [ ! -f .env ]; then
  (umask 077; printf 'POSTGRES_PASSWORD=%s\nJWT_SIGNING_KEY=%s\nSITE_ADDRESS=%s\nANTHROPIC_API_KEY=\n' \
    "$(openssl rand -hex 24)" "$(openssl rand -hex 32)" "$site" > .env)
  echo "Wrote .env with new secrets."
else
  sed -i "s|^SITE_ADDRESS=.*|SITE_ADDRESS=$site|" .env
fi
echo "Server is ready."
