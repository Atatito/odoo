#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

echo "1/4 - Iniciando PostgreSQL y Odoo..."
docker compose up -d postgres_dev_arnau odoo_dev_arnau

echo "2/4 - Esperando a PostgreSQL..."
until docker compose exec -T postgres_dev_arnau pg_isready -U odoo >/dev/null 2>&1; do
  sleep 2
done

echo "3/4 - Comprobando que existe la base de datos 'odoo'..."
if ! docker compose exec -T postgres_dev_arnau psql -U odoo -lqt | awk '{print $1}' | grep -qx 'odoo'; then
  echo "No existe la base 'odoo'. Restaura primero data/backups/odoo.sql y el filestore."
  exit 1
fi

echo "4/4 - Instalando/actualizando pizzeria_dashboard..."
# Si el módulo todavía no está instalado, -i lo instala; si ya está instalado, -u lo actualiza.
STATE="$(docker compose exec -T postgres_dev_arnau psql -U odoo -d odoo -Atc \
  "SELECT state FROM ir_module_module WHERE name='pizzeria_dashboard' LIMIT 1;" 2>/dev/null || true)"
if [ "$STATE" = "installed" ]; then
  MODE="-u"
else
  MODE="-i"
fi

docker compose stop odoo_dev_arnau
docker compose run --rm --no-deps odoo_dev_arnau \
  odoo -c /etc/odoo/odoo.conf -d odoo "$MODE" pizzeria_dashboard --stop-after-init
docker compose up -d odoo_dev_arnau

echo "Terminado. Abre http://localhost:8069 y entra en Punto de Venta."
