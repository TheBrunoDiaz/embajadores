# Checklist de Continuidad SP02 → SP03

**Fecha:** 2026-05-11

## Prerequisitos técnicos para SP03

- [x] Monorepo pnpm operativo (`pnpm install` limpio)
- [x] TypeScript strict configurado en los 4 workspaces
- [x] `packages/db` existe con Prisma 5.22.0 instalado
- [x] Docker Compose con PostgreSQL 15.6 disponible (`docker compose up -d`)
- [x] Extensiones PostgreSQL configuradas: citext, pg_trgm, btree_gin
- [x] `.env.example` con `DATABASE_URL` de plantilla
- [x] Scripts de BD operativos: `db-reset.sh`, `db-shell.sh`

## Estado del repo

- [x] SSH configurado para `git@github.com:TheBrunoDiaz/embajadores.git`
- [ ] Push inicial a `develop` realizado _(pendiente acción manual de Victor)_
- [ ] CI verde en GitHub Actions _(pendiente push)_
- [ ] Branch protection configurado en `main` y `develop` _(pendiente acción manual de Victor)_

## Contexto para SP03

SP03 trabajará principalmente en `packages/db/`:

- Definir Prisma schema (tablas: users, ambassadors, referrals, referral_codes, commissions)
- Migraciones iniciales
- Seed de datos de desarrollo
- Cliente Prisma tipado exportado

El `DATABASE_URL` a usar en local: `postgresql://embajadores:embajadores_dev_pwd@localhost:5432/embajadores_dev`

## Documentos de referencia para SP03

- `/docs/decisions/sp01-decisiones-asumidas.md` — B-03 (schema multi-tenant), B-10 (estructura de tablas ASSUMED)
- `/docs/validation-debt.md` — VD-009 (schema), VD-010 (índices), VD-011 (particionado)
- `/infrastructure/docker/postgres/init/01-extensions.sql` — extensiones disponibles
