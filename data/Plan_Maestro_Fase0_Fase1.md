# Plan Maestro de Implementación — Fase 0 + Fase 1

**Proyecto:** Programa Embajadores BDCG·BDREX
**Alcance:** Fase 0 (Pre-Trabajo) + Fase 1 (MVP Funcional) — Sprints SP01 a SP32
**Versión:** 1.0
**Fecha de elaboración:** 2026-05-08
**Tipo:** Documento de planificación maestro (NO técnico)
**Documento siguiente:** Fase 0 técnica consolidando SP02 + SP03 + SP04

---

## 0 · Cómo Leer Este Documento

Este documento NO sustituye a SP01-SP32 individuales: los precede. Su función es validar que la secuencia de 32 sprints es ejecutable, está internamente consistente con la arquitectura, cubre la totalidad funcional del marco teórico, y tiene un cronograma realista antes de comenzar a producir documentos técnicos por sprint.

Lectura recomendada por audiencia:

- **Product Owner / Único desarrollador (Victor):** secciones 1, 4, 6, 7, 8, 9 — son las que afectan tu día a día.
- **Alta gerencia / patrocinador:** secciones 1, 4, 6, 9 — riesgos, costos en tiempo, criterios de avance.
- **Asesor legal externo (B-15):** sección 5.4 (cobertura legal) y sección 4 (riesgos legales).
- **Revisor técnico futuro:** secciones 2, 3, 5 — la trazabilidad sprint↔arquitectura↔journey.

Si una sección menciona un sprint con código `SP##`, ese sprint todavía no tiene documento técnico. La numeración es la acordada en SP00 (Guía Maestra del Sistema de Sprints).

---

## 1 · Resumen Ejecutivo

### 1.1. Veredicto preliminar

La secuencia SP01-SP32 es **ejecutable bajo cuatro condiciones**, las cuales constituyen el riesgo principal del proyecto y deben aceptarse explícitamente antes de iniciar SP02:

1. **Aceptación del cronograma realista de 6-9 meses** (no 1-3 meses iniciales). Bandera **C-01**.
2. **Cierre de banderas habilitadoras antes del sprint que las requiere** (B-15, B-17, B-04, B-13, B-16, C-06).
3. **Disponibilidad sostenida del único desarrollador** ~6h/día efectivas durante el período. Mitigación C-02 (acceso compartido) configurada en SP01.
4. **Validación legal externa** del paquete documental antes de SP10 (firma electrónica del embajador).

Si alguna de las cuatro condiciones se incumple parcialmente, el cronograma se desplaza por bloqueo de sprint, no por mala estimación.

### 1.2. Cifras clave

| Métrica                                  | Valor                                        |
| ---------------------------------------- | -------------------------------------------- |
| Total de sprints                         | 32                                           |
| Fases                                    | 7 (Fase 0 + Fase 1.1 a 1.6)                  |
| Estimación realista MVP                  | 6-9 meses calendario                         |
| Esfuerzo promedio por sprint             | 1-2 semanas                                  |
| Sprints bloqueados por banderas externas | 7 (ver §4.3)                                 |
| Journeys cubiertas en Fase 1             | 10/10                                        |
| Portales cubiertos en Fase 1             | 3/3                                          |
| Camino crítico identificado              | SP01→SP02→SP03→SP05→SP06→SP10→SP16→SP20→SP30 |

### 1.3. Recomendación

**Proceder a generar el documento técnico de Fase 0 (SP02+SP03+SP04)** una vez aprobado este plan, manteniendo SP01 como gate de entrada. **No iniciar SP05 hasta que B-15, B-17 y C-06 estén cerradas** (todas se cierran en SP01).

---

## 2 · Análisis de Dependencias entre Sprints

### 2.1. Mapa de dependencias por fase

La secuencialidad estricta del sistema de sprints (SP00 §3) implica que la dependencia base es lineal: cada SP depende del anterior. Sin embargo, dentro de esa secuencialidad existen **dependencias funcionales fuertes** (un sprint no puede arrancar técnicamente sin un artefacto del anterior) y **dependencias funcionales débiles** (orden conveniente pero técnicamente flexible).

| Sprint                                                  | Depende fuertemente de     | Razón técnica                                             |
| ------------------------------------------------------- | -------------------------- | --------------------------------------------------------- |
| SP02 (Repo + Pipeline)                                  | SP01 (validaciones)        | Stack ratificado, Cloudways operacional                   |
| SP03 (Schema + Prisma)                                  | SP02                       | Repo existente con TS estricto                            |
| SP04 (Scaffolding base)                                 | SP03                       | Cliente Prisma generado                                   |
| SP05 (Auth completa)                                    | SP04                       | Modelo `users` migrado, Express + middleware base         |
| SP06 (User management)                                  | SP05                       | JWT + roles operativos                                    |
| SP07 (Audit logs)                                       | SP06                       | Tabla `users` con id estable                              |
| SP08 (Outbox + integraciones base)                      | SP07                       | Audit funcional para registrar eventos salientes          |
| SP09 (Notifications transversal)                        | SP08                       | Outbox como infra de envío                                |
| SP10 (Onboarding embajador / J01)                       | SP05 + SP09 + B-15 + B-17  | Auth, notificaciones, T&C firmable, recompensas definidas |
| SP11-SP15 (Vida embajador / J02)                        | SP10                       | Embajador existe en BD                                    |
| SP16 (Captura referido / J03)                           | SP10 + SP11                | Embajador con enlace propio                               |
| SP17-SP19 (Atribución, antifraude, disputa básica)      | SP16                       | Lead capturado                                            |
| SP20 (Trabajo asesor / J04)                             | SP08 (HubSpot sync) + SP16 | Lead inyectable a CRM                                     |
| SP21-SP23 (Aprobación admin / J05, consolidación / J06) | SP20 + B-04 + B-13         | Cierres detectables, política bienes físicos              |
| SP24 (Disputas avanzadas / J07)                         | SP19                       | Atribución existe                                         |
| SP25 (Investigación + sanción / J08)                    | SP07 (audit) + B-07        | Trazabilidad                                              |
| SP26 (Cancelación referido / J09)                       | SP21 + SP22                | Recompensa puede estar en flight                          |
| SP27-SP28 (ARCO / J10)                                  | SP06 + B-16                | Datos personales gestionables, responsable designado      |
| SP29 (Muro de influencia + materiales)                  | SP11                       | Dashboard embajador existente                             |
| SP30 (Hardening + observabilidad)                       | Todo lo anterior           | Sistema funcional para instrumentar                       |
| SP31 (Backup + DRP)                                     | SP30                       | Métricas para definir RTO/RPO                             |
| SP32 (Lanzamiento controlado)                           | SP31                       | Sistema verificado                                        |

### 2.2. Camino crítico

El camino crítico (sprints cuyo retraso retrasa el MVP completo, no recuperable con paralelismo) es:

**SP01 → SP02 → SP03 → SP05 → SP06 → SP10 → SP16 → SP20 → SP21 → SP30 → SP32**

11 sprints en camino crítico. El resto son ramas que se acoplan en puntos definidos.

### 2.3. Dependencias externas críticas (no de código)

Estas dependencias bloquean el inicio del sprint aunque el código previo esté listo:

| Sprint   | Dependencia externa                        | Bandera | Sprint donde se cierra                                 |
| -------- | ------------------------------------------ | ------- | ------------------------------------------------------ |
| SP10     | T&C firmados validados por legal           | B-15    | SP01 (legal autoriza), validado externamente post-SP01 |
| SP10     | Recompensas exactas por proyecto           | B-17    | SP01                                                   |
| SP10     | Aviso privacidad referido validado         | B-15    | SP01                                                   |
| SP08     | HubSpot operacional + custom properties    | C-06    | SP01                                                   |
| SP08     | Brevo con plantillas + dominio verificado  | —       | SP01                                                   |
| SP08     | Monetiza (o decisión de plan B)            | —       | SP01                                                   |
| SP22     | Política bienes físicos (catálogo aliados) | B-04    | SP01 (decisión binaria), B-13 abierta                  |
| SP26     | Política recuperación bienes físicos       | B-13    | Antes de primera entrega real (Fase 2)                 |
| SP27     | Responsable funcional ARCO designado       | B-16    | SP01                                                   |
| SP25     | Política notificación previa investigación | B-07    | Antes de primera investigación real (Fase 2)           |
| SP10/T&C | Implicaciones fiscales para embajador      | T&C 7.9 | Validación legal externa SP01                          |

### 2.4. Paralelismo posible dentro de la secuencialidad

Aunque la regla de SP00 prohíbe saltar sprints, el contenido de cada sprint puede ejecutarse en paralelo a actividades **no-código** sin violarla:

- Durante SP01: técnico avanza configuración Cloudways mientras espera respuestas humanas.
- Durante SP05-SP09: paquete legal (T&C, política, aviso) puede revisarse por asesor externo en paralelo.
- Durante SP10-SP15: catálogo de aliados y plantillas Brevo restantes pueden ir produciéndose.
- Durante SP24-SP29: documentación operativa (manuales internos, runbooks) puede irse redactando.

Esto NO es paralelismo de código (riesgoso) sino aprovechamiento de tiempos de espera no técnica.

---

## 3 · Cross-Validation con Arquitectura

### 3.1. Cobertura del modelo de datos (AT02)

AT02 define 20 tablas. Mapeo a sprints donde se crean las migraciones:

| Tabla AT02                | Sprint donde se introduce       | Comentario             |
| ------------------------- | ------------------------------- | ---------------------- |
| users                     | SP05                            | Base de auth           |
| ambassador_profiles       | SP10                            | Onboarding             |
| referrals                 | SP16                            | Captura                |
| referral_attributions     | SP17                            | Atribución multi-touch |
| disputes                  | SP19 (básica), SP24 (apelación) | Dos sprints            |
| rewards                   | SP21                            | Aprobación             |
| reward_payouts            | SP22                            | Consolidación          |
| audit_logs                | SP07                            | Inmutable trigger      |
| outbox_events             | SP08                            | Reintentos             |
| notifications             | SP09                            | Multicanal             |
| crm_sync_state            | SP08                            | Estado sync HubSpot    |
| consent_records           | SP10                            | Firma electrónica      |
| arco_requests             | SP27                            | ARCO J10               |
| sanctions                 | SP25                            | Investigación J08      |
| cancellations             | SP26                            | J09                    |
| influence_wall_entries    | SP29                            | Muro J03/J02           |
| material_assets           | SP14 (estimado)                 | Banco materiales J02   |
| projects                  | SP03                            | Multi-marca BDCG/BDREX |
| reward_catalog            | SP21                            | Tipos recompensa       |
| sessions / refresh_tokens | SP05                            | JWT rotation           |

**Validación:** las 20 tablas de AT02 quedan creadas dentro de Fase 1. No hay deuda de modelo arrastrada a Fase 2.

**Hallazgo no resuelto:** AT02 §5 (versionado de T&C) no tiene tabla explícita. Recomendación: introducir `terms_versions` en SP10 cuando se modele consent_records (consent_records.terms_version_id). Reportar en checklist de SP10.

### 3.2. Cobertura de endpoints (AT03)

AT03 define endpoints `/api/v1/*`. Distribución estimada por sprint:

- **SP05:** /auth/\* (login, refresh, logout, 2fa)
- **SP06:** /users/\*, /me
- **SP10:** /ambassadors/onboarding, /ambassadors/me, /consent
- **SP11-SP15:** /ambassadors/me/dashboard, /materials, /referrals (lectura embajador), /influence-wall
- **SP16:** /public/landing, /public/referrals (creación)
- **SP17-SP19:** /referrals/{id}/attribution, /disputes
- **SP20:** /admin/leads, /webhooks/hubspot
- **SP21-SP23:** /admin/rewards/approval, /admin/rewards/consolidation
- **SP24:** /disputes/{id}/appeal
- **SP25:** /admin/investigations, /admin/sanctions
- **SP26:** /admin/cancellations
- **SP27-SP28:** /arco (público), /admin/arco (gestión)
- **SP30:** /health, /metrics

**Validación:** todas las familias REST de AT03 quedan cubiertas. No se introduce GraphQL ni WebSockets — consistente con AT04.

### 3.3. Cobertura de los 3 portales (AT04)

AT04 define una sola app Next.js con 3 experiencias:

| Portal    | Sprints donde se construye                                                                            | Páginas principales                   |
| --------- | ----------------------------------------------------------------------------------------------------- | ------------------------------------- |
| Embajador | SP10 (registro), SP11-SP15 (dashboard, materiales, distribución, configuración, ARCO embajador)       | /portal/\*                            |
| Admin     | SP20 (bandeja), SP21-SP23 (aprobaciones), SP25 (investigación), SP26 (cancelación), SP28 (ARCO admin) | /admin/\*                             |
| Público   | SP16 (landing dinámica), SP27 (ARCO referido), SP10 (T&C view)                                        | /, /privacidad/arco, /referido/[slug] |

**Hallazgo:** AT04 menciona banner cookies como "sujeto a implementación" (Política §12). Asignación recomendada: SP10 (cuando se implementa firma electrónica, ya hay infraestructura de consent). Documentar como tarea explícita en SP10.

### 3.4. Cobertura de integraciones (AT05)

AT05 define 3 integraciones externas: HubSpot Free, Brevo, Monetiza.

| Integración                    | Sprints                                                                                                | Patrones aplicados                             |
| ------------------------------ | ------------------------------------------------------------------------------------------------------ | ---------------------------------------------- |
| HubSpot Free (CRM operacional) | SP08 (cliente + outbox), SP16 (inyección lead), SP20 (sync semanal + sync inmediata firma/cancelación) | Outbox, Circuit Breaker, CrmService abstract   |
| Brevo (email transaccional)    | SP08 (cliente), SP09 (templates locales Opción B), todo SP10+ (envíos)                                 | Outbox, plantillas locales versionadas en repo |
| Monetiza (WhatsApp templated)  | SP08 (cliente), SP09 (envío templated)                                                                 | Outbox, fallback a email si falla              |

**Inconsistencia A1 confirmada:** J03 paso 9 menciona "dispara workflow interno" en HubSpot, pero AT05 §3 dice que Free no tiene workflows. **Acción:** SP20 debe implementar el efecto descrito por J03 con la lógica en el lado de la app (no en HubSpot), no como workflow de HubSpot. Documentar en SP20 explícitamente.

**Inconsistencia A2 (custom properties):** los conteos de custom properties varían entre Marco Teórico y AT05. **Acción:** SP01 task 01.04 valida empíricamente el conteo real disponible en HubSpot Free. SP08 usa el resultado como source of truth.

### 3.5. Cobertura de seguridad (AT06)

AT06 establece: bcrypt cost 12, JWT 1h+30d con rotación, 2FA admin obligatorio, AES-256-GCM para campos sensibles.

| Control                                               | Sprint                                                           |
| ----------------------------------------------------- | ---------------------------------------------------------------- |
| bcrypt + password policy                              | SP05                                                             |
| JWT con rotación + sessions table                     | SP05                                                             |
| 2FA TOTP admin                                        | SP06 (registro) + SP05 (verificación) — confirmar en doc técnico |
| AES-256-GCM campos sensibles                          | SP06 (helper de cifrado) + SP10 (datos del embajador)            |
| Rate limiting                                         | SP05 (auth) + SP16 (formulario público)                          |
| HMAC en webhooks salientes (HubSpot, Brevo si aplica) | SP08                                                             |
| Audit logs inmutables                                 | SP07 (trigger PostgreSQL)                                        |

**Hallazgo:** AT06 dice "2FA admin obligatorio" pero no define enrollment flow. Recomendación: SP05 incluye flujo de enrollment forzado al primer login admin. Documentar en checklist SP05.

### 3.6. Cobertura de observabilidad (AT07)

AT07 define: Pino logger, prom-client metrics, UptimeRobot, 7 runbooks.

| Componente             | Sprint                                             |
| ---------------------- | -------------------------------------------------- |
| Pino con redacción PII | SP04 (scaffolding)                                 |
| prom-client `/metrics` | SP30                                               |
| UptimeRobot externo    | SP31 (configuración) o SP01 (cuenta creada)        |
| 7 runbooks operativos  | SP30 + SP31                                        |
| Backups automatizados  | SP01 (Cloudways) + SP31 (script propio + DRP test) |

**Validación:** AT07 está cubierto entre Fase 0 (SP01 Cloudways backups) y Fase 1.6 (SP30/SP31 instrumentación + DRP). Sin huecos.

---

## 4 · Identificación Temprana de Riesgos y Bloqueadores

### 4.1. Banderas pendientes que bloquean sprints

Tabla compacta de banderas → sprint donde bloquean:

| Bandera         | Descripción                                      | Bloquea                             | Plan de cierre                                              |
| --------------- | ------------------------------------------------ | ----------------------------------- | ----------------------------------------------------------- |
| **B-04**        | Bienes físicos en MVP (sí/no, catálogo aliados)  | SP22                                | Decisión binaria en SP01; catálogo puede diferirse a Fase 2 |
| **B-07**        | Política notificación previa investigación       | Operación de SP25 (no construcción) | Cerrar antes de primera investigación real                  |
| **B-10**        | Visibilidad limitada del referido (texto exacto) | SP16 (texto del aviso)              | Definir en SP01 task 01.02 (legal)                          |
| **B-11**        | Disclaimer Bono Vivienda / CONFOTUR              | SP16 (texto landing)                | SP01 task 01.02 (legal)                                     |
| **B-12**        | Acuse recibo digital en entrega                  | SP22                                | Cerrar en SP01 finanzas o diferir a SP22                    |
| **B-13**        | Recuperación de bienes físicos                   | SP26 (operación, no construcción)   | Antes de primera entrega física                             |
| **B-15**        | Asesor legal externo contratado                  | SP10 (firma electrónica)            | SP01 task 01.02                                             |
| **B-16**        | Responsable funcional privacidad                 | SP27                                | SP01 task 01.02                                             |
| **B-17**        | Recompensas exactas por proyecto y segmento      | SP10                                | SP01 task 01.03 (finanzas)                                  |
| **B-02 a B-06** | Conjunto de decisiones financieras               | SP21-SP22                           | SP01 task 01.03                                             |
| **C-01**        | Cronograma realista 6-9 meses                    | Toda la planificación               | SP01 task 01.01 (alta gerencia)                             |
| **C-06**        | Viabilidad HubSpot Free                          | SP08                                | SP01 task 01.04 (validación empírica)                       |

**Conclusión:** la mayoría de banderas se cierran en SP01. Las que no se cierran ahí son operativas (B-07, B-12, B-13) y bloquean la _operación real_, no la _construcción del software_. Por tanto SP01 es el cuello de botella correcto.

### 4.2. Servicios externos no validados empíricamente al momento

| Servicio          | Riesgo principal                                                       | Sprint validador               | Plan B                                                           |
| ----------------- | ---------------------------------------------------------------------- | ------------------------------ | ---------------------------------------------------------------- |
| HubSpot Free      | Límites de custom properties / API rate limits / ausencia de workflows | SP01 task 01.04                | Upgrade a HubSpot Starter (USD 20/mes/asiento aprox)             |
| Brevo             | Deliverability con dominio nuevo / SPF-DKIM                            | SP01 task 01.05                | Resend o Postmark como alternativa                               |
| Monetiza WhatsApp | Soporte real, plantillas aprobadas por Meta                            | SP01 task 01.06                | Email como canal único + WhatsApp manual; documentar degradación |
| Cloudways         | Performance real con stack Node + PostgreSQL + Redis                   | SP01 task 01.07 + SP30 (carga) | Migrar a DigitalOcean directo o Railway                          |

### 4.3. Riesgos por estimación optimista

Sprints con riesgo de subestimación basado en complejidad funcional vs estimación implícita:

| Sprint | Riesgo de subestimación | Razón                                                                                |
| ------ | ----------------------- | ------------------------------------------------------------------------------------ |
| SP10   | Alto                    | Onboarding + firma electrónica + T&C + 2 marcas; combina UI + legal + cripto-firma   |
| SP16   | Alto                    | Landing dinámica + 5 patrones antifraude + atribución multi-touch + disputa múltiple |
| SP20   | Alto                    | Webhooks bidireccionales HubSpot + sync semanal + sync inmediata + circuit breaker   |
| SP25   | Medio-Alto              | J08 tiene 3 niveles severidad + 4 outcomes + apelación; mucha máquina de estados     |
| SP30   | Medio                   | Hardening típicamente desborda                                                       |

**Recomendación:** estos 5 sprints deben permitir 1.5x del tamaño nominal. SP20 puede beneficiarse de partirse en SP20a (sync) + SP20b (webhooks) si SP01 task 01.04 revela complejidad inesperada.

### 4.4. Riesgo de sostenimiento del único desarrollador

Una persona sola durante 6-9 meses tiene riesgos no técnicos:

- **Burnout** por sostener disciplina de sprints sin par técnico.
- **Bus factor 1**: si Victor se enferma o renuncia, el proyecto se detiene.
- **Falta de revisor de PR**: las decisiones técnicas no tienen contraste.

Mitigaciones existentes:

- C-02 (acceso compartido configurado en SP01) — mitiga bus factor de credenciales, no de conocimiento.
- Sistema de sprints con prompts explícitos — el conocimiento queda en repo, no en cabeza.

Mitigaciones a añadir (recomendación):

- Demo interna al final de cada fase (1.1, 1.2, ... 1.6) a alta gerencia. Forza coherencia y crea respaldo de contexto.
- Pareo asíncrono con Claude Code como "revisor": cada PR pasa por una revisión adversarial automatizada antes de merge.

### 4.5. Riesgos legales tempranos

| Riesgo                                                                              | Sprint donde aparece | Mitigación                                                                                |
| ----------------------------------------------------------------------------------- | -------------------- | ----------------------------------------------------------------------------------------- |
| T&C cláusula 7.9 (fiscal) sin definir y embajador firma                             | SP10                 | NO permitir firma sin que asesor externo cierre 7.9                                       |
| Política banner cookies sujeto a implementación pero portal público va vivo en SP16 | SP10                 | Banner debe estar antes de SP16, no en SP30                                               |
| ARCO 15 días hábiles SLA pero sistema ARCO se construye en SP27                     | Operación post-SP10  | NO promocionar embajadores antes de SP27 si la cohorte excede capacidad de gestión manual |
| Aviso privacidad referido distribuido en landing antes de validación legal          | SP16                 | Block: SP16 no se inicia sin firma legal del aviso                                        |

### 4.6. Deuda de Validación Diferida (modo Self-Service)

A partir de la decisión de iniciar el desarrollo sin esperar validaciones humanas externas (ver `SP01_Self_Service.md` y ADR-001), el proyecto opera con **deuda de validación trackeable**. El registro vivo es `/docs/validation-debt.md`, generado en SP01 self-service task 01.03.

**Síntesis del modelo:**

- 20 entradas `VD-001` a `VD-020` cubren todas las decisiones asumidas.
- Cada entrada en código que dependa de una decisión asumida lleva el comentario obligatorio `// ASSUMED [VD-###]`.
- `grep -rn "ASSUMED" --include="*.ts" --include="*.tsx" .` lista la deuda en código.

**Sprints donde la deuda DEBE re-validarse:**

| Sprint | Deuda a re-validar                                                                                                                                            |
| ------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| SP08   | VD-006 (HubSpot Free), VD-018 (servicios externos)                                                                                                            |
| SP10   | VD-008 (banner cookies, recomendación §7.1)                                                                                                                   |
| SP22   | VD-012 (acuse digital), VD-015 (FX USD→DOP)                                                                                                                   |
| SP30   | VD-019 (despliegue Cloudways), todas las restantes en pre-flight                                                                                              |
| SP32   | VD-002, VD-003, VD-004, VD-007, VD-009, VD-010, VD-011, VD-014, VD-016, VD-017, VD-020 (validación legal, fiscal, gerencial antes del lanzamiento controlado) |

**Riesgo principal del modelo self-service:** que se llegue a SP32 con deuda no resuelta y se posponga el lanzamiento. Mitigación: revisión de `validation-debt.md` al inicio de cada sub-fase (1.1, 1.2, ... 1.6) y escalamiento temprano si una entrada de riesgo Alto sigue abierta.

**Compatibilidad Cloudways durante el self-service:** documentada en `/docs/infrastructure/cloudways-compatibility.md` con matriz de versiones. PostgreSQL 15.6 + Redis 7.2 vía Docker Compose espejan exactamente las versiones managed de Cloudways. El código es agnóstico al entorno (DATABASE_URL/REDIS_URL env-driven, sslmode parametrizable).

---

## 5 · Mapa de Cobertura Funcional

### 5.1. Cobertura de las 10 journeys

| Journey                            | Cubierta en sprints              | Cobertura                                 |
| ---------------------------------- | -------------------------------- | ----------------------------------------- |
| J01 · Lanzamiento e invitación     | SP10                             | 100%                                      |
| J02 · Vida del embajador           | SP11-SP15, SP29                  | 100%                                      |
| J03 · Captura del referido         | SP16-SP19                        | 100%                                      |
| J04 · Trabajo del asesor comercial | SP20                             | 100% (CRM-side; humano-side es operativo) |
| J05 · Administración y aprobación  | SP21                             | 100%                                      |
| J06 · Consolidación y entrega      | SP22-SP23                        | 100%                                      |
| J07 · Disputa entre embajadores    | SP19 (básica) + SP24 (apelación) | 100%                                      |
| J08 · Investigación y sanción      | SP25                             | 100%                                      |
| J09 · Cancelación del referido     | SP26                             | 100% (incluye 3 caminos A/B/C)            |
| J10 · Solicitudes ARCO             | SP27 (público) + SP28 (admin)    | 100%                                      |

**Validación:** ningún journey queda parcial entre Fase 1 y Fase 2. La Fase 2 es de pulido y lanzamiento controlado, no de funcionalidad nueva.

### 5.2. Cobertura de los 3 portales

| Portal                                                | Sprints constructores                                  | Estado al final de Fase 1 |
| ----------------------------------------------------- | ------------------------------------------------------ | ------------------------- |
| Embajador (`/portal/*`)                               | SP10, SP11-SP15, SP27, SP29                            | Funcional completo        |
| Admin (`/admin/*`)                                    | SP20, SP21-SP23, SP25, SP26, SP28                      | Funcional completo        |
| Público (`/`, `/referido/[slug]`, `/privacidad/arco`) | SP10 (T&C/política views), SP16 (landing), SP27 (ARCO) | Funcional completo        |

### 5.3. Cobertura de flujos transversales

| Flujo                     | Sprints                                        |
| ------------------------- | ---------------------------------------------- |
| Auth + 2FA + sessions     | SP05                                           |
| Audit logs inmutables     | SP07 (todos los sprints siguientes los emiten) |
| Outbox + reintentos       | SP08                                           |
| Notificaciones multicanal | SP09                                           |
| Antifraude (5 patrones)   | SP18                                           |
| Atribución multi-touch    | SP17                                           |
| ARCO (4 derechos)         | SP27, SP28                                     |
| Multi-marca BDCG/BDREX    | SP03 (modelo) + presente en cada sprint con UI |

### 5.4. Cobertura legal

| Componente legal                                                | Sprints                                  |
| --------------------------------------------------------------- | ---------------------------------------- |
| Aceptación T&C con firma electrónica + IP/timestamp/dispositivo | SP10                                     |
| Versionado de T&C (terms_versions)                              | SP10 (recomendado, no en AT02 explícito) |
| Política de privacidad accesible                                | SP10 (link en footer público)            |
| Aviso privacidad referido (corto + ampliado)                    | SP16                                     |
| Banner de cookies                                               | SP10 (recomendado, no en SP30)           |
| ARCO con SLA 15 días                                            | SP27, SP28                               |
| Audit logs inmutables (cumplimiento)                            | SP07                                     |
| Cifrado AES-256-GCM datos sensibles                             | SP06 + SP10                              |

### 5.5. Brechas conocidas (no cubiertas en Fase 1)

| Brecha                                                | Razón de aplazamiento                                                    | Cuándo se cubre                         |
| ----------------------------------------------------- | ------------------------------------------------------------------------ | --------------------------------------- |
| Catálogo de aliados para bienes físicos (B-04)        | No bloquea MVP si decisión es "MVP solo nota crédito + descuento cuotas" | Fase 2 si B-04 se reabre                |
| Política recuperación bienes físicos (B-13)           | Operativa, no de software                                                | Antes de primera entrega física real    |
| Política notificación previa investigación (B-07)     | Operativa                                                                | Antes de primera investigación          |
| Caso B de J09 (cancelación post-60 días pre-entrega)  | Gap del marco teórico                                                    | Decisión política antes de Fase 2       |
| Implicaciones fiscales reales del embajador (T&C 7.9) | Requiere asesor fiscal externo                                           | SP01 o antes de promocionar masivamente |

---

## 6 · Estimación Refinada Realista

### 6.1. Tamaños de sprint (categorías)

| Categoría | Esfuerzo neto | Días calendario típicos | Notas                                                                                |
| --------- | ------------- | ----------------------- | ------------------------------------------------------------------------------------ |
| XS        | 8-16 horas    | 2-3 días                | SP01 task interna, no sprint completo                                                |
| S         | 16-32 horas   | 4-7 días                | SP02, SP04, SP07, SP09, SP29, SP31                                                   |
| M         | 32-60 horas   | 1-2 semanas             | SP03, SP05, SP06, SP08, SP11-SP15, SP17-SP19, SP21-SP23, SP24, SP26, SP27-SP28, SP32 |
| L         | 60-100 horas  | 2-3 semanas             | SP10, SP16, SP25, SP30                                                               |
| XL        | 100+ horas    | 3-4 semanas             | SP20 (si no se parte)                                                                |

### 6.2. Estimación por fase

Asumiendo ~6h efectivas/día y 5 días/semana = 30h/semana de capacidad:

| Fase      | Sprints        | Esfuerzo bruto  | Calendario realista (incluye esperas externas) |
| --------- | -------------- | --------------- | ---------------------------------------------- |
| Fase 0    | SP01-SP04      | ~80-120h        | 3-5 semanas                                    |
| Fase 1.1  | SP05-SP09      | ~150-220h       | 5-8 semanas                                    |
| Fase 1.2  | SP10-SP15      | ~250-360h       | 8-12 semanas                                   |
| Fase 1.3  | SP16-SP19      | ~150-220h       | 5-8 semanas                                    |
| Fase 1.4  | SP20-SP23      | ~180-260h       | 6-9 semanas                                    |
| Fase 1.5  | SP24-SP29      | ~220-320h       | 7-11 semanas                                   |
| Fase 1.6  | SP30-SP32      | ~120-180h       | 4-6 semanas                                    |
| **TOTAL** | **32 sprints** | **~1150-1680h** | **~38-59 semanas**                             |

**Traducción a meses calendario:** 8-13 meses calendario. **El rango 6-9 meses del C-01 es optimista para un solo desarrollador**. Recomendación: presentar a alta gerencia el rango 8-12 meses como realista; defender 6-9 meses solo si se contempla refuerzo (segundo desarrollador o contratación específica para SP20 y SP30).

### 6.3. Sprint count: ¿32 es el número correcto?

Re-examinando la cobertura, 32 sprints es **adecuado pero apretado**. Posibles ajustes:

- **División de SP20** en SP20a (sync semanal + estado) y SP20b (webhooks bidireccionales): reduce riesgo de XL → 33 sprints.
- **Fusión de SP14+SP15** (banco materiales + configuración) si ambos resultan S: 32 → 31.
- **Adición de SP29.5 "Banner cookies + accesibilidad mínima"** si se mueven cookies a Fase 1.2: 32 → 33.

**Recomendación:** mantener 32 sprints como referencia, pero permitir partición de SP20 si SP01 task 01.04 revela complejidad >M en HubSpot.

### 6.4. Buffer recomendado

Aplicar buffer del 20% sobre la estimación, NO sobre cada sprint individual. Es decir: la fase 1.2 tiene un buffer agregado, no cada sprint. Esto evita el "padding compounding" y permite que sprints ágiles compensen lentos.

---

## 7 · Recomendaciones de Orden de Ejecución

### 7.1. Orden propuesto vs orden definido en SP00

El orden de SP00 es fundamentalmente correcto. Las recomendaciones son ajustes finos:

**Mantener tal cual:**

- SP01 → SP02 → SP03 → SP04: pre-trabajo y scaffolding.
- SP05 → SP06 → SP07: auth + users + audit son cimientos.
- SP08 → SP09: outbox antes que notificaciones.
- SP10 antes de cualquier J03/J04: embajador debe existir.

**Ajustes recomendados:**

1. **Mover banner de cookies y accesibilidad mínima a SP10** (no SP30). Razón: SP16 abre portal público; sin banner cookies, exposición legal innecesaria.

2. **Considerar partir SP20 en dos** (SP20a sync periódica + SP20b webhooks) si SP01 task 01.04 confirma complejidad alta de HubSpot. Decisión al cierre de SP01.

3. **Adelantar el modelado de `terms_versions`** al sprint donde se diseña consent_records (SP10), no a un sprint posterior. Es una tabla pequeña pero su ausencia tempranamente fuerza migraciones costosas.

4. **Demo interna al final de cada sub-fase** (post-SP09, post-SP15, post-SP19, post-SP23, post-SP29). NO es un sprint, es un día de stop the world: demo + ajuste de plan + decisión de continuidad. Sin demo, los criterios de avance se vuelven blandos.

### 7.2. Paralelismo dentro de sprints (mismo sprint, distintas pistas)

Aunque cada sprint sea secuencial entre sí, dentro de un sprint Claude Code puede generar múltiples archivos en paralelo si son independientes. Esto está bien y SP01 ya lo modela.

### 7.3. Anti-patrones a evitar

- ❌ Saltar SP01 porque "no es código".
- ❌ Empezar SP02 antes de cerrar B-15, B-17, C-06 — implica hacer scaffolding sobre supuestos no validados.
- ❌ Construir SP10 antes de tener T&C firmados por legal externo.
- ❌ Construir SP16 (portal público) sin banner cookies.
- ❌ Demorar SP07 (audit logs) "porque no se ve" — su ausencia compromete cumplimiento legal de todos los sprints siguientes.
- ❌ Asumir que HubSpot tiene workflows (J03 paso 9) — implementarlo en la app.

---

## 8 · Plan de Validación Inter-Fases

### 8.1. Criterios para avanzar de Fase 0 a Fase 1.1

Al cierre de SP04, todos los siguientes deben cumplirse:

- [ ] SP01 Self-Service cerrado con ADR-001 publicado.
- [ ] `/docs/validation-debt.md` con 20 entradas activas y trackeable.
- [ ] Repositorio en GitHub con CI verde (lint, typecheck, test smoke).
- [ ] Migración inicial de Prisma generada y aplicada en local (Docker Compose).
- [ ] Docker Compose local operacional con healthchecks pasando (PostgreSQL 15.6 + Redis 7.2).
- [ ] Documento de cierre de Fase 0 firmado por Victor.

**Diferido a SP30/SP32 (VD-019):** despliegue Cloudways staging+prod. No bloquea avance de Fase 1.

### 8.2. Criterios para avanzar de Fase 1.1 a Fase 1.2

Al cierre de SP09:

- [ ] Auth + 2FA admin operacional con tests E2E (Playwright).
- [ ] User management con roles funcional.
- [ ] Audit logs disparándose desde un evento sintético verificable.
- [ ] Outbox enviando a un endpoint de prueba (mock o Brevo sandbox).
- [ ] Notificaciones por email enviándose vía Brevo a inbox real (Victor).
- [ ] Cobertura de tests >70% en módulos auth, users, audit.

### 8.3. Criterios para avanzar de Fase 1.2 a Fase 1.3

Al cierre de SP15:

- [ ] Onboarding de embajador completo end-to-end con firma electrónica registrada.
- [ ] Dashboard embajador funcional con datos reales (no mock).
- [ ] Banco de materiales mostrando assets versionados.
- [ ] Distribución por WhatsApp/email/QR funcional al menos en 1 canal.
- [ ] T&C firmados por legal externo y versión registrada en BD.
- [ ] Banner cookies visible en portal público (recomendación de §7.1).

### 8.4. Criterios para avanzar de Fase 1.3 a Fase 1.4

Al cierre de SP19:

- [ ] Landing dinámica con disclaimer Bono Vivienda/CONFOTUR aprobado por legal.
- [ ] Captura de referido funcional con 2 checkboxes obligatorios.
- [ ] Atribución multi-touch funcional con caso de prueba multi-embajador.
- [ ] 5 patrones antifraude implementados con tests sintéticos.
- [ ] Disputa básica (caminos A/B) funcional.

### 8.5. Criterios para avanzar de Fase 1.4 a Fase 1.5

Al cierre de SP23:

- [ ] Webhook bidireccional HubSpot operacional con HMAC.
- [ ] Sync semanal funcional + sync inmediata para firma/cancelación.
- [ ] Aprobación admin con 3 caminos funcional (autónoma <USD 1000, comité, alerta).
- [ ] Consolidación 60 días con countdown y comunicación día 30/50/60.
- [ ] Acuse recibo digital implementado (B-12).
- [ ] Al menos un ciclo completo end-to-end ejecutado en staging.

### 8.6. Criterios para avanzar de Fase 1.5 a Fase 1.6

Al cierre de SP29:

- [ ] Apelación de disputa (15 días) funcional.
- [ ] J08 con 3 niveles severidad + 4 outcomes operacional.
- [ ] J09 con 3 caminos (A/B/C) operacional.
- [ ] ARCO público + admin con SLA 15 días configurado.
- [ ] Muro de influencia para no-atribuidos funcional.
- [ ] Responsable funcional B-16 designado y con acceso al panel ARCO.

### 8.7. Criterios para cerrar Fase 1 (post-SP32)

- [ ] Todos los criterios de §8.6 mantenidos.
- [ ] Métricas Prometheus + dashboards básicos operacionales.
- [ ] 7 runbooks documentados.
- [ ] Backups automatizados con DRP test ejecutado.
- [ ] UptimeRobot configurado y alertando.
- [ ] Cobertura de tests >80% global, >90% en módulos críticos (auth, rewards, audit).
- [ ] Pen test interno básico ejecutado (al menos OWASP top 10 manual).
- [ ] Lanzamiento controlado con cohorte piloto definida (≤20 embajadores) ejecutado.
- [ ] Decisión formal de cerrar Fase 1 y entrar a Fase 2.

---

## 9 · Decisión y Próximos Pasos

### 9.1. Decisión solicitada al Product Owner

Marca explícitamente:

- [ ] **APROBADO sin cambios** — proceder a generar documento técnico de Fase 0 (SP02+SP03+SP04).
- [ ] **APROBADO con ajustes** — listar ajustes:
  - Ajuste 1: \_\_\_
  - Ajuste 2: \_\_\_
- [ ] **NO APROBADO** — razón: \_\_\_

### 9.2. Próximo entregable

Una vez aprobado, el siguiente documento a generar es:

**`Fase_0_SP02_SP03_SP04.md`** — documento técnico que sigue el formato de SP01 (Tipo, Estimación, Pre-requisito, Descripción, Prompt completo para Claude Code, Verificación post-ejecución, Criterios finales, Riesgos comunes) consolidando los 3 sprints de Fase 0 que aún no tienen documento individual.

### 9.3. Acta breve de inconsistencias documentales reportadas (no resueltas)

Recordatorio de los hallazgos del reporte preliminar, NO resueltos en este plan (deben tratarse en SP01 o en revisión documental):

- **A1:** J03 paso 9 vs AT05 §3 (workflows HubSpot) → resolver en SP20 implementación.
- **A2:** Conteo de custom properties HubSpot → validar empíricamente en SP01 task 01.04.
- **A3:** "Tiempo real" vs polling 60s → unificar lenguaje en revisión documental antes de SP10.
- **A4:** Banner cookies sin sprint asignado → asignar a SP10 (recomendación §7.1).
- **A5:** Versionado T&C (terms_versions) sin tabla en AT02 → añadir en SP10 (recomendación §7.1).
- **A6:** SP01 §5 dice 8 tasks, checklist de Task 01.08 lista 7 → corrección menor de redacción en SP01.
- **C ambigüedades menores:** múltiples emails sin definir, año fiscal no acotado, J09 caso B (post-60 pre-entrega) gap del marco — tratar en SP01 task 01.02 (legal) o SP01 task 01.03 (finanzas) según corresponda.

---

**Fin del Plan Maestro de Implementación — Fase 0 + Fase 1 (versión 1.0)**
