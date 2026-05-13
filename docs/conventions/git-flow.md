# Git Flow — Programa Embajadores

## Ramas de larga vida

| Rama      | Acceso                            | Propósito            |
| --------- | --------------------------------- | -------------------- |
| `main`    | Solo merge desde `develop` vía PR | Código en producción |
| `develop` | PRs desde feature/fix/chore       | Integración continua |

Nunca se hace push directo a `main` ni a `develop` (branch protection en GitHub).

## Ramas de trabajo

```
<tipo>/<scope>/<descripción-kebab>
```

Ejemplos:

```
feat/web/registro-embajador
feat/api/endpoint-referidos
fix/api/validacion-codigo
chore/deps/actualizar-prisma
docs/sprints/cierre-sp03
refactor/shared/tipos-usuario
```

- Tipos: `feat`, `fix`, `chore`, `docs`, `refactor`, `perf`, `test`
- Scopes: `web`, `api`, `shared`, `db`, `ci`, `deps`, `docs`, `infra`, `config`
- Descripción: kebab-case, máx. 50 caracteres, en español

## Ciclo de vida de una feature

```
develop
   │
   ├─── git checkout -b feat/web/mi-feature
   │         │
   │         │  commits locales
   │         │
   │         ├─── pnpm lint && pnpm typecheck && pnpm test
   │         │
   │         └─── git push origin feat/web/mi-feature
   │                   │
   │              Pull Request → develop
   │                   │
   │              CI verde + 1 aprobación
   │                   │
   └─────────── merge (squash prohibido en main)
```

## Merge a producción

```
develop ──── PR ──── main
```

- Solo cuando `develop` está estable y el sprint está cerrado
- PR de release: título `release: SP##` + cierre del sprint en descripción
- No se hace merge directo — siempre PR con CI verde

## Convenciones de commits

Ver [`commit-style.md`](commit-style.md) para tipos, scopes y ejemplos.

El hook `commit-msg` valida el formato automáticamente con commitlint.

## Resolución de conflictos

Preferir `merge` sobre `rebase` para ramas de feature (mantiene historia real).  
`rebase` solo está permitido para limpiar commits locales **antes** de abrir el PR.

```bash
# Actualizar feature branch con cambios de develop
git fetch origin
git merge origin/develop
```

## Comandos frecuentes

```bash
# Nueva feature
git checkout develop && git pull origin develop
git checkout -b feat/web/nombre

# Subir y abrir PR
git push -u origin feat/web/nombre
# → abrir PR en GitHub con base develop

# Sincronizar con develop durante el desarrollo
git fetch origin && git merge origin/develop
```
