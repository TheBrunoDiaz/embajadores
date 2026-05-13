# Compatibilidad Docker Local ↔ Cloudways

## Matriz de Versiones

| Componente  | Local Docker         | Cloudways managed      | Compatibilidad                                     |
| ----------- | -------------------- | ---------------------- | -------------------------------------------------- |
| PostgreSQL  | 15.6-alpine          | 15.x (add-on managed)  | ✓ Major idéntico                                   |
| Redis       | 7.2-alpine           | 7.x (add-on managed)   | ✓ Major idéntico                                   |
| Node.js     | 22.x LTS (host)      | 22.x (Cloudways stack) | ✓                                                  |
| Conexión PG | sin SSL (red Docker) | SSL requerido          | Manejado vía `?sslmode=` en DATABASE_URL           |
| Auth Redis  | sin password (dev)   | password requerido     | Manejado vía `redis://:password@host` en REDIS_URL |

---

## Lo que NO es Docker en Producción

- La app Node.js corre **nativa** sobre el stack de Cloudways (PM2/Supervisor).
- PostgreSQL es **add-on managed** de Cloudways — no un contenedor Docker.
- Redis es **add-on managed** de Cloudways — no un contenedor Docker.
- **No se despliegan contenedores Docker en producción.**

Docker solo sirve para aprovisionar las dependencias (PostgreSQL, Redis) de forma local durante el desarrollo.

---

## Por Qué Funciona

1. Las imágenes Docker locales usan las **mismas versiones major** que los add-ons managed de Cloudways.
2. El código de la app **no depende de Docker**: usa `DATABASE_URL` y `REDIS_URL` como variables de entorno.
3. Cualquier diferencia de configuración local vs producción se resuelve sobrescribiendo esas variables — sin tocar código.

---

## Riesgos Residuales (Mitigados)

### 1. SSL en producción

Cloudways managed PostgreSQL requiere `sslmode=require` en la connection string.

**Mitigación:** `DATABASE_URL` incluye el parámetro `sslmode`. En dev: `sslmode=disable`. En prod: `sslmode=require`. Configurado en `.env` de cada entorno — cero cambios en código.

### 2. Encoding / Locale

Cloudways usa UTF-8; el contenedor local también (`--encoding=UTF8`). Sin divergencia.

**Mitigación:** `POSTGRES_INITDB_ARGS` en `docker-compose.yml` fuerza UTF-8 desde initdb.

### 3. Extensiones PostgreSQL

Las 3 extensiones utilizadas (`citext`, `pg_trgm`, `btree_gin`) son estándar y disponibles en Cloudways managed PostgreSQL 15.

**Mitigación:** script `01-extensions.sql` las instala en local. En Cloudways se ejecutan manualmente vía panel o script en SP30.

### 4. Connection Pool en Producción

Cloudways managed puede requerir pgBouncer o connection pooler si la app genera muchas conexiones concurrentes.

**Mitigación:** decisión diferida a SP30 según métricas reales de conexiones. Prisma tiene `connection_limit` configurable en la URL sin cambios de código.

---

## Cuándo se Valida Producción

SP30 ejecuta el primer deploy completo a Cloudways staging y valida cada componente de esta matriz. SP32 valida producción real antes del lanzamiento controlado.

Ver [VD-019](../../docs/validation-debt.md) en el registro de deuda de validación.
