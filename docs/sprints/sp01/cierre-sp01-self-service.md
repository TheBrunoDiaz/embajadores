# Cierre SP01 · Self-Service · Decisiones Asumidas y Setup Local

**Fecha de cierre:** 2026-05-11
**Sprint:** SP01 Self-Service v2.0
**Autor:** Victor Olivero (Product Owner + Único Desarrollador)
**Estado:** COMPLETADO

---

## Resumen Ejecutivo

El Sprint SP01 Self-Service se ejecutó en modo autónomo sin esperar validaciones externas (alta gerencia, legal, finanzas, vendors). Las cuatro tasks fueron completadas en una sola sesión de trabajo con asistencia de Claude Code.

| Task  | Descripción                                                       | Estado       | Artefactos  |
| ----- | ----------------------------------------------------------------- | ------------ | ----------- |
| 01.01 | Documento de decisiones asumidas auditables (ADR-001)             | ✓ Completada | 3 archivos  |
| 01.02 | Setup Docker Compose para dev local (PostgreSQL 15.6 + Redis 7.2) | ✓ Completada | 12 archivos |
| 01.03 | Convenciones del proyecto y validation-debt registry              | ✓ Completada | 5 archivos  |
| 01.04 | Cierre del sprint y decisión de continuidad                       | ✓ Completada | 3 archivos  |

**Total de artefactos generados:** 23 archivos en `/docs/`, `/infrastructure/`, `/scripts/`, raíz del proyecto.

---

## Decisiones Asumidas

El ADR-001 documenta 15 banderas asumidas que reemplazan las validaciones externas del SP01 original. Referencia canónica:

→ [`/docs/decisions/sp01-decisiones-asumidas.md`](../decisions/sp01-decisiones-asumidas.md)

**Banderas cubiertas:** B-02, B-03, B-04, B-05, B-06, B-07, B-10, B-11, B-12, B-13, B-15, B-16, B-17, C-01, C-06.

Todas las decisiones son **provisionales y auditables**. Ninguna está marcada como validada. Re-validación obligatoria en los sprints indicados en cada bandera (mayoría en SP32).

---

## Entorno Local Operacional

Docker Compose levantó sin errores con PostgreSQL 15.6-alpine y Redis 7.2-alpine. Healthchecks pasando al momento del cierre:

```
embajadores-postgres-dev   postgres:15.6-alpine   Up (healthy)   0.0.0.0:5432->5432/tcp
embajadores-redis-dev      redis:7.2-alpine        Up (healthy)   0.0.0.0:6379->6379/tcp
```

Las 3 extensiones PostgreSQL (citext, pg_trgm, btree_gin) fueron instaladas por el init script y confirmadas con `\dx`.

Referencia operativa: → [`/docs/infrastructure/docker-local.md`](../infrastructure/docker-local.md)

---

## Compatibilidad Cloudways Garantizada

Las versiones de Docker local están espejadas a las managed de Cloudways (PostgreSQL 15.x, Redis 7.x). El código es agnóstico al entorno: usa `DATABASE_URL` y `REDIS_URL` como variables de entorno. El despliegue a Cloudways está diferido a SP30/SP32 (VD-019).

Referencia: → [`/docs/infrastructure/cloudways-compatibility.md`](../infrastructure/cloudways-compatibility.md)

---

## Deuda de Validación

**Total de entradas:** 20 (VD-001 a VD-020).
**Resueltas:** 0.
**Pendientes:** 20.

Registro vivo: → [`/docs/validation-debt.md`](../validation-debt.md)

Sprints con re-validación obligatoria: SP08 (VD-006, VD-018), SP10 (VD-008), SP22 (VD-012, VD-015), SP30 (VD-019), SP32 (resto).

Para auditar deuda en código una vez inicie el desarrollo:

```bash
grep -rn "ASSUMED" --include="*.ts" --include="*.tsx" .
```

---

## Convenciones de Código

5 documentos de convenciones generados en `/docs/conventions/`:

| Documento             | Contenido                                                                          |
| --------------------- | ---------------------------------------------------------------------------------- |
| `code-conventions.md` | TypeScript estricto, imports, async, errores, logging, comentarios, ASSUMED, tests |
| `naming.md`           | Archivos, variables, funciones, clases, branches, BD                               |
| `error-handling.md`   | Jerarquía AppError, dónde atrapar, propagación con `cause`                         |
| `commit-style.md`     | Conventional Commits, scopes, reglas del subject, ejemplos                         |

---

## Aprendizajes

1. **Docker Desktop requiere WSL 2 con distribución instalada.** Sin distribución Linux, el daemon no arranca. Resuelto instalando Ubuntu via `wsl --install -d Ubuntu`.
2. **Task 01.01 no depende de Docker.** Los documentos de decisiones son independientes del entorno. Ejecutable incluso con Docker caído.
3. **El modo self-service es viable.** Los 20 VD son suficientes para arrancar SP02 con plena claridad sobre qué está asumido y qué debe re-validarse.

---

## Decisión de Continuidad

**PROCEDER A SP02.**

Todos los criterios del Definition of Done de SP01 Self-Service se cumplen:

- [x] ADR-001 con 15 banderas asumidas generado.
- [x] Tabla placeholder de recompensas definida (4 segmentos: 1000/2000/3000/5000 USD).
- [x] Docker Compose con PostgreSQL 15.6 + Redis 7.2 operacional.
- [x] Healthchecks pasando (ambos servicios `healthy`).
- [x] Init scripts con 3 extensiones (citext, pg_trgm, btree_gin) confirmadas.
- [x] Documento de compatibilidad Cloudways generado.
- [x] Convenciones de código documentadas (4 archivos de convencion + code-conventions.md).
- [x] validation-debt.md con 20 entradas pendientes.
- [x] sprint-tracking.md marca SP01 Completado.
- [x] Decisión formal de proceder a SP02 documentada (este documento).

**Próximo sprint:** SP02 · Configuración del Repositorio y Pipeline Base.
**Documento de referencia:** `/data/Fase_0_SP02_SP03_SP04.md`.
**Pre-requisito ya cumplido:** ADR-001 + Docker local + convenciones.
