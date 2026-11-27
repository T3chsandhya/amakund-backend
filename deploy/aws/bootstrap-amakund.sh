#!/usr/bin/env bash
# One-time EC2 bootstrap for Amakund (run as ec2-user on the shared khulega-online instance).
set -euo pipefail

SUDO=sudo

$SUDO mkdir -p /srv/amakund
$SUDO chown "$USER:$USER" /srv/amakund
cd /srv/amakund

if [[ ! -d amakund-backend/.git ]]; then
  git clone git@github.com:T3chsandhya/amakund-backend.git amakund-backend
fi
if [[ ! -d amakund-frontend/.git ]]; then
  git clone git@github.com:T3chsandhya/amakund-frontend.git amakund-frontend
fi

chmod +x amakund-backend/deploy/aws/deploy-backend.sh 2>/dev/null || true
chmod +x amakund-frontend/deploy/aws/deploy-frontend.sh 2>/dev/null || true

echo "Bootstrap clone done. Copy deploy/aws from your laptop if not yet on main, then continue with DB, .env, systemd, nginx."