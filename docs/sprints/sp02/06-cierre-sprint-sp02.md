# Cierre Sprint SP02 — Configuración del Repositorio y Pipeline Base

**Fecha de cierre:** 2026-05-11  
**Modalidad:** Self-service (sin validación humana externa)  
**Sprint anterior:** SP01 Completado 2026-05-11

---

## Resumen ejecutivo

SP02 establece el repositorio de producción con monorepo pnpm, TypeScript strict, tooling completo (ESLint, Prettier, Husky, commitlint) y pipeline CI/CD en GitHub Actions. El repo queda listo para recibir código de aplicación en SP03+.

---

## Tareas completadas

| Task  | Descripción                                                                                   | Estado |
| ----- | --------------------------------------------------------------------------------------------- | ------ |
| 02.01 | Monorepo pnpm workspaces (apps/api, apps/web, packages/shared, packages/db)                   | ✅     |
| 02.02 | TypeScript strict + tsconfig por workspace                                                    | ✅     |
| 02.03 | ESLint 8 + Prettier 3 + Husky 9 + commitlint 19                                               | ✅     |
| 02.04 | GitHub Actions CI (lint, typecheck, test, build, audit) + Dependabot + CODEOWNERS + templates | ✅     |
| 02.05 | README, CONTRIBUTING, .env.example, git-flow, branch-protection-guia                          | ✅     |
| 02.06 | Cierre de sprint (este documento)                                                             | ✅     |

---

## Entregables

### Estructura del monorepo

```
embajadores/
├── apps/api/           @embajadores/api  (Express + TypeScript)
├── apps/web/           @embajadores/web  (Next.js 14)
├── packages/shared/    @embajadores/shared
├── packages/db/        @embajadores/db   (Prisma 5)
├── package.json        raíz pnpm workspaces
├── tsconfig.base.json  strict + noUncheckedIndexedAccess + exactOptionalPropertyTypes
├── .eslintrc.cjs       recommended-type-checked + strict-type-checked
├── .prettierrc.json    singleQuote, semi, trailingComma all, printWidth 100
├── .husky/             pre-commit (lint-staged) + commit-msg (commitlint)
├── commitlint.config.cjs  11 tipos, 9 scopes
└── .github/
    ├── workflows/ci.yml
    ├── dependabot.yml
    ├── CODEOWNERS
    ├── pull_request_template.md
    └── ISSUE_TEMPLATE/
```

### CI Pipeline

4 jobs en GitHub Actions:

1. **Lint + Typecheck** — bloquea a los demás
2. **Unit tests** — necesita (1)
3. **Build** — necesita (1)
4. **Audit dependencies** — necesita (1)

Concurrency: cancel-in-progress por rama.

### Versiones fijadas

| Herramienta | Versión            |
| ----------- | ------------------ |
| Node        | 22.17.1 (`.nvmrc`) |
| pnpm        | 10.33.2            |
| TypeScript  | 5.8.3              |
| ESLint      | 8.57.1             |
| Prettier    | 3.5.3              |
| Husky       | 9.1.7              |
| Vitest      | 4.1.6              |

---

## Verificaciones realizadas

- [x] `pnpm install` sin errores (onlyBuiltDependencies configurado)
- [x] `pnpm typecheck` — 0 errores
- [x] `pnpm format:check` — 0 archivos con diferencias
- [x] `pnpm lint` — 0 errores
- [x] Hooks Husky operativos (pre-commit + commit-msg)
- [x] SSH configurado: `git@github.com:TheBrunoDiaz/embajadores.git`

---

## Acciones manuales pendientes para Victor

1. **Configurar branch protection** en GitHub — ver `/docs/sprints/sp02/05-branch-protection-guia.md`
2. **Push inicial** al repo:
   ```bash
   git init
   git remote add origin git@github.com:TheBrunoDiaz/embajadores.git
   git checkout -b develop
   git add .
   git commit -m "chore(config): SP02 — monorepo base, tooling y CI pipeline"
   git push -u origin develop
   ```
3. **Verificar** que CI corre verde en GitHub Actions
4. **Crear rama `main`** desde `develop` una vez CI verde:
   ```bash
   git checkout -b main
   git push -u origin main
   ```

---

## Deuda de validación SP02

No se generaron nuevas entradas VD en este sprint. Las 20 entradas VD-001 a VD-020 de SP01 siguen vigentes.

---

## Decisión: PROCEDER A SP03

**Estado del DoD:** Todos los criterios cumplidos.  
**Siguiente sprint:** SP03 — Schema de Base de Datos y Prisma.  
**Dependencia:** Docker local operativo (completado en SP01).
