# Guía de contribución

## Requisitos previos

- Node 22 LTS, pnpm 10, Docker Desktop
- Acceso de escritura al repo (solo `@TheBrunoDiaz`)

## Flujo de trabajo

Seguimos **GitHub Flow** con dos ramas de larga vida:

| Rama      | Propósito                                      |
| --------- | ---------------------------------------------- |
| `main`    | Producción — solo merge desde `develop` vía PR |
| `develop` | Integración — acepta PRs de feature/fix/chore  |

Ver [`/docs/conventions/git-flow.md`](docs/conventions/git-flow.md) para el detalle completo.

## Crear una rama

```bash
git checkout develop
git pull origin develop
git checkout -b feat/web/VD-001-nombre-corto   # o fix/, chore/, etc.
```

Formato: `<tipo>/<scope>/<descripción-kebab>` — máx. 50 caracteres en la descripción.

## Commits

Usamos [Conventional Commits](docs/conventions/commit-style.md). El hook `commit-msg` valida automáticamente.

```bash
git commit -m "feat(web): agregar página de registro de embajador"
git commit -m "fix(api): corregir validación de código de referido"
```

Tipos permitidos: `feat`, `fix`, `docs`, `style`, `refactor`, `perf`, `test`, `build`, `ci`, `chore`, `revert`.  
Scopes permitidos: `web`, `api`, `shared`, `db`, `ci`, `deps`, `docs`, `infra`, `config`.

## Antes de abrir un PR

```bash
pnpm lint         # debe pasar sin errores
pnpm typecheck    # debe pasar sin errores
pnpm test         # debe pasar sin errores
pnpm format:check # debe pasar sin errores
```

El hook `pre-commit` ejecuta lint-staged automáticamente sobre los archivos modificados.

## Abrir un PR

- Base: `develop` (nunca directamente a `main`)
- Título: misma convención de commits (`feat(web): ...`)
- Completar el template — incluir sprint asociado y checklist
- Asignar a `@TheBrunoDiaz` (CODEOWNERS lo hace automáticamente)

## Decisiones asumidas

Si tomás una decisión no ratificada aún, marcala en el código:

```typescript
// ASSUMED [VD-###]: descripción breve de la suposición
```

Y registrala en [`/docs/validation-debt.md`](docs/validation-debt.md).

## Revisión de PR

- Al menos 1 aprobación requerida (branch protection)
- CI debe estar verde (lint, typecheck, test, build, audit)
- No hacer squash ni rebase de commits en `main`
