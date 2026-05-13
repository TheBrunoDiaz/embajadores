#!/usr/bin/env bash
set -e

echo "⚠️  Esto BORRARÁ todos los datos locales de PostgreSQL (volumen embajadores_postgres_data)."
read -p "¿Continuar? (yes/no): " confirm
if [ "$confirm" != "yes" ]; then
  echo "Cancelado."
  exit 0
fi

echo "Deteniendo servicios y eliminando volúmenes..."
docker compose down -v

echo "Levantando servicios..."
docker compose up -d

echo "Esperando a que PostgreSQL esté listo..."
until docker compose exec postgres pg_isready -U embajadores_user -d embajadores_db >/dev/null 2>&1; do
  sleep 1
done

echo "✓ PostgreSQL listo en localhost:5432"
echo "✓ Redis listo en localhost:6379"
echo ""
echo "Ejecuta 'pnpm prisma migrate deploy' (o 'prisma migrate dev') para aplicar migraciones."
