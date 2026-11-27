#!/usr/bin/env bash
set -euo pipefail

BACK=/srv/amakund/amakund-backend
FRONT=/srv/amakund/amakund-frontend
DB_PASS="$(openssl rand -hex 16)"
JWT="$(openssl rand -hex 32)"

# --- Postgres ---
TMP_SQL="/tmp/create-amakund-db-$$.sql"
sed "s/CHANGE_ME_STRONG_PASSWORD/${DB_PASS}/" "$BACK/deploy/aws/create-amakund-db.sql" > "$TMP_SQL"
sudo -u postgres psql -f "$TMP_SQL"
rm -f "$TMP_SQL"

# --- Backend venv + .env ---
cd "$BACK"
python3.11 -m venv .venv
# shellcheck disable=SC1091
source .venv/bin/activate
pip install -q -r requirements.txt

if [[ ! -f .env ]]; then
  cp .env.production.example .env 2>/dev/null || cp /tmp/amakund-env.production.example .env
fi

sed -i "s|CHANGE_ME_STRONG_PASSWORD|${DB_PASS}|g" .env
sed -i "s|CHANGE_ME_use_openssl_rand_hex_32|${JWT}|g" .env
sed -i "s|ADMIN_PASSWORD=CHANGE_ME|ADMIN_PASSWORD=Admin@12345|" .env

python scripts/init_db.py

# --- Frontend ---
cd "$FRONT"
cp .env.production.example .env.production
npm install --no-audit --no-fund
export NODE_ENV=production
npm run build

# --- systemd ---
sudo cp "$BACK/deploy/aws/systemd-amakund-backend.service.example" /etc/systemd/system/amakund-backend.service
sudo cp "$BACK/deploy/aws/systemd-amakund-frontend.service.example" /etc/systemd/system/amakund-frontend.service
sudo systemctl daemon-reload
sudo systemctl enable --now amakund-backend amakund-frontend

# --- nginx (HTTP; certbot after DNS) ---
sudo cp "$BACK/deploy/aws/nginx-amakund.conf.example" /etc/nginx/conf.d/amakund.conf
sudo nginx -t
sudo systemctl reload nginx

# --- sudoers for deploy restarts ---
if ! sudo grep -q amakund-backend /etc/sudoers.d/afarm-deploy 2>/dev/null; then
  echo 'ec2-user ALL=(ALL) NOPASSWD: /bin/systemctl restart amakund-backend, /bin/systemctl restart amakund-frontend' | sudo tee -a /etc/sudoers.d/afarm-deploy >/dev/null
fi

echo "SETUP_OK"
curl -s -o /dev/null -w "api=%{http_code}\n" http://127.0.0.1:8101/health
curl -s -o /dev/null -w "web=%{http_code}\n" http://127.0.0.1:3101/