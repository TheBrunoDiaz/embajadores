# Sprint SP01 · Self-Service · Decisiones Asumidas y Setup Local

**Proyecto:** Programa Embajadores BDCG·BDREX
**Versión:** 2.0 (Self-Service)
**Reemplaza:** `SP01_Validaciones_Externas.md` v2.0
**Fecha:** 2026-05-08
**Pre-requisito de entrada:** Documentos del paquete leídos. Plan Maestro aprobado.

---

## 0 · Por Qué Este Sprint Es "Self-Service"

El SP01 original requería reuniones con alta gerencia, asesor legal externo, finanzas, y validación empírica con vendors. Esas validaciones siguen siendo **necesarias** pero se **difieren a SP32** (lanzamiento controlado).

Este SP01 self-service:

- **Asume decisiones razonables** para todas las banderas críticas, marcadas explícitamente como `[ASSUMED]` en código y documentos.
- **Configura entorno local con Docker Compose** (PostgreSQL 15 + Redis 7) sin depender de Cloudways.
- **Define interfaces abstractas** para HubSpot/Brevo/Monetiza con mocks por defecto. La integración real llega en SP08 con sus propias validaciones.
- **Mantiene un registro vivo** de `validation-debt` con todo lo asumido que debe ser ratificado antes del lanzamiento real.

Resultado: el desarrollo de los 32 sprints puede arrancar sin esperar a stakeholders externos. La deuda de validación queda explícita y trackeable.

---

## 1 · Decisiones Asumidas (Resumen)

| Bandera                                    | Decisión asumida                                                                       | Sprint donde se re-valida |
| ------------------------------------------ | -------------------------------------------------------------------------------------- | ------------------------- |
| **B-04** Bienes físicos en MVP             | **NO** — solo nota crédito + descuento cuotas                                          | Fase 2 si se reabre       |
| **B-07** Notificación previa investigación | Investigación silenciosa hasta resolución                                              | SP32 (operación real)     |
| **B-10** Visibilidad referido              | Texto del aviso ampliado del paquete (`Aviso_Privacidad_Referido.md`)                  | SP32 (legal externo)      |
| **B-11** Disclaimer Bono Vivienda/CONFOTUR | Texto provisional: "Beneficios estatales sujetos a evaluación; consulte con su asesor" | SP32 (legal externo)      |
| **B-12** Acuse recibo digital              | Firma electrónica del recibo en `/portal/recompensas/{id}/acuse` con IP+timestamp      | SP22 (al construir)       |
| **B-13** Recuperación bienes físicos       | N/A en MVP (B-04=NO)                                                                   | Solo si B-04 se reabre    |
| **B-15** Asesor legal externo              | Pendiente; T&C v1.0 son borrador interno                                               | SP32                      |
| **B-16** Responsable funcional privacidad  | Victor (interino)                                                                      | SP32                      |
| **B-17** Recompensas exactas               | Placeholder por segmento, editable vía `AppSetting`: ver §1.1                          | SP32 (alta gerencia)      |
| **C-01** Cronograma                        | 8-12 meses calendario (rango realista del Plan Maestro §6.2)                           | N/A                       |
| **C-06** HubSpot Free                      | Viable con interface `CrmService` abstracta + mock; integración real en SP08           | SP08                      |
| **B-02** Año fiscal                        | Calendario (1 enero – 31 diciembre)                                                    | SP32                      |
| **B-03** Conversión USD→DOP                | Tasa Banco Central RD día de entrega                                                   | SP22                      |
| **B-04 fiscal** Implicaciones embajador    | Cláusula T&C 7.9 marcada `[VALIDAR LEGAL/FISCAL]` antes lanzamiento                    | SP32                      |
| **B-05** Tope anual recompensa             | Sin tope en MVP; configurable vía `AppSetting`                                         | SP32                      |
| **B-06** Tratamiento financiero descuento  | Como bono comercial registrable contra cuenta del embajador                            | SP32                      |

### 1.1. Tabla placeholder de recompensas (B-17 ASSUMED)

Editable post-deploy por admin vía `AppSetting`:

| Segmento (placeholder)                       | Recompensa USD |
| -------------------------------------------- | -------------- |
| Lead estándar (apartamento promedio)         | 1000           |
| Lead premium (apartamento alto valor)        | 2000           |
| Cierre asistido (embajador acompañó proceso) | 3000           |
| Lead VIP (recurrente, alto LTV)              | 5000           |

**Importante:** estos valores son referencia para que el modelo de datos y los flujos funcionen. Antes de SP32 deben ratificarse con alta gerencia. La estructura del `AppSetting` permite cambiar valores sin migración de BD.

---

## 2 · Estructura de Tasks

| Task  | Tipo                                                          | Estimación |
| ----- | ------------------------------------------------------------- | ---------- |
| 01.01 | Documento de decisiones asumidas auditables                   | S          |
| 01.02 | Setup Docker Compose para dev local (PostgreSQL 15 + Redis 7) | S          |
| 01.03 | Convenciones del proyecto y validation-debt registry          | XS         |
| 01.04 | Cierre del sprint y decisión de continuidad                   | XS         |

**Estimación total:** 8-16 horas (1-2 días).

---

### Task 01.01 · Documento de Decisiones Asumidas Auditables

**Tipo:** Documentación de decisiones
**Estimación:** S (3-6 horas)
**Pre-requisito:** Plan Maestro aprobado.

#### Descripción

Claude Code genera el documento canónico de decisiones asumidas que reemplaza las validaciones humanas de SP01 original. Este documento es la **fuente de verdad** sobre qué decisiones son asumidas, cuál es el riesgo de cada una, y qué sprint re-valida cada cosa.

#### Prompt para Claude Code

```
Estoy ejecutando el Sprint SP01 (Self-Service), Task 01.01
(Documento de decisiones asumidas) del proyecto Programa Embajadores
BDCG·BDREX.

VERIFICACIÓN INICIAL OBLIGATORIA:
1. Existe /data/Plan_Maestro_Fase0_Fase1.md.
2. Existe /data/Programa_Embajadores_Marco_Teorico_Maestro.md.
3. NO existe ya /docs/decisions/sp01-decisiones-asumidas.md.

Si (1) o (2) faltan, REPORTA Y BLOQUEA.
Si (3) existe, pregunta antes de sobrescribir.

OBJETIVO:
Generar el documento canónico de decisiones asumidas que reemplaza
las validaciones humanas del SP01 original. Este documento queda
referenciado desde código, README, y todos los sprints siguientes
cuando una decisión sea relevante.

ARCHIVOS A CREAR:
1. /docs/decisions/sp01-decisiones-asumidas.md (canónico)
2. /docs/decisions/index.md (índice de ADRs futuros)
3. /docs/decisions/template-adr.md (template para futuras decisiones)

ESPECIFICACIÓN:

ARCHIVO 1: /docs/decisions/sp01-decisiones-asumidas.md

Estructura con secciones:

# SP01 · Decisiones Asumidas (ADR-001)

**Estado:** Activo
**Fecha:** [hoy]
**Autor:** Victor (Product Owner + Único Desarrollador)
**Reemplaza:** Validación externa SP01 original

## Contexto
1-2 párrafos explicando que el proyecto arranca sin esperar a
stakeholders externos. Las decisiones aquí son provisionales y
deben re-validarse antes del lanzamiento real (SP32).

## Banderas y decisiones

Para cada bandera (B-02, B-03, B-04, B-05, B-06, B-07, B-10, B-11,
B-12, B-13, B-15, B-16, B-17, C-01, C-06):

- **Bandera:** [código y nombre]
- **Decisión asumida:** [decisión exacta]
- **Justificación:** [por qué esta decisión]
- **Riesgo si cambia:** [bajo/medio/alto + descripción]
- **Sprint donde se re-valida:** [SP##]
- **Owner de re-validación:** [rol]

## Tabla placeholder de recompensas (B-17)
Tabla con 4 segmentos y valores USD según §1.1 del SP01_Self_Service.

## Servicios externos (mock-first)
- HubSpot: interface CrmService abstracta + mock; real en SP08.
- Brevo: BrevoEmailService abstracta + mock; real en SP08.
- Monetiza: MonetizaWhatsAppService abstracta + mock; real en SP08.

## Despliegue
- Local: Docker Compose (PostgreSQL 15 + Redis 7).
- Producción: Cloudways (configurado en SP30/SP32).
- Compatibilidad garantizada: versiones espejadas, connection strings
  env-driven, app code agnóstico.

## Cómo cambiar una decisión
Si una decisión asumida resulta incorrecta:
1. Crear un nuevo ADR en /docs/decisions/.
2. Marcar este ADR como "Superseded by ADR-###".
3. Aplicar cambios en código + tests.
4. Actualizar /docs/validation-debt.md si aplica.

## Marca de auditabilidad en código
Cada lugar del código que dependa de una decisión asumida debe
incluir comentario: // ASSUMED [B-##] — VALIDAR ANTES DE SP32.
Esto permite grep'ear todas las decisiones asumidas en el repo.

ARCHIVO 2: /docs/decisions/index.md

# Architecture Decision Records (ADRs)

| # | Título | Estado | Fecha |
|---|---|---|---|
| 001 | SP01 Decisiones Asumidas | Activo | [hoy] |

## Convención
- Numeración correlativa: ADR-001, ADR-002, ...
- Estados: Activo, Superseded, Deprecated.
- Cuando se supersede, mantener el ADR antiguo (no borrar).

ARCHIVO 3: /docs/decisions/template-adr.md

Template estándar Markdown Architecture Decision Record con secciones:
- Contexto
- Decisión
- Estado
- Consecuencias
- Alternativas consideradas
- Referencias

PROCEDIMIENTO:
1. Verifica pre-requisitos.
2. Lee secciones relevantes de Marco Teórico (banderas) y Plan Maestro.
3. Genera los 3 archivos.
4. NO inventes banderas no listadas en Marco Teórico §3 (BLOQUE B/C).
5. Reporta archivos creados y resumen del ADR-001.

CRITERIOS DE ACEPTACIÓN VERIFICABLES:
✓ /docs/decisions/sp01-decisiones-asumidas.md cubre las 15 banderas
  listadas (B-02, B-03, B-04, B-05, B-06, B-07, B-10, B-11, B-12,
  B-13, B-15, B-16, B-17, C-01, C-06).
✓ Cada bandera tiene los 6 campos: decisión, justificación, riesgo,
  sprint re-validación, owner.
✓ Tabla placeholder de recompensas con 4 segmentos.
✓ Sección de servicios externos mock-first.
✓ Sección de despliegue con compatibilidad garantizada.
✓ Convención de marca // ASSUMED [B-##] documentada.
✓ /docs/decisions/index.md y template-adr.md existen.

RESTRICCIONES:
- NO inventes valores de recompensa distintos a los placeholder
  acordados (1000/2000/3000/5000).
- NO marques decisiones como "Validadas"; solo "Asumidas".
- NO omitas el sprint de re-validación en ninguna bandera.

Reporta archivos generados y los 7 criterios cumplidos.
```

#### Verificación post-ejecución

1. Lee el ADR-001 completo.
2. Confirma que las 15 banderas están cubiertas.
3. Si quieres cambiar alguna decisión, edita ANTES de avanzar (es la fuente de verdad para el resto del proyecto).

#### Criterios finales

- [ ] ADR-001 generado y revisado.
- [ ] Decisiones asumidas representan tu intención.
- [ ] Tabla recompensas representa rango aceptable.

---

### Task 01.02 · Setup Docker Compose para Dev Local

**Tipo:** Infraestructura local
**Estimación:** S (3-6 horas)
**Pre-requisito:** Task 01.01 completado. Docker Desktop instalado en el equipo.

#### Descripción

Claude Code genera `docker-compose.yml` con PostgreSQL 15 + Redis 7 (versiones espejadas a Cloudways), scripts de inicialización, healthchecks, volúmenes persistentes, y guía de operación. Esto reemplaza la dependencia de Cloudways para todo el desarrollo de Fase 0 + Fase 1.

#### Prompt para Claude Code

```
Estoy ejecutando el Sprint SP01 (Self-Service), Task 01.02
(Docker Compose dev local).

VERIFICACIÓN INICIAL OBLIGATORIA:
1. Existe /docs/decisions/sp01-decisiones-asumidas.md (task 01.01).
2. NO existe ya /docker-compose.yml.
3. NO existe ya /infrastructure/docker/.

Si (1) falta, REPORTA Y BLOQUEA.
Si (2) o (3) existen, pregunta antes de sobrescribir.

OBJETIVO:
Configurar el entorno de servicios locales con Docker Compose,
con versiones idénticas a las de producción Cloudways, healthchecks,
persistencia, y separación dev/test.

ARCHIVOS A CREAR:
1. /docker-compose.yml (servicios para dev)
2. /docker-compose.test.yml (servicios para test runner, ports distintos)
3. /infrastructure/docker/postgres/init/01-extensions.sql
4. /infrastructure/docker/postgres/init/02-roles.sql
5. /infrastructure/docker/postgres/postgresql.conf (overrides mínimos)
6. /infrastructure/docker/redis/redis.conf
7. /docs/infrastructure/docker-local.md (guía de operación)
8. /docs/infrastructure/cloudways-compatibility.md (matriz de compatibilidad)
9. /scripts/db-reset.sh (utilidad para resetear BD local)
10. /scripts/db-shell.sh (psql shortcut)
11. /scripts/redis-shell.sh (redis-cli shortcut)
12. /.env.docker.example (vars de Docker Compose, distinto de .env app)

ESPECIFICACIÓN:

ARCHIVO 1: /docker-compose.yml

services:
  postgres:
    image: postgres:15.6-alpine
    container_name: embajadores-postgres-dev
    restart: unless-stopped
    environment:
      POSTGRES_DB: embajadores_db
      POSTGRES_USER: embajadores_user
      POSTGRES_PASSWORD: ${POSTGRES_PASSWORD:-embajadores_dev_pwd}
      POSTGRES_INITDB_ARGS: "--data-checksums --encoding=UTF8 --locale=C"
    ports:
      - "5432:5432"
    volumes:
      - postgres_data:/var/lib/postgresql/data
      - ./infrastructure/docker/postgres/init:/docker-entrypoint-initdb.d:ro
      - ./infrastructure/docker/postgres/postgresql.conf:/etc/postgresql/postgresql.conf:ro
    command: postgres -c config_file=/etc/postgresql/postgresql.conf
    healthcheck:
      test: ["CMD-SHELL", "pg_isready -U embajadores_user -d embajadores_db"]
      interval: 10s
      timeout: 5s
      retries: 5
      start_period: 10s

  redis:
    image: redis:7.2-alpine
    container_name: embajadores-redis-dev
    restart: unless-stopped
    ports:
      - "6379:6379"
    volumes:
      - redis_data:/data
      - ./infrastructure/docker/redis/redis.conf:/usr/local/etc/redis/redis.conf:ro
    command: redis-server /usr/local/etc/redis/redis.conf
    healthcheck:
      test: ["CMD", "redis-cli", "ping"]
      interval: 10s
      timeout: 3s
      retries: 5

volumes:
  postgres_data:
    name: embajadores_postgres_data
  redis_data:
    name: embajadores_redis_data

NOTAS de diseño:
- Versiones EXACTAS (15.6, 7.2) — Cloudways managed soporta estas
  major versions. Idéntico minor reduce sorpresas.
- Alpine para tamaño; producción Cloudways usa builds nativos pero
  el comportamiento de PostgreSQL/Redis es idéntico.
- POSTGRES_INITDB_ARGS con data-checksums (recomendación productiva).
- Locale C: predecible para ordenamientos; producción puede usar
  es_DO.UTF-8 si se decide en SP30.
- Healthchecks habilitan que pnpm dev espere a la BD lista.
- Ports estándar; en CI se pueden mapear a otros puertos.

ARCHIVO 2: /docker-compose.test.yml
- postgres-test en puerto 5433 (no 5432).
- redis-test en puerto 6380.
- POSTGRES_DB: embajadores_test_db.
- Sin volúmenes (efímero, datos no persisten).
- Usado por: docker compose -f docker-compose.test.yml up -d.

ARCHIVO 3: /infrastructure/docker/postgres/init/01-extensions.sql
-- Extensiones disponibles en Cloudways managed PostgreSQL 15
-- Documentación Cloudways: extensiones soportadas vía CREATE EXTENSION
CREATE EXTENSION IF NOT EXISTS "citext";        -- emails case-insensitive
CREATE EXTENSION IF NOT EXISTS "pg_trgm";       -- búsquedas fuzzy futuras
CREATE EXTENSION IF NOT EXISTS "btree_gin";     -- índices compuestos eficientes

-- NO usamos uuid-ossp (Prisma usa cuid()).
-- NO usamos pgcrypto (cifrado AES-256-GCM en app layer, no DB).

ARCHIVO 4: /infrastructure/docker/postgres/init/02-roles.sql
-- Rol de aplicación con permisos limitados (mejor práctica).
-- En Cloudways managed este rol se crea via panel; espejo aquí.
-- (Skipped en el primer arranque si embajadores_user ya es POSTGRES_USER;
--  archivo presente para documentar el modelo de roles).

ARCHIVO 5: /infrastructure/docker/postgres/postgresql.conf
- listen_addresses = '*'
- max_connections = 100
- shared_buffers = 128MB (ajuste dev; prod Cloudways auto-ajusta)
- log_statement = 'none' (en dev preferimos Pino logs de la app)
- log_connections = off
- log_disconnections = off
- timezone = 'UTC'
- default_text_search_config = 'pg_catalog.spanish'

ARCHIVO 6: /infrastructure/docker/redis/redis.conf
- bind 0.0.0.0
- protected-mode no (solo red Docker; en prod Cloudways ya hay password)
- appendonly yes (durabilidad básica)
- appendfsync everysec
- maxmemory-policy allkeys-lru
- timeout 300

ARCHIVO 7: /docs/infrastructure/docker-local.md

# Entorno de Desarrollo Local con Docker

## Pre-requisitos
- Docker Desktop instalado y corriendo.
- Recursos asignados: mínimo 2 CPU, 4 GB RAM, 10 GB disco.

## Comandos básicos
- Levantar dev: `docker compose up -d`
- Apagar dev: `docker compose down`
- Apagar y borrar datos: `docker compose down -v`
- Levantar test: `docker compose -f docker-compose.test.yml up -d`
- Ver logs: `docker compose logs -f postgres`
- Ver estado: `docker compose ps`

## Conexión desde la app
- DATABASE_URL: `postgresql://embajadores_user:embajadores_dev_pwd@localhost:5432/embajadores_db?schema=public`
- REDIS_URL: `redis://localhost:6379`
- (Para test: puertos 5433 y 6380, DB embajadores_test_db).

## Acceso por shell
- `bash scripts/db-shell.sh` → entra a psql.
- `bash scripts/redis-shell.sh` → entra a redis-cli.
- `bash scripts/db-reset.sh` → drop volume + relevantar (útil tras
  cambios destructivos de schema).

## Troubleshooting
[lista de issues comunes]

ARCHIVO 8: /docs/infrastructure/cloudways-compatibility.md

# Compatibilidad Docker Local ↔ Cloudways

## Matriz de versiones

| Componente | Local Docker | Cloudways managed | Compatibilidad |
|---|---|---|---|
| PostgreSQL | 15.6-alpine | 15.x (add-on) | ✓ Major idéntico |
| Redis | 7.2-alpine | 7.x (add-on) | ✓ Major idéntico |
| Node.js | 20.x LTS (host) | 20.x (Cloudways stack) | ✓ |
| Conexión PG | sin SSL local | SSL requerido en prod | Manejado vía DATABASE_URL `sslmode=` |
| Auth Redis | sin password local | password requerido en prod | Manejado vía REDIS_URL |

## Lo que NO es Docker en producción
- La app Node.js corre **nativa** sobre Cloudways stack (PM2/Supervisor).
- PostgreSQL es **add-on managed** de Cloudways.
- Redis es **add-on managed** de Cloudways.
- NO se despliegan contenedores Docker en producción.

## Por qué funciona
- Las imágenes Docker locales SOLO sirven dependencias
  (PostgreSQL, Redis) idénticas en versión a las managed de Cloudways.
- El código de la app NO depende de Docker en absoluto: usa
  DATABASE_URL y REDIS_URL como variables de entorno.
- Cualquier configuración local se sobrescribe en producción
  por las variables de entorno apuntando a los add-ons.

## Riesgos residuales (mitigados)
- **SSL en producción:** la app debe permitir sslmode parametrizable.
  Mitigación: ya implementado vía DATABASE_URL.
- **Encoding/locale:** PostgreSQL Cloudways usa UTF-8; local también.
- **Extensiones:** las 3 extensiones usadas (citext, pg_trgm, btree_gin)
  son estándar y disponibles en Cloudways.
- **Rate limits / connection pool:** producción puede requerir pgbouncer
  o pooler. Decisión diferida a SP30 según métricas reales.

## Cuándo se valida producción
SP30/SP32 según Plan Maestro. Antes del lanzamiento controlado se
ejecuta deploy completo a Cloudways y se valida cada componente.

ARCHIVO 9: /scripts/db-reset.sh
#!/usr/bin/env bash
set -e
echo "⚠️  Esto BORRARÁ todos los datos locales de PostgreSQL."
read -p "¿Continuar? (yes/no): " confirm
if [ "$confirm" != "yes" ]; then exit 0; fi
docker compose down -v
docker compose up -d
echo "Esperando a PostgreSQL..."
until docker compose exec postgres pg_isready -U embajadores_user >/dev/null 2>&1; do
  sleep 1
done
echo "✓ Listo."

ARCHIVO 10: /scripts/db-shell.sh
#!/usr/bin/env bash
docker compose exec postgres psql -U embajadores_user -d embajadores_db

ARCHIVO 11: /scripts/redis-shell.sh
#!/usr/bin/env bash
docker compose exec redis redis-cli

ARCHIVO 12: /.env.docker.example
# Variables específicas de docker compose (NO de la app).
# Copiar a .env.docker (gitignored) si se desea sobrescribir defaults.
POSTGRES_PASSWORD=embajadores_dev_pwd

PROCEDIMIENTO:
1. Verifica pre-requisitos.
2. Crea los 12 archivos.
3. Asegura permisos +x en los scripts (chmod 755).
4. Añade /.env.docker a /.gitignore si aún no está.
5. NO ejecutes docker compose up (yo lo hago para validar).
6. Reporta archivos creados.

CRITERIOS DE ACEPTACIÓN VERIFICABLES:
✓ /docker-compose.yml define postgres y redis con healthchecks.
✓ /docker-compose.test.yml usa puertos distintos (5433, 6380).
✓ Versiones específicas: postgres:15.6-alpine, redis:7.2-alpine.
✓ Init scripts crean 3 extensiones (citext, pg_trgm, btree_gin).
✓ /docs/infrastructure/cloudways-compatibility.md contiene matriz
  de versiones y los 4 riesgos residuales documentados.
✓ Scripts /scripts/db-reset.sh, db-shell.sh, redis-shell.sh con +x.
✓ /.env.docker.example existe; /.env.docker en .gitignore.

RESTRICCIONES:
- NO uses imágenes con tag :latest (versiones específicas).
- NO publiques credenciales por defecto fuertes (es dev local).
- NO añadas servicios opcionales (pgAdmin, RedisInsight) — el usuario
  los añadirá si los necesita.
- NO uses host networking; usa el bridge default de Compose.
- NO montes el código de la app dentro de los contenedores; los
  contenedores son SOLO para postgres y redis.

Reporta archivos creados, permisos de scripts, y los 7 criterios.
```

#### Verificación post-ejecución

1. Asegúrate de tener Docker Desktop corriendo.
2. Desde la raíz del proyecto: `docker compose up -d`.
3. Espera ~10 segundos. Verifica: `docker compose ps` — ambos servicios `healthy`.
4. Conecta: `bash scripts/db-shell.sh` — debe entrar a psql.
5. Conecta: `bash scripts/redis-shell.sh` — debe responder a `PING` con `PONG`.
6. Apaga: `docker compose down`. Vuelve a levantar: los datos deben persistir.
7. Lee `/docs/infrastructure/cloudways-compatibility.md` para entender la matriz.

#### Criterios finales

- [ ] Docker Compose levanta sin errores.
- [ ] PostgreSQL accesible desde local en `localhost:5432`.
- [ ] Redis accesible desde local en `localhost:6379`.
- [ ] Datos persisten entre reinicios.
- [ ] Documento de compatibilidad Cloudways revisado.

---

### Task 01.03 · Convenciones del Proyecto y Validation-Debt Registry

**Tipo:** Documentación de convenciones
**Estimación:** XS (1-3 horas)
**Pre-requisito:** Tasks 01.01 y 01.02 completadas.

#### Descripción

Claude Code genera el documento de convenciones de código (TS estricto, naming, error handling, comentarios `// ASSUMED`) y el registro vivo `validation-debt.md` que lista todo lo que está asumido y debe re-validarse antes de SP32.

#### Prompt para Claude Code

```
Estoy ejecutando el Sprint SP01 (Self-Service), Task 01.03
(Convenciones + validation-debt).

VERIFICACIÓN INICIAL:
1. /docs/decisions/sp01-decisiones-asumidas.md existe.
2. /docker-compose.yml existe.
3. NO existen ya /docs/conventions/code-conventions.md ni
   /docs/validation-debt.md.

OBJETIVO:
Generar 2 documentos vivos del proyecto:
1. Convenciones de código que aplicarán todos los sprints siguientes.
2. Registro de deuda de validación: lista trackeable de cada decisión
   asumida con su sprint de re-validación.

ARCHIVOS A CREAR:
1. /docs/conventions/code-conventions.md
2. /docs/validation-debt.md
3. /docs/conventions/naming.md
4. /docs/conventions/error-handling.md
5. /docs/conventions/commit-style.md (referencia commitlint de SP02)

ESPECIFICACIÓN:

ARCHIVO 1: /docs/conventions/code-conventions.md
Cubrir secciones:
- TypeScript estricto (sin any, sin @ts-ignore salvo justificado).
- Imports: type imports separados, paths absolutos via tsconfig paths.
- Async: siempre await; no .then() encadenados.
- Errores: lanzar clases tipadas (Error subclasses); NO strings.
- Logging: Pino structured; nunca console.log en código de producción.
- Comentarios: solo donde el WHY no es obvio. NUNCA explicar el qué.
- Marca // ASSUMED [B-##]: obligatoria en cualquier lugar que dependa
  de una decisión asumida.
- Tests: cada feature trae su test en el mismo PR. Cobertura objetivo
  >80% global, >90% en módulos críticos (auth, rewards, audit).

ARCHIVO 2: /docs/validation-debt.md

# Deuda de Validación

**Última actualización:** [hoy]
**Owner:** Victor

Este documento lista todo lo que está ASUMIDO en el sistema y debe
ser re-validado antes del lanzamiento real (SP32). Mantener
actualizado: cuando una entrada se valide, mover a "Resueltas".

## Pendientes

| ID | Descripción | Decisión asumida | Sprint re-valida | Owner | Riesgo |
|---|---|---|---|---|---|
| VD-001 | B-04 bienes físicos en MVP | NO en MVP | Fase 2 | Alta gerencia | Bajo |
| VD-002 | B-15 asesor legal externo | T&C v1.0 borrador interno | SP32 | Legal externo | Alto |
| VD-003 | B-16 responsable privacidad | Victor interino | SP32 | Alta gerencia | Medio |
| VD-004 | B-17 recompensas exactas | Tabla 1000/2000/3000/5000 USD | SP32 | Alta gerencia + finanzas | Alto |
| VD-005 | C-01 cronograma | 8-12 meses | N/A | — | N/A |
| VD-006 | C-06 HubSpot Free | Viable con CrmService abstracto | SP08 | Victor + alta gerencia | Medio |
| VD-007 | T&C 7.9 fiscal | [VALIDAR LEGAL/FISCAL] | SP32 | Asesor fiscal externo | Alto |
| VD-008 | Política banner cookies | Implementación pospuesta a SP10 | SP10 + SP32 | Legal + Victor | Medio |
| VD-009 | Aviso privacidad referido | Texto del paquete sin cambios | SP32 | Legal externo | Medio |
| VD-010 | Disclaimer Bono Vivienda/CONFOTUR | Texto provisional | SP32 | Legal + comercial | Alto |
| VD-011 | B-07 notificación previa investigación | Investigación silenciosa | SP32 | Legal + alta gerencia | Medio |
| VD-012 | B-12 acuse digital | Firma electrónica con IP+timestamp | SP22 al construir | Victor | Bajo |
| VD-013 | B-13 recuperación bienes físicos | N/A si B-04=NO | Fase 2 si reabre | Alta gerencia | Bajo |
| VD-014 | B-02 año fiscal | Calendario | SP32 | Finanzas | Bajo |
| VD-015 | B-03 conversión USD→DOP | Tasa BCRD día entrega | SP22 al construir | Finanzas | Bajo |
| VD-016 | B-05 tope anual recompensa | Sin tope; configurable | SP32 | Finanzas | Medio |
| VD-017 | B-06 tratamiento descuento cuotas | Bono comercial | SP32 | Finanzas + contabilidad | Medio |
| VD-018 | Servicios externos (HubSpot, Brevo, Monetiza) | Mock-first; integración SP08 | SP08 | Victor | Medio |
| VD-019 | Despliegue Cloudways | Diferido a SP30/SP32 | SP30 | Victor | Medio |
| VD-020 | Cobertura legal multi-jurisdicción | RD only en MVP; expandir si aplica | SP32 | Legal externo | Bajo |

## Resueltas
(Vacío inicialmente)

## Cómo agregar una entrada
1. Añadir fila a tabla Pendientes con ID correlativo.
2. Si el código depende de la entrada, añadir comentario:
   // ASSUMED [VD-###] — descripción corta.
3. En el sprint de re-validación, mover a "Resueltas" con fecha
   y resultado (mantenido / cambiado a X).

## Comando para encontrar deuda en código
grep -rn "ASSUMED" --include="*.ts" --include="*.tsx" .

ARCHIVO 3: /docs/conventions/naming.md
- Archivos: kebab-case.ts (utils.ts, user-service.ts).
- Variables: camelCase.
- Constantes: SCREAMING_SNAKE_CASE.
- Componentes React: PascalCase.
- Tests: archivo.test.ts junto al archivo o en __tests__/.
- Branches: feature/spXX-descripcion-corta, fix/descripcion.

ARCHIVO 4: /docs/conventions/error-handling.md
- Clases base: AppError, NotFoundError, ValidationError, AuthError,
  IntegrationError.
- Mapping: cada clase tiene statusCode HTTP asociado.
- Logging: error.cause se propaga (Node 16+).
- Boundary: errorHandler middleware en API; ErrorBoundary en React.
- NUNCA atrapar y silenciar; mínimo loggear con contexto.

ARCHIVO 5: /docs/conventions/commit-style.md
- Conventional commits (feat, fix, chore, docs, refactor, test, ci, build).
- Scopes: web, api, shared, db, ci, deps, docs, infra, config.
- Subject ≤72 chars, sin punto final, imperativo.
- Body explica WHY, no WHAT.
- Sprint asociado en footer: "Sprint: SP##".

PROCEDIMIENTO:
1. Verifica pre-requisitos.
2. Genera los 5 archivos.
3. Reporta.

CRITERIOS DE ACEPTACIÓN VERIFICABLES:
✓ /docs/conventions/code-conventions.md cubre TS, imports, async,
  errores, logging, comentarios, ASSUMED, tests.
✓ /docs/validation-debt.md lista las 20 entradas VD-001 a VD-020.
✓ Cada entrada de validation-debt tiene: ID, descripción, asumido,
  sprint, owner, riesgo.
✓ Comando grep documentado para encontrar deuda en código.
✓ Naming, error-handling, commit-style documentados.

RESTRICCIONES:
- NO inventes entradas de validation-debt no derivadas del ADR-001.
- NO marques ninguna entrada como Resuelta inicialmente.
- NO uses jerga interna no definida.

Reporta archivos creados y los 5 criterios.
```

#### Verificación post-ejecución

1. Lee los 5 archivos.
2. Verifica que `/docs/validation-debt.md` refleja todas las decisiones del ADR-001.
3. Familiarízate con el comando `grep -rn "ASSUMED"` — lo usarás regularmente.

#### Criterios finales

- [ ] 5 documentos generados.
- [ ] validation-debt.md tiene las 20 entradas.
- [ ] Convenciones revisadas y aceptables.

---

### Task 01.04 · Cierre del Sprint y Decisión de Continuidad

**Tipo:** Validación + decisión
**Estimación:** XS (1 hora)
**Pre-requisito:** Tasks 01.01-01.03 completadas.

#### Descripción

Claude Code consolida el cierre y verifica que todo está listo para SP02.

#### Prompt para Claude Code

```
Estoy ejecutando el Sprint SP01 (Self-Service), Task 01.04 (Cierre).

VERIFICACIÓN INICIAL:
- /docs/decisions/sp01-decisiones-asumidas.md existe.
- /docker-compose.yml existe.
- /docs/validation-debt.md existe con 20 entradas.
- /docs/conventions/ tiene 4 archivos.
- Docker Compose levantado y health-checks ok (validado por humano).

OBJETIVO:
Generar cierre del SP01 self-service y decidir continuidad a SP02.

ARCHIVOS A CREAR:
1. /docs/sprints/sp01/cierre-sp01-self-service.md
2. /docs/sprints/sp01/checklist-continuidad-sp02.md

ARCHIVOS A MODIFICAR:
- /docs/sprint-tracking.md (crear si no existe; marcar SP01
  Completado).

ESPECIFICACIÓN:

ARCHIVO 1: cierre con secciones:
- Resumen ejecutivo (1 párrafo + tabla 4 tasks).
- Decisiones asumidas (link al ADR-001).
- Entorno local operacional (link a docker-local.md).
- Compatibilidad Cloudways garantizada (link a cloudways-compatibility.md).
- Deuda de validación (link a validation-debt.md, total 20 entradas).
- Aprendizajes.
- Decisión de continuidad: PROCEDER A SP02 (se cumplen todos los
  criterios self-service) o BLOQUEAR.

ARCHIVO 2: checklist 1 página con grupos:
- Tasks: 01.01, 01.02, 01.03 completadas.
- Documentación: ADR-001, validation-debt, conventions, docker-local,
  cloudways-compatibility.
- Validación local: Docker Compose ok, PostgreSQL accesible, Redis
  accesible, scripts ok.
- Decisión final.

CRITERIOS DE ACEPTACIÓN:
✓ 2 archivos generados.
✓ /docs/sprint-tracking.md marca SP01 Completado.
✓ Decisión PROCEDER a SP02 explícita.
✓ Total deuda de validación: 20 entradas pendientes.

RESTRICCIONES:
- NO marques Completado si Docker Compose no levantó.
- NO inventes resultados.
```

#### Verificación post-ejecución

1. Lee el cierre.
2. Llena checklist.
3. Confirma decisión.

#### Criterios finales

- [ ] Cierre completo.
- [ ] sprint-tracking actualizado.
- [ ] Decisión PROCEDER a SP02 documentada.

---

## 3 · Definition of Done del Sprint SP01 Self-Service

- [ ] ADR-001 con 15 banderas asumidas generado.
- [ ] Tabla placeholder de recompensas definida (4 segmentos).
- [ ] Docker Compose con PostgreSQL 15.6 + Redis 7.2 operacional local.
- [ ] Healthchecks pasando.
- [ ] Init scripts con 3 extensiones (citext, pg_trgm, btree_gin).
- [ ] Documento de compatibilidad Cloudways generado.
- [ ] Convenciones de código documentadas (5 archivos).
- [ ] validation-debt.md con 20 entradas pendientes.
- [ ] sprint-tracking marca SP01 Completado.
- [ ] Decisión formal de proceder a SP02 documentada.

## 4 · Riesgos del Sprint y Mitigaciones

### 4.1. "Olvido validar la deuda antes de lanzar"

**Mitigación:** validation-debt.md es referenciado desde SP30 y SP32 explícitamente. Cierre de Fase 1.6 valida cada VD.

### 4.2. "Asumo demasiado y el legal cambia todo"

**Mitigación:** terms_versions absorbe cambios; código usa AppSetting parametrizable. Refactor menor, no rewrite.

### 4.3. "Diferencias de comportamiento entre Docker local y Cloudways"

**Mitigación:** versiones espejadas; conexión env-driven; doc de compatibilidad explícita; SP30 valida producción real antes de SP32 lanzamiento.

### 4.4. "Olvido el comentario // ASSUMED en algún sitio"

**Mitigación:** convención obligatoria + grep periódico. Code review con la pregunta "¿esto depende de algo asumido?".

---

## 5 · Próximo Sprint

Una vez cerrado SP01 Self-Service:

- **SP02 · Configuración del Repositorio y Pipeline Base** (ver `Fase_0_SP02_SP03_SP04.md`).
- Pre-requisito ya cumplido: ADR-001 + Docker local + convenciones.
- Estimación: S (16-32h).

---

**Fin de SP01 Self-Service · Decisiones Asumidas y Setup Local (versión 2.0)**
