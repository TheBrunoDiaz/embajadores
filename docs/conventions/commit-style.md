# Estilo de Commits — Programa Embajadores

Seguimos **Conventional Commits** (https://www.conventionalcommits.org/).

---

## Formato

```
<tipo>(<scope>): <subject>

[body opcional]

[footer opcional]
Sprint: SP##
```

---

## Tipos

| Tipo       | Cuándo usarlo                                                          |
| ---------- | ---------------------------------------------------------------------- |
| `feat`     | Nueva funcionalidad visible al usuario o al sistema                    |
| `fix`      | Corrección de bug                                                      |
| `chore`    | Tarea de mantenimiento sin cambio funcional (actualizar deps, limpiar) |
| `docs`     | Solo cambios de documentación                                          |
| `refactor` | Cambio de código que no es feat ni fix                                 |
| `test`     | Añadir o corregir tests sin cambiar código de producción               |
| `ci`       | Cambios en pipelines de CI/CD                                          |
| `build`    | Cambios en el sistema de build (webpack, pnpm, tsconfig)               |
| `perf`     | Mejora de rendimiento                                                  |

---

## Scopes

| Scope    | Aplica a                                             |
| -------- | ---------------------------------------------------- |
| `web`    | Next.js frontend (`apps/web`)                        |
| `api`    | Express backend (`apps/api`)                         |
| `shared` | Paquetes compartidos (`packages/`)                   |
| `db`     | Schema Prisma, migraciones                           |
| `ci`     | GitHub Actions workflows                             |
| `deps`   | Actualización de dependencias                        |
| `docs`   | Archivos en `/docs/`                                 |
| `infra`  | Docker, scripts, configuración de infraestructura    |
| `config` | Configuración de proyecto (tsconfig, eslint, vitest) |

---

## Reglas del Subject

- Máximo 72 caracteres.
- Sin punto final.
- Imperativo: "add", "fix", "update", "remove" — no "added", "fixed", "updates".
- En español o inglés, consistente en el PR.

---

## Body

Explica el **WHY**, no el WHAT. El diff ya muestra el qué.

```
refactor(api): extract CrmService interface from HubSpot adapter

HubSpot Free has API rate limits that may require switching providers.
The abstraction isolates the rest of the system from vendor changes.
```

---

## Footer

- Sprint asociado: `Sprint: SP##` (obligatorio para commits de código, opcional para docs).
- Breaking changes: `BREAKING CHANGE: descripción`.
- Issues relacionados: `Closes #123` (cuando aplique).

---

## Ejemplos

```
feat(api): add ambassador onboarding endpoint with electronic consent

Sprint: SP10

fix(web): prevent double-submit on referral form

Sprint: SP16

chore(deps): upgrade prisma to 5.10.0

docs(infra): add cloudways compatibility matrix

Sprint: SP01

test(api): add integration tests for reward consolidation flow

Sprint: SP22
BREAKING CHANGE: reward_payouts table adds receipt_ip column (migration required)
```

---

## Commitlint

Se configura en SP02 con `@commitlint/config-conventional`. Desde SP02 en adelante, los commits que no sigan el formato son rechazados por el hook de pre-commit.
