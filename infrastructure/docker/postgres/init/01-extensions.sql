-- Extensiones disponibles en Cloudways managed PostgreSQL 15
-- Todas son estándar y soportadas vía CREATE EXTENSION en Cloudways.

CREATE EXTENSION IF NOT EXISTS "citext";    -- emails case-insensitive
CREATE EXTENSION IF NOT EXISTS "pg_trgm";   -- búsquedas fuzzy futuras
CREATE EXTENSION IF NOT EXISTS "btree_gin"; -- índices compuestos eficientes

-- NO usamos uuid-ossp (Prisma usa cuid2 por defecto).
-- NO usamos pgcrypto (cifrado AES-256-GCM va en la capa de app, no en BD).
