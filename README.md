# Programa Embajadores BDCG · BDREX

Sistema de referidos multi-marca para Blue Diamond Capital Group y BDREX (República Dominicana).

## Stack

| Capa          | Tecnología                                   |
| ------------- | -------------------------------------------- |
| API           | Node 22 + Express + TypeScript strict        |
| Web           | Next.js 14 App Router + Tailwind + shadcn/ui |
| Base de datos | PostgreSQL 15.6 + Prisma 5                   |
| Cache         | Redis 7.2                                    |
| Monorepo      | pnpm 10 workspaces                           |
| CI            | GitHub Actions                               |

## Estructura

```
embajadores/
├── apps/
│   ├── api/          # Express REST API
│   └── web/          # Next.js frontend
├── packages/
│   ├── shared/       # Tipos y utilidades compartidas
│   └── db/           # Prisma schema y cliente
├── docs/             # ADRs, convenciones, sprints
└── infrastructure/   # Docker, scripts
```

## Requisitos previos

- Node 22 LTS (`nvm use`)
- pnpm 10 (`npm i -g pnpm@10`)
- Docker Desktop (para PostgreSQL y Redis locales)

## Inicio rápido

```bash
# 1. Instalar dependencias
pnpm install

# 2. Variables de entorno
cp .env.example .env
# Edita .env con tus valores

# 3. Levantar base de datos y cache
docker compose up -d

# 4. Dev
pnpm dev
```

## Scripts principales

```bash
pnpm dev          # Todos los apps en paralelo
pnpm build        # Build de packages y apps
pnpm lint         # ESLint en todo el monorepo
pnpm typecheck    # TypeScript en todo el monorepo
pnpm test         # Vitest en todo el monorepo
pnpm format       # Prettier (escribe)
pnpm format:check # Prettier (solo verifica)
```

## Base de datos local

```bash
docker compose up -d              # Levantar servicios
./scripts/db-reset.sh             # Resetear BD (destructivo)
./scripts/db-shell.sh             # Shell psql
./scripts/redis-shell.sh          # Shell redis-cli
```

Ver `/docs/infrastructure/docker-local.md` para la guía completa.

## Documentación

- [`/docs/decisions/`](docs/decisions/) — Architecture Decision Records (ADRs)
- [`/docs/conventions/`](docs/conventions/) — Convenciones de código, commits, git-flow
- [`/docs/validation-debt.md`](docs/validation-debt.md) — Decisiones asumidas (VD-001 a VD-020)
- [`/docs/sprints/`](docs/sprints/) — Cierres y continuidad por sprint

## Contribuir

Ver [`CONTRIBUTING.md`](CONTRIBUTING.md).
