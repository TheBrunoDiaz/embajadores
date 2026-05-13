# Entorno de Desarrollo Local con Docker

## Pre-requisitos

- Docker Desktop instalado y corriendo (Engine running).
- Recursos asignados en Docker Desktop: mínimo 2 CPU, 4 GB RAM, 10 GB disco.
- No tener nada corriendo en los puertos 5432 (PostgreSQL) y 6379 (Redis).

---

## Comandos básicos

### Dev

```bash
# Levantar servicios en background
docker compose up -d

# Ver estado y health de los servicios
docker compose ps

# Ver logs en tiempo real
docker compose logs -f postgres
docker compose logs -f redis

# Apagar (datos persisten en volúmenes)
docker compose down

# Apagar y borrar volúmenes (datos se pierden)
docker compose down -v
```

### Test

```bash
# Levantar servicios de test (puertos distintos, sin persistencia)
docker compose -f docker-compose.test.yml up -d

# Apagar servicios de test
docker compose -f docker-compose.test.yml down
```

---

## Cadenas de conexión

Para configurar la app (archivo `.env`):

```
# Dev
DATABASE_URL=postgresql://embajadores_user:embajadores_dev_pwd@localhost:5432/embajadores_db?schema=public
REDIS_URL=redis://localhost:6379

# Test
DATABASE_URL=postgresql://embajadores_user:embajadores_test_pwd@localhost:5433/embajadores_test_db?schema=public
REDIS_URL=redis://localhost:6380
```

---

## Acceso por shell

```bash
# Entrar a psql (dev)
bash scripts/db-shell.sh

# Entrar a redis-cli (dev)
bash scripts/redis-shell.sh

# Resetear BD local (drop volumen + reiniciar)
bash scripts/db-reset.sh
```

---

## Troubleshooting

### "port is already allocated"

Otro proceso usa el puerto 5432 o 6379. Averigua cuál:

```bash
# Windows (PowerShell)
netstat -ano | findstr :5432
netstat -ano | findstr :6379
```

Detén el proceso conflictivo o cambia el puerto en `docker-compose.yml`.

### Servicio en estado "unhealthy"

```bash
# Ver por qué falló el healthcheck
docker compose logs postgres
docker compose logs redis
```

### "Error response from daemon: Docker Desktop is unable to start"

WSL 2 no tiene distribución instalada. Ejecutar como administrador:

```
wsl --install -d Ubuntu
```

Reiniciar Windows y volver a abrir Docker Desktop.

### Datos corruptos o migración fallida

```bash
bash scripts/db-reset.sh
```

Esto elimina el volumen de PostgreSQL y reinicia el contenedor limpio.
