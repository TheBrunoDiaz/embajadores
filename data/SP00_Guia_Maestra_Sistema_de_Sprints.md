# SP00 · Guía Maestra del Sistema de Sprints

**Versión:** 1.0  
**Programa:** Embajadores BDCG · BDREX  
**Tipo de documento:** Guía operativa para ejecución del proyecto  
**Documentos referenciados:** Marco Teórico Maestro, Journeys J01-J10, T&C, Política de Privacidad, Aviso del Referido, AT01-AT08

---

## Propósito de Este Documento

Este es el **manual de operación** del sistema de sprints. Explica cómo usar los documentos SP01 en adelante para construir el sistema del Programa Embajadores con asistencia de Claude Code CLI.

**Lectura obligatoria** antes de ejecutar cualquier sprint. No es opcional.

---

## 1 · Filosofía del Sistema de Sprints

### 1.1. Por Qué Existe Este Sistema

El paquete documental del programa es masivo (22 documentos, ~700 KB de especificación). Si intentaras pasarle todo a Claude Code en una sesión y pedirle "construye esto", el resultado sería caótico: el modelo tendría que tomar miles de decisiones implícitas, perder contexto entre tareas, y generar código inconsistente entre módulos.

El sistema de sprints resuelve esto descomponiendo la construcción en **bloques acotados** donde cada uno:

- Tiene objetivo claro y limitado.
- Tiene dependencias explícitas con sprints anteriores.
- Tiene criterios de aceptación verificables.
- Cabe completo en el contexto de Claude Code.

### 1.2. Lo Que Este Sistema NO Es

- **NO es una metodología Scrum tradicional.** No hay equipo, no hay daily standups, no hay velocity tracking. Es Product Owner único trabajando con asistente de IA.
- **NO es una garantía de éxito automático.** Tu juicio técnico sigue siendo crítico. Claude Code puede generar código incorrecto que necesitas revisar.
- **NO acelera el cronograma del AT08.** Organiza el tiempo, no lo reduce. Sigue siendo 6-9 meses para MVP.
- **NO sustituye los tests.** Cada sprint exige tests verificables. Ningún sprint se considera completo sin tests pasando.

### 1.3. Lo Que Este Sistema SÍ Es

- Una hoja de ruta concreta y secuencial.
- Un mecanismo para que cada sesión de Claude Code sea predecible y verificable.
- Un sistema para que puedas pausar y retomar sin perder contexto.
- Una forma de detectar temprano si algo se desvía de la especificación.

---

## 2 · Regla de Secuencialidad Estricta

### 2.1. La Regla

**No se salta ningún sprint. No se salta ningún task dentro de un sprint. Se ejecutan en el orden documentado.**

Esta regla NO es flexible. Está integrada en cada prompt de los sprints, y cada task tiene una verificación inicial donde Claude Code debe confirmar que los pre-requisitos del sprint están completos antes de empezar.

### 2.2. Por Qué la Regla Existe

**Razones técnicas:**

- Los sprints construyen sobre el código de sprints anteriores. Saltar uno deja referencias rotas.
- Los modelos de datos se construyen incrementalmente. Saltar un sprint puede generar código que asume tablas inexistentes.
- Las pruebas de un sprint validan integraciones con módulos anteriores.

**Razones de calidad:**

- Cada sprint cierra una pieza completa antes de avanzar. Saltar genera trabajo "casi terminado" acumulado.
- Las decisiones de diseño tomadas en sprints tempranos se asumen estables. Volver atrás genera reescrituras.

**Razones operativas:**

- Si te atascas, el problema está en el sprint actual o anterior, no en cinco sprints adelante.
- El progreso es lineal y medible.

### 2.3. Qué Hacer Si Te Atascas en un Sprint

Si un task de un sprint no avanza después de 2-3 intentos con Claude Code:

1. **NO saltes al siguiente task.** El bloqueo es información valiosa.
2. **Revisa los criterios de aceptación.** ¿Quizás esperabas algo diferente?
3. **Revisa los documentos referenciados.** ¿Hay una decisión documentada que no estás aplicando?
4. **Considera si la documentación tiene un gap.** Si la documentación es ambigua, anota el gap, toma una decisión razonable, y documéntala.
5. **Si el bloqueo persiste,** registra el problema, pausa la sesión, y vuelve después con perspectiva fresca.

### 2.4. Qué Hacer Si Descubres que un Sprint Anterior Tiene un Bug

Esto va a pasar. Es normal.

1. **NO ignores el bug y avances.** Se va a complicar.
2. **Vuelve al sprint donde se introdujo el bug.**
3. **Corrige y verifica que los criterios de aceptación originales siguen pasando.**
4. **Verifica que los sprints intermedios siguen funcionando** después de la corrección.
5. **Continúa desde donde estabas.**

---

## 3 · Anatomía de un Sprint

Cada documento SP01 en adelante sigue exactamente esta estructura. Conocerla te ahorra tiempo.

### 3.1. Cabecera del Sprint

```
# SPxx · [Nombre del Sprint]

**Sprint número:** xx
**Fase del AT08:** Fase X.Y
**Sprint anterior obligatorio:** SPxx-1
**Próximo sprint:** SPxx+1
**Estado:** [No iniciado | En progreso | Completado | Bloqueado]
```

### 3.2. Secciones Estándar

Todo sprint tiene estas secciones en orden:

1. **Objetivo del sprint** · Una frase que captura qué se logra al completarlo.
2. **Pre-requisitos** · Qué debe estar completo antes de empezar este sprint.
3. **Documentos referenciados** · Lista de docs que Claude Code debe tener cargados.
4. **Tasks** · Lista numerada de tareas atómicas.
5. **Definition of Done del sprint** · Lista de checks que validan que el sprint está completo.
6. **Riesgos comunes** · Errores típicos en este tipo de sprint y cómo evitarlos.
7. **Notas para el Product Owner** · Información extra útil para ti específicamente.

### 3.3. Anatomía de un Task

Cada task dentro de un sprint contiene:

```
## Task xx.yy · [Nombre del Task]

**Tipo:** [Setup | Backend | Frontend | Integration | Testing | Documentation]
**Estimación:** [Pequeño 1-2h | Mediano 3-6h | Grande 1-2 días]
**Pre-requisito:** Task xx.yy-1 (o "Inicio del sprint")

### Descripción
[Qué hace este task y por qué]

### Archivos a crear/modificar
[Lista exacta con paths]

### Comportamiento esperado
[Lista detallada de qué debe funcionar]

### Criterios de aceptación
[Lista verificable, con ✓ por cada criterio]

### Tests requeridos
[Lista de tests específicos que deben pasar]

### Prompt para Claude Code
[Prompt completo y específico, listo para copiar]

### Verificación post-ejecución
[Cómo verificas que Claude Code hizo bien el trabajo]
```

---

## 4 · Cómo Trabajar un Sprint en la Práctica

### 4.1. Antes de Empezar el Sprint

1. **Lee el documento del sprint completo** una vez antes de ejecutar tasks.
2. **Verifica los pre-requisitos.** ¿Todos los sprints anteriores están en estado "Completado"?
3. **Carga los documentos referenciados** en tu repositorio o ten claro dónde están.
4. **Crea una rama Git para el sprint:** `git checkout -b sprint/SPxx-nombre-corto`.
5. **Bloquea tiempo focal** para el sprint. Las interrupciones constantes degradan la calidad.

### 4.2. Durante la Ejecución de un Task

**Patrón estándar:**

1. Lee la descripción del task y los criterios de aceptación.
2. Abre Claude Code CLI.
3. Copia el prompt del task.
4. Espera la generación.
5. **Revisa el código generado críticamente.** No asumas que es correcto.
6. Ejecuta los tests requeridos. Si fallan, depura y ajusta.
7. Verifica los criterios de aceptación uno por uno.
8. Si todo pasa, commitea con mensaje descriptivo.
9. Marca el task como completado en tu tracking.
10. Avanza al siguiente task.

**Reglas durante la ejecución:**

- **NO modifiques los criterios de aceptación a la baja** para que Claude Code "termine" antes. Si algo no se logra, es información valiosa.
- **NO acumules tasks sin verificar.** Cada task se cierra antes de empezar el siguiente.
- **SÍ commitea por task** para tener checkpoints granulares.

### 4.3. Al Cerrar el Sprint

1. **Verifica el Definition of Done del sprint completo.** No solo los tasks individuales.
2. **Ejecuta toda la suite de tests** para asegurar que nada se rompió.
3. **Mergea la rama del sprint a develop.**
4. **Despliega a staging.**
5. **Verifica manualmente** los flujos del sprint en staging.
6. **Marca el sprint como "Completado"** en tu tracking.
7. **Toma una pausa breve** antes del siguiente sprint si lo necesitas. Los sprints son intensos.

### 4.4. Tracking del Progreso

Sugiero un archivo simple `/docs/sprint-tracking.md` con esta estructura:

```markdown
# Tracking de Sprints

## Fase 0 · Pre-Trabajo

| Sprint | Estado      | Inicio     | Fin        | Notas                |
| ------ | ----------- | ---------- | ---------- | -------------------- |
| SP01   | Completado  | 2026-06-01 | 2026-06-08 | Sin issues           |
| SP02   | En progreso | 2026-06-09 | -          | Task 02.03 bloqueado |
| SP03   | No iniciado | -          | -          | -                    |
| SP04   | No iniciado | -          | -          | -                    |

...
```

Mantenlo actualizado. Es tu fuente de verdad sobre dónde estás.

---

## 5 · Cómo Usar Claude Code Eficazmente con los Sprints

### 5.1. Configuración Inicial de Claude Code

Antes del primer sprint, configura Claude Code con:

**Archivo `CLAUDE.md` en la raíz del repositorio** (Claude Code lo lee automáticamente):

```markdown
# Programa Embajadores BDCG · BDREX

## Stack

- Backend: Node.js 20 LTS + Express + TypeScript estricto
- Frontend: Next.js 14 (App Router) + TypeScript estricto + Tailwind + shadcn/ui
- Base de datos: PostgreSQL 15 + Prisma ORM
- Cache: Redis 7
- Validación: Zod
- Testing: Vitest + Playwright para E2E

## Idiomas

- Código: inglés (variables, funciones, comentarios técnicos, tablas BD)
- UI/comunicación con usuario: español de RD (en archivos de localización)
- Documentación interna: español

## Principios técnicos

- Aplicación propia es fuente de verdad. CRM (HubSpot) es operacional.
- Capa CRM reemplazable mediante interfaces abstractas.
- Mobile-first en todo el frontend.
- Robustez sobre velocidad. Validación exhaustiva.
- Outbox pattern para integraciones críticas.
- Audit logs inmutables para operaciones sensibles.
- Multi-marca nativo (BDCG, BDREX).

## Documentos de referencia

Toda la especificación vive en /docs/. En particular:

- /docs/architecture/AT01-AT08 para arquitectura técnica
- /docs/journeys/J01-J10 para flujos operativos
- /docs/legal/ para T&C y privacidad
- /docs/marco-teorico-maestro.md para decisiones de negocio

## Reglas de código

- TypeScript estricto, no usar `any`
- Validación con Zod en cada entrada
- Errores de negocio con clases específicas (BusinessRuleError, etc.)
- Logging estructurado con Pino
- No hacer queries SQL raw (usar Prisma)
- Tests obligatorios para lógica de negocio
- Audit logs para operaciones críticas
```

Esto le da a Claude Code contexto base que aplica a todas las sesiones, sin tener que repetirlo en cada prompt.

### 5.2. Sesión Tipo

Una sesión típica con Claude Code para ejecutar un task:

```
1. Abrir terminal en el repositorio del proyecto
2. Ejecutar: claude
3. Pegar el prompt del task
4. Claude Code lee el contexto del repo + el CLAUDE.md
5. Genera el código
6. Tú revisas, ejecutas tests
7. Si hay ajustes: comunicas a Claude Code en la misma sesión
8. Commiteas cuando esté correcto
9. Sales de la sesión: exit o Ctrl+D
```

### 5.3. Cuándo Empezar Sesión Nueva

**Empieza nueva sesión cuando:**

- Cambias de task significativamente.
- La sesión actual tiene contexto contaminado por intentos fallidos.
- Llevas más de 2 horas en una sola sesión.
- Cambias de área (de backend a frontend, por ejemplo).

**Mantén la misma sesión cuando:**

- Estás iterando sobre el mismo código.
- Estás depurando algo específico.
- Necesitas que Claude Code recuerde decisiones tomadas en mensajes anteriores.

### 5.4. Comandos Útiles de Claude Code

Familiarízate con:

```bash
# Iniciar sesión interactiva
claude

# Ejecutar un prompt único
claude -p "describe la estructura del módulo ambassador"

# Modo auto-edit (Claude Code modifica archivos sin pedir confirmación)
claude --auto-edit

# Continuar una conversación previa
claude --continue

# Ver historial de conversaciones
claude --history
```

**Recomendación:** **NO uses `--auto-edit`** durante MVP. Revisar cada cambio antes de aplicarlo es una capa importante de control de calidad.

### 5.5. Manejo de Errores Comunes

**Claude Code genera código que no compila:**

- Pídele que ejecute el linter o type-checker.
- Comparte el error específico.
- Si el problema persiste, considera si el prompt era ambiguo.

**Claude Code "olvida" decisiones del CLAUDE.md:**

- Recuérdaselo explícitamente: "recuerda que usamos TypeScript estricto y validación con Zod".
- Si pasa frecuentemente, revisa si el CLAUDE.md está demasiado largo o desorganizado.

**Claude Code genera código inconsistente con sprints anteriores:**

- Pídele que primero lea los archivos relevantes del sprint anterior.
- Comparte el patrón usado en el sprint anterior.
- Esta es razón por la cual la regla de secuencialidad existe.

**Tests fallan:**

- Comparte la salida exacta del test.
- Pide que arregle el código, no el test (a menos que el test esté mal).
- Si el test conceptualmente está mal, ese es un hallazgo: documenta y ajusta.

---

## 6 · Plantilla de Prompt Estándar

Cada task incluye su propio prompt completo. Aquí, para referencia, la estructura general que siguen los prompts:

```
[CONTEXTO DEL SPRINT]
Estamos en el Sprint SPxx [nombre], Task xx.yy [nombre].
Este sprint pertenece a la Fase X.Y del plan AT08.

[REGLA DE SECUENCIALIDAD]
Antes de empezar, verifica que los siguientes archivos del sprint anterior
existen y son funcionales:
- [archivo 1]
- [archivo 2]
Si alguno no existe, NO procedas. Reporta el bloqueo.

[OBJETIVO DEL TASK]
[Descripción clara de lo que se debe lograr]

[ARCHIVOS A CREAR/MODIFICAR]
[Lista exacta con paths]

[REQUISITOS DE COMPORTAMIENTO]
1. [Requisito 1]
2. [Requisito 2]
...

[RESTRICCIONES TÉCNICAS]
- [Restricción 1]
- [Restricción 2]

[DOCUMENTOS DE REFERENCIA RELEVANTES]
Para este task son críticos:
- /docs/[doc1]
- /docs/[doc2]

[TESTS REQUERIDOS]
Implementa los siguientes tests que deben pasar:
1. [Test 1]
2. [Test 2]

[CRITERIOS DE ACEPTACIÓN]
✓ [Criterio 1]
✓ [Criterio 2]
...

[PROCEDIMIENTO ESPERADO]
1. Lee primero los documentos de referencia.
2. Lee los archivos del sprint anterior listados arriba.
3. Implementa los archivos requeridos.
4. Ejecuta los tests y verifica que pasen.
5. Confirma cumplimiento de cada criterio de aceptación.
6. Reporta el resultado.

NO empieces a generar código antes de leer los documentos referenciados.
NO marques este task como completo si algún test falla.
NO modifiques archivos fuera de la lista permitida sin advertírmelo.
```

---

## 7 · Equivalencia entre Sprints y Fases del AT08

### 7.1. Fase 0 · Pre-Trabajo (3-4 sprints)

| Sprint | Foco                                          |
| ------ | --------------------------------------------- |
| SP01   | Validaciones externas de banderas críticas    |
| SP02   | Configuración del repositorio y pipeline base |
| SP03   | Ambiente local de desarrollo                  |
| SP04   | Ambientes staging y producción                |

### 7.2. Fase 1.1 · Core Técnico (4-5 sprints)

| Sprint | Foco                                                   |
| ------ | ------------------------------------------------------ |
| SP05   | Schema de base de datos completo                       |
| SP06   | Estructura del backend (Express, middlewares, errores) |
| SP07   | Sistema de autenticación con JWT                       |
| SP08   | Sistema de 2FA con TOTP                                |
| SP09   | Estructura del frontend (Next.js, layouts, tema)       |

### 7.3. Fase 1.2 · Embajador End-to-End (5-6 sprints)

| Sprint | Foco                                                     |
| ------ | -------------------------------------------------------- |
| SP10   | Backend del módulo Ambassador                            |
| SP11   | Integración HubSpot inicial (con outbox pattern)         |
| SP12   | Sistema de notificaciones (Brevo + Monetiza)             |
| SP13   | Frontend del portal del embajador (dashboard, perfil)    |
| SP14   | Frontend del portal (referidos, recompensas, materiales) |
| SP15   | Frontend del portal (módulo de compartir)                |

### 7.4. Fase 1.3 · Referido y Atribución (3-4 sprints)

| Sprint | Foco                                       |
| ------ | ------------------------------------------ |
| SP16   | Backend del módulo Referral                |
| SP17   | Antifraude automático y muro de influencia |
| SP18   | Landing dinámica del referido              |
| SP19   | Resolución de múltiples toques             |

### 7.5. Fase 1.4 · Recompensas y Consolidación (3-4 sprints)

| Sprint | Foco                                                |
| ------ | --------------------------------------------------- |
| SP20   | Backend del módulo Reward y detección de cierre     |
| SP21   | Aprobaciones, escalamiento al comité, consolidación |
| SP22   | Entrega, acuse de recibo, anulación, acumulación    |
| SP23   | Frontend admin de aprobaciones                      |

### 7.6. Fase 1.5 · Administración y Casos Especiales (5-6 sprints)

| Sprint | Foco                                              |
| ------ | ------------------------------------------------- |
| SP24   | Backend del módulo Disputes                       |
| SP25   | Backend del módulo Investigations                 |
| SP26   | Backend del módulo ARCO con anonimización         |
| SP27   | Frontend admin de disputas, investigaciones, ARCO |
| SP28   | Backend de configuración del programa y reportes  |
| SP29   | Frontend admin de configuración y reportes        |

### 7.7. Fase 1.6 · Hardening y QA (2-3 sprints)

| Sprint | Foco                                                            |
| ------ | --------------------------------------------------------------- |
| SP30   | Hardening de seguridad (rate limiting, headers, audit)          |
| SP31   | Observabilidad (logs estructurados, métricas, alertas, backups) |
| SP32   | QA exhaustivo y documentación operativa final                   |

### 7.8. Total Estimado

**32 sprints** para cubrir Fase 0 + Fase 1 completa.

Este número es indicativo. Algunos sprints pueden subdividirse si resultan más complejos, otros pueden combinarse si son más simples. Lo importante es que la suma cubre el alcance completo del MVP.

---

## 8 · Cuándo Saltarse Esta Guía

**Nunca.** En serio. La guía existe porque genera resultados predecibles y verificables.

Las únicas excepciones legítimas son:

1. **Bug crítico en producción** que requiere hotfix inmediato. En ese caso, atiendes el bug, documentas la corrección, y vuelves al sprint que estabas ejecutando.

2. **Decisión de stakeholders que cambia el alcance.** Si alta gerencia decide que algo cambia significativamente, se actualizan los documentos relevantes ANTES de continuar con sprints. Pero no se saltan sprints; se reescriben los afectados.

3. **Descubrimiento técnico bloqueante.** Si descubres que un servicio externo (HubSpot Free, por ejemplo) no soporta lo que asumías, se actualiza la documentación técnica y se ajustan los sprints afectados antes de continuar.

En los tres casos, la documentación se actualiza primero y los sprints después. No al revés.

---

## 9 · Métricas de Salud del Proceso

Sugiero trackear estas métricas para detectar problemas temprano:

| Métrica                                              | Cómo medirla        | Umbral de atención                                  |
| ---------------------------------------------------- | ------------------- | --------------------------------------------------- |
| Tasks ejecutados sin fallar al primer intento        | Conteo manual       | <60% sugiere prompts deficientes                    |
| Tiempo promedio por task                             | Reloj               | Más de 3x la estimación sugiere ambigüedad          |
| Tests que fallan al ejecutar criterios de aceptación | Output de tests     | >2 por sprint sugiere code review insuficiente      |
| Sprints completados sin volver atrás                 | Conteo              | Si vuelves atrás >2 veces, hay problema sistemático |
| Cobertura de tests                                   | Reporte de coverage | <70% en MVP es bandera roja                         |

Si alguna métrica entra en zona de atención, **pausa**, diagnostica, y ajusta antes de continuar.

---

## 10 · Recordatorio Final

Este sistema está diseñado para que puedas construir un sistema complejo con una sola persona y asistencia de IA. Funciona si:

- Sigues la regla de secuencialidad estricta.
- Verificas criterios de aceptación rigurosamente.
- No saltas tests aunque parezca tentador.
- Mantienes el tracking actualizado.
- Documentas decisiones cuando surgen.

**No funciona si:**

- Atajos de "verifico después".
- Criterios bajados para "avanzar más rápido".
- Tasks múltiples ejecutados sin cerrar el anterior.
- Sprints saltados porque "ese me lo sé".

El sistema es tan bueno como tu disciplina al ejecutarlo. La buena noticia es que la disciplina aquí no requiere fuerza de voluntad heroica; requiere seguir un proceso documentado.

---

## 11 · Próximos Pasos

1. Lee esta guía completa.
2. Lee SP01 (siguiente documento de la serie).
3. Verifica que tienes acceso a Claude Code CLI.
4. Configura el archivo CLAUDE.md inicial con los lineamientos de la sección 5.1.
5. Empieza SP01 cuando tengas el bloque de tiempo y atención necesarios.

**Importante:** SP01 cubre validaciones externas con stakeholders y no involucra programación todavía. Esto es por diseño: estás validando que las decisiones de negocio están cerradas antes de invertir tiempo en código.

---

**Fin de SP00 · Guía Maestra del Sistema de Sprints**

_Próximo documento: SP01 · Validaciones Externas de Banderas Críticas._
