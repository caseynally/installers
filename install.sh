#!/usr/bin/env bash
set -euo pipefail

# Ubuntu Server 22.04 LTS install script for Familygrid backend
# Installs: Node.js 20 LTS, npm (bundled), PM2, Nginx, Certbot

if [[ "$EUID" -ne 0 ]]; then
  echo "Please run as root (sudo)."
  exit 1
fi

apt-get update -y
apt-get upgrade -y

# Base tools
apt-get install -y curl ca-certificates gnupg lsb-release software-properties-common

# Node.js 20 LTS via NodeSource
curl -fsSL https://deb.nodesource.com/setup_20.x | bash -
apt-get install -y nodejs

# PM2 (global)
npm install -g pm2@5

# Nginx
apt-get install -y nginx
systemctl enable nginx
systemctl start nginx

# Certbot (Nginx plugin)
apt-get install -y certbot python3-certbot-nginx

# Verify versions
node -v
npm -v
pm2 -v
nginx -v
certbot --version

echo "Install complete."
